// WROS additions, applied to Rust IR before either LLVM optimization pipeline.
// Plain upstream rustc compilations do not set this option.
#include "llvm/IR/DebugInfo.h"
#include "llvm/IR/DebugInfoMetadata.h"
#include "llvm/IR/Function.h"
#include "llvm/IR/IRBuilder.h"
#include "llvm/IR/InlineAsm.h"
#include "llvm/IR/Instructions.h"
#include "llvm/IR/Module.h"
#include "llvm/Support/CommandLine.h"

static llvm::cl::opt<std::string> WrosIRMode(
    "wros-ir", llvm::cl::Hidden, llvm::cl::init(""),
    llvm::cl::desc("Prepare rustc Wasm IR for the WROS LLVM lowering pass"));

static bool wrosSourceConstant(const llvm::GlobalVariable &Global) {
  if (Global.hasSection() || Global.isThreadLocal())
    return false;
  llvm::SmallVector<llvm::DIGlobalVariableExpression *, 1> Definitions;
  Global.getDebugInfo(Definitions);
  return Definitions.size() == 1 &&
         Definitions.front()->getVariable()->isDefinition() &&
         Definitions.front()->getExpression()->getNumElements() == 0;
}

// Lower Rust pointer comparisons and wrapping offsets before LLVM can fold
// them as flat-address operations. Integer casts retain the complete pointer.
static void wrosAddressMasking(llvm::Function &F, unsigned Bits) {
  llvm::SmallVector<llvm::Instruction *, 32> Work;
  for (auto &B : F)
    for (auto &I : B)
      if (auto *G = llvm::dyn_cast<llvm::GetElementPtrInst>(&I)) {
        if (G->getPointerAddressSpace() == 0 && !G->isInBounds() &&
            G->getType()->isPointerTy() && G->getPointerOperandType()->isPointerTy())
          Work.push_back(G);
      } else if (auto *C = llvm::dyn_cast<llvm::ICmpInst>(&I)) {
        if (C->getOperand(0)->getType()->isPointerTy() &&
            C->getOperand(0)->getType()->getPointerAddressSpace() == 0)
          Work.push_back(C);
      }
  const auto &DL = F.getDataLayout();
  auto *IT = DL.getIntPtrType(F.getContext(), 0);
  const auto Low = llvm::APInt::getLowBitsSet(IT->getBitWidth(), IT->getBitWidth() - Bits);
  for (auto *I : Work) {
    llvm::IRBuilder<> B(I);
    llvm::Value *Result;
    if (auto *G = llvm::dyn_cast<llvm::GetElementPtrInst>(I)) {
      llvm::SmallVector<llvm::Value *, 4> Indexes(G->idx_begin(), G->idx_end());
      auto *Offset = B.CreateGEP(G->getSourceElementType(),
          llvm::ConstantPointerNull::get(llvm::cast<llvm::PointerType>(G->getPointerOperandType())), Indexes);
      auto *Base = B.CreatePtrToInt(G->getPointerOperand(), IT);
      auto *Next = B.CreateAdd(Base, B.CreatePtrToInt(Offset, IT));
      Result = B.CreateIntToPtr(B.CreateOr(B.CreateAnd(Base, ~Low), B.CreateAnd(Next, Low)), G->getType());
    } else {
      auto *C = llvm::cast<llvm::ICmpInst>(I);
      auto offset = [&](llvm::Value *V) { return B.CreateAnd(B.CreatePtrToInt(V, IT), Low); };
      Result = B.CreateICmp(C->getPredicate(), offset(C->getOperand(0)), offset(C->getOperand(1)));
    }
    I->replaceAllUsesWith(Result);
    I->eraseFromParent();
  }
}

// Rust emits a catch-all in a destructor cleanup to abort on a second panic.
// LLVM represents the unused fallthrough as "unwind to caller". When the
// enclosing cleanup has a local exit, state that same local destination for
// the catch-all. The Wasm owner pass can then see which edges leave the frame.
static void wrosNormalizeCleanupCatchAll(llvm::Function &F) {
  llvm::SmallVector<std::pair<llvm::CatchSwitchInst *, llvm::BasicBlock *>, 4> Catches;
  for (auto &BB : F) {
    auto *Switch = llvm::dyn_cast<llvm::CatchSwitchInst>(BB.getTerminator());
    if (!Switch || !Switch->unwindsToCaller() || Switch->getNumHandlers() != 1)
      continue;
    auto *Outer = llvm::dyn_cast<llvm::CleanupPadInst>(Switch->getParentPad());
    if (!Outer)
      continue;
    auto *Handler = *Switch->handler_begin();
    auto *Pad = llvm::dyn_cast<llvm::CatchPadInst>(Handler->getFirstNonPHI());
    if (!Pad || Pad->arg_size() != 1 ||
        !llvm::isa<llvm::ConstantPointerNull>(Pad->getArgOperand(0)) ||
        !llvm::isa<llvm::UnreachableInst>(Handler->getTerminator()))
      continue;
    // A typed Wasm catch reads the native exception payload or selector.
    // Only fold the Rust terminate handler's one nounwind call and trap.
    if (Handler->size() != 3)
      continue;
    auto *Terminate = llvm::dyn_cast_or_null<llvm::CallInst>(Pad->getNextNode());
    if (!Terminate || !Terminate->doesNotThrow() || !Terminate->doesNotReturn())
      continue;
    llvm::BasicBlock *Destination = nullptr;
    bool Ambiguous = false;
    for (auto *Use : Outer->users()) {
      auto *Return = llvm::dyn_cast<llvm::CleanupReturnInst>(Use);
      if (!Return)
        continue;
      if (!Return->hasUnwindDest() ||
          (Destination && Destination != Return->getUnwindDest())) {
        Ambiguous = true;
        break;
      }
      Destination = Return->getUnwindDest();
    }
    if (!Ambiguous && Destination && Destination->phis().empty())
      Catches.emplace_back(Switch, Destination);
  }
  for (auto [Switch, Destination] : Catches) {
    auto *Replacement = llvm::CatchSwitchInst::Create(
        Switch->getParentPad(), Destination, 1, Switch->getName(), Switch->getIterator());
    Replacement->addHandler(*Switch->handler_begin());
    Replacement->setDebugLoc(Switch->getDebugLoc());
    Switch->replaceAllUsesWith(Replacement);
    Switch->eraseFromParent();
  }
}

// Return a diagnostic for unsupported IR before emitting any guest object.
static const char *wrosPrepareIR(llvm::Module &Module, bool NoDefaultPasses) {
  llvm::StringRef Mode = WrosIRMode.getValue();
  if (Mode.empty())
    return nullptr;
  if (Mode != "plain" && Mode != "mte" && Mode != "mte-strip-debug")
    return "unknown WROS Rust IR mode";
  if (!NoDefaultPasses || !Module.getTargetTriple().isWasm() ||
      !Module.getModuleInlineAsm().empty())
    return "WROS Rust requires unoptimized WebAssembly IR without module assembly";
  bool Mte = Mode != "plain";
  auto *Adm = llvm::mdconst::dyn_extract_or_null<llvm::ConstantInt>(Module.getModuleFlag("wasm.abi.adm.bits"));
  unsigned Bits = Adm ? Adm->getZExtValue() : 0;
  if (Mte && Bits < 4)
    return "WasmMTE requires at least four ignored ADM bits";
  if (auto *Sections = Module.getNamedMetadata("wasm.custom_sections"))
    for (auto *Entry : Sections->operands()) {
      if (Entry->getNumOperands() == 0)
        continue;
      auto *Name = llvm::dyn_cast_or_null<llvm::MDString>(Entry->getOperand(0));
      if (Name && Name->getString() == ".wros.no_memtag")
        return "Rust statics cannot request tag elision through a custom section";
    }
  for (auto &F : Module) {
    if (F.isIntrinsic())
      continue;
    F.removeFnAttr("target-cpu");
    F.removeFnAttr("target-features");
    if (F.isDeclaration())
      continue;
    for (auto &B : F)
      for (auto &I : B)
        if (auto *Call = llvm::dyn_cast<llvm::CallBase>(&I))
          if (Call->isInlineAsm() &&
              !llvm::cast<llvm::InlineAsm>(Call->getCalledOperand())->getAsmString().empty())
            return "inline assembly in Rust guest IR is unsupported";
    if (F.getSection() == ".wros.no_memtag")
      F.setSection("");
    if (Bits)
      wrosAddressMasking(F, Bits);
    if (Mte && !F.hasFnAttribute("wros.no_memtag")) {
      wrosNormalizeCleanupCatchAll(F);
      F.removeFnAttr(llvm::Attribute::DisableSanitizerInstrumentation);
      F.addFnAttr(llvm::Attribute::SanitizeMemTag);
    } else if (F.hasFnAttribute(llvm::Attribute::SanitizeMemTag)) {
      return "unexpected sanitize_memtag attribute in a plain Rust guest";
    }
  }
  for (auto &G : Module.globals()) {
    if (G.isDeclaration() || G.getName().starts_with("llvm."))
      continue;
    if (G.getSection() == ".wros.no_memtag")
      G.setSection("");
    if (G.isConstant()) {
      if (!Mte || !wrosSourceConstant(G))
        continue;
      G.setMetadata("wasm.memtag.object", llvm::MDNode::get(Module.getContext(), {}));
    }
    auto Metadata = G.hasSanitizerMetadata() ? G.getSanitizerMetadata()
                                             : llvm::GlobalValue::SanitizerMetadata{};
    if (Mte) {
      Metadata.Memtag = true;
      G.setSanitizerMetadata(Metadata);
    } else if (Metadata.Memtag) {
      return "unexpected memtag global in a plain Rust guest";
    }
  }
  if (Mode == "mte-strip-debug")
    llvm::StripDebugInfo(Module);
  return nullptr;
}
