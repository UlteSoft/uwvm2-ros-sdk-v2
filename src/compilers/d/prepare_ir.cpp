// Translate LDC's LLVM output to the SDK's Wasm code-generation policy.
#include "llvm/ADT/DenseMap.h"
#include "llvm/ADT/SmallVector.h"
#include "llvm/ADT/STLExtras.h"
#include "llvm/Analysis/StackLifetime.h"
#include "llvm/Bitcode/BitcodeWriter.h"
#include "llvm/IR/Constants.h"
#include "llvm/IR/Dominators.h"
#include "llvm/IR/Function.h"
#include "llvm/IR/IRBuilder.h"
#include "llvm/IR/InstIterator.h"
#include "llvm/IR/Instructions.h"
#include "llvm/IR/IntrinsicInst.h"
#include "llvm/IR/IntrinsicsWebAssembly.h"
#include "llvm/IR/LLVMContext.h"
#include "llvm/IR/Module.h"
#include "llvm/IR/Verifier.h"
#include "llvm/IRReader/IRReader.h"
#include "llvm/Support/SourceMgr.h"
#include "llvm/Support/raw_ostream.h"
#include "llvm/TargetParser/Triple.h"
#include "llvm/Transforms/Utils/Cloning.h"
#include "llvm/Transforms/Utils/Local.h"
#include <utility>

// LDC can build a slice or delegate before the stack object's first lifetime
// and pass it from several later lifetimes. Materialize the address at each
// proven-live call so tagging selects that generation. Other uses retain the
// original value, including any address captured while the object was live.
static void materializeLiveStackArguments(llvm::Function &function) {
  llvm::DenseMap<llvm::AllocaInst *, llvm::SmallVector<llvm::InsertValueInst *, 2>> aggregates;
  const auto addressBits = function.getDataLayout().getPointerSizeInBits();
  for (auto &instruction : llvm::instructions(function)) {
    auto *insert = llvm::dyn_cast<llvm::InsertValueInst>(&instruction);
    if (!insert || insert->getNumIndices() != 1)
      continue;
    auto *slot = llvm::dyn_cast<llvm::AllocaInst>(insert->getInsertedValueOperand());
    auto *layout = llvm::dyn_cast<llvm::StructType>(insert->getType());
    if (!slot || !layout || !slot->isStaticAlloca() || slot->getAddressSpace() != 0 ||
        layout->getNumElements() != 2 || !layout->getElementType(1)->isPointerTy())
      continue;
    unsigned field = insert->getIndices().front();
    if ((field == 1 && layout->getElementType(0)->isIntegerTy(addressBits)) ||
        (field == 0 && layout->getElementType(0)->isPointerTy()))
      aggregates[slot].push_back(insert);
  }
  if (aggregates.empty())
    return;

  llvm::SmallVector<llvm::AllocaInst *, 8> slots;
  for (const auto &entry : aggregates)
    slots.push_back(entry.first);
  llvm::StackLifetime must(function, slots, llvm::StackLifetime::LivenessType::Must);
  llvm::StackLifetime may(function, slots, llvm::StackLifetime::LivenessType::May);
  must.run();
  may.run();
  llvm::DominatorTree dominators(function);

  for (const auto &[slot, values] : aggregates) {
    llvm::SmallVector<llvm::Instruction *, 4> starts;
    for (auto *user : slot->users())
      if (auto *intrinsic = llvm::dyn_cast<llvm::IntrinsicInst>(user);
          intrinsic && intrinsic->getIntrinsicID() == llvm::Intrinsic::lifetime_start)
        starts.push_back(intrinsic);
    if (starts.empty())
      continue;
    for (auto *insert : values) {
      if (!may.isReachable(insert) || may.isAliveAfter(slot, insert) ||
          !llvm::all_of(starts, [&](const auto *start) { return dominators.dominates(insert, start); }))
        continue;
      llvm::SmallVector<llvm::InsertValueInst *, 2> arguments;
      if (insert->getIndices().front() == 1) {
        arguments.push_back(insert);
      } else {
        for (auto *user : insert->users())
          if (auto *delegate = llvm::dyn_cast<llvm::InsertValueInst>(user);
              delegate && delegate->getAggregateOperand() == insert && delegate->getNumIndices() == 1 &&
              delegate->getIndices().front() == 1 && llvm::isa<llvm::Function>(delegate->getInsertedValueOperand()))
            arguments.push_back(delegate);
      }
      for (auto *aggregate : arguments) {
        llvm::SmallVector<llvm::Use *, 4> calls;
        for (auto &use : aggregate->uses())
          if (auto *call = llvm::dyn_cast<llvm::CallBase>(use.getUser());
              call && call->isArgOperand(&use) && must.isReachable(call) && must.isAliveAfter(slot, call))
            calls.push_back(&use);
        for (auto *argument : calls) {
          llvm::IRBuilder<> builder(llvm::cast<llvm::CallBase>(argument->getUser()));
          llvm::Value *value = builder.CreateInsertValue(insert->getAggregateOperand(), slot, insert->getIndices());
          if (aggregate != insert)
            value = builder.CreateInsertValue(value, aggregate->getInsertedValueOperand(), aggregate->getIndices());
          argument->set(value);
        }
      }
    }
  }
}

// Keep D's normal scope cleanup when the selected Wasm ABI has no unwinder.
// An explicit throw terminates execution in this profile.
static void lowerWithoutEH(llvm::Function &function) {
  for (auto &block : function)
    if (auto *invoke = llvm::dyn_cast<llvm::InvokeInst>(block.getTerminator()))
      llvm::changeToCall(invoke);
  llvm::removeUnreachableBlocks(function);
  for (auto &block : function)
    for (auto &instruction : block)
      if (auto *call = llvm::dyn_cast<llvm::CallBase>(&instruction)) {
        call->setDoesNotThrow();
        auto *callee = call->getCalledFunction();
        if (callee && (callee->getIntrinsicID() == llvm::Intrinsic::wasm_throw ||
                       callee->getIntrinsicID() == llvm::Intrinsic::wasm_rethrow)) {
          llvm::IRBuilder<> builder(call);
          builder.CreateCall(llvm::Intrinsic::getOrInsertDeclaration(function.getParent(), llvm::Intrinsic::trap));
          llvm::changeToUnreachable(call, false);
          break;
        }
      }
  llvm::removeUnreachableBlocks(function);
  if (function.hasPersonalityFn())
    function.setPersonalityFn(nullptr);
  function.addFnAttr(llvm::Attribute::NoUnwind);
}

// LDC can emit an ordinary call inside a cleanup funclet whose unwind
// destination is another local funclet. Make the existing unwind edge
// explicit before the Wasm backend calculates the owners to release.
static void explicitLocalUnwind(llvm::Function &function) {
  llvm::DenseMap<llvm::Instruction *, llvm::Value *> destinations;
  llvm::SmallVector<std::pair<llvm::CallInst *, llvm::BasicBlock *>, 4> edges;
  for (auto &instruction : llvm::instructions(function)) {
    auto *call = llvm::dyn_cast<llvm::CallInst>(&instruction);
    if (!call || call->doesNotThrow() || call->isInlineAsm() || call->isTailCall() || call->canReturnTwice())
      continue;
    auto funclet = call->getOperandBundle(llvm::LLVMContext::OB_funclet);
    if (!funclet)
      continue;
    auto *pad = llvm::dyn_cast<llvm::Instruction>(funclet->Inputs.front().get());
    if (!pad || !pad->isEHPad())
      continue;
    auto *dest = llvm::dyn_cast_if_present<llvm::Instruction>(llvm::getScopedUnwindDestToken(pad, destinations));
    if (dest && dest->getParent()->phis().empty())
      edges.emplace_back(call, dest->getParent());
  }
  for (auto [call, destination] : edges)
    llvm::changeToInvokeAndSplitBasicBlock(call, destination);
}

int main(int argc, char **argv) {
  if (argc != 7) {
    llvm::errs() << "usage: wros-d-prepare-ir 32|64 ADM_BITS --mte|--no-mte eh|noeh input.bc output.bc\n";
    return 2;
  }
  const llvm::StringRef width(argv[1]);
  unsigned admBits;
  const llvm::StringRef mode(argv[3]);
  const llvm::StringRef exceptions(argv[4]);
  if ((width != "32" && width != "64") ||
      llvm::StringRef(argv[2]).getAsInteger(10, admBits) ||
      (mode != "--mte" && mode != "--no-mte") ||
      (exceptions != "eh" && exceptions != "noeh"))
    return 2;

  const unsigned addressBits = width == "32" ? 32 : 64;
  const bool tagged = mode == "--mte";
  if (admBits >= addressBits || (tagged && admBits < 4))
    return 2;

  llvm::LLVMContext context;
  llvm::SMDiagnostic error;
  auto module = llvm::parseIRFile(argv[5], error, context);
  if (!module) {
    error.print(argv[0], llvm::errs());
    return 1;
  }
  const auto &triple = module->getTargetTriple();
  if (!triple.isWasm() || triple.isArch64Bit() != (addressBits == 64) ||
      module->getDataLayout().getPointerSizeInBits() != addressBits) {
    llvm::errs() << "LDC's pointer layout differs from the selected Wasm ABI\n";
    return 1;
  }

  constexpr llvm::StringLiteral admFlag = "wasm.abi.adm.bits";
  if (auto *existing = module->getModuleFlag(admFlag)) {
    const auto *bits = llvm::mdconst::dyn_extract<llvm::ConstantInt>(existing);
    if (!bits || bits->getBitWidth() != 32 || bits->getZExtValue() != admBits) {
      llvm::errs() << "LDC's ADM metadata differs from the selected Wasm ABI\n";
      return 1;
    }
  } else {
    module->addModuleFlag(llvm::Module::Error, admFlag, admBits);
  }
  for (auto &fn : *module) {
    if (fn.isIntrinsic())
      continue;
    if (!fn.isDeclaration()) {
      if (exceptions == "noeh")
        lowerWithoutEH(fn);
      else if (tagged && fn.hasPersonalityFn())
        explicitLocalUnwind(fn);
      if (tagged && !fn.hasFnAttribute(llvm::Attribute::DisableSanitizerInstrumentation))
        materializeLiveStackArguments(fn);
    }
    // The SDK backend sets ISA features for the requested Core profile. Keep
    // LDC-specific attributes such as unwind, calling convention and imports.
    fn.removeFnAttr("target-cpu");
    fn.removeFnAttr("target-features");
    fn.removeFnAttr("tune-cpu");
    if (tagged && !fn.isDeclaration() &&
        !fn.hasFnAttribute(llvm::Attribute::DisableSanitizerInstrumentation))
      fn.addFnAttr(llvm::Attribute::SanitizeMemTag);
    else
      fn.removeFnAttr(llvm::Attribute::SanitizeMemTag);
  }
  for (auto &global : module->globals()) {
    if (global.isDeclaration() || global.getName().starts_with("llvm."))
      continue;
    auto metadata = global.hasSanitizerMetadata()
                        ? global.getSanitizerMetadata()
                        : llvm::GlobalValue::SanitizerMetadata{};
    // LDC's WebAssembly runtime walks __minfo as a packed array of pointers
    // using synthetic linker boundaries. Each slot must keep its original
    // size and have tag zero. LLD still tags relocations to the ModuleInfo
    // objects themselves when those objects carry tags.
    const bool moduleRegistrySlot = global.hasSection() && global.getSection() == "__minfo";
    const bool unsupportedConst = global.isConstant() && (global.hasSection() || global.isThreadLocal());
    metadata.Memtag = tagged && !moduleRegistrySlot && !unsupportedConst;
    global.setSanitizerMetadata(metadata);
    if (metadata.Memtag && global.isConstant())
      global.setMetadata("wasm.memtag.object", llvm::MDNode::get(context, {}));
  }
  if (llvm::verifyModule(*module, &llvm::errs()))
    return 1;

  std::error_code ec;
  llvm::raw_fd_ostream output(argv[6], ec);
  if (ec) {
    llvm::errs() << ec.message() << '\n';
    return 1;
  }
  llvm::WriteBitcodeToFile(*module, output);
  output.close();
  if (output.has_error()) {
    output.clear_error();
    llvm::errs() << "could not write LLVM bitcode\n";
    return 1;
  }
}
