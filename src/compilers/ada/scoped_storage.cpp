// Lower GNAT's variable-size primary-stack objects to WASIp1 allocator scopes.
// The AdaWebPack runtime requires No_Exception_Propagation. Local raises branch
// to their handler. Escaping unwind edges need a different cleanup protocol.
#include "llvm/ADT/DenseMap.h"
#include "llvm/ADT/SmallPtrSet.h"
#include "llvm/Analysis/ValueTracking.h"
#include "llvm/Bitcode/BitcodeWriter.h"
#include "llvm/IR/IRBuilder.h"
#include "llvm/IR/InstIterator.h"
#include "llvm/IR/IntrinsicInst.h"
#include "llvm/IR/Verifier.h"
#include "llvm/IRReader/IRReader.h"
#include "llvm/Support/FileSystem.h"
#include "llvm/Support/SourceMgr.h"
#include "llvm/Support/raw_ostream.h"

using namespace llvm;

static bool fail(const Function &function, StringRef message) {
  errs() << function.getName() << ": " << message << '\n';
  return false;
}

static bool lowerTemporaries(Function &function) {
  const DataLayout &layout = function.getDataLayout();
  LLVMContext &context = function.getContext();
  IRBuilder<> builder(context);
  auto *pointer = PointerType::getUnqual(context);
  auto *word = layout.getIntPtrType(context);
  SmallVector<AllocaInst *> objects;
  for (auto &instruction : instructions(function)) {
    auto *object = dyn_cast<AllocaInst>(&instruction);
    if (object && !object->isStaticAlloca())
      objects.push_back(object);
  }
  if (objects.empty())
    return true;

  SmallPtrSet<Value *, 8> moved(objects.begin(), objects.end());
  SmallVector<IntrinsicInst *> saves, restores;
  SmallVector<ReturnInst *> returns;
  for (AllocaInst *object : objects) {
    if (object->getAddressSpace() || object->isUsedWithInAlloca() || object->isSwiftError() ||
        layout.getTypeAllocSize(object->getAllocatedType()).isScalable() ||
        object->getArraySize()->getType()->getIntegerBitWidth() > word->getBitWidth())
      return fail(function, "cannot represent this automatic object in the WASIp1 allocator");
  }
  for (auto &instruction : instructions(function)) {
    if (auto *call = dyn_cast<CallBase>(&instruction);
        call && (call->isMustTailCall() || call->hasFnAttr(Attribute::ReturnsTwice) || !isa<CallInst>(call)))
      return fail(function, "automatic storage has a non-local control transfer");
    if (instruction.isEHPad() || isa<ResumeInst, CleanupReturnInst>(instruction))
      return fail(function, "automatic storage has an unwind exit");
    if (auto *ret = dyn_cast<ReturnInst>(&instruction))
      returns.push_back(ret);
    if (auto *intrinsic = dyn_cast<IntrinsicInst>(&instruction)) {
      switch (intrinsic->getIntrinsicID()) {
      case Intrinsic::stacksave:
        saves.push_back(intrinsic);
        break;
      case Intrinsic::stackrestore: {
        auto *save = dyn_cast<IntrinsicInst>(intrinsic->getArgOperand(0));
        if (!save || save->getIntrinsicID() != Intrinsic::stacksave)
          return fail(function, "stack restore requires its matching GNAT stack save");
        restores.push_back(intrinsic);
        break;
      }
      case Intrinsic::lifetime_start:
      case Intrinsic::lifetime_end:
        if (moved.contains(getUnderlyingObject(cast<LifetimeIntrinsic>(intrinsic)->getArgOperand(0))))
          return fail(function, "automatic object needs a sub-scope lifetime transition");
        break;
      default:
        break;
      }
    }
  }

  Module &module = *function.getParent();
  auto allocate = module.getOrInsertFunction("__wros_gnat_temp_allocate", pointer, pointer, word, word, word);
  auto release = module.getOrInsertFunction("__wros_gnat_temp_release", builder.getVoidTy(), pointer, pointer);
  builder.SetInsertPoint(&*function.getEntryBlock().getFirstInsertionPt());
  auto *head = builder.CreateAlloca(pointer, nullptr, "gnat.temporary.head");
  auto *empty = ConstantPointerNull::get(pointer);
  builder.CreateStore(empty, head);
  DenseMap<IntrinsicInst *, Value *> marks;
  for (auto *save : saves) {
    builder.SetInsertPoint(save);
    marks[save] = builder.CreateLoad(pointer, head, "gnat.temporary.mark");
  }
  for (auto *restore : restores) {
    builder.SetInsertPoint(restore);
    builder.CreateCall(release, {head, marks.lookup(cast<IntrinsicInst>(restore->getArgOperand(0)))});
  }
  for (auto *object : objects) {
    builder.SetInsertPoint(object);
    auto *count = builder.CreateZExtOrTrunc(object->getArraySize(), word);
    auto stride = layout.getTypeAllocSize(object->getAllocatedType()).getFixedValue();
    auto *data = builder.CreateCall(allocate, {head, count, ConstantInt::get(word, stride),
        ConstantInt::get(word, object->getAlign().value())}, "gnat.temporary");
    object->replaceAllUsesWith(data);
    object->eraseFromParent();
  }
  for (auto *ret : returns) {
    builder.SetInsertPoint(ret);
    builder.CreateCall(release, {head, empty});
  }
  function.setMemoryEffects(MemoryEffects::unknown());
  function.removeFnAttr(Attribute::NoSync);
  function.removeFnAttr(Attribute::NoFree);
  function.removeFnAttr(Attribute::Speculatable);
  return true;
}

int main(int argc, char **argv) {
  if (argc != 3) {
    errs() << "usage: wros-ada-scoped-storage input.ll output.bc\n";
    return 2;
  }
  LLVMContext context;
  SMDiagnostic error;
  auto module = parseIRFile(argv[1], error, context);
  if (!module) {
    error.print(argv[0], errs());
    return 1;
  }
  if (!module->getTargetTriple().isWasm() || module->getDataLayout().isDefault()) {
    errs() << "expected a GNAT Wasm module with an explicit data layout\n";
    return 1;
  }
  for (auto &function : *module)
    if (!function.isDeclaration() && !lowerTemporaries(function))
      return 1;
  if (verifyModule(*module, &errs()))
    return 1;
  std::error_code io;
  raw_fd_ostream out(argv[2], io, sys::fs::OF_None);
  if (!io) {
    WriteBitcodeToFile(*module, out);
    out.close();
    io = out.error();
  }
  if (io)
    errs() << argv[2] << ": " << io.message() << '\n';
  return io ? 1 : 0;
}
