/** @file
 * @brief Mark every supported Zig storage definition for the WasmMTE backend.
 * @details The driver supplies fresh IR from the pinned frontend. Reject
 * native code, optional target intrinsics and unchecked instrumentation controls.
 */
#include <llvm/Bitcode/BitcodeWriter.h>
#include <llvm/IR/Attributes.h>
#include <llvm/IR/GlobalAlias.h>
#include <llvm/IR/Instructions.h>
#include <llvm/IR/IntrinsicInst.h>
#include <llvm/IR/LLVMContext.h>
#include <llvm/IR/Module.h>
#include <llvm/IR/Verifier.h>
#include <llvm/IRReader/IRReader.h>
#include <llvm/Support/SourceMgr.h>
#include <llvm/Support/raw_ostream.h>

int main(int argc, char **argv) {
    if (argc != 8) {
        llvm::errs() << "usage: wros-zig-mte 32|64 ADM_BITS on|off threads|single wasi|freestanding input.bc output.bc\n";
        return 2;
    }
    llvm::StringRef width(argv[1]);
    unsigned admBits;
    llvm::StringRef mode(argv[3]);
    llvm::StringRef threading(argv[4]);
    llvm::StringRef execution(argv[5]);
    if ((width != "32" && width != "64") || llvm::StringRef(argv[2]).getAsInteger(10, admBits) ||
        (mode != "on" && mode != "off") || (threading != "threads" && threading != "single") ||
        (execution != "wasi" && execution != "freestanding")) return 2;
    const bool tagged = mode == "on";
    const bool threads = threading == "threads";
    const unsigned pointerBits = width == "32" ? 32 : 64;
    if (admBits >= pointerBits || (tagged && admBits < 4)) return 2;

    llvm::LLVMContext context;
    llvm::SMDiagnostic diagnostic;
    auto module = llvm::parseIRFile(argv[6], diagnostic, context);
    if (!module) {
        diagnostic.print("wrzig", llvm::errs());
        return 1;
    }
    const auto expected = pointerBits == 32 ? llvm::Triple::wasm32 : llvm::Triple::wasm64;
    const auto &triple = module->getTargetTriple();
    const auto &layout = module->getDataLayout();
    if (triple.getArch() != expected || triple.isOSWASI() != (execution == "wasi") ||
        layout.getPointerSizeInBits() != pointerBits || layout.getIndexSizeInBits(0) != pointerBits ||
        !module->getModuleInlineAsm().empty() || !module->ifuncs().empty() ||
        module->getModuleFlag("wasm.abi.adm.bits")) {
        llvm::errs() << "unexpected Zig target layout or module assembly\n";
        return 1;
    }
    module->addModuleFlag(llvm::Module::Error, "wasm.abi.adm.bits", admBits);
    for (auto &fn : *module) {
        const auto name = fn.getName();
        const bool rawMemory = fn.isIntrinsic() &&
            (name.starts_with("llvm.wasm.memory.size.") || name.starts_with("llvm.wasm.memory.grow."));
        if ((name.starts_with("llvm.wasm.") && !rawMemory) || fn.hasPersonalityFn() ||
            fn.hasFnAttribute(llvm::Attribute::DisableSanitizerInstrumentation) ||
            fn.hasFnAttribute(llvm::Attribute::SanitizeMemTag)) {
            llvm::errs() << "unsupported Zig intrinsic or instrumentation control in " << fn.getName() << '\n';
            return 1;
        }
        if (fn.isIntrinsic()) continue;
        fn.removeFnAttr("target-cpu");
        fn.removeFnAttr("target-features");
        // Zig emits Preview 1 names for both pointer widths. WROS dispatches
        // memory64 Preview 1 to explicitly distinct entry points.
        auto importModule = fn.getFnAttribute("wasm-import-module");
        auto importName = fn.getFnAttribute("wasm-import-name");
        if (pointerBits == 64 && importModule.isStringAttribute() &&
            importModule.getValueAsString() == "wasi_snapshot_preview1") {
            const auto entry = importName.isStringAttribute() ? importName.getValueAsString() : name;
            if (!entry.ends_with("_wasm64"))
                fn.addFnAttr("wasm-import-name", (entry + "_wasm64").str());
        }
        // Zig runs its debug IR emission before the SDK's optimization and
        // storage instrumentation. Permit the latter on every definition.
        fn.removeFnAttr(llvm::Attribute::OptimizeNone);
        for (const auto &block : fn) {
            for (const auto &instruction : block) {
                auto *call = llvm::dyn_cast<llvm::CallBase>(&instruction);
                const auto *memory = llvm::dyn_cast<llvm::AnyMemIntrinsic>(&instruction);
                // ReleaseSafe uses single-thread atomic bookkeeping on its panic path.
                // The Wasm backend lowers these operations when atomics are disabled.
                const auto scope = llvm::getAtomicSyncScopeID(&instruction);
                if ((call && call->isInlineAsm()) || instruction.getMetadata("nosanitize") ||
                    instruction.isEHPad() || llvm::isa<llvm::InvokeInst, llvm::ResumeInst>(instruction) ||
                    (!threads && ((scope && *scope != llvm::SyncScope::SingleThread) ||
                                  (memory && memory->isAtomic())))) {
                    llvm::errs() << "unsupported Zig operation in " << name << ": " << instruction << '\n';
                    return 1;
                }
            }
        }
        if (tagged && !fn.isDeclaration()) fn.addFnAttr(llvm::Attribute::SanitizeMemTag);
    }
    for (auto &global : module->globals()) {
        if (global.getAddressSpace() != 0 || (global.isThreadLocal() && !threads) ||
            global.hasSection() || global.hasSanitizerMetadata()) {
            llvm::errs() << "unsupported Zig global storage or instrumentation control for " << global.getName() << '\n';
            return 1;
        }
        if (tagged && !global.isDeclaration()) {
            llvm::GlobalValue::SanitizerMetadata metadata{};
            metadata.Memtag = true;
            global.setSanitizerMetadata(metadata);
            // Constant pools and mutable definitions are both part of this
            // standalone Zig module. No foreign runtime consumes their layout.
            if (global.isConstant())
                global.setMetadata("wasm.memtag.object", llvm::MDNode::get(context, {}));
        }
    }
    if (execution == "freestanding") {
        const auto *symbol = module->getNamedValue("_start");
        if (const auto *alias = llvm::dyn_cast_if_present<llvm::GlobalAlias>(symbol))
            symbol = alias->getAliaseeObject();
        const auto *entry = llvm::dyn_cast_if_present<llvm::Function>(symbol);
        if (!entry || entry->isDeclaration() || !entry->getReturnType()->isVoidTy() ||
            !entry->arg_empty() || entry->isVarArg()) {
            llvm::errs() << "expected an exported _start() void definition\n";
            return 1;
        }
    }
    if (llvm::verifyModule(*module, &llvm::errs())) return 1;
    std::error_code error;
    llvm::raw_fd_ostream output(argv[7], error);
    if (error) {
        llvm::errs() << error.message() << '\n';
        return 1;
    }
    llvm::WriteBitcodeToFile(*module, output);
    output.close();
    return output.has_error() ? 1 : 0;
}
