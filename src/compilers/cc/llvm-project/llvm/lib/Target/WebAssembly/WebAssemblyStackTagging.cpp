//===- WebAssemblyStackTagging.cpp - Manage linear stack allocations ------===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
#include "WebAssemblyStackTagging.h"
#include "WebAssembly.h"
#include "WebAssemblyTargetMachine.h"
#include "Utils/WasmAddressSpaces.h"
#include "llvm/ADT/APInt.h"
#include "llvm/ADT/STLFunctionalExtras.h"
#include "llvm/ADT/SmallPtrSet.h"
#include "llvm/Analysis/BlockFrequencyInfo.h"
#include "llvm/Analysis/CFG.h"
#include "llvm/Analysis/BranchProbabilityInfo.h"
#include "llvm/Analysis/LoopInfo.h"
#include "llvm/BinaryFormat/Wasm.h"
#include "llvm/IR/Module.h"
#include "llvm/Analysis/OptimizationRemarkEmitter.h"
#include "llvm/IR/DiagnosticInfo.h"
#include "llvm/IR/DebugInfo.h"
#include "llvm/IR/Dominators.h"
#include "llvm/IR/EHPersonalities.h"
#include "llvm/Transforms/Utils/Cloning.h"
#include "llvm/Transforms/Utils/CodeExtractor.h"
#include "llvm/IR/CFG.h"
#include "llvm/IR/Constants.h"
#include "llvm/IR/Function.h"
#include "llvm/IR/IRBuilder.h"
#include "llvm/IR/InstIterator.h"
#include "llvm/IR/InlineAsm.h"
#include "llvm/IR/IntrinsicInst.h"
#include "llvm/IR/IntrinsicsWebAssembly.h"
#include "llvm/IR/PatternMatch.h"
#include "llvm/InitializePasses.h"
#include "llvm/Pass.h"
#include "llvm/Support/CommandLine.h"
#include "llvm/Target/TargetMachine.h"
#include "llvm/Transforms/Utils/Local.h"
#include "llvm/Transforms/Utils/BasicBlockUtils.h"
#include "llvm/Transforms/Utils/MemoryTaggingSupport.h"
#include "llvm/Transforms/Utils/PromoteMemToReg.h"
#include <limits>
#include <optional>

using namespace llvm;

#define DEBUG_TYPE "wasm-stack-tagging"

namespace {

static cl::opt<bool> FuseZeroInitialization(
    "wasm-memtag-fuse-zero-init", cl::Hidden, cl::init(true),
    cl::desc("Combine complete adjacent zero initialization with stack tagging"));

static cl::opt<bool> PrivateMemory(
    "wasm-memtag-private-memory", cl::Hidden, cl::init(false),
    cl::desc("Allow private-memory memtag optimizations and disallow shared linking"));

struct WebAssemblyStackTagging : public FunctionPass {
  static char ID;
  WebAssemblyStackTagging() : FunctionPass(ID) {}

  bool runOnFunction(Function &) override;

private:
  void getAnalysisUsage(AnalysisUsage &AU) const override {
    AU.addRequired<OptimizationRemarkEmitterWrapperPass>();
  }
};

inline bool canCombineStore(const memtag::AllocaInfo &Info, AllocaInst *AI,
                            DominatorTree *DT) {
  // Must have exactly one lifetime interval.
  if (Info.LifetimeStart.size() != 1 || Info.LifetimeEnd.size() != 1)
    return false;

  IntrinsicInst *Start = Info.LifetimeStart.front();

  // Check dominance and instruction order for every use.
  for (User *U : AI->users()) {
    auto *I = dyn_cast<Instruction>(U);
    if (!I)
      continue;

    // Lifetime intrinsics are not rewritten and do not matter.
    if (isa<LifetimeIntrinsic>(I))
      continue;

    // If Start does not dominate the use, combined tagging is unsafe.
    if (!DT->dominates(Start, I))
      return false;

    // If in the same block, Start must come before the use.
    if (Start->getParent() == I->getParent() && !Start->comesBefore(I))
      return false;
  }

  return true;
}

// Clang preserves the ignored ADM bits in pointer arithmetic by joining the
// high field of the base with the low address bits of the result. Only the
// high field depends on the current generation of a physical stack slot.
static bool isADMTagDerivation(const Use &U, const APInt &IgnoredBits) {
  using namespace PatternMatch;
  auto *Op = dyn_cast<BinaryOperator>(U.getUser());
  if (IgnoredBits.isZero() || !Op ||
      !Op->getType()->isIntegerTy(IgnoredBits.getBitWidth()))
    return false;

  Value *Other = Op->getOperand(1 - U.getOperandNo());
  if (Op->getOpcode() == Instruction::And) {
    auto *Mask = dyn_cast<ConstantInt>(Other);
    return Mask && Mask->getValue() == IgnoredBits;
  }
  if (Op->getOpcode() != Instruction::Or)
    return false;

  // InstCombine can express a constant field offset of an aligned stack
  // slot as a disjoint OR. If hoisted before lifetime.start, the offset
  // must follow the generation used at the eventual field access.
  if (auto *Offset = dyn_cast<ConstantInt>(Other);
      Offset && cast<PossiblyDisjointInst>(Op)->isDisjoint() &&
      !Offset->getValue().intersects(IgnoredBits))
    return true;

  ConstantInt *HighMask, *LowMask;
  if (!match(U.get(), m_c_And(m_Value(), m_ConstantInt(HighMask))) ||
      HighMask->getValue() != IgnoredBits)
    return false;
  if (auto *C = dyn_cast<ConstantInt>(Other))
    return !C->getValue().intersects(IgnoredBits);
  return match(Other, m_c_And(m_Value(), m_ConstantInt(LowMask))) &&
         !LowMask->getValue().intersects(IgnoredBits);
}

// All physical slots must have one lifetime spanning the executable body. Plan
// the frame before adding any owner operations so that another slot's pending
// lifetime cannot be mistaken for an unobservable entry or exit instruction.
static bool hasFrameLifetimes(Function &F, const memtag::StackInfo &Info,
                              DominatorTree &DT) {
  if (!F.doesNotThrow() || F.hasPersonalityFn() ||
      F.hasFnAttribute(Attribute::ReturnsTwice) || Info.RetVec.size() != 1)
    return false;
  auto *Ret = dyn_cast<ReturnInst>(Info.RetVec.front());
  if (!Ret || Ret->getParent() == &F.getEntryBlock() ||
      isa_and_nonnull<AllocaInst>(Ret->getReturnValue()))
    return false;

  SmallPtrSet<Instruction *, 8> Starts, Ends;
  for (const auto &[AI, Slot] : Info.AllocasToInstrument) {
    if (AI->getAddressSpace() != WebAssembly::WASM_ADDRESS_SPACE_DEFAULT ||
        !canCombineStore(Slot, AI, &DT) ||
        !Slot.LifetimeStart.front()->getParent()->isEntryBlock() ||
        Slot.LifetimeEnd.front()->getParent() != Ret->getParent())
      return false;
    Starts.insert(Slot.LifetimeStart.front());
    Ends.insert(Slot.LifetimeEnd.front());
  }

  // Global tagging may place reads of defined globals before the first
  // alloca. Keep each read (including its trap) ahead of every frame owner
  // operation. No temporary reservation exists yet for a read to observe.
  auto &Entry = F.getEntryBlock();
  auto FirstFrameInst = Entry.begin();
  for (; FirstFrameInst != Entry.end(); ++FirstFrameInst) {
    auto *Load = dyn_cast<IntrinsicInst>(&*FirstFrameInst);
    if (!Load || Load->getIntrinsicID() != Intrinsic::wasm_memtag_load ||
        Load->hasOperandBundles() || Load->doesNotReturn() ||
        Load->hasFnAttr(Attribute::ReturnsTwice))
      break;
    auto *Memory = dyn_cast<ConstantInt>(Load->getArgOperand(0));
    auto *Global = dyn_cast<GlobalVariable>(Load->getArgOperand(1));
    if (!Memory || !Memory->isZero() || !Global || !Global->hasLocalLinkage() ||
        !Global->isTagged() || Global->isThreadLocal() ||
        Global->getAddressSpace() != WebAssembly::WASM_ADDRESS_SPACE_DEFAULT)
      break;
  }

  // Before the last start, permit only static slots, the starts themselves
  // and bounded initialization of a slot that already has its live tag.
  for (Instruction &I : make_range(FirstFrameInst, Entry.end())) {
    if (Starts.erase(&I)) {
      if (Starts.empty())
        break;
      continue;
    }
    if (auto *AI = dyn_cast<AllocaInst>(&I); AI && AI->isStaticAlloca())
      continue;
    auto *Store = dyn_cast<StoreInst>(&I);
    if (!Store || !Store->isSimple())
      return false;
    auto *Dest = dyn_cast<AllocaInst>(Store->getPointerOperand());
    auto *Init = dyn_cast<Constant>(Store->getValueOperand());
    auto It = Info.AllocasToInstrument.find(Dest);
    if (It == Info.AllocasToInstrument.end() ||
        Starts.contains(It->second.LifetimeStart.front()) || !Init ||
        !Init->isNullValue() || Init->getType() != Dest->getAllocatedType())
      return false;
  }

  // No code can publish or observe a dead generation between an end and the
  // frame exit. A value captured during the body retains its original tag.
  auto At = Ret->getIterator();
  while (!Ends.empty()) {
    if (At == Ret->getParent()->begin() || !Ends.erase(&*--At))
      return false;
  }

  for (BasicBlock &BB : F) {
    if (!isa<BranchInst, SwitchInst, ReturnInst>(BB.getTerminator()))
      return false;
    auto Begin = &BB == &Entry ? FirstFrameInst : BB.begin();
    for (Instruction &I : make_range(Begin, BB.end())) {
      auto *Call = dyn_cast<CallBase>(&I);
      if (!Call)
        continue;
      if (Call->isInlineAsm() || Call->hasOperandBundles() ||
          Call->hasFnAttr(Attribute::ReturnsTwice) || Call->doesNotReturn())
        return false;
      // Accept ordinary calls with all stack objects live. Intrinsics may
      // expose non-local control, the stack pointer or explicit owner state.
      if (auto *II = dyn_cast<IntrinsicInst>(Call);
          II && !isa<LifetimeIntrinsic, MemIntrinsic>(II) &&
          !II->hasFnAttr(Attribute::Speculatable) &&
          II->getIntrinsicID() != Intrinsic::wasm_memtag_sub)
        return false;
    }
  }
  return true;
}

// Find the other edge of a void return reached immediately after a lifetime
// end. Both predecessors must transfer directly to the return so a release on
// either edge cannot be observed by a call, a load or a returned address.
static UncondBrInst *getBypassReturnEdge(IntrinsicInst *End, Instruction *Exit) {
  auto *Ret = dyn_cast<ReturnInst>(Exit);
  auto *Finished = dyn_cast_or_null<UncondBrInst>(End->getNextNode());
  if (!Ret || Ret->getReturnValue() || !Finished)
    return nullptr;
  BasicBlock *Join = Ret->getParent();
  if (&Join->front() != Ret || Finished->getSuccessor() != Join ||
      !Join->hasNPredecessors(2))
    return nullptr;
  for (BasicBlock *Pred : predecessors(Join))
    if (Pred != End->getParent())
      return dyn_cast<UncondBrInst>(Pred->getTerminator());
  return nullptr;
}

static const inline Align kTagGranuleSize = Align(16);

// Visit every use of the address or of one constant, in-bounds field address.
// Any other derivation, publication or inspection must be rejected by Visit.
static bool visitByValUses(Value &Base, const DataLayout &DL, uint64_t Size,
                           function_ref<bool(Use &, uint64_t)> Visit) {
  for (Use &U : Base.uses()) {
    auto *GEP = dyn_cast<GetElementPtrInst>(U.getUser());
    if (!GEP) {
      if (!Visit(U, 0))
        return false;
      continue;
    }
    APInt Offset(DL.getIndexTypeSizeInBits(Base.getType()), 0);
    if (!GEP->isInBounds() || !GEP->hasAllConstantIndices() ||
        !GEP->accumulateConstantOffset(DL, Offset) ||
        Offset.getLimitedValue() >= Size)
      return false;
    for (Use &FieldUse : GEP->uses())
      if (!Visit(FieldUse, Offset.getZExtValue()))
        return false;
  }
  return true;
}

static std::optional<unsigned> getByValField(const StructType &Ty,
                                             const StructLayout &Layout,
                                             uint64_t Offset, Type *FieldTy) {
  unsigned Idx = Layout.getElementContainingOffset(Offset);
  if (!FieldTy->isIntegerTy() || Layout.getElementOffset(Idx) != Offset ||
      Ty.getElementType(Idx) != FieldTy)
    return std::nullopt;
  return Idx;
}

// An explicit stack or tag inspection makes the physical layout observable.
static bool inspectsStackFrame(Function &F) {
  for (Instruction &I : instructions(F)) {
    auto *Call = dyn_cast<CallBase>(&I);
    if (!Call)
      continue;
    if (Call->isInlineAsm() || Call->hasFnAttr(Attribute::ReturnsTwice) ||
        Call->isMustTailCall() || isa<CallBrInst>(Call))
      return true;
    auto *II = dyn_cast<IntrinsicInst>(Call);
    if (!II)
      continue;
    switch (II->getIntrinsicID()) {
    case Intrinsic::addressofreturnaddress:
    case Intrinsic::eh_sjlj_functioncontext:
    case Intrinsic::eh_sjlj_setjmp:
    case Intrinsic::eh_sjlj_longjmp:
    case Intrinsic::frameaddress:
    case Intrinsic::localescape:
    case Intrinsic::localrecover:
    case Intrinsic::read_register:
    case Intrinsic::read_volatile_register:
    case Intrinsic::returnaddress:
    case Intrinsic::sponentry:
    case Intrinsic::stackaddress:
    case Intrinsic::stackrestore:
    case Intrinsic::stacksave:
    case Intrinsic::write_register:
      return true;
    default:
      if (II->getCalledFunction()->getName().starts_with("llvm.wasm.memtag."))
        return true;
    }
  }
  return false;
}

// Follow copies across visible ABI boundaries. A whole-record memcpy may
// carry padding into sret, so check the uses of that result on both sides
// of the call as well. Only ordinary accesses to initialized fields can
// consume data. No address, tag bits or padding byte can escape this graph.
static bool hasFieldOnlyCopies(CallInst &Root, Argument &Formal, StructType *Ty,
                               const StructLayout &Layout, uint64_t Size) {
  const DataLayout &DL = Root.getDataLayout();
  SmallSetVector<Value *, 8> Objects;
  SmallPtrSet<Function *, 8> CheckedFunctions;
  auto AddResult = [&](CallInst &Call, Function &Fn) {
    for (Argument &A : Fn.args()) {
      if (!A.hasStructRetAttr() || A.getParamStructRetType() != Ty)
        continue;
      unsigned N = A.getArgNo();
      if (Call.getAttributes().getParamStructRetType(N) != Ty)
        return false;
      Value *Actual = Call.getArgOperand(N);
      auto *Slot = dyn_cast<AllocaInst>(Actual);
      auto *Result = dyn_cast<Argument>(Actual);
      if (Slot) {
        if (!Slot->isStaticAlloca() || Slot->getAllocatedType() != Ty)
          return false;
      } else if (&Call == &Root || !Result || Result->getParamStructRetType() != Ty)
        return false;
      Objects.insert(&A);
      Objects.insert(Actual);
    }
    return true;
  };
  Objects.insert(&Formal);
  if (!AddResult(Root, *Formal.getParent()))
    return false;
  for (unsigned I = 0; I != Objects.size(); ++I) {
    // This is a profitability analysis, bounded independently of module size.
    if (Objects.size() > 32)
      return false;
    Value *Obj = Objects[I];
    if (auto *A = dyn_cast<Argument>(Obj);
        A && CheckedFunctions.insert(A->getParent()).second &&
        inspectsStackFrame(*A->getParent()))
      return false;
    if (!visitByValUses(*Obj, DL, Size, [&](Use &U, uint64_t Offset) {
          if (auto *L = dyn_cast<LoadInst>(U.getUser()))
            return L->isSimple() &&
                   getByValField(*Ty, Layout, Offset, L->getType()).has_value();
          if (auto *S = dyn_cast<StoreInst>(U.getUser()))
            return S->isSimple() && S->getPointerOperand() == U.get() &&
                   getByValField(*Ty, Layout, Offset,
                                 S->getValueOperand()->getType()).has_value();
          if (isa<LifetimeIntrinsic>(U.getUser()))
            return isa<AllocaInst>(Obj) && U.get() == Obj;
          auto *A = dyn_cast<Argument>(Obj);
          if (auto *Copy = dyn_cast<MemCpyInst>(U.getUser())) {
            auto *Out = dyn_cast<Argument>(Copy->getRawDest());
            auto *In = dyn_cast<Argument>(Copy->getRawSource());
            auto *Bytes = dyn_cast<ConstantInt>(Copy->getLength());
            return U.get() == Obj && !Copy->isVolatile() && Bytes &&
                   Bytes->equalsInt(Size) && Out && In &&
                   Out->getParamStructRetType() == Ty &&
                   In->getParamByValType() == Ty && Objects.contains(Out) &&
                   Objects.contains(In);
          }
          auto *Call = dyn_cast<CallInst>(U.getUser());
          if (!Call || !Call->isArgOperand(&U) || U.get() != Obj ||
              Call->hasOperandBundles() || !Call->doesNotThrow() ||
              Call->canReturnTwice())
            return false;
          auto *Fn = Call->getCalledFunction();
          unsigned N = Call->getArgOperandNo(&U);
          if (!Fn || Fn->isDeclaration() || Fn->isInterposable() ||
              Fn->isVarArg() ||
              Fn->getFunctionType() != Call->getFunctionType() ||
              N >= Fn->arg_size())
            return false;
          Argument *Next = Fn->getArg(N);
          if (Call->getAttributes().getParamByValType(N) == Ty &&
              Next->getParamByValType() == Ty) {
            if (!A || A->getParamByValType() != Ty || !AddResult(*Call, *Fn))
              return false;
          } else if (Call->getAttributes().getParamStructRetType(N) != Ty ||
                     Next->getParamStructRetType() != Ty ||
                     (A && !A->hasStructRetAttr())) {
            return false;
          }
          Objects.insert(Next);
          return true;
        }))
      return false;
  }
  return true;
}

// Move the entire source object into a private frame on the call edge. The
// original call still makes its own ABI copy. The hot caller has no physical
// source slot whose ownership could be lost by deferring an operation.
static bool outlineConditionalByVal(AllocaInst &AI, const DominatorTree &DT,
                                    const LoopInfo &Loops) {
  auto *Ty = dyn_cast<StructType>(AI.getAllocatedType());
  if (!Ty || !AI.isStaticAlloca() || AI.isArrayAllocation() ||
      AI.isUsedWithInAlloca() || AI.isSwiftError() || AI.isUsedByMetadata() ||
      AI.hasMetadataOtherThanDebugLoc() ||
      AI.getAddressSpace() != WebAssembly::WASM_ADDRESS_SPACE_DEFAULT ||
      !Ty->getNumElements())
    return false;
  auto Fields = Ty->elements();
  // Clang can represent C++ tail padding explicitly in a packed LLVM type.
  // Such bytes are neither initialized fields nor valid field accesses.
  if (auto *Tail = dyn_cast<ArrayType>(Fields.back());
      Ty->isPacked() && Tail && Tail->getNumElements() &&
      Tail->getElementType()->isIntegerTy(8))
    Fields = Fields.drop_back();
  if (Fields.empty() || !llvm::all_of(Fields, [](Type *T) {
        return T->isIntegerTy(8) || T->isIntegerTy(16) ||
               T->isIntegerTy(32) || T->isIntegerTy(64);
      }))
    return false;
  const DataLayout &DL = AI.getDataLayout();
  const StructLayout *Layout = DL.getStructLayout(Ty);
  uint64_t Size = Layout->getSizeInBytes().getFixedValue();
  if (Size > kTagGranuleSize.value())
    return false;

  CallInst *Copy = nullptr;
  Argument *Formal = nullptr;
  SmallPtrSet<Instruction *, 8> Setup;
  SmallVector<bool, 4> Initialized(Fields.size(), false);
  if (!visitByValUses(AI, DL, Size, [&](Use &U, uint64_t Offset) {
        if (auto *S = dyn_cast<StoreInst>(U.getUser())) {
          if (!S->isSimple() || S->getPointerOperand() != U.get() ||
              S->getMetadata(LLVMContext::MD_DIAssignID))
            return false;
          auto Field =
              getByValField(*Ty, *Layout, Offset, S->getValueOperand()->getType());
          if (!Field || *Field >= Fields.size() || Initialized[*Field])
            return false;
          Initialized[*Field] = true;
          Setup.insert(S);
          return true;
        }
        auto *Call = dyn_cast<CallInst>(U.getUser());
        if (!Call || Copy || U.get() != &AI || !Call->isArgOperand(&U) ||
            !Call->getType()->isVoidTy() || Call->isTailCall() ||
            Call->hasOperandBundles() || !Call->doesNotThrow() ||
            Call->canReturnTwice() || Call->doesNotReturn() ||
            Call->isConvergent() || Call->getCallingConv() != CallingConv::C)
          return false;
        Function *Callee = Call->getCalledFunction();
        unsigned N = Call->getArgOperandNo(&U);
        if (!Callee || Callee->isDeclaration() || Callee->isInterposable() ||
            Callee->isVarArg() || Callee->getCallingConv() != CallingConv::C ||
            Call->getFunctionType() != Callee->getFunctionType() ||
            N >= Callee->arg_size() ||
            Call->getAttributes().getParamByValType(N) != Ty ||
            Callee->getArg(N)->getParamByValType() != Ty)
          return false;
        for (Argument &Other : Callee->args())
          if (Other.getArgNo() != N &&
              (Other.hasByValAttr() || Other.hasInAllocaAttr() ||
               Other.hasPreallocatedAttr() || Other.hasSwiftErrorAttr()))
            return false;
        Copy = Call;
        Formal = Callee->getArg(N);
        return true;
      }) || !Copy || llvm::is_contained(Initialized, false))
    return false;

  for (User *U : AI.users())
    if (auto *GEP = dyn_cast<GetElementPtrInst>(U)) {
      if (GEP->isUsedByMetadata())
        return false;
      Setup.insert(GEP);
    }
  BasicBlock *BB = Copy->getParent();
  Function &F = *AI.getFunction();
  if (BB->isEntryBlock() || !DT.isReachableFromEntry(BB) ||
      Loops.getLoopFor(BB) || !llvm::any_of(F, [&](BasicBlock &Exit) {
        return isa<ReturnInst>(Exit.getTerminator()) &&
               DT.isReachableFromEntry(&Exit) && !DT.dominates(BB, &Exit);
      }))
    return false;
  // Only the field initialization moves with the call. An intervening
  // observable instruction, a precomputed address, or a use elsewhere keeps
  // the old frame. Each initialized byte retains its original store.
  Instruction *First = Copy;
  while (Setup.erase(First->getPrevNode()))
    First = First->getPrevNode();
  if (!Setup.empty() || !hasFieldOnlyCopies(*Copy, *Formal, Ty, *Layout, Size))
    return false;
  // Pay for a helper call only when the enclosing frame usually bypasses it.
  BranchProbabilityInfo Probabilities(F, Loops);
  BlockFrequencyInfo Frequencies(F, Probabilities, Loops);
  if (Frequencies.getBlockFreq(BB).getFrequency() >
      Frequencies.getEntryFreq().getFrequency() / 2)
    return false;

  Instruction *OldNext = AI.getNextNode();
  BasicBlock *Region = BB->splitBasicBlock(First, "memtag.byval");
  BasicBlock *After = Region->splitBasicBlock(Copy->getNextNode());
  AI.moveBefore(First->getIterator());
  CodeExtractor CE({Region}, nullptr, /*AggregateArgs=*/false, nullptr, nullptr,
                   nullptr, /*AllowVarArgs=*/false, /*AllowAlloca=*/true,
                   nullptr, {}, "memtag.byval");
  CodeExtractorAnalysisCache Cache(F);
  SetVector<Value *> Sinks, Hoists, Inputs, Outputs;
  BasicBlock *ExitBlock = nullptr;
  Function *Helper = nullptr;
  if (CE.isEligible()) {
    CE.findAllocas(Cache, Sinks, Hoists, ExitBlock);
    CE.findInputsOutputs(Inputs, Outputs, {});
    // Keep other frame slots and their source lifetime markers in place.
    bool ScalarInputs = llvm::all_of(Inputs, [](Value *V) {
      Type *T = V->getType();
      return T->isIntegerTy() ||
             (T->isPointerTy() && T->getPointerAddressSpace() ==
                                      WebAssembly::WASM_ADDRESS_SPACE_DEFAULT);
    });
    if (Sinks.empty() && Hoists.empty() && Outputs.empty() && ScalarInputs) {
      for (Value *Input : Inputs)
        CE.excludeArgFromAggregate(Input);
      Helper = CE.extractCodeRegion(Cache);
    }
  }
  if (Helper) {
    // CodeExtractor creates a synthetic entry. This is a fixed-size slot,
    // so put it there for the usual stack owner and unwind instrumentation.
    AI.moveBefore(Helper->getEntryBlock(), Helper->getEntryBlock().begin());
    Helper->removeFnAttr(Attribute::InlineHint);
    Helper->addFnAttr(Attribute::NoInline);
  } else {
    AI.moveBefore(OldNext->getIterator());
  }
  // Restore the enclosing block. In particular, sibling lifetime markers
  // bracketing the original call must still form a straight-line interval.
  MergeBlockIntoPredecessor(BB->getSingleSuccessor());
  MergeBlockIntoPredecessor(After);
  return Helper != nullptr;
}

// A copied function must not inspect the stack or contain operations which
// must remain unique. Both public ABI and public symbol remain available.
static bool canSpecializeRecordFunction(Function &F) {
  return (F.hasLocalLinkage() || F.hasLinkOnceODRLinkage()) &&
         !F.isInterposable() && !F.isVarArg() && F.doesNotThrow() &&
         F.hasFnAttribute(Attribute::SanitizeMemTag) &&
         !F.hasOptNone() && !F.hasOptSize() &&
         !F.hasFnAttribute(Attribute::NoDuplicate) &&
         !F.hasFnAttribute(Attribute::Convergent) &&
         !F.hasFnAttribute(Attribute::Naked) &&
         !F.hasFnAttribute(Attribute::AllocSize) &&
         !F.hasFnAttribute(Attribute::AllocKind) &&
         !F.hasFnAttribute(Attribute::HerbThrows) &&
         !F.hasFnAttribute(Attribute::ReturnsTwice) &&
         !F.getMetadata(LLVMContext::MD_func_sanitize) &&
         !F.hasFnAttribute("wasm-export-name") &&
         !F.hasFnAttribute("wasm-import-name") &&
         !F.hasPrefixData() && !F.hasPrologueData() && !F.hasGC() &&
         !F.getMetadata(LLVMContext::MD_callback) &&
         !F.getMetadata(LLVMContext::MD_type) &&
         !F.getMetadata(LLVMContext::MD_kcfi_type) &&
         !inspectsStackFrame(F) && llvm::none_of(F, [](BasicBlock &BB) {
           return BB.hasAddressTaken() || llvm::any_of(BB, [](Instruction &I) {
             auto *CB = dyn_cast<CallBase>(&I);
             if (!CB)
               return false;
             if (CB->cannotDuplicate() || CB->isConvergent() ||
                 CB->hasOperandBundlesOtherThan({LLVMContext::OB_funclet}))
               return true;
             auto *II = dyn_cast<IntrinsicInst>(CB);
             if (!II)
               return false;
             switch (II->getIntrinsicID()) {
             case Intrinsic::experimental_stackmap:
             case Intrinsic::experimental_patchpoint:
             case Intrinsic::experimental_patchpoint_void:
             case Intrinsic::experimental_gc_statepoint:
             case Intrinsic::gcroot:
               return true;
             default:
               return II->getCalledFunction()->getName().starts_with("llvm.coro.");
             }
           });
         });
}

// An initialized private record passed by reference can disappear entirely if
// its address only reaches ordinary field reads, including forwarded calls.
// This does not extend an owner's lifetime or leave physical bytes untagged.
struct RecordReader {
  Argument *Formal;
  SmallVector<std::pair<LoadInst *, unsigned>, 8> Loads;
  CallInst *Forward = nullptr;
  unsigned ForwardArg = 0;
};

static Argument *getDirectRecordReader(CallInst &C, Use &U) {
  if (!C.isArgOperand(&U) || C.isTailCall() || C.hasOperandBundles() ||
      !C.doesNotThrow() || C.canReturnTwice() || C.isConvergent() ||
      C.hasFnAttr(Attribute::AllocSize) || C.getMetadata(LLVMContext::MD_callees))
    return nullptr;
  Function *F = C.getCalledFunction();
  if (!F || F->isDeclaration() || C.getFunctionType() != F->getFunctionType() ||
      C.getCallingConv() != CallingConv::C || F->getCallingConv() != CallingConv::C)
    return nullptr;
  unsigned N = C.getArgOperandNo(&U);
  Argument *A = F->getArg(N);
  // Reject special ABI roles on either side of the call. Other arguments,
  // including the callee's real sret and byval parameters, keep their ABI.
  for (Attribute::AttrKind K : {Attribute::ByVal, Attribute::ByRef,
       Attribute::StructRet, Attribute::HerbThrowsSret, Attribute::InAlloca,
       Attribute::Preallocated, Attribute::Nest, Attribute::Returned,
       Attribute::SwiftError, Attribute::SwiftSelf, Attribute::SwiftAsync})
    if (C.paramHasAttr(N, K))
      return nullptr;
  if (A->getType()->getPointerAddressSpace() != WebAssembly::WASM_ADDRESS_SPACE_DEFAULT)
    return nullptr;
  return A;
}

static void replaceRecordCall(CallInst &Old, Function &New, unsigned RecordArg,
                              ArrayRef<Value *> Fields) {
  SmallVector<Value *, 16> Args;
  SmallVector<AttributeSet, 16> Attrs;
  AttributeList AL = Old.getAttributes();
  for (unsigned I = 0; I != Old.arg_size(); ++I) {
    if (I == RecordArg)
      continue;
    Args.push_back(Old.getArgOperand(I));
    Attrs.push_back(AL.getParamAttrs(I));
  }
  llvm::append_range(Args, Fields);
  auto *Call = IRBuilder<>(&Old).CreateCall(&New, Args);
  Call->setAttributes(AttributeList::get(Old.getContext(), AL.getFnAttrs(),
                                         AL.getRetAttrs(), Attrs));
  Call->setCallingConv(Old.getCallingConv());
  Call->copyIRFlags(&Old);
  Call->copyMetadata(Old);
  Call->takeName(&Old);
  Old.replaceAllUsesWith(Call);
  Old.eraseFromParent();
}

static bool promotePrivateRecord(AllocaInst &AI, const DominatorTree &DT,
                                 const LoopInfo &Loops) {
  const DataLayout &DL = AI.getDataLayout();
  if (!AI.isStaticAlloca() || AI.isArrayAllocation() || AI.isSwiftError() ||
      AI.isUsedWithInAlloca() || !isa<StructType>(AI.getAllocatedType()) ||
      AI.getAddressSpace() != WebAssembly::WASM_ADDRESS_SPACE_DEFAULT)
    return false;
  TypeSize Size = DL.getTypeAllocSize(AI.getAllocatedType());
  if (Size.isScalable() || Size.getFixedValue() <= kTagGranuleSize.value() || Size.getFixedValue() > 128)
    return false;

  SmallVector<std::pair<uint64_t, StoreInst *>, 12> Fields;
  LifetimeIntrinsic *Start = nullptr, *End = nullptr;
  CallInst *Copy = nullptr;
  Argument *Formal = nullptr;
  if (!visitByValUses(AI, DL, Size.getFixedValue(), [&](Use &U, uint64_t Off) {
        if (auto *LI = dyn_cast<LifetimeIntrinsic>(U.getUser())) {
          auto *&Marker = LI->getIntrinsicID() == Intrinsic::lifetime_start ? Start : End;
          if (Marker || U.get() != &AI)
            return false;
          Marker = LI;
          return true;
        }
        if (auto *S = dyn_cast<StoreInst>(U.getUser())) {
          Type *T = S->getValueOperand()->getType();
          if (!S->isSimple() || S->getPointerOperand() != U.get() ||
              !(T->isIntegerTy(8) || T->isIntegerTy(16) || T->isIntegerTy(32) ||
                T->isIntegerTy(64) ||
                (T->isPointerTy() && T->getPointerAddressSpace() == 0)) ||
              Fields.size() == 16)
            return false;
          Fields.emplace_back(Off, S);
          return true;
        }
        auto *C = dyn_cast<CallInst>(U.getUser());
        if (Copy || !C || U.get() != &AI || !(Formal = getDirectRecordReader(*C, U)))
          return false;
        Copy = C;
        return true;
      }) || !Start || !End || !Copy || Fields.empty())
    return false;
  if (!DT.dominates(Start, Copy) || Loops.getLoopFor(Copy->getParent()) ||
      isPotentiallyReachable(End, Copy, nullptr, &DT, &Loops))
    return false;
  llvm::sort(Fields, [](const auto &L, const auto &R) { return L.first < R.first; });
  SmallPtrSet<Instruction *, 16> Stores;
  Instruction *First = Copy;
  uint64_t PreviousEnd = 0;
  for (auto [Off, S] : Fields) {
    if (Off < PreviousEnd || S->getParent() != Copy->getParent() ||
        !DT.dominates(Start, S) || !S->comesBefore(Copy))
      return false;
    Stores.insert(S);
    if (S->comesBefore(First))
      First = S;
    PreviousEnd = Off + DL.getTypeStoreSize(S->getValueOperand()->getType()).getFixedValue();
    if (PreviousEnd > Size.getFixedValue())
      return false;
  }

  for (const Instruction *I = First; I != Copy; I = I->getNextNode())
    if (!Stores.contains(I) &&
        (I->mayReadOrWriteMemory() || I->mayHaveSideEffects() || isa<CallBase>(I)))
      return false;

  SmallVector<RecordReader, 4> Chain;
  SmallPtrSet<Function *, 4> Seen;
  while (Formal) {
    Function *F = Formal->getParent();
    if (Chain.size() == 6 || !Seen.insert(F).second || !canSpecializeRecordFunction(*F))
      return false;
    RecordReader &R = Chain.emplace_back();
    R.Formal = Formal;
    Formal = nullptr;
    if (!visitByValUses(*R.Formal, DL, Size.getFixedValue(),
                        [&](Use &U, uint64_t Off) {
          if (auto *L = dyn_cast<LoadInst>(U.getUser())) {
            if (!L->isSimple())
              return false;
            for (unsigned I = 0; I != Fields.size(); ++I) {
              auto [Offset, S] = Fields[I];
              if (Offset == Off && S->getValueOperand()->getType() == L->getType()) {
                R.Loads.emplace_back(L, I);
                return true;
              }
            }
            return false;
          }
          auto *C = dyn_cast<CallInst>(U.getUser());
          if (!C || R.Forward || U.get() != R.Formal ||
              !(Formal = getDirectRecordReader(*C, U)))
            return false;
          R.Forward = C;
          R.ForwardArg = Formal->getArgNo();
          return true;
        }))
      return false;
  }

  SmallVector<bool, 12> Needed(Fields.size());
  for (const auto &R : Chain)
    for (auto [L, I] : R.Loads)
      Needed[I] = true;
  Function *Next = nullptr;
  for (RecordReader &R : llvm::reverse(Chain)) {
    Function *F = R.Formal->getParent();
    SmallVector<Type *, 12> Params;
    for (Argument &A : F->args())
      if (&A != R.Formal)
        Params.push_back(A.getType());
    for (unsigned I = 0; I != Fields.size(); ++I)
      if (Needed[I])
        Params.push_back(Fields[I].second->getValueOperand()->getType());
    auto *FT = FunctionType::get(F->getReturnType(), Params, false);
    auto *New = Function::Create(FT, F->getLinkage(), F->getAddressSpace(),
                                 F->getName() + ".memtag.fields", F->getParent());
    ValueToValueMapTy Map;
    auto Arg = New->arg_begin();
    for (Argument &A : F->args()) {
      if (&A == R.Formal) {
        Map[&A] = PoisonValue::get(A.getType());
      } else {
        Arg->setName(A.getName());
        Map[&A] = &*Arg++;
      }
    }
    SmallVector<Value *, 12> Values;
    SmallVector<Value *, 12> ForField(Fields.size(), nullptr);
    for (unsigned I = 0; I != Fields.size(); ++I)
      if (Needed[I]) {
        ForField[I] = &*Arg++;
        Values.push_back(ForField[I]);
      }
    SmallVector<ReturnInst *, 4> Returns;
    CloneFunctionInto(New, F, Map, CloneFunctionChangeType::LocalChangesOnly, Returns);
    New->setLinkage(GlobalValue::InternalLinkage);
    New->setComdat(nullptr);
    for (auto [L, I] : R.Loads) {
      auto *Cloned = cast<LoadInst>(Map.lookup(L));
      Cloned->replaceAllUsesWith(ForField[I]);
      Cloned->eraseFromParent();
    }
    if (Next)
      replaceRecordCall(*cast<CallInst>(Map.lookup(R.Forward)), *Next,
                        R.ForwardArg, Values);
    Next = New;
  }
  SmallVector<Value *, 12> Values;
  for (unsigned I = 0; I != Fields.size(); ++I)
    if (Needed[I])
      Values.push_back(Fields[I].second->getValueOperand());
  replaceRecordCall(*Copy, *Next, Chain.front().Formal->getArgNo(), Values);
  for (auto [Off, S] : Fields) {
    // The dbg.assign still describes its SSA value and fragment when its
    // memory assignment vanishes.
    for (auto *DVR : at::getDVRAssignmentMarkers(S))
      DVR->setKillAddress();
    S->eraseFromParent();
  }
  Start->eraseFromParent();
  End->eraseFromParent();
  while (!AI.use_empty())
    cast<GetElementPtrInst>(*AI.user_begin())->eraseFromParent();
  at::deleteAssignmentMarkers(&AI);
  AI.eraseFromParent();
  return true;
}

// Use only bits the caller actually demands of this private sret object.
// Never infer unobserved pointer bits from the ABI: a caller can inspect tags.
struct ResultProjection {
  LoadInst *Load;
  Instruction *Use;
  uint64_t Offset;
  unsigned Width;
  unsigned Shift;
  ICmpInst *Compare = nullptr;
};

static std::optional<ResultProjection>
getResultProjection(LoadInst &L, uint64_t Off, const DataLayout &DL) {
  if (!L.isSimple() || !L.hasOneUse())
    return std::nullopt;
  if (auto *Cmp = dyn_cast<ICmpInst>(*L.user_begin())) {
    if (L.getType()->isIntegerTy() && Cmp->getOperand(0) == &L &&
        isa<ConstantInt>(Cmp->getOperand(1)))
      return ResultProjection{&L, Cmp, Off, 1, 0, Cmp};
  }
  Instruction *V = &L;
  if (L.getType()->isPointerTy()) {
    auto *Cast = dyn_cast<PtrToIntInst>(*L.user_begin());
    if (!Cast || !Cast->hasOneUse() || L.getType()->getPointerAddressSpace() != 0 ||
        !Cast->getType()->isIntegerTy(DL.getPointerSizeInBits(0)))
      return std::nullopt;
    V = Cast;
  }
  if (!V->getType()->isIntegerTy() || V->getType()->getIntegerBitWidth() > 64)
    return std::nullopt;
  if (auto *And = dyn_cast<BinaryOperator>(*V->user_begin())) {
    if (And->getOpcode() == Instruction::And && And->getOperand(0) == V)
      if (auto *Mask = dyn_cast<ConstantInt>(And->getOperand(1));
          Mask && Mask->getValue().isMask())
        return ResultProjection{&L, And, Off, Mask->getValue().getActiveBits(), 0};
  }
  if (V != &L)
    return std::nullopt;
  return ResultProjection{&L, V, Off, V->getType()->getIntegerBitWidth(), 0};
}

struct ResultWriter {
  Function *F;
  SmallVector<std::pair<StoreInst *, unsigned>, 8> Stores;
  SmallVector<std::pair<CallInst *, unsigned>, 2> Forwards;
  Function *Scalar = nullptr;
};

static Function *getResultWriter(Use &U, StructType &Ty) {
  auto *C = dyn_cast<CallInst>(U.getUser());
  if (!C || !C->isArgOperand(&U) || C->getArgOperandNo(&U) ||
      !C->getType()->isVoidTy() || C->isMustTailCall() ||
      C->hasOperandBundles() || !C->doesNotThrow() || C->canReturnTwice() ||
      C->isConvergent() || C->getCallingConv() != CallingConv::C ||
      C->getAttributes().getParamStructRetType(0) != &Ty ||
      C->hasFnAttr(Attribute::AllocSize) || C->getMetadata(LLVMContext::MD_callees))
    return nullptr;
  Function *F = C->getCalledFunction();
  if (!F || F->isDeclaration() || F->getCallingConv() != CallingConv::C ||
      F->getFunctionType() != C->getFunctionType() ||
      F->getArg(0)->getParamStructRetType() != &Ty ||
      !canSpecializeRecordFunction(*F))
    return nullptr;
  return F;
}

static bool analyzeResultWriters(Function &Root, StructType &Ty, uint64_t Size,
                                 ArrayRef<ResultProjection> Fields,
                                 SmallVectorImpl<ResultWriter> &Writers) {
  const unsigned All = (1u << Fields.size()) - 1;
  SmallPtrSet<Function *, 8> Seen{&Root};
  Writers.emplace_back().F = &Root;
  for (unsigned I = 0; I != Writers.size(); ++I) {
    Function &F = *Writers[I].F;
    Argument *Out = F.getArg(0);
    DenseMap<BasicBlock *, unsigned> Writes, Written;
    if (!visitByValUses(*Out, F.getDataLayout(), Size, [&](Use &U, uint64_t Off) {
          if (auto *S = dyn_cast<StoreInst>(U.getUser())) {
            if (!S->isSimple() || S->getPointerOperand() != U.get())
              return false;
            const DataLayout &DL = F.getDataLayout();
            Type *Stored = S->getValueOperand()->getType();
            if (!Stored->isIntegerTy() && !Stored->isPointerTy())
              return false;
            uint64_t Bytes = DL.getTypeStoreSize(Stored).getFixedValue();
            for (unsigned N = 0; N != Fields.size(); ++N) {
              const auto &P = Fields[N];
              if (P.Offset != Off)
                continue;
              Type *Loaded = P.Load->getType();
              // Clang can zero a field together with the object's tail
              // padding. The caller observes only the little-endian field.
              if (Stored != Loaded &&
                  !(DL.isLittleEndian() && Stored->isIntegerTy() &&
                    Loaded->isIntegerTy() &&
                    Stored->getIntegerBitWidth() > Loaded->getIntegerBitWidth() &&
                    Bytes <= Size - Off &&
                    (N + 1 == Fields.size() || Off + Bytes <= Fields[N + 1].Offset)))
                return false;
              Writers[I].Stores.emplace_back(S, N);
              Writes[S->getParent()] |= 1u << N;
              return true;
            }
            return false;
          }
          if (U.get() != Out)
            return false;
          Function *Next = getResultWriter(U, Ty);
          if (!Next || Writers.size() == 6 || !Seen.insert(Next).second)
            return false;
          auto *C = cast<CallInst>(U.getUser());
          Writers[I].Forwards.emplace_back(C, Writers.size());
          Writers.emplace_back().F = Next;
          Writes[C->getParent()] = All;
          return true;
        }))
      return false;

    // Every real return must define all the projected fields. In particular
    // a forwarded call cannot depend on old bytes in its destination.
    DominatorTree DT(F);
    for (BasicBlock &BB : F)
      Written[&BB] = All;
    bool Changed;
    do {
      Changed = false;
      for (BasicBlock &BB : F) {
        unsigned In = BB.isEntryBlock() ? 0 : All;
        for (BasicBlock *P : predecessors(&BB))
          In &= Written.lookup(P);
        unsigned Out = In | Writes.lookup(&BB);
        Changed |= Written[&BB] != Out;
        Written[&BB] = Out;
      }
    } while (Changed);
    for (BasicBlock &BB : F)
      if (isa<ReturnInst>(BB.getTerminator()) && DT.isReachableFromEntry(&BB) &&
          Written.lookup(&BB) != All)
        return false;
  }
  return true;
}

static CallInst *createResultCall(CallInst &Old, Function &New) {
  SmallVector<Value *, 8> Args(Old.arg_begin() + 1, Old.arg_end());
  SmallVector<AttributeSet, 8> Attrs;
  AttributeList AL = Old.getAttributes();
  for (unsigned I = 1; I != Old.arg_size(); ++I)
    Attrs.push_back(AL.getParamAttrs(I));
  auto *C = IRBuilder<>(&Old).CreateCall(&New, Args);
  C->setCallingConv(Old.getCallingConv());
  C->setAttributes(AttributeList::get(Old.getContext(), AL.getFnAttrs(), {}, Attrs));
  C->copyMetadata(Old);
  return C;
}

static Value *unpackResult(IRBuilder<> &B, Value *Packed,
                           const ResultProjection &P) {
  Value *V = P.Shift ? B.CreateLShr(Packed, P.Shift) : Packed;
  return B.CreateTruncOrBitCast(V, B.getIntNTy(P.Width));
}

static void createScalarWriters(SmallVectorImpl<ResultWriter> &Writers,
                                ArrayRef<ResultProjection> Fields, Type *Word) {
  for (auto &W : llvm::reverse(Writers)) {
    Function &F = *W.F;
    auto Params = F.getFunctionType()->params().drop_front();
    auto *FT = FunctionType::get(Word, Params, false);
    auto *New = Function::Create(FT, F.getLinkage(), F.getAddressSpace(),
                                 F.getName() + ".memtag.result", F.getParent());
    ValueToValueMapTy Map;
    Map[F.getArg(0)] = PoisonValue::get(F.getArg(0)->getType());
    for (unsigned I = 1; I != F.arg_size(); ++I) {
      New->getArg(I - 1)->setName(F.getArg(I)->getName());
      Map[F.getArg(I)] = New->getArg(I - 1);
    }
    SmallVector<ReturnInst *, 4> Returns;
    CloneFunctionInto(New, &F, Map, CloneFunctionChangeType::LocalChangesOnly, Returns);
    New->setLinkage(GlobalValue::InternalLinkage);
    New->setComdat(nullptr);
    IRBuilder<> Entry(&*New->getEntryBlock().getFirstInsertionPt());
    SmallVector<AllocaInst *, 4> Registers;
    for (const auto &P : Fields)
      Registers.push_back(Entry.CreateAlloca(Entry.getIntNTy(P.Width)));
    for (auto [S, I] : W.Stores) {
      auto *Store = cast<StoreInst>(Map.lookup(S));
      IRBuilder<> B(Store);
      Value *V = Store->getValueOperand();
      const auto &P = Fields[I];
      if (V->getType() != P.Load->getType())
        V = B.CreateTrunc(V, P.Load->getType());
      if (P.Compare)
        V = B.CreateICmp(P.Compare->getPredicate(), V, P.Compare->getOperand(1));
      else if (V->getType()->isPointerTy())
        V = B.CreatePtrToInt(V, F.getDataLayout().getIntPtrType(V->getType()));
      V = B.CreateTruncOrBitCast(V, B.getIntNTy(P.Width));
      B.CreateStore(V, Registers[I]);
      for (auto *DVR : at::getDVRAssignmentMarkers(Store))
        DVR->setKillAddress();
      Store->eraseFromParent();
    }
    for (auto [Old, Next] : W.Forwards) {
      auto *C = cast<CallInst>(Map.lookup(Old));
      Value *Packed = createResultCall(*C, *Writers[Next].Scalar);
      IRBuilder<> B(C);
      for (unsigned I = 0; I != Fields.size(); ++I)
        B.CreateStore(unpackResult(B, Packed, Fields[I]), Registers[I]);
      C->eraseFromParent();
    }
    for (ReturnInst *Ret : Returns) {
      IRBuilder<> B(Ret);
      Value *Packed = ConstantInt::get(Word, 0);
      for (unsigned I = 0; I != Fields.size(); ++I) {
        auto *T = Registers[I]->getAllocatedType();
        // Poison in an unused field must not poison a different projection.
        Value *V = B.CreateZExtOrBitCast(B.CreateFreeze(B.CreateLoad(T, Registers[I])), Word);
        if (Fields[I].Shift)
          V = B.CreateShl(V, Fields[I].Shift);
        Packed = B.CreateOr(Packed, V);
      }
      B.CreateRet(Packed);
      Ret->eraseFromParent();
    }
    DominatorTree DT(*New);
    PromoteMemToReg(Registers, DT);
    for (BasicBlock &BB : *New)
      SimplifyInstructionsInBlock(&BB);
    W.Scalar = New;
  }
}

static bool promotePrivateResult(AllocaInst &AI, const DominatorTree &DT,
                                 const LoopInfo &Loops) {
  auto *Ty = dyn_cast<StructType>(AI.getAllocatedType());
  if (!Ty || !AI.isStaticAlloca() || AI.isArrayAllocation() || AI.isSwiftError() ||
      AI.isUsedWithInAlloca() || AI.getAddressSpace() != 0)
    return false;
  const DataLayout &DL = AI.getDataLayout();
  TypeSize Size = DL.getTypeAllocSize(Ty);
  if (Size.isScalable() || Size.getFixedValue() > kTagGranuleSize.value())
    return false;
  LifetimeIntrinsic *Start = nullptr, *End = nullptr;
  CallInst *Writer = nullptr;
  Function *WriterFn = nullptr;
  SmallVector<ResultProjection, 4> Fields;
  if (!visitByValUses(AI, DL, Size.getFixedValue(), [&](Use &U, uint64_t Off) {
        if (auto *LI = dyn_cast<LifetimeIntrinsic>(U.getUser())) {
          auto *&Marker = LI->getIntrinsicID() == Intrinsic::lifetime_start ? Start : End;
          if (Marker || U.get() != &AI)
            return false;
          Marker = LI;
          return true;
        }
        if (auto *L = dyn_cast<LoadInst>(U.getUser())) {
          auto P = getResultProjection(*L, Off, DL);
          if (!P || Fields.size() == 4)
            return false;
          Fields.push_back(*P);
          return true;
        }
        if (Writer || U.get() != &AI || !(WriterFn = getResultWriter(U, *Ty)))
          return false;
        Writer = cast<CallInst>(U.getUser());
        return true;
      }) || !Start || !End || !Writer || Fields.empty())
    return false;
  BasicBlock *BB = Writer->getParent();
  if (!Loops.getLoopFor(BB) || Start->getParent() != BB || !Start->comesBefore(Writer))
    return false;
  llvm::sort(Fields, [](const auto &A, const auto &B) { return A.Offset < B.Offset; });
  SmallPtrSet<BasicBlock *, 1> Starts{BB};
  uint64_t PreviousEnd = 0;
  unsigned Width = 0;
  for (auto &P : Fields) {
    if (P.Offset < PreviousEnd || !DT.dominates(Writer, P.Load))
      return false;
    PreviousEnd = P.Offset + DL.getTypeStoreSize(P.Load->getType()).getFixedValue();
    if (PreviousEnd > Size.getFixedValue())
      return false;
    // Each new call produces a new result. Reject any path that can load a
    // dead owner after an end without passing through the next initialization.
    if (End->getParent() == BB) {
      if (P.Load->getParent() != BB || !P.Load->comesBefore(End))
        return false;
    } else if (P.Load->getParent() != BB &&
               isPotentiallyReachable(End, P.Load, &Starts, &DT, &Loops))
      return false;
    P.Shift = Width;
    Width += P.Width;
  }
  if (Width > 64)
    return false;
  SmallVector<ResultWriter, 4> Writers;
  if (!analyzeResultWriters(*WriterFn, *Ty, Size.getFixedValue(), Fields, Writers))
    return false;
  Type *Word = IntegerType::get(AI.getContext(), Width <= 32 ? 32 : 64);
  createScalarWriters(Writers, Fields, Word);
  Value *Packed = createResultCall(*Writer, *Writers.front().Scalar);
  Writer->eraseFromParent();
  for (const auto &P : Fields) {
    IRBuilder<> B(P.Use);
    Value *V = B.CreateZExtOrBitCast(unpackResult(B, Packed, P), P.Use->getType());
    P.Use->replaceAllUsesWith(V);
    RecursivelyDeleteTriviallyDeadInstructions(P.Use);
  }
  Start->eraseFromParent();
  End->eraseFromParent();
  while (!AI.use_empty())
    cast<GetElementPtrInst>(*AI.user_begin())->eraseFromParent();
  at::deleteAssignmentMarkers(&AI);
  AI.eraseFromParent();
  return true;
}

static bool materializeLoopByValSource(AllocaInst &AI, const LoopInfo &Loops,
                                       bool SpecializeCall);

struct WebAssemblyOutlineByVal : ModulePass {
  static char ID;
  WebAssemblyOutlineByVal() : ModulePass(ID) {}

  bool runOnModule(Module &M) override {
    auto *Sharing = M.getModuleFlag("wasm-feature-shared-mem");
    auto *Prefix = mdconst::dyn_extract_or_null<ConstantInt>(Sharing);
    if (Sharing ? !Prefix || !Prefix->equalsInt(wasm::WASM_FEATURE_PREFIX_DISALLOWED)
                : !PrivateMemory)
      return false;
    bool Changed = false;
    SmallVector<Function *, 8> RecordCallers;
    for (Function &F : M) {
      if (F.isDeclaration() || !F.hasFnAttribute(Attribute::SanitizeMemTag) ||
          !F.doesNotThrow() || F.isVarArg() || F.hasOptNone() || F.hasOptSize() ||
          F.hasFnAttribute("wasm-export-name") ||
          F.hasFnAttribute("wasm-import-name") ||
          F.hasFnAttribute("wasm-import-module") ||
          F.hasFnAttribute(Attribute::Convergent) ||
          F.hasFnAttribute(Attribute::NoOutline) ||
          F.hasFnAttribute(Attribute::AlwaysInline) ||
          F.hasFnAttribute(Attribute::Naked) ||
          F.hasFnAttribute(Attribute::ReturnsTwice))
        continue;
      SmallVector<AllocaInst *, 4> Slots;
      for (Instruction &I : F.getEntryBlock())
        if (auto *AI = dyn_cast<AllocaInst>(&I);
            AI && isa<StructType>(AI->getAllocatedType()))
          Slots.push_back(AI);
      if (Slots.empty() || (F.isDiscardableIfUnused() && F.use_empty()) ||
          inspectsStackFrame(F))
        continue;
      RecordCallers.push_back(&F);
      DominatorTree DT(F);
      LoopInfo Loops(DT);
      for (AllocaInst *AI : Slots) {
        if (!Loops.empty() &&
            materializeLoopByValSource(*AI, Loops, /*SpecializeCall=*/true)) {
          Changed = true;
          continue;
        }
        if (outlineConditionalByVal(*AI, DT, Loops)) {
          Changed = true;
          break;
        }
      }
    }
    // Only visit callers that existed before reader specialization. Recursive
    // code may itself construct a record on another, unrelated call edge.
    for (Function *F : RecordCallers) {
      DominatorTree DT(*F);
      LoopInfo Loops(DT);
      SmallVector<AllocaInst *, 4> Slots;
      for (Instruction &I : F->getEntryBlock())
        if (auto *AI = dyn_cast<AllocaInst>(&I))
          Slots.push_back(AI);
      for (AllocaInst *AI : Slots)
        Changed |= promotePrivateRecord(*AI, DT, Loops);
    }
    // Inspect return writers after scalarizing their private input records.
    for (Function *F : RecordCallers) {
      DominatorTree DT(*F);
      LoopInfo Loops(DT);
      if (Loops.empty())
        continue;
      SmallVector<AllocaInst *, 4> Slots;
      for (Instruction &I : F->getEntryBlock())
        if (auto *AI = dyn_cast<AllocaInst>(&I))
          Slots.push_back(AI);
      for (AllocaInst *AI : Slots)
        Changed |= promotePrivateResult(*AI, DT, Loops);
    }
    if (Changed)
      M.setModuleFlag(Module::Error, "wasm-feature-shared-mem",
                      wasm::WASM_FEATURE_PREFIX_DISALLOWED);
    return Changed;
  }
};

// A byval operand supplies bytes for a separate call-duration copy. If the
// caller constructs precisely the same record in each iteration and never
// exposes its source address, materialize those bytes once in this frame.
// The ordinary stack tagger claims and releases the new snapshot. The call
// retains its byval attribute and ABI lowering still constructs its own copy.
static bool materializeLoopByValSource(AllocaInst &AI, const LoopInfo &Loops,
                                       bool SpecializeCall) {
  auto *Ty = dyn_cast<StructType>(AI.getAllocatedType());
  const DataLayout &DL = AI.getDataLayout();
  if (!Ty || AI.isArrayAllocation() || AI.isSwiftError() ||
      AI.hasMetadataOtherThanDebugLoc() || !DL.isLittleEndian() ||
      AI.getAddressSpace() != WebAssembly::WASM_ADDRESS_SPACE_DEFAULT ||
      !Ty->getNumElements() ||
      !llvm::all_of(Ty->elements(), [](Type *T) {
        return T->isIntegerTy(8) || T->isIntegerTy(16) || T->isIntegerTy(32) ||
               T->isIntegerTy(64);
      }))
    return false;
  uint64_t Size = DL.getTypeAllocSize(Ty).getFixedValue();
  if (Size > kTagGranuleSize.value())
    return false;
  const StructLayout *Layout = DL.getStructLayout(Ty);

  SmallVector<StoreInst *, 4> Stores(Ty->getNumElements(), nullptr);
  LifetimeIntrinsic *Start = nullptr, *End = nullptr;
  CallInst *Copy = nullptr;
  Argument *Formal = nullptr;
  if (!visitByValUses(AI, DL, Size, [&](Use &U, uint64_t Offset) {
        if (auto *LI = dyn_cast<LifetimeIntrinsic>(U.getUser())) {
          LifetimeIntrinsic *&Marker =
              LI->getIntrinsicID() == Intrinsic::lifetime_start ? Start : End;
          if (Marker || U.get() != &AI)
            return false;
          Marker = LI;
          return true;
        }
        if (auto *S = dyn_cast<StoreInst>(U.getUser())) {
          auto *C = dyn_cast<ConstantInt>(S->getValueOperand());
          if (!C || !S->isSimple() || S->getPointerOperand() != U.get() ||
              S->getMetadata(LLVMContext::MD_DIAssignID))
            return false;
          auto Idx = getByValField(*Ty, *Layout, Offset, C->getType());
          if (!Idx || Stores[*Idx])
            return false;
          Stores[*Idx] = S;
          return true;
        }
        auto *Call = dyn_cast<CallInst>(U.getUser());
        if (!Call || Copy || U.get() != &AI || !Call->isArgOperand(&U) ||
            Call->isTailCall() || Call->hasOperandBundles() ||
            !Call->doesNotThrow() || Call->canReturnTwice())
          return false;
        Function *Callee = Call->getCalledFunction();
        unsigned N = Call->getArgOperandNo(&U);
        if (!Callee || Callee->isDeclaration() || Callee->isInterposable() ||
            Call->getFunctionType() != Callee->getFunctionType() ||
            N >= Callee->arg_size() ||
            Call->getAttributes().getParamByValType(N) != Ty ||
            Callee->getArg(N)->getParamByValType() != Ty)
          return false;
        Copy = Call;
        Formal = Callee->getArg(N);
        return true;
      }))
    return false;
  if (!Start || !End || !Copy || !Loops.getLoopFor(Copy->getParent()) ||
      Start->getParent() != Copy->getParent() ||
      End->getParent() != Copy->getParent() || !Copy->comesBefore(End))
    return false;

  APInt Bytes(Size * 8, 0);
  for (unsigned Idx = 0; Idx != Stores.size(); ++Idx) {
    StoreInst *S = Stores[Idx];
    if (!S || S->getParent() != Copy->getParent() || !Start->comesBefore(S) ||
        !S->comesBefore(Copy))
      return false;
    Bytes.insertBits(cast<ConstantInt>(S->getValueOperand())->getValue(),
                     Layout->getElementOffset(Idx).getFixedValue() * 8);
  }
  // Require the visible callee to consume only complete initialized fields.
  // Correctness across ODR variants also follows from the unchanged byval ABI:
  // the callee receives its own copy, and padding was originally indeterminate.
  SmallVector<std::pair<LoadInst *, Constant *>, 4> Reads;
  if (!visitByValUses(*Formal, DL, Size, [&](Use &U, uint64_t Offset) {
        auto *L = dyn_cast<LoadInst>(U.getUser());
        if (!L || !L->isSimple())
          return false;
        auto Field = getByValField(*Ty, *Layout, Offset, L->getType());
        if (!Field)
          return false;
        if (SpecializeCall)
          Reads.emplace_back(L, cast<Constant>(Stores[*Field]->getValueOperand()));
        return true;
      }))
    return false;

  if (SpecializeCall) {
    // The private entry point needs neither a source slot nor an outgoing ABI
    // copy. Keep the original definition and signature for other translation
    // units. Forward every other operand, including the original sret pointer.
    Function &F = *Formal->getParent();
    unsigned N = Formal->getArgNo();
    if (!F.hasOneUse() || N + 1 != F.arg_size() ||
        Copy->hasFnAttr(Attribute::AllocSize) || Copy->getMetadata(LLVMContext::MD_callees) ||
        !canSpecializeRecordFunction(F))
      return false;
    ValueToValueMapTy Map;
    Map[Formal] = PoisonValue::get(Formal->getType());
    Function *Specialized = CloneFunction(&F, Map);
    Specialized->setName(F.getName() + ".memtag.constants");
    Specialized->setLinkage(GlobalValue::InternalLinkage);
    Specialized->setComdat(nullptr);
    for (auto [Load, Init] : Reads) {
      auto *Cloned = cast<LoadInst>(Map.lookup(Load));
      Cloned->replaceAllUsesWith(Init);
      Cloned->eraseFromParent();
    }
    for (BasicBlock &BB : *Specialized) {
      SimplifyInstructionsInBlock(&BB);
      ConstantFoldTerminator(&BB, /*DeleteDeadConditions=*/true);
    }
    removeUnreachableBlocks(*Specialized);

    SmallVector<Value *, 8> Args(Copy->arg_begin(), Copy->arg_end() - 1);
    auto *NewCall = IRBuilder<>(Copy).CreateCall(Specialized, Args);
    NewCall->setCallingConv(Copy->getCallingConv());
    NewCall->setAttributes(Copy->getAttributes().removeParamAttributes(
        Copy->getContext(), N));
    NewCall->copyIRFlags(Copy);
    NewCall->copyMetadata(*Copy);
    NewCall->takeName(Copy);
    Copy->replaceAllUsesWith(NewCall);
    Copy->eraseFromParent();
    for (StoreInst *S : Stores)
      S->eraseFromParent();
    Start->eraseFromParent();
    End->eraseFromParent();
    while (!AI.use_empty())
      cast<GetElementPtrInst>(*AI.user_begin())->eraseFromParent();
    AI.eraseFromParent();
    return true;
  }

  IRBuilder<> B(&AI);
  auto *Snapshot = B.CreateAlloca(Ty, AI.getAddressSpace(), nullptr,
                                  "memtag.byval.source");
  Snapshot->setAlignment(AI.getAlign());
  B.CreateAlignedStore(ConstantInt::get(AI.getContext(), Bytes), Snapshot,
                       AI.getAlign());
  for (StoreInst *S : Stores)
    S->eraseFromParent();
  Start->eraseFromParent();
  End->eraseFromParent();
  AI.replaceAllUsesWith(Snapshot);
  AI.eraseFromParent();
  return true;
}

} // namespace

bool llvm::canUseWebAssemblyPrivateMemtag(const Module &M) {
  if (auto *Sharing = M.getModuleFlag("wasm-feature-shared-mem")) {
    auto *Prefix = mdconst::dyn_extract<ConstantInt>(Sharing);
    return Prefix && Prefix->equalsInt(wasm::WASM_FEATURE_PREFIX_DISALLOWED);
  }
  return PrivateMemory;
}

void llvm::requireWebAssemblyPrivateMemtag(Module &M) {
  M.setModuleFlag(Module::Error, "wasm-feature-shared-mem",
                  wasm::WASM_FEATURE_PREFIX_DISALLOWED);
}

struct SjLjCheckpoints {
  SwitchInst *Dispatch = nullptr;
  SmallVector<std::pair<CallInst *, Instruction *>, 2> Sites;

  explicit SjLjCheckpoints(Function &F) {
    if (!WebAssembly::WasmEnableSjLj)
      return;
    DenseMap<uint64_t, CallInst *> Saves;
    for (Instruction &I : instructions(F)) {
      if (I.getMetadata("wasm.sjlj.dispatch"))
        Dispatch = cast<SwitchInst>(&I);
      if (I.getMetadata("wasm.sjlj.save")) {
        auto *Save = cast<CallInst>(&I);
        Saves[cast<ConstantInt>(Save->getArgOperand(1))->getZExtValue()] = Save;
      }
    }
    if (Dispatch)
      for (auto Case : Dispatch->cases())
        Sites.emplace_back(Saves.lookup(Case.getCaseValue()->getZExtValue()),
                           Case.getCaseSuccessor()->getTerminator());
  }
};

static void reportOwnerError(Instruction &I, const Twine &Message);

// Preserve the generation at which an address is passed, stored, converted,
// or derived while live. The SSA value for an earlier such use is never
// recovered from the current allocation tag. For pure address arithmetic
// hoisted to a definitely dead region, materialize the arithmetic at its first
// non-preparatory use. A loop-invariant address or integer representation
// must observe the active generation when passed to the guest ABI.
static std::optional<bool> manageOwnerLifetimes(
    memtag::AllocaInfo &Info, DominatorTree &DT, Type *IntPtrTy, uint64_t Size,
    ArrayRef<Instruction *> Exits, SmallVectorImpl<CallInst *> &Activations,
    bool SinglePrivateSlot, const SjLjCheckpoints &Checkpoints) {
  AllocaInst *AI = Info.AI;
  Function *F = AI->getFunction();
  Module *M = F->getParent();
  SmallVector<AllocaInst *, 2> Registers;
  IRBuilder<> Entry(&*F->getEntryBlock().getFirstInsertionPt());
  Type *Ptr = AI->getType();
  // A changing token may cross multiple exceptional edges of one funclet.
  // Keep it in a private Wasm local on that path; EH preparation would
  // otherwise spill SSA PHIs into addressable linear memory.
  bool FuncletLocals = F->hasPersonalityFn() && WebAssembly::WasmEnableEH;
  unsigned RegisterSpace = FuncletLocals ? WebAssembly::WASM_ADDRESS_SPACE_VAR
                                         : F->getDataLayout().getAllocaAddrSpace();
  Type *StateTy = FuncletLocals ? Entry.getInt32Ty() : Entry.getInt1Ty();
  auto *Current = Entry.CreateAlloca(Ptr, RegisterSpace, nullptr, "memtag.current");
  Registers.push_back(Current);

  enum { Dead = 1, Live = 2 };
  DenseMap<BasicBlock *, unsigned> Incoming;
  DenseMap<BasicBlock *, SmallVector<IntrinsicInst *, 2>> Events;
  for (auto *I : Info.LifetimeStart)
    Events[I->getParent()].push_back(I);
  for (auto *I : Info.LifetimeEnd)
    Events[I->getParent()].push_back(I);
  for (auto &[BB, Markers] : Events)
    llvm::sort(Markers, [](auto *A, auto *B) { return A->comesBefore(B); });
  auto After = [](IntrinsicInst *I) -> unsigned {
    return I->getIntrinsicID() == Intrinsic::lifetime_start ? Live : Dead;
  };
  // Without any lifetime.start the alloca is initially live. A later
  // lifetime.end must still retire its issued pointer.
  bool StartsLive = Info.LifetimeStart.empty();
  unsigned Initial = StartsLive ? Live : Dead;
  DenseMap<Instruction *, unsigned> RestoreStates;
  auto Propagate = [&](bool IncludeRestores) {
    SmallVector<BasicBlock *, 8> Work{&F->getEntryBlock()};
    Incoming.clear();
    Incoming[Work.back()] = Initial;
    while (!Work.empty()) {
      auto *BB = Work.pop_back_val();
      auto E = Events.find(BB);
      unsigned Out = E == Events.end() ? Incoming.lookup(BB) : After(E->second.back());
      Instruction *Term = BB->getTerminator();
      if (unsigned Restored = RestoreStates.lookup(Term))
        Out = Restored;
      for (auto *Succ : successors(BB)) {
        unsigned Edge = Out;
        if (Term == Checkpoints.Dispatch) {
          // Only first entry takes the default. A caught longjmp has a
          // validated nonzero label and necessarily takes one of the cases.
          if (Succ == Checkpoints.Dispatch->getDefaultDest())
            Edge = Initial;
          else if (!IncludeRestores)
            continue;
        }
        unsigned &In = Incoming[Succ];
        if (Edge & ~In) {
          In |= Edge;
          Work.push_back(Succ);
        }
      }
    }
  };
  Propagate(false);
  auto StateBefore = [&](Instruction *Pos) {
    BasicBlock *BB = Pos->getParent();
    unsigned State = Incoming.lookup(BB);
    if (auto E = Events.find(BB); E != Events.end())
      for (auto *Mark : E->second) {
        if (!Mark->comesBefore(Pos))
          break;
        State = After(Mark);
      }
    return State;
  };

  // Determine the lexical state at each save on the source CFG, before
  // admitting its non-local edge. Multiple live jmp_buf objects can name the
  // same code label. A path-dependent state cannot be kept in a per-label
  // local without confusing those objects, so diagnose it explicitly.
  for (auto [Save, Restore] : Checkpoints.Sites) {
    unsigned State = StateBefore(Save);
    if (State != Live && State != Dead) {
      reportOwnerError(*Save, "WasmMTE setjmp has path-dependent lexical "
                              "lifetime for stack object " + AI->getName());
      return std::nullopt;
    }
    RestoreStates[Restore] = State;
  }
  if (!RestoreStates.empty())
    Propagate(true);

  // A PHI receives its incoming pointer on its incoming edge. Snapshot the
  // original uses before creating any stores, loads, or cloned GEPs.
  struct Binding {
    Use *Operand;
    Instruction *At;
    Value *Address;
  };
  SmallVector<Binding, 8> Bindings;
  unsigned PtrBits = IntPtrTy->getIntegerBitWidth();
  auto *ADM = mdconst::dyn_extract_or_null<ConstantInt>(
      M->getModuleFlag("wasm.abi.adm.bits"));
  APInt IgnoredBits = APInt::getHighBitsSet(
      PtrBits, ADM ? ADM->getLimitedValue(PtrBits) : 0);
  DenseMap<Instruction *, unsigned> SourceOperand;
  SmallVector<Value *, 8> Prepare{AI};
  while (!Prepare.empty()) {
    Value *Address = Prepare.pop_back_val();
    for (Use &U : Address->uses()) {
      auto *I = cast<Instruction>(U.getUser());
      if (isa<LifetimeIntrinsic>(I))
        continue;
      auto *Phi = dyn_cast<PHINode>(I);
      Instruction *At = Phi ? Phi->getIncomingBlock(U)->getTerminator() : I;
      unsigned State = StateBefore(At);
      if (!(State & Live) &&
          ((U.getOperandNo() == 0 &&
            isa<GetElementPtrInst, BitCastInst, PtrToIntInst, IntToPtrInst,
                ZExtInst, SExtInst, TruncInst>(I)) ||
           isADMTagDerivation(U, IgnoredBits))) {
        SourceOperand[I] = U.getOperandNo();
        Prepare.push_back(I);
        continue;
      }
      Bindings.push_back({&U, At, Address});
    }
  }

  // Reserve before any possible publication. The token is the tagged pointer,
  // validated together with the exact extent by the VM. Its effective backing
  // tag comes from release. The current VM only admits zero backing tags.
  Value *Length = ConstantInt::get(IntPtrTy, Size);
  auto Op = [&](Intrinsic::ID ID, IRBuilder<> &B, Value *Address) {
    auto *Fn = Intrinsic::getOrInsertDeclaration(M, ID, {IntPtrTy});
    return B.CreateCall(Fn, {B.getInt32(0), Address, Length});
  };
  DenseMap<Instruction *, unsigned> States;
  for (auto *I : Info.LifetimeStart)
    States[I] = StateBefore(I);
  for (auto *I : Info.LifetimeEnd)
    States[I] = StateBefore(I);
  for (auto [Save, Restore] : Checkpoints.Sites)
    States[Restore] = StateBefore(Restore);

  // A dynamic flag is only read at a marker reached both live and dead.
  // In EH functions this is a Wasm local, beyond the reach of mem2reg.
  AllocaInst *Active = nullptr;
  if (llvm::any_of(States, [](const auto &S) {
        return S.second == (Live | Dead);
      })) {
    Active = Entry.CreateAlloca(StateTy, RegisterSpace, nullptr, "memtag.active");
    Registers.push_back(Active);
  }
  IRBuilder<> Init(AI->getNextNode());
  Init.CreateStore(Op(StartsLive ? Intrinsic::wasm_memtag_claim
                                : Intrinsic::wasm_memtag_reserve,
                      Init, AI), Current);
  if (Active)
    Init.CreateStore(ConstantInt::get(StateTy, StartsLive), Active);

  // Keep the live release at its source end. If the other return edge still
  // holds the entry reservation, cancel it there. A single private slot has
  // no other frame owner whose release might observe a different neighbor.
  UncondBrInst *BypassRelease = nullptr;
  if (SinglePrivateSlot && Checkpoints.Sites.empty() && Exits.size() == 1 &&
      Info.LifetimeEnd.size() == 1) {
    auto *End = Info.LifetimeEnd.front();
    auto *Other = getBypassReturnEdge(End, Exits.front());
    if (Other && States.lookup(End) == Live && StateBefore(Other) == Dead)
      BypassRelease = Other;
  }
  for (auto *Start : Info.LifetimeStart) {
    IRBuilder<> B(Start);
    auto *Token = B.CreateLoad(Ptr, Current);
    auto Restart = [&](IRBuilder<> &LivePath) {
      auto *Parent = Op(Intrinsic::wasm_memtag_release, LivePath, Token);
      LivePath.CreateStore(Op(Intrinsic::wasm_memtag_claim, LivePath, Parent),
                           Current);
    };
    auto Activate = [&](IRBuilder<> &DeadPath) {
      auto *Activated = Op(Intrinsic::wasm_memtag_activate, DeadPath, Token);
      if (!FuncletLocals)
        Activations.push_back(Activated);
      DeadPath.CreateStore(Activated, Current);
    };
    unsigned State = States.lookup(Start);
    if (State == Live) {
      Restart(B);
    } else if (State == (Live | Dead)) {
      Instruction *IfLive, *IfDead;
      SplitBlockAndInsertIfThenElse(B.CreateIsNotNull(B.CreateLoad(StateTy, Active)),
                                    Start, &IfLive, &IfDead);
      IRBuilder<> LB(IfLive), DB(IfDead);
      Restart(LB);
      Activate(DB);
    } else {
      Activate(B);
    }
    if (Active)
      IRBuilder<>(Start).CreateStore(ConstantInt::get(StateTy, 1), Active);
  }
  for (auto *End : Info.LifetimeEnd) {
    unsigned State = States.lookup(End);
    if (!(State & Live))
      continue;
    IRBuilder<> B(End);
    if (State & Dead) {
      auto *IfLive = SplitBlockAndInsertIfThen(
          B.CreateIsNotNull(B.CreateLoad(StateTy, Active)), End, false);
      B.SetInsertPoint(IfLive);
    }
    auto *Token = B.CreateLoad(Ptr, Current);
    auto *Parent = Op(Intrinsic::wasm_memtag_release, B, Token);
    if (!BypassRelease) {
      B.CreateStore(Op(Intrinsic::wasm_memtag_reserve, B, Parent), Current);
      if (Active)
        B.CreateStore(ConstantInt::get(StateTy, 0), Active);
    }
  }
  // A jump within this invocation leaves surviving owners and captured
  // pointers intact. Exiting a nested scope retires its generation. Jumping
  // back into a previously exited (non-VLA) scope activates a fresh one.
  for (auto [Save, Pos] : Checkpoints.Sites) {
    unsigned Target = RestoreStates.lookup(Pos);
    unsigned State = States.lookup(Pos);
    if (!State || State == Target)
      continue;
    IRBuilder<> B(Pos);
    if (State == (Live | Dead)) {
      Value *WasLive = B.CreateIsNotNull(B.CreateLoad(StateTy, Active));
      Value *Change = Target == Dead ? WasLive : B.CreateNot(WasLive);
      B.SetInsertPoint(SplitBlockAndInsertIfThen(Change, Pos, false));
    }
    Value *Token = B.CreateLoad(Ptr, Current);
    if (Target == Dead) {
      Token = Op(Intrinsic::wasm_memtag_release, B, Token);
      Token = Op(Intrinsic::wasm_memtag_reserve, B, Token);
    } else {
      Token = Op(Intrinsic::wasm_memtag_activate, B, Token);
    }
    B.CreateStore(Token, Current);
    if (Active)
      B.CreateStore(ConstantInt::get(StateTy, Target == Live), Active);
  }
  // Each path releases exactly one outstanding token before exiting.
  for (auto *Exit : Exits) {
    IRBuilder<> B(BypassRelease ? BypassRelease : Exit);
    Op(Intrinsic::wasm_memtag_release, B, B.CreateLoad(Ptr, Current));
  }

  // A switch may send several edges to the same successor. LLVM requires
  // identical incoming values for a PHI on repeated edges from one block.
  // Each such edge observes exactly the same token at its terminator.
  DenseMap<std::pair<Instruction *, Value *>, Value *> Materialized;
  for (auto &[Operand, At, Address] : Bindings) {
    auto Key = std::make_pair(At, Address);
    if (Value *Previous = Materialized.lookup(Key)) {
      Operand->set(Previous);
      continue;
    }
    IRBuilder<> B(At);
    Value *PtrValue = B.CreateLoad(Ptr, Current);
    SmallVector<Instruction *, 4> Derivation;
    for (Value *Step = Address; Step != AI;) {
      auto *I = cast<Instruction>(Step);
      Derivation.push_back(I);
      Step = I->getOperand(SourceOperand.lookup(I));
    }
    for (Instruction *I : llvm::reverse(Derivation)) {
      Instruction *Copy = I->clone();
      Copy->setOperand(SourceOperand.lookup(I), PtrValue);
      B.Insert(Copy);
      PtrValue = Copy;
    }
    Materialized[Key] = PtrValue;
    Operand->set(PtrValue);
  }
  // These are compiler registers. They must never be addressable Wasm slots.
  DT.recalculate(*F);
  if (FuncletLocals) {
    // Wasm locals have no byte addresses. Keep whole-register accesses to
    // the token even when a user needs only its high ADM bits. Narrowing a
    // register read could otherwise introduce a linear stack load.
    for (User *U : Current->users()) {
      if (auto *Load = dyn_cast<LoadInst>(U))
        Load->setVolatile(true);
      else
        cast<StoreInst>(U)->setVolatile(true);
    }
  } else {
    PromoteMemToReg(Registers, DT);
  }
  // Backend stack colouring cannot overlay an outstanding reservation with
  // another physical object. Owner operations carry the complete lifetime.
  for (auto *I : Info.LifetimeStart)
    I->eraseFromParent();
  for (auto *I : Info.LifetimeEnd)
    I->eraseFromParent();
  return BypassRelease != nullptr;
}

static void reportOwnerError(Instruction &I, const Twine &Message) {
  const Function &F = *I.getFunction();
  DiagnosticLocation Loc = I.getDebugLoc()
                               ? DiagnosticLocation(I.getDebugLoc())
                               : DiagnosticLocation(F.getSubprogram());
  F.getContext().diagnose(DiagnosticInfoUnsupported(F, Message, Loc));
}

// Make native Wasm frame escapes explicit before owner-token SSA is built.
// The outer cleanuppad catches all exception tags and rethrows the original
// exception after the frame's current owner tokens have been released. Existing
// typed handlers and local cleanup-to-handler edges keep their destinations.
static bool prepareOwnerUnwind(Function &F, memtag::StackInfo &Info) {
  if (WebAssembly::WasmEnableSjLj && !prepareWebAssemblySjLjCleanupPHIs(F))
    return false;
  SmallVector<std::pair<CallInst *, BasicBlock *>, 8> Calls;
  SmallVector<CatchSwitchInst *, 4> Switches;
  SmallVector<CleanupReturnInst *, 4> CleanupReturns;
  DenseMap<Instruction *, Value *> UnwindMemo;
  auto constrainedDestination = [&](Instruction *Pad) -> BasicBlock * {
    auto *Dest = dyn_cast_or_null<Instruction>(getScopedUnwindDestToken(Pad, UnwindMemo));
    return Dest ? Dest->getParent() : nullptr;
  };
  auto reject = [&](Instruction &I) {
    reportOwnerError(I, "strict WasmMTE cannot match this non-local "
                                 "exit to an exact stack-owner release");
    return false;
  };
  for (Instruction &I : instructions(F)) {
    if (auto *Inv = dyn_cast<InvokeInst>(&I)) {
      if (Inv->hasFnAttr(Attribute::ReturnsTwice))
        return reject(I);
      if (WebAssembly::WasmEnableSjLj && isWebAssemblyLongjmpableCall(*Inv)) {
        F.removeFnAttr(Attribute::NoUnwind);
        Inv->removeFnAttr(Attribute::NoUnwind);
        if (auto *Callee = Inv->getCalledFunction(); Callee && !Callee->isIntrinsic())
          Callee->removeFnAttr(Attribute::NoUnwind);
      }
    }
    if (WebAssembly::WasmEnableSjLj &&
        (isa<CallBrInst>(I) || (isa<IntrinsicInst>(I) &&
         (cast<IntrinsicInst>(I).getIntrinsicID() == Intrinsic::eh_sjlj_setjmp ||
          cast<IntrinsicInst>(I).getIntrinsicID() == Intrinsic::eh_sjlj_longjmp))))
      return reject(I);
    if (auto *Call = dyn_cast<CallInst>(&I)) {
      if (Call->canReturnTwice()) {
        if (auto *Callee = Call->getCalledFunction();
            Callee && (Callee->getName() == "setjmp" || Callee->getName() == "_setjmp")) {
          reportOwnerError(I, "WasmMTE setjmp requires native EH SjLj; use "
                              "--sjlj for every project translation unit and the link");
          return false;
        }
        return reject(I);
      }
      if (WebAssembly::WasmEnableSjLj && Call->isInlineAsm() &&
          !cast<InlineAsm>(Call->getCalledOperand())->getAsmString().trim().empty()) {
        reportOwnerError(I, "WasmMTE SjLj cannot establish the unwind edge of inline "
                            "assembly in a function with managed stack objects");
        return false;
      }
      bool CanLongjmp = WebAssembly::WasmEnableSjLj && isWebAssemblyLongjmpableCall(*Call);
      if ((!CanLongjmp && (F.doesNotThrow() || Call->doesNotThrow())) ||
          Call->isMustTailCall())
        continue;
      if (!WebAssembly::WasmEnableEH || Call->isInlineAsm() ||
          Call->getIntrinsicID() == Intrinsic::experimental_deoptimize ||
          Call->getIntrinsicID() == Intrinsic::experimental_guard)
        return reject(I);
      BasicBlock *Dest = nullptr;
      if (auto Funclet = Call->getOperandBundle(LLVMContext::OB_funclet)) {
        Dest = constrainedDestination(cast<Instruction>(Funclet->Inputs[0]));
        // Proven PHI-bearing cleanup exits have a forwarding pad by now.
        if (Dest && (!CanLongjmp || !Dest->phis().empty()))
          return reject(I);
      }
      Calls.emplace_back(Call, Dest);
    } else if (auto *CS = dyn_cast<CatchSwitchInst>(&I)) {
      if (CS->unwindsToCaller()) {
        if (!WebAssembly::WasmEnableEH)
          return reject(I);
        if (auto *Parent = dyn_cast<Instruction>(CS->getParentPad()))
          if (constrainedDestination(Parent))
            return reject(I);
        Switches.push_back(CS);
      }
    } else if (auto *CR = dyn_cast<CleanupReturnInst>(&I)) {
      if (CR->unwindsToCaller())
        CleanupReturns.push_back(CR);
    }
  }
  if (Calls.empty() && Switches.empty())
    return true;
  if (F.hasPersonalityFn() &&
      classifyEHPersonality(F.getPersonalityFn()) != EHPersonality::Wasm_CXX)
    return reject(F.getEntryBlock().front());
  if (!F.hasPersonalityFn()) {
    auto *FT = FunctionType::get(Type::getInt32Ty(F.getContext()), true);
    auto Person = F.getParent()->getOrInsertFunction(
        getEHPersonalityName(EHPersonality::Wasm_CXX), FT);
    F.setPersonalityFn(cast<Constant>(Person.getCallee()));
  }
  // Ensure entry allocas (and their generated tokens) dominate even the first
  // throwing call. Static Wasm stack slots have control-independent sizes.
  auto At = F.getEntryBlock().getFirstInsertionPt();
  for (auto &[AI, Allocation] : Info.AllocasToInstrument)
    if (AI->getIterator() != At)
      AI->moveBeforePreserving(F.getEntryBlock(), At);
  auto *Outer = BasicBlock::Create(F.getContext(), "memtag.unwind", &F);
  IRBuilder<> B(Outer);
  auto *Pad = B.CreateCleanupPad(ConstantTokenNone::get(F.getContext()), {});
  B.CreateCleanupRet(Pad, nullptr);
  for (auto [C, Dest] : Calls) {
    if (WebAssembly::WasmEnableSjLj && isWebAssemblyLongjmpableCall(*C)) {
      F.removeFnAttr(Attribute::NoUnwind);
      C->removeFnAttr(Attribute::NoUnwind);
      if (auto *Callee = C->getCalledFunction(); Callee && !Callee->isIntrinsic())
        Callee->removeFnAttr(Attribute::NoUnwind);
    }
    changeToInvokeAndSplitBasicBlock(C, Dest ? Dest : Outer);
  }
  for (auto *CS : Switches) {
    auto *Redirect = CatchSwitchInst::Create(CS->getParentPad(), Outer,
                                  CS->getNumHandlers(), "", CS->getIterator());
    Redirect->setDebugLoc(CS->getDebugLoc());
    for (BasicBlock *Handler : CS->handlers())
      Redirect->addHandler(Handler);
    Redirect->takeName(CS);
    CS->replaceAllUsesWith(Redirect);
    CS->eraseFromParent();
  }
  for (auto *CR : CleanupReturns) {
    auto *Redirect = CleanupReturnInst::Create(CR->getCleanupPad(), Outer,
                                                CR->getIterator());
    Redirect->setDebugLoc(CR->getDebugLoc());
    CR->eraseFromParent();
  }
  Info.RetVec.clear();
  for (Instruction &I : instructions(F)) {
    if (auto *CR = dyn_cast<CleanupReturnInst>(&I); CR && !CR->unwindsToCaller())
      continue;
    if (auto *Exit = memtag::getUntagLocationIfFunctionExit(I))
      Info.RetVec.push_back(Exit);
  }
  return true;
}

bool WebAssemblyStackTagging::runOnFunction(Function &Fn) {
  if (!Fn.hasFnAttribute(Attribute::SanitizeMemTag))
    return false;

  Triple triplet(Fn.getParent()->getTargetTriple());
  bool iswasm32 = triplet.getArch() == ::llvm::Triple::wasm32;

  Function *F = &Fn;
  const DataLayout *DL = &Fn.getParent()->getDataLayout();
  SmallVector<AllocaInst *, 8> Registers;
  for (Instruction &I : instructions(Fn)) {
    if (auto *II = dyn_cast<IntrinsicInst>(&I);
        II && II->getIntrinsicID() == Intrinsic::structured_alloca) {
      reportOwnerError(I,
          "strict WasmMTE stack ownership cannot claim structured allocation");
      return false;
    }
    auto *AI = dyn_cast<AllocaInst>(&I);
    if (!AI || AI->isSwiftError())
      continue;
    auto Bytes = AI->getAllocationSize(*DL);
    if (!AI->isStaticAlloca() || AI->isUsedWithInAlloca() ||
        !Bytes || Bytes->isScalable()) {
      reportOwnerError(I,
          "strict WasmMTE stack ownership requires a statically bounded "
          "allocation with an exact release");
      return false;
    }
    uint64_t Max = iswasm32 ? std::numeric_limits<uint32_t>::max()
                            : std::numeric_limits<uint64_t>::max();
    if (Bytes->getFixedValue() > Max - (kTagGranuleSize.value() - 1)) {
      reportOwnerError(I,
          "strict WasmMTE padded extent does not fit the memory address width");
      return false;
    }
    if (isAllocaPromotable(AI))
      Registers.push_back(AI);
  }
  // A promotable value needs no owner only after it has actually left
  // linear memory. A bounded use of a surviving physical slot cannot
  // prove safety against an access through another object.
  if (!Registers.empty()) {
    DominatorTree PromoteDT(Fn);
    // Promoting a local pointer may expose another promotable allocation.
    // Remove it as well before StackInfoBuilder classifies physical storage.
    do {
      PromoteMemToReg(Registers, PromoteDT);
      Registers.clear();
      for (Instruction &I : Fn.getEntryBlock())
        if (auto *AI = dyn_cast<AllocaInst>(&I);
            AI && !AI->isSwiftError() && isAllocaPromotable(AI))
          Registers.push_back(AI);
    } while (!Registers.empty());
  }

  DominatorTree DT(Fn);
  Module &M = *Fn.getParent();
  const bool MayUsePrivateMemory = canUseWebAssemblyPrivateMemtag(M);
  bool UsedPrivateMemory = false;
  if (MayUsePrivateMemory && !WebAssembly::WasmEnableSjLj && Fn.doesNotThrow() &&
      !Fn.hasFnAttribute(Attribute::OptimizeNone)) {
    LoopInfo Loops(DT);
    if (!Loops.empty())
      for (Instruction &I : make_early_inc_range(Fn.getEntryBlock()))
        if (auto *AI = dyn_cast<AllocaInst>(&I))
          UsedPrivateMemory |= materializeLoopByValSource(
              *AI, Loops, /*SpecializeCall=*/false);
  }

  OptimizationRemarkEmitter &ORE =
      getAnalysis<OptimizationRemarkEmitterWrapperPass>().getORE();

  memtag::StackInfoBuilder SIB(nullptr, "webassembly-stack-tagging");
  for (Instruction &I : instructions(F))
    SIB.visit(ORE, I);
  memtag::StackInfo &SInfo = SIB.get();
  // A cleanupret can transfer to another cleanup/catch in this same function.
  // Its frame and surviving objects are still live on that edge. Only a return
  // to the caller retires the entire frame; ordinary lifetime ends remain
  // responsible for individual objects during an internal cleanup.
  llvm::erase_if(SInfo.RetVec, [](Instruction *I) {
    const auto *Return = dyn_cast<CleanupReturnInst>(I);
    return Return && !Return->unwindsToCaller();
  });

  auto &AllocasToInstrument = SInfo.AllocasToInstrument;
  if (AllocasToInstrument.empty()) {
    return true;
  }
  if (!prepareOwnerUnwind(Fn, SInfo))
    return false;
  DT.recalculate(Fn);
  SjLjCheckpoints Checkpoints(Fn);

  LLVMContext &Ctx = Fn.getContext();
  Type *Int32Type = Type::getInt32Ty(Ctx);
  Type *IntPtrType = iswasm32 ? Int32Type : Type::getInt64Ty(Ctx);
  SmallVector<CallInst *, 4> Activations;
  const bool FrameLifetimes =
      MayUsePrivateMemory && hasFrameLifetimes(Fn, SInfo, DT);
  UsedPrivateMemory |= FrameLifetimes;

  for (auto &I : AllocasToInstrument) {
    memtag::AllocaInfo &Info = I.second;
    memtag::alignAndPadAlloca(Info, kTagGranuleSize);
    AllocaInst *AI = Info.AI;
    IRBuilder<> IRB(Info.AI->getNextNode());

    auto Size = AI->getAllocationSize(*DL)->getFixedValue();
    auto *Length = ConstantInt::get(IntPtrType, Size);
    auto Op = [&](Intrinsic::ID ID, IRBuilder<> &B, Value *Address) {
      auto *Decl = Intrinsic::getOrInsertDeclaration(F->getParent(), ID,
                                                     {IntPtrType});
      return B.CreateCall(Decl, {B.getInt32(0), Address, Length});
    };
    if (Info.LifetimeStart.empty() && Info.LifetimeEnd.empty()) {
      auto *Tagged = Op(Intrinsic::wasm_memtag_claim, IRB, AI);
      AI->replaceUsesWithIf(Tagged, [&](const Use &U) {
        return U.getUser() != Tagged && !isa<LifetimeIntrinsic>(U.getUser());
      });
      for (Instruction *Exit : SInfo.RetVec) {
        IRBuilder<> B(Exit);
        Op(Intrinsic::wasm_memtag_release, B, Tagged);
      }
      for (auto *End : Info.LifetimeEnd)
        End->eraseFromParent();
      continue;
    }
    // A straight-line interval keeps claim and release on exactly the same
    // dynamic path, including repeated executions of that block in a loop.
    if (Checkpoints.Sites.empty() && (FrameLifetimes ||
        (canCombineStore(Info, AI, &DT) &&
         Info.LifetimeStart.front()->getParent() == Info.LifetimeEnd.front()->getParent() &&
         Info.LifetimeStart.front()->comesBefore(Info.LifetimeEnd.front())))) {
      auto *Start = Info.LifetimeStart.front();
      auto *End = Info.LifetimeEnd.front();
      auto *Zero = !FrameLifetimes && FuseZeroInitialization
                       ? dyn_cast_or_null<MemSetInst>(Start->getNextNode()) : nullptr;
      auto *Bytes = Zero ? dyn_cast<ConstantInt>(Zero->getLength()) : nullptr;
      auto *Byte = Zero ? dyn_cast<ConstantInt>(Zero->getValue()) : nullptr;
      if (Zero && (Zero->isVolatile() || !Bytes || !Byte || !Byte->isZero() ||
                   Zero->getDest()->stripPointerCasts() != AI ||
                   Bytes->getValue() != Size))
        Zero = nullptr;
      IRBuilder<> B(Start);
      auto *Tagged = Op(Zero ? Intrinsic::wasm_memtag_claimz
                             : Intrinsic::wasm_memtag_claim, B, AI);
      AI->replaceUsesWithIf(Tagged, [&](const Use &U) {
        return U.getUser() != Tagged && !isa<LifetimeIntrinsic>(U.getUser());
      });
      IRBuilder<> Finish(End);
      Op(Intrinsic::wasm_memtag_release, Finish, Tagged);
      if (Zero)
        Zero->eraseFromParent();
      Start->eraseFromParent();
      End->eraseFromParent();
    } else {
      bool SinglePrivateSlot =
          MayUsePrivateMemory && AllocasToInstrument.size() == 1 &&
          AI->getAddressSpace() == WebAssembly::WASM_ADDRESS_SPACE_DEFAULT;
      auto UsedPrivate = manageOwnerLifetimes(Info, DT, IntPtrType, Size,
                                               SInfo.RetVec, Activations,
                                               SinglePrivateSlot, Checkpoints);
      if (!UsedPrivate)
        return false;
      UsedPrivateMemory |= *UsedPrivate;
    }
  }

  // StackInfoBuilder coalesces duplicate lifetime.end markers in a block.
  // No marker may remain for a frame slot while a reservation exists.
  for (auto &[Original, Info] : AllocasToInstrument) {
    SmallVector<LifetimeIntrinsic *, 2> Remaining;
    for (User *U : Info.AI->users())
      if (auto *Marker = dyn_cast<LifetimeIntrinsic>(U))
        Remaining.push_back(Marker);
    for (auto *Marker : Remaining)
      Marker->eraseFromParent();
  }

  if (MayUsePrivateMemory) {
    for (CallInst *Activate : Activations) {
      // No instruction can observe the pending state, and the reserved pointer
      // has exactly one use. A claim checks and publishes the same extent.
      auto *Reserve = dyn_cast_or_null<IntrinsicInst>(Activate->getPrevNode());
      if (!Reserve ||
          Reserve->getIntrinsicID() != Intrinsic::wasm_memtag_reserve ||
          Activate->getArgOperand(1) != Reserve || !Reserve->hasOneUse() ||
          Activate->getArgOperand(0) != Reserve->getArgOperand(0) ||
          Activate->getArgOperand(2) != Reserve->getArgOperand(2))
        continue;
      Reserve->setCalledFunction(Intrinsic::getOrInsertDeclaration(
          &M, Intrinsic::wasm_memtag_claim, {IntPtrType}));
      Activate->replaceAllUsesWith(Reserve);
      Activate->eraseFromParent();
      UsedPrivateMemory = true;
    }
  }
  // Even another linker invocation must honor the private-memory proof.
  if (UsedPrivateMemory)
    requireWebAssemblyPrivateMemtag(M);
  return true;
}

char WebAssemblyOutlineByVal::ID = 0;
INITIALIZE_PASS(WebAssemblyOutlineByVal, "wasm-outline-byval",
                "Outline conditional private WebAssembly byval construction",
                false, false)

ModulePass *llvm::createWebAssemblyOutlineByValPass() {
  return new WebAssemblyOutlineByVal();
}

char WebAssemblyStackTagging::ID = 0;
INITIALIZE_PASS_BEGIN(WebAssemblyStackTagging, DEBUG_TYPE,
                      "WebAssembly Stack Tagging", false, false)
INITIALIZE_PASS_DEPENDENCY(OptimizationRemarkEmitterWrapperPass)
INITIALIZE_PASS_END(WebAssemblyStackTagging, DEBUG_TYPE,
                    "WebAssembly Stack Tagging", false, false)

FunctionPass *llvm::createWebAssemblyStackTaggingPass() {
  return new WebAssemblyStackTagging();
}
