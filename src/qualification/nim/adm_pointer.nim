# Exercise Nim loads, stores and pointer offsets against the selected primary memory.
{.emit: """
static void *wros_probe_address(void *address) {
#if __has_feature(memtag_stack)
  if (!__builtin_wasm_memtag_extract(0, address))
    __builtin_trap();
  return address;
#elif __wasm_adm_bits__ > 0
  volatile NU bits = (NU)address | ((NU)1 << (sizeof(NU) * 8 - 1));
  return (void *)bits;
#else
  return address;
#endif
}
""".}

proc testAddress(address: pointer): pointer {.importc: "wros_probe_address", nodecl.}

proc sumAndUpdate(p: ptr UncheckedArray[uint32], index: int): uint32 {.noinline.} =
  let previous = p[index]
  p[index + 1] = previous + 11
  result = previous + p[index + 1]

proc start() {.exportc: "_start".} =
  var values = [1'u32, 37, 0, 4]
  let p = cast[ptr UncheckedArray[uint32]](testAddress(addr values[0]))
  let sum = sumAndUpdate(p, 1)
  if sum != 85 or values[2] != 48:
    {.emit: "__builtin_trap();".}
