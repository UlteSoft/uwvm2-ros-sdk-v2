import std/typedthreads

proc puts(s: cstring): cint {.importc, header: "<stdio.h>".}

{.emit: """
static int wros_nim_verify_storage(const void *ptr) {
#if __has_feature(memtag_stack)
  return __builtin_wasm_memtag_extract(0, ptr) != 0;
#else
  return ptr != 0;
#endif
}
""".}

proc verifyStorage(p: pointer): cint {.importc: "wros_nim_verify_storage", nodecl.}

proc checkedValue(value: int): int {.noinline.} =
  if value == 9:
    raise newException(ValueError, "validated Nim exception")
  result = value

proc worker(value: ptr int) {.thread.} =
  try:
    discard checkedValue(value[])
  except ValueError:
    value[] = value[] * value[] + 1

proc run() =
  var value = 9
  doAssert verifyStorage(addr value) != 0
  var thread: Thread[ptr int]
  createThread(thread, worker, addr value)
  joinThread(thread)
  doAssert value == 82
  discard puts("WROS Nim thread result=82")

run()
