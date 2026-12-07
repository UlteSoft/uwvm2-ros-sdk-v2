/** @file mark_mte.cpp
 * @brief Attach the WasmMTE function and global attributes to Flang IR.
 * @details Run before optimization, using the same LLVM API revision as
 * the final Wasm code generator. LLVM's own passes determine safe tag
 * elisions. Refuse unrelated triples, widths and user-provided inline asm.
 */
#include <llvm/Bitcode/BitcodeWriter.h>
#include <llvm/IR/Attributes.h>
#include <llvm/IR/Function.h>
#include <llvm/IR/GlobalVariable.h>
#include <llvm/IR/IRBuilder.h>
#include <llvm/IR/LLVMContext.h>
#include <llvm/IR/Instructions.h>
#include <llvm/IR/Intrinsics.h>
#include <llvm/IR/Module.h>
#include <llvm/IR/Verifier.h>
#include <llvm/IRReader/IRReader.h>
#include <llvm/Support/FileSystem.h>
#include <llvm/Support/SourceMgr.h>
#include <llvm/Support/raw_ostream.h>
#include <llvm/TargetParser/Triple.h>
#include <charconv>
#include <string>
#include <string_view>

#include "llvm-project/flang/include/flang/Runtime/wros-wasm-abi.h"

/// @brief Select a checked runtime bridge when Flang models the bounds using
/// its host's 64-bit subscript type and the guest C descriptor stores 32 bits.
static bool selectDescriptorBounds(llvm::Module &module, unsigned pointerBits) {
    for (const char *name : {"_FortranAPointerSetBounds", "_FortranAAllocatableSetBounds"}) {
        auto *function = module.getFunction(name);
        if (!function) continue;
        auto *type = function->getFunctionType();
        if (!function->isDeclaration() || type->isVarArg() || !type->getReturnType()->isVoidTy() ||
            type->getNumParams() != 4 || !type->getParamType(0)->isPointerTy() ||
            type->getParamType(0)->getPointerAddressSpace() != 0 ||
            !type->getParamType(1)->isIntegerTy(32) ||
            type->getParamType(2) != type->getParamType(3)) return false;
        if (type->getParamType(2)->isIntegerTy(pointerBits)) continue;
        if (pointerBits != 32 || !type->getParamType(2)->isIntegerTy(64)) return false;
        const std::string bridge = std::string{name} + "I64";
        if (module.getNamedValue(bridge)) return false;
        function->setName(bridge);
    }
    return true;
}

static llvm::Value *checkedCast(llvm::IRBuilder<> &builder, llvm::Value *value,
                               llvm::Type *type, bool signExtend) {
    llvm::Value *converted = builder.CreateIntCast(value, type, signExtend);
    if (value->getType()->getIntegerBitWidth() <= type->getIntegerBitWidth())
        return converted;
    auto *function = builder.GetInsertBlock()->getParent();
    auto *fits = llvm::BasicBlock::Create(builder.getContext(), "size.fits", function);
    auto *overflow = llvm::BasicBlock::Create(builder.getContext(), "size.overflow", function);
    auto *restored = builder.CreateIntCast(converted, value->getType(), signExtend);
    builder.CreateCondBr(builder.CreateICmpEQ(value, restored), fits, overflow);
    builder.SetInsertPoint(overflow);
    builder.CreateIntrinsic(llvm::Intrinsic::trap, llvm::ArrayRef<llvm::Value *>{});
    builder.CreateUnreachable();
    builder.SetInsertPoint(fits);
    return converted;
}

// The frontend represents size-valued arguments using its 64-bit call model.
// Build checked local wrappers where a WASIp1 C entry has a different width.
static bool selectRuntimeABI(llvm::Module &module, unsigned pointerBits) {
    using Fortran::runtime::WasmABIResult;
    auto &context = module.getContext();
    auto *width = llvm::IntegerType::get(context, pointerBits);
    const auto isSize = [](llvm::Type *type) {
        return type->isIntegerTy(32) || type->isIntegerTy(64);
    };
    for (const auto &entry : Fortran::runtime::wasmABI) {
        auto *source = module.getFunction(llvm::StringRef(entry.name));
        if (!source) continue;
        const auto parameters = entry.unsignedParameters | entry.signedParameters;
        if (!source->isDeclaration() || source->isVarArg()
            || source->arg_size() >= 32 || (parameters >> source->arg_size()))
            return false;
        auto *oldType = source->getFunctionType();
        llvm::SmallVector<llvm::Type *, 8> types(oldType->params());
        for (unsigned index = 0; index < types.size(); ++index) {
            if (parameters & (1u << index)) {
                if (!isSize(types[index])) return false;
                types[index] = width;
            }
        }
        auto *oldResult = oldType->getReturnType();
        llvm::Type *result = oldResult;
        if (entry.result != WasmABIResult::Fixed) {
            if (!isSize(oldResult)) return false;
            result = width;
        }
        auto *runtimeType = llvm::FunctionType::get(result, types, false);
        if (runtimeType == oldType) continue;
        if (source->use_empty()) {
            source->eraseFromParent();
            continue;
        }
        auto *runtime = llvm::Function::Create(
            runtimeType, llvm::GlobalValue::ExternalLinkage, "", module);
        runtime->takeName(source);
        runtime->setCallingConv(source->getCallingConv());
        source->setName(llvm::Twine("wros.size.") + runtime->getName());
        source->setLinkage(llvm::GlobalValue::InternalLinkage);
        // Flang attaches a declaration DISubprogram to runtime symbols. The
        // generated wrapper has no source definition, so retain debug info
        // only on the actual declaration.
        runtime->setSubprogram(source->getSubprogram());
        source->setSubprogram(nullptr);
        llvm::IRBuilder<> builder(llvm::BasicBlock::Create(context, "entry", source));
        llvm::SmallVector<llvm::Value *, 8> values;
        for (auto &arg : source->args()) {
            unsigned index = arg.getArgNo();
            values.push_back(arg.getType() == types[index] ? &arg
                : checkedCast(builder, &arg, types[index], entry.signedParameters & (1u << index)));
        }
        auto *call = builder.CreateCall(runtime, values);
        call->setCallingConv(runtime->getCallingConv());
        if (oldResult->isVoidTy())
            builder.CreateRetVoid();
        else
            builder.CreateRet(result == oldResult ? call
                : checkedCast(builder, call, oldResult, entry.result == WasmABIResult::Signed));
    }
    return true;
}

// Flang chooses the lround overload by the Fortran result kind. The Wasm
// libc symbol returns C long, whose width is fixed by the guest ABI.
static void selectRoundingABI(llvm::Module &module, unsigned pointerBits) {
    llvm::SmallVector<llvm::CallInst *, 8> mismatches;
    for (auto &function : module)
        for (auto &block : function)
            for (auto &instruction : block) {
                auto *call = llvm::dyn_cast<llvm::CallInst>(&instruction);
                if (!call || call->getType()->isIntegerTy(pointerBits)) continue;
                const auto *callee = call->getCalledFunction();
                if (callee && callee->getIntrinsicID() == llvm::Intrinsic::lround)
                    mismatches.push_back(call);
            }
    for (auto *call : mismatches) {
        llvm::IRBuilder<> builder(call);
        builder.SetCurrentDebugLocation(call->getDebugLoc());
        auto *argument = call->getArgOperand(0);
        auto *rounded = builder.CreateIntrinsic(llvm::Intrinsic::llround,
                                                 {builder.getInt64Ty(), argument->getType()}, {argument});
        call->replaceAllUsesWith(builder.CreateIntCast(rounded, call->getType(), true));
        call->eraseFromParent();
    }
}

// Flang emits a three-argument main. The WASIp1 command CRT initializes argc
// and argv through a two-argument C main, which supplies environ separately.
static bool selectCommandEntry(llvm::Module &module) {
    const auto *program = module.getFunction("_QQmain");
    if (!program || program->isDeclaration()) return true;
    auto *main = module.getFunction("main");
    if (!main || main->isDeclaration() || main->isVarArg()
        || !main->getReturnType()->isIntegerTy(32) || main->arg_size() != 3
        || !main->getArg(0)->getType()->isIntegerTy(32)
        || !main->getArg(1)->getType()->isPointerTy()
        || !main->getArg(2)->getType()->isPointerTy()
        || module.getNamedValue("__wros_flang_main")) return false;
    main->setName("__wros_flang_main");
    return true;
}

int main(int argc, char **argv) {
    if (argc != 7) return 2;
    std::string_view width{argv[1]};
    if (width != "32" && width != "64") return 2;
    const unsigned pointerBits = width == "32" ? 32 : 64;
    const std::string_view adm{argv[2]};
    unsigned admBits{};
    const auto parsed = std::from_chars(adm.begin(), adm.end(), admBits);
    if (parsed.ec != std::errc{} || parsed.ptr != adm.end() || admBits >= pointerBits) return 2;
    const std::string_view mode{argv[3]};
    if (mode != "on" && mode != "off") return 2;
    const bool enabled = mode == "on";
    if (enabled && admBits < 4) return 2;
    const std::string_view exceptions{argv[4]};
    if (exceptions != "eh" && exceptions != "noeh") return 2;
    llvm::LLVMContext context;
    llvm::SMDiagnostic diagnostic;
    auto module = llvm::parseIRFile(argv[5], diagnostic, context);
    if (!module) {
        diagnostic.print("wrf", llvm::errs());
        return 1;
    }
    const auto &triple = module->getTargetTriple();
    const auto expected = width == "32" ? "wasm32-unknown-wasip1" : "wasm64-unknown-wasip1";
    if (triple.str() != expected || module->getDataLayout().getPointerSizeInBits() != pointerBits
        || !module->getModuleInlineAsm().empty() || module->getModuleFlag("wasm.abi.adm.bits")) {
        llvm::errs() << "unexpected Flang target layout or module assembly\n";
        return 1;
    }
    module->addModuleFlag(llvm::Module::Error, "wasm.abi.adm.bits", admBits);
    if (!selectDescriptorBounds(*module, pointerBits) || !selectRuntimeABI(*module, pointerBits)) {
        llvm::errs() << "unsupported Flang runtime ABI\n";
        return 1;
    }
    selectRoundingABI(*module, pointerBits);
    if (!selectCommandEntry(*module)) {
        llvm::errs() << "unsupported Flang PROGRAM entry signature\n";
        return 1;
    }
    // Only compiler-generated IR can enter this stage. Enforce the same
    // import boundary. Respect explicit function attributes, global sanitizer
    // metadata and instruction metadata produced by the language frontend.
    for (auto &fn : *module) {
        if (fn.getName().starts_with("llvm.wasm.")
            || fn.hasFnAttribute("wasm-import-module") || fn.hasFnAttribute("wasm-import-name")) {
            llvm::errs() << "unsupported target intrinsic or import override\n";
            return 1;
        }
        for (const auto &block : fn) {
            for (const auto &instruction : block) {
                const auto *call = llvm::dyn_cast<llvm::CallBase>(&instruction);
                if (call && call->isInlineAsm()) {
                    llvm::errs() << "inline assembly in Flang IR\n";
                    return 1;
                }
            }
        }
        if (enabled && !fn.isDeclaration() && !fn.hasFnAttribute(llvm::Attribute::DisableSanitizerInstrumentation))
            fn.addFnAttr(llvm::Attribute::SanitizeMemTag);
        // This profile rejects exception handling and native SjLj throughout
        // the linked guest. Preserve the frontend's nounwind contract for MTE.
        if (exceptions == "noeh")
            fn.addFnAttr(llvm::Attribute::NoUnwind);
    }
    for (auto &global : module->globals()) {
        if (global.getName().starts_with("llvm.")) continue;
        llvm::GlobalValue::SanitizerMetadata meta{};
        if (global.hasSanitizerMetadata()) meta = global.getSanitizerMetadata();
        // LLVM's setNoSanitizeMetadata() sets both exclusion bits. ASan's
        // dynamic-initializer flag or a single address-sanitizer exclusion
        // on a mutable definition says nothing about its WasmMTE policy.
        const bool eligibleConst = global.isConstant() && !global.isDeclaration() &&
            !global.hasSection() && !global.isThreadLocal() &&
            !meta.Memtag && !(meta.NoAddress && meta.NoHWAddress);
        const bool addToMutable = !global.isConstant() && !global.isDeclaration()
            && !meta.Memtag && !(meta.NoAddress && meta.NoHWAddress);
        if (enabled && (!global.hasSanitizerMetadata() || addToMutable || eligibleConst)) {
            meta.Memtag = true;
            global.setSanitizerMetadata(meta);
            if (global.isConstant() && !global.isDeclaration() && !global.hasSection())
                global.setMetadata("wasm.memtag.object", llvm::MDNode::get(context, {}));
        }
    }
    if (llvm::verifyModule(*module, &llvm::errs())) return 1;
    std::error_code error;
    llvm::raw_fd_ostream result(argv[6], error, llvm::sys::fs::OF_None);
    if (error) {
        llvm::errs() << error.message() << "\n";
        return 1;
    }
    llvm::WriteBitcodeToFile(*module, result);
    result.close();
    return result.has_error() ? 1 : 0;
}
