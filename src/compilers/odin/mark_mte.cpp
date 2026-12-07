/** @file
 * @brief Mark every supported Odin storage definition for the WasmMTE backend.
 * @details The driver supplies fresh IR from the pinned frontend. Reject
 * native code, optional target intrinsics and unchecked instrumentation controls.
 */
#include <llvm/ADT/DenseMap.h>
#include <llvm/ADT/STLExtras.h>
#include <llvm/ADT/SmallVector.h>
#include <llvm/Analysis/StackLifetime.h>
#include <llvm/AsmParser/Parser.h>
#include <llvm/IR/Constants.h>
#include <llvm/Bitcode/BitcodeWriter.h>
#include <llvm/IR/DebugInfoMetadata.h>
#include <llvm/IR/Attributes.h>
#include <llvm/IR/Dominators.h>
#include <llvm/IR/IRBuilder.h>
#include <llvm/IR/InstIterator.h>
#include <llvm/IR/Instructions.h>
#include <llvm/IR/IntrinsicInst.h>
#include <llvm/IR/LLVMContext.h>
#include <llvm/IR/Module.h>
#include <llvm/IR/Verifier.h>
#include <llvm/IRReader/IRReader.h>
#include <llvm/Support/SourceMgr.h>
#include <llvm/Support/raw_ostream.h>

/// Odin emits this LLVM-only array to keep the runtime helpers a program uses.
/// The retained definitions are instrumented normally, including 128-bit helpers.
static bool knownRetention(const llvm::GlobalVariable &global) {
    if (!global.hasAppendingLinkage() || global.getSection() != "llvm.metadata" ||
        global.getAddressSpace() != 0 || global.isThreadLocal() || !global.use_empty() ||
        !global.hasInitializer() || global.hasSanitizerMetadata())
        return false;
    auto *retained = llvm::dyn_cast<llvm::ConstantArray>(global.getInitializer());
    if (!retained) return false;
    for (const auto &operand : retained->operands()) {
        const auto *definition = llvm::dyn_cast<llvm::GlobalObject>(operand.get());
        if (!definition || definition->isDeclaration() || definition->getParent() != global.getParent())
            return false;
    }
    return true;
}

/// @brief Preserve function-static debug records without adding them to CU globals.
static bool repairDebugGlobals(llvm::Module &module) {
    auto *units = module.getNamedMetadata("llvm.dbg.cu");
    if (!units) return true;
    for (auto *operand : units->operands()) {
        auto *unit = llvm::dyn_cast<llvm::DICompileUnit>(operand);
        if (!unit || unit->getProducer() != "odin") return false;
        llvm::SmallVector<llvm::Metadata *, 16> retained;
        for (auto *expression : unit->getGlobalVariables()) {
            if (!expression || !expression->getVariable())
                return false;
            if (!llvm::isa_and_nonnull<llvm::DILocalScope>(expression->getVariable()->getScope()))
                retained.push_back(expression);
        }
        unit->replaceGlobalVariables(llvm::DIGlobalVariableExpressionArray(
            llvm::MDTuple::get(module.getContext(), retained)));
    }
    return true;
}

/// @brief Form a nonescaping call argument while its backing stack array is live.
/// The optimizer can hoist an Odin {data, length} constant out of the scope
/// that owns the array. Its length is invariant, but the pointer used by the
/// tagged backend belongs to the particular invocation of that scope.
static void formLiveSliceArguments(llvm::Function &function, unsigned pointerBits) {
    llvm::DenseMap<llvm::AllocaInst *, llvm::SmallVector<llvm::InsertValueInst *, 2>> slices;
    for (auto &instruction : llvm::instructions(function)) {
        auto *data = llvm::dyn_cast<llvm::InsertValueInst>(&instruction);
        if (!data || data->getNumIndices() != 1 || data->getIndices().front() != 0) continue;
        auto *slot = llvm::dyn_cast<llvm::AllocaInst>(data->getInsertedValueOperand());
        auto *type = llvm::dyn_cast<llvm::StructType>(data->getType());
        if (slot && slot->isStaticAlloca() && slot->getAddressSpace() == 0 &&
            type && type->getNumElements() == 2 && type->getElementType(0) == slot->getType() &&
            type->getElementType(1)->isIntegerTy(pointerBits))
            slices[slot].push_back(data);
    }
    if (slices.empty()) return;
    llvm::SmallVector<llvm::AllocaInst *, 8> slots;
    for (const auto &item : slices) slots.push_back(item.first);
    llvm::StackLifetime must(function, slots, llvm::StackLifetime::LivenessType::Must);
    llvm::StackLifetime may(function, slots, llvm::StackLifetime::LivenessType::May);
    must.run();
    may.run();
    llvm::DominatorTree dominators(function);
    for (const auto &[slot, constructions] : slices) {
        llvm::SmallVector<const llvm::Instruction *, 4> starts;
        for (auto *user : slot->users())
            if (auto *intrinsic = llvm::dyn_cast<llvm::IntrinsicInst>(user);
                intrinsic && intrinsic->getIntrinsicID() == llvm::Intrinsic::lifetime_start)
                starts.push_back(intrinsic);
        if (starts.empty()) continue;
        for (auto *data : constructions) {
            if (!may.isReachable(data) || may.isAliveAfter(slot, data) ||
                !llvm::all_of(starts, [&](auto *start) { return dominators.dominates(data, start); }))
                continue;
            llvm::SmallVector<llvm::InsertValueInst *, 4> arguments{data};
            for (auto *user : data->users())
                if (auto *length = llvm::dyn_cast<llvm::InsertValueInst>(user);
                    length && length->getAggregateOperand() == data && length->getNumIndices() == 1 &&
                    length->getIndices().front() == 1)
                    arguments.push_back(length);
            for (auto *argument : arguments) {
                llvm::SmallVector<llvm::Use *, 4> uses;
                for (auto &use : argument->uses())
                    if (auto *call = llvm::dyn_cast<llvm::CallBase>(use.getUser());
                        call && call->isArgOperand(&use) && must.isReachable(call) && must.isAliveAfter(slot, call))
                        uses.push_back(&use);
                for (auto *use : uses) {
                    llvm::IRBuilder<> builder(llvm::cast<llvm::CallBase>(use->getUser()));
                    auto *live = builder.CreateInsertValue(data->getAggregateOperand(), slot, {0}, "odin.slice.data");
                    if (data != argument)
                        live = builder.CreateInsertValue(live, argument->getInsertedValueOperand(), {1}, "odin.slice");
                    use->set(live);
                }
            }
        }
    }
}

static int writeBitcode(llvm::Module &module, const char *path) {
    if (llvm::verifyModule(module, &llvm::errs())) return 1;
    std::error_code error;
    llvm::raw_fd_ostream output(path, error);
    if (error) {
        llvm::errs() << error.message() << '\n';
        return 1;
    }
    llvm::WriteBitcodeToFile(module, output);
    output.close();
    return output.has_error() ? 1 : 0;
}

int main(int argc, char **argv) {
    if (argc == 4 && llvm::StringRef(argv[1]) == "--live-slices") {
        llvm::LLVMContext context;
        llvm::SMDiagnostic error;
        auto module = llvm::parseIRFile(argv[2], error, context);
        if (!module) {
            error.print(argv[0], llvm::errs());
            return 1;
        }
        const auto width = module->getDataLayout().getPointerSizeInBits();
        if (!module->getTargetTriple().isWasm() || (width != 32 && width != 64)) return 1;
        for (auto &function : *module)
            if (!function.isDeclaration() && function.hasFnAttribute(llvm::Attribute::SanitizeMemTag))
                formLiveSliceArguments(function, width);
        return writeBitcode(*module, argv[3]);
    }
    if (argc != 7 && argc != 8) {
        llvm::errs() << "usage: wros-odin-prepare-ir 32|64 ADM_BITS on|off command|object input.ll output.bc [eh|noeh]\n";
        return 2;
    }
    llvm::StringRef width(argv[1]);
    unsigned admBits;
    llvm::StringRef mode(argv[3]);
    llvm::StringRef outputKind(argv[4]);
    if ((width != "32" && width != "64") || llvm::StringRef(argv[2]).getAsInteger(10, admBits) ||
        (mode != "on" && mode != "off") || (outputKind != "command" && outputKind != "object")) return 2;
    llvm::StringRef exceptions(argc == 8 ? argv[7] : "noeh");
    if (exceptions != "eh" && exceptions != "noeh") return 2;
    const bool eh = exceptions == "eh";
    const bool tagged = mode == "on";
    const unsigned pointerBits = width == "32" ? 32 : 64;
    if (admBits >= pointerBits || (tagged && admBits < 4)) return 2;

    llvm::LLVMContext context;
    llvm::SMDiagnostic diagnostic;
    auto parsed = llvm::parseAssemblyFileWithIndexNoUpgradeDebugInfo(
        argv[5], diagnostic, context, nullptr, [](llvm::StringRef, llvm::StringRef) { return std::nullopt; });
    auto module = std::move(parsed.Mod);
    if (!module) {
        diagnostic.print("wrodin", llvm::errs());
        return 1;
    }
    const auto target = pointerBits == 32 ? llvm::Triple::wasm32 : llvm::Triple::wasm64;
    const auto &layout = module->getDataLayout();
    if (module->getTargetTriple().getArch() != target ||
        layout.getPointerSizeInBits(0) != pointerBits || layout.getIndexSizeInBits(0) != pointerBits ||
        !module->getModuleInlineAsm().empty() || !module->ifuncs().empty() ||
        module->getModuleFlag("wasm.abi.adm.bits")) {
        llvm::errs() << "unexpected Odin target layout or module assembly\n";
        return 1;
    }
    module->addModuleFlag(llvm::Module::Error, "wasm.abi.adm.bits", admBits);
    if (outputKind == "command") {
        const auto *entry = module->getFunction("_start");
        if (!entry || entry->isDeclaration() || entry->isVarArg() ||
            !entry->arg_empty() || !entry->getReturnType()->isVoidTy()) {
            llvm::errs() << "Odin guest must define _start() -> ()\n";
            return 1;
        }
    }
    for (auto &fn : *module) {
        const auto name = fn.getName();
        // Odin's untagged allocator uses memory.size/grow. Its raw allocator
        // does not implement managed heap lifetimes for the tagged profile.
        bool plainMemory = !tagged && fn.isIntrinsic() &&
            (name.starts_with("llvm.wasm.memory.size.") || name.starts_with("llvm.wasm.memory.grow."));
        const bool exceptionIntrinsic = name.starts_with("llvm.wasm.throw") || name.starts_with("llvm.wasm.rethrow") ||
            name.starts_with("llvm.wasm.catch") || name == "llvm.wasm.get.exception" || name == "llvm.wasm.get.ehselector";
        if ((name.starts_with("llvm.wasm.") && !plainMemory && !(eh && exceptionIntrinsic)) ||
            (!eh && (fn.hasPersonalityFn() || name.starts_with("llvm.eh."))) ||
            fn.hasFnAttribute(llvm::Attribute::ReturnsTwice) ||
            fn.hasFnAttribute(llvm::Attribute::DisableSanitizerInstrumentation) ||
            fn.hasFnAttribute(llvm::Attribute::SanitizeMemTag)) {
            llvm::errs() << "unsupported Odin intrinsic or instrumentation control: " << name << "\n";
            return 1;
        }
        if (fn.isIntrinsic()) continue;
        const auto moduleAttr = fn.getFnAttribute("wasm-import-module");
        const auto binding = moduleAttr.isValid() ? moduleAttr.getValueAsString() : llvm::StringRef();
        if (fn.isDeclaration() && (binding == "wasi_snapshot_preview1" || binding == "wros.wasi-libc")) {
            const auto import = fn.getFnAttribute("wasm-import-name").getValueAsString();
            if (binding == "wasi_snapshot_preview1") {
                if (pointerBits == 64 && !import.ends_with("_wasm64"))
                    fn.addFnAttr("wasm-import-name", (import + "_wasm64").str());
            } else {
                if ((import != "malloc" && import != "calloc" && import != "realloc" && import != "free") ||
                    module->getNamedValue(import)) {
                    llvm::errs() << "invalid wasi-libc allocator binding\n";
                    return 1;
                }
                fn.setName(import);
                fn.removeFnAttr("wasm-import-module");
                fn.removeFnAttr("wasm-import-name");
            }
        }
        fn.removeFnAttr("target-cpu");
        fn.removeFnAttr("target-features");
        // Odin runs its debug IR emission before the SDK's optimization and
        // storage instrumentation. Permit the latter on every definition.
        fn.removeFnAttr(llvm::Attribute::OptimizeNone);
        for (const auto &block : fn) {
            for (const auto &instruction : block) {
                auto *call = llvm::dyn_cast<llvm::CallBase>(&instruction);
                auto *memory = llvm::dyn_cast<llvm::AnyMemIntrinsic>(&instruction);
                if ((call && call->isInlineAsm()) || instruction.getMetadata("nosanitize") ||
                    (memory && memory->isAtomic()) ||
                    llvm::isa<llvm::AtomicRMWInst, llvm::AtomicCmpXchgInst,
                              llvm::FenceInst>(instruction) ||
                    (!eh && (llvm::isa<llvm::InvokeInst, llvm::ResumeInst>(instruction) || instruction.isEHPad())) ||
                    (llvm::isa<llvm::LoadInst>(instruction) && llvm::cast<llvm::LoadInst>(instruction).isAtomic()) ||
                    (llvm::isa<llvm::StoreInst>(instruction) && llvm::cast<llvm::StoreInst>(instruction).isAtomic())) {
                    llvm::errs() << "unsupported Odin assembly, memory or exception operation\n";
                    return 1;
                }
            }
        }
        if (!eh) {
            fn.addFnAttr(llvm::Attribute::NoUnwind);
            for (auto &block : fn)
                for (auto &instruction : block)
                    if (auto *call = llvm::dyn_cast<llvm::CallBase>(&instruction))
                        call->setDoesNotThrow();
        }
        if (tagged && !fn.isDeclaration()) fn.addFnAttr(llvm::Attribute::SanitizeMemTag);
    }
    for (auto &global : module->globals()) {
        if (global.getName() == "llvm.compiler.used" || global.getName() == "llvm.used") {
            if (!knownRetention(global)) {
                llvm::errs() << "unexpected Odin runtime metadata retention\n";
                return 1;
            }
            continue;
        }
        // This frontend accepts only single-threaded commands and objects. A
        // package-local thread variable therefore has one process lifetime.
        if (global.isThreadLocal() && global.hasLocalLinkage())
            global.setThreadLocalMode(llvm::GlobalVariable::NotThreadLocal);
        // Odin's private constant type descriptors are addressed by symbols.
        // Give them the normal instrumented data layout used by other constants.
        if (global.getSection() == ".odinti" && global.hasLocalLinkage() && global.isConstant() &&
            (global.getName().starts_with("__$type_info_") || global.getName().starts_with("__$ti-") ||
             global.getName().starts_with("$enum_names-") || global.getName().starts_with("$enum_values-")))
            global.setSection("");
        if (global.isDeclaration() || global.getAddressSpace() != 0 || global.isThreadLocal() ||
            global.hasSection() || global.hasSanitizerMetadata()) {
            llvm::errs() << "unsupported Odin global storage or instrumentation control: " << global.getName() << "\n";
            return 1;
        }
        if (tagged) {
            llvm::GlobalValue::SanitizerMetadata metadata{};
            metadata.Memtag = true;
            global.setSanitizerMetadata(metadata);
            // Constant pools and mutable definitions are both part of this
            // standalone Odin module. No foreign runtime consumes their layout.
            if (global.isConstant())
                global.setMetadata("wasm.memtag.object", llvm::MDNode::get(context, {}));
        }
    }
    if (!repairDebugGlobals(*module)) {
        llvm::errs() << "invalid Odin DWARF compile-unit metadata\n";
        return 1;
    }
    return writeBitcode(*module, argv[6]);
}
