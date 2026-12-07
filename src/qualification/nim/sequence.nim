proc puts(s: cstring): cint {.importc, header: "<stdio.h>".}

{.emit: """
static int wros_nim_verify_storage(const void *ptr) {
#if __has_feature(memtag_heap)
  return __builtin_wasm_memtag_extract(0, ptr) != 0;
#else
  return ptr != 0;
#endif
}
""".}

proc verifyStorage(p: pointer): cint {.importc: "wros_nim_verify_storage", nodecl.}

proc sum(values: openArray[int]): int {.noinline.} =
  for value in values:
    result += value

proc checkedValue(value: int): int {.noinline.} =
  if value == 9:
    raise newException(ValueError, "validated Nim exception")
  result = value

proc run() =
  var caught = false
  try:
    discard checkedValue(9)
  except ValueError:
    caught = true
  doAssert caught
  var values = newSeq[int](12)
  for i in 0 ..< values.len:
    values[i] = i * i
  doAssert verifyStorage(unsafeAddr values[0]) != 0
  doAssert sum(values) == 506
  discard puts("WROS Nim sequence sum=506")

run()
