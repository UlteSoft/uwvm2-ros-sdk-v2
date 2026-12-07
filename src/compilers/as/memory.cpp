// SPDX-License-Identifier: Apache-2.0
// Lower AssemblyScript's selected memory ABI before any address optimization.
#include <charconv>
#include <iostream>
#include <set>
#include <stdexcept>
#include <string_view>
#include <unordered_map>

#include "pass.h"
#include "wasm-io.h"
#include "wasm-validator.h"
#include "wasm-traversal.h"
#include "wasm-memory-tag.h"

using namespace wasm;

namespace {

unsigned number(std::string_view arg) {
  unsigned value;
  const char* end = arg.data() + arg.size();
  auto [next, error] = std::from_chars(arg.data(), end, value);
  if (error != std::errc{} || next != end) {
    throw std::runtime_error("expected an unsigned memory parameter");
  }
  return value;
}

// An imported intrinsic has a concrete memory index, arity and address type.
// Only direct calls become instructions. Remaining uses fail module validation.
struct Intrinsic {
  Memory* memory;
  const MemoryTagOpcode* opcode;
};

struct LowerTags : PostWalker<LowerTags> {
  std::unordered_map<Name, Intrinsic> imports;

  void visitCall(Call* call) {
    auto found = imports.find(call->target);
    if (found == imports.end()) return;
    const auto& intrinsic = found->second;
    if (call->isReturn) throw std::runtime_error("unexpected tail call to a memory intrinsic");
    auto* tag = getModule()->allocator.alloc<MemoryTag>();
    tag->opcode = intrinsic.opcode->code;
    tag->indexType = intrinsic.memory->addressType;
    tag->memory = intrinsic.memory->name;
    for (auto* operand : call->operands) tag->operands.push_back(operand);
    tag->finalize();
    replaceCurrent(tag);
  }

  void run(Module& module) {
    for (const auto& func : module.functions) {
      if (!func->imported() || func->module != "wros.as.memtag") continue;
      std::string_view field = func->base.str.view();
      auto dot = field.find('.');
      if (dot == field.npos) throw std::runtime_error("missing intrinsic memory index");
      unsigned index = number(field.substr(0, dot));
      if (index >= module.memories.size() || !module.memories[index]->memtag) {
        throw std::runtime_error("the intrinsic requires an MTE-enabled memory");
      }
      Memory* memory = module.memories[index].get();
      const MemoryTagOpcode* opcode = nullptr;
      // The SDK allocator only uses value-returning lifecycle and address ops.
      for (const auto& candidate : memoryTagOpcodes) {
        if (std::string_view(candidate.spelling).substr(7) == field.substr(dot + 1)) {
          opcode = &candidate;
          break;
        }
      }
      if (!opcode || func->getNumParams() != opcode->operands ||
          func->getResults() != (opcode->returnsValue ? memory->addressType : Type(Type::none))) {
        throw std::runtime_error("unknown or mistyped memory intrinsic");
      }
      for (Type param : func->getParams()) {
        if (param != memory->addressType) throw std::runtime_error("incorrect intrinsic address width");
      }
      imports.emplace(func->name, Intrinsic{memory, opcode});
    }
    walkModule(&module);
    for (auto& [name, intrinsic] : imports) module.removeFunction(name);
  }
};

int lower(int argc, char** argv) {
  if (argc == 2 && std::string_view(argv[1]) == "--capabilities") {
    std::cout << R"({"protocol":1,"per_memory_adm":true,"managed_heap":true,"static_globals":2})" << '\n';
    return 0;
  }
  if (argc < 9) {
    throw std::runtime_error("usage: wras-memory INPUT OUTPUT --[no-]eh --[no-]memory64 --memory|--tagged-memory INDEX WIDTH ADM_BITS ...");
  }
  Module module;
  std::string_view eh = argv[3];
  if (eh != "--eh" && eh != "--no-eh") throw std::runtime_error("expected the core EH mode");
  std::string_view isa = argv[4];
  if (isa != "--memory64" && isa != "--no-memory64") throw std::runtime_error("expected the memory64 ISA mode");
  // These are asc's allowed core features plus indexed, typed memories.
  FeatureSet features(FeatureSet::Default | FeatureSet::TruncSat | FeatureSet::BulkMemory |
                      FeatureSet::BulkMemoryOpt | FeatureSet::MultiMemory);
  features.setExceptionHandling(eh == "--eh");
  features.setMemory64(isa == "--memory64");
  module.features = features;
  ModuleReader reader;
  reader.readBinary(argv[1], module);
  std::set<unsigned> selected;
  module.features = features;
  for (int i = 5; i < argc;) {
    std::string_view mode = argv[i++];
    bool tagged = mode == "--tagged-memory";
    if ((!tagged && mode != "--memory") || argc - i < 3) {
      throw std::runtime_error("expected --memory INDEX WIDTH ADM_BITS");
    }
    unsigned index = number(argv[i++]);
    unsigned width = number(argv[i++]);
    unsigned ignored = number(argv[i++]);
    if (index >= module.memories.size() || !selected.insert(index).second) {
      throw std::runtime_error("invalid or duplicate memory index");
    }
    Memory& owner = *module.memories[index];
    if (width != (owner.is64() ? 64u : 32u) || ignored >= width || (tagged && ignored < 4) ||
        owner.memtag || owner.admBits) {
      throw std::runtime_error("memory layout differs from the frontend declaration");
    }
    if (ignored) owner.admBits = uint8_t(ignored);
    owner.memtag = tagged;
  }
  LowerTags().run(module);
  if (!WasmValidator().validate(module)) throw std::runtime_error("invalid AssemblyScript memory ABI");
  // Run address optimizations only after every access has its actual memory
  // owner and every tag operation has its native side-effect information.
  PassRunner passes(&module);
  passes.options.optimizeLevel = 3;
  passes.addDefaultOptimizationPasses();
  passes.run();
  if (!WasmValidator().validate(module)) throw std::runtime_error("invalid lowered module");
  ModuleWriter writer(passes.options);
  writer.writeBinary(module, argv[2]);
  return 0;
}

} // namespace

int main(int argc, char** argv) {
  try {
    return lower(argc, argv);
  } catch (const std::exception& error) {
    std::cerr << "wras-memory: " << error.what() << '\n';
    return 1;
  }
}
