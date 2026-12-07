// Apply the Wasm target policy to the linked TinyGo program before object
// generation. The backend lowers these sanitizer attributes into operations.
#include "llvm/Bitcode/BitcodeWriter.h"
#include "llvm/Config/llvm-config.h"
#include "llvm/IR/Constants.h"
#include "llvm/IR/DerivedTypes.h"
#include "llvm/IR/Function.h"
#include "llvm/IR/Instructions.h"
#include "llvm/IR/LLVMContext.h"
#include "llvm/IR/Module.h"
#include "llvm/IR/Verifier.h"
#include "llvm/IRReader/IRReader.h"
#include "llvm/Support/SourceMgr.h"
#include "llvm/Support/raw_ostream.h"
#include "llvm/TargetParser/Triple.h"

static bool isSdkWasiNoUnwind(const llvm::Function &fn) {
    if (!fn.isDeclaration() || fn.getCallingConv() != llvm::CallingConv::C ||
        fn.hasFnAttribute("wasm-import-module"))
        return false;

    auto name = fn.getName();
    auto import = fn.getFnAttribute("wasm-import-name");
    if (!import.isStringAttribute() || import.getValueAsString() != name)
        return false;

    auto &context = fn.getContext();
    auto *type = fn.getFunctionType();
    if (name == "__wasm_call_ctors") {
        // LLD synthesizes the call from the bundled C runtime and backend
        // initializers. A frontend-supplied constructor list can add calls
        // outside that contract.
        return !fn.getParent()->getNamedGlobal("llvm.global_ctors") &&
               type == llvm::FunctionType::get(llvm::Type::getVoidTy(context), false);
    }

    // The bundled wasi-libc wrappers call Preview 1 and return an errno.
    auto *pointer = llvm::PointerType::getUnqual(context);
    auto *error = llvm::Type::getInt16Ty(context);
    if (name == "__wasi_args_get" || name == "__wasi_args_sizes_get")
        return type == llvm::FunctionType::get(error, {pointer, pointer}, false);
    if (name == "__wasi_clock_time_get")
        return type == llvm::FunctionType::get(
            error, {llvm::Type::getInt32Ty(context), llvm::Type::getInt64Ty(context), pointer}, false);
    return false;
}

int main(int argc, char **argv) {
    const bool sdk_runtime = argc == 7 && llvm::StringRef(argv[6]) == "--sdk-wasi-runtime";
    if (argc != 6 && !sdk_runtime) return 2;
    unsigned width, adm;
    if (llvm::StringRef(argv[1]).getAsInteger(10, width) || (width != 32 && width != 64) ||
        llvm::StringRef(argv[2]).getAsInteger(10, adm) || adm >= width) return 2;
    llvm::StringRef mode(argv[3]);
    if (mode != "--mte" && mode != "--no-mte") return 2;
    const bool tagged = mode == "--mte";
    if (tagged && adm < 4) {
        llvm::errs() << "WasmMTE requires at least four ADM ignored bits\n";
        return 2;
    }
    llvm::LLVMContext context;
    llvm::SMDiagnostic error;
    auto module = llvm::parseIRFile(argv[4], error, context);
    if (!module) {
        error.print(argv[0], llvm::errs());
        return 1;
    }
    const llvm::Triple input_triple(module->getTargetTriple());
    if (!input_triple.isWasm() ||
        input_triple.isArch64Bit() != (width == 64) ||
        module->getDataLayout().getPointerSizeInBits() != width ||
        !module->getModuleInlineAsm().empty()) {
        llvm::errs() << "expected TinyGo WebAssembly bitcode of the selected pointer width without module assembly\n";
        return 1;
    }
    const llvm::Triple target(width == 32 ? "wasm32-unknown-wasip1" : "wasm64-unknown-wasip1");
#if LLVM_VERSION_MAJOR < 23
    module->setTargetTriple(target.getTriple());
#else
    module->setTargetTriple(target);
#endif
    if (auto *existing = module->getModuleFlag("wasm.abi.adm.bits")) {
        auto *bits = llvm::mdconst::dyn_extract<llvm::ConstantInt>(existing);
        if (!bits || bits->getZExtValue() != adm) {
            llvm::errs() << "TinyGo bitcode has a conflicting primary-memory ABI\n";
            return 1;
        }
    } else {
        module->addModuleFlag(llvm::Module::Error, "wasm.abi.adm.bits", adm);
    }
    for (auto &fn : *module) {
        if (fn.isIntrinsic()) continue;
        fn.removeFnAttr("target-cpu");
        fn.removeFnAttr("target-features");
        if (tagged && sdk_runtime && isSdkWasiNoUnwind(fn))
            fn.addFnAttr(llvm::Attribute::NoUnwind);
        if (fn.isDeclaration()) continue;
        for (auto &block : fn) {
            for (auto &instruction : block) {
                auto *call = llvm::dyn_cast<llvm::CallBase>(&instruction);
                if (call && call->isInlineAsm()) {
                    llvm::errs() << "cannot lower TinyGo inline assembly in " << fn.getName() << "\n";
                    return 1;
                }
            }
        }
        if (tagged) fn.addFnAttr(llvm::Attribute::SanitizeMemTag);
        else fn.removeFnAttr(llvm::Attribute::SanitizeMemTag);
    }
    for (auto &global : module->globals()) {
        if (global.isDeclaration() || global.getName().starts_with("llvm.")) continue;
        if (global.isConstant() && (global.hasSection() || global.isThreadLocal())) continue;
        auto metadata = global.hasSanitizerMetadata() ? global.getSanitizerMetadata()
                                                     : llvm::GlobalValue::SanitizerMetadata{};
        metadata.Memtag = tagged;
        global.setSanitizerMetadata(metadata);
        if (tagged && global.isConstant())
            global.setMetadata("wasm.memtag.object", llvm::MDNode::get(context, {}));
    }
    if (llvm::verifyModule(*module, &llvm::errs())) return 1;
    std::error_code ec;
    llvm::raw_fd_ostream output(argv[5], ec);
    if (ec) {
        llvm::errs() << ec.message() << "\n";
        return 1;
    }
    llvm::WriteBitcodeToFile(*module, output);
    output.close();
    if (output.has_error()) {
        output.clear_error();
        return 1;
    }
    return 0;
}
