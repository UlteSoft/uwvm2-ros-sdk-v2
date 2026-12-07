// SPDX-License-Identifier: Apache-2.0
#ifndef wasm_memory_tag_h
#define wasm_memory_tag_h

#include <cstdint>

namespace wasm {

// WROS FF-prefixed instructions. Each operand and each value result has the
// selected memory's index type. Only registered opcodes take a memory index.
struct MemoryTagOpcode {
  uint32_t code;
  const char* spelling;
  uint8_t operands;
  bool returnsValue;
};
inline constexpr MemoryTagOpcode memoryTagOpcodes[] = {
  {0x01010020u, "memtag.status", 0, true},
  {0x01010021u, "memtag.extract", 1, true},
  {0x01010022u, "memtag.insert", 2, true},
  {0x01010023u, "memtag.tagbits", 0, true},
  {0x01010024u, "memtag.startbit", 0, true},
  {0x01010025u, "memtag.copy", 2, true},
  {0x01010026u, "memtag.sub", 2, true},
  {0x01010027u, "memtag.load", 1, true},
  {0x01010028u, "memtag.untag", 1, true},
  {0x01010029u, "memtag.untagstore", 2, true},
  {0x0101002au, "memtag.untagstorez", 2, true},
  {0x0101002bu, "memtag.store", 2, false},
  {0x0101002cu, "memtag.storez", 2, false},
  {0x0101002du, "memtag.random", 1, true},
  {0x0101002eu, "memtag.randomstore", 2, true},
  {0x0101002fu, "memtag.randomstorez", 2, true},
  {0x01010036u, "memtag.hint", 3, true},
  {0x01010037u, "memtag.hintstore", 4, true},
  {0x01010038u, "memtag.hintstorez", 4, true},
  {0x01010040u, "memtag.claim", 2, true},
  {0x01010041u, "memtag.claimz", 2, true},
  {0x01010042u, "memtag.reserve", 2, true},
  {0x01010043u, "memtag.activate", 2, true},
  {0x01010044u, "memtag.release", 2, true},
};
inline const MemoryTagOpcode* lookupMemoryTag(uint32_t code) {
  for (const auto& op : memoryTagOpcodes) {
    if (op.code == code) {
      return &op;
    }
  }
  return nullptr;
}

} // namespace wasm
#endif
