## Measures the unmodified Zippy and Checksums libraries against deterministic inputs.
import zippy
import checksums/sha2
import std/json

{.emit: """
#include <stdio.h>
#include <time.h>
static NU64 benchmark_now(void) {
  struct timespec sample;
  if (clock_gettime(CLOCK_MONOTONIC, &sample) != 0)
    __builtin_trap();
  return (NU64)sample.tv_sec * 1000000000 + (NU64)sample.tv_nsec;
}
static void benchmark_report(const char *label, NU64 value, NU64 elapsed) {
  printf("%s value=%llu ns=%llu\n", label, (unsigned long long)value,
         (unsigned long long)elapsed);
}
""".}

proc now(): uint64 {.importc: "benchmark_now", nodecl.}
proc report(label: cstring, value, elapsed: uint64) {.importc: "benchmark_report", nodecl.}

proc main() =
  var data = newString(65536)
  for i in 0 ..< data.len:
    data[i] = char((i * 17 xor (i div 33) * 131) and 255)

  var start = now()
  var hashValue = 0'u64
  var hashed = data
  for i in 0 ..< 96:
    hashed[0] = char(i)
    let digest = secureHash(Sha_256, hashed)
    for b in digest:
      hashValue = hashValue * 131'u64 + uint64(ord(b))
  report("checksums-sha256", hashValue, now() - start)

  let packed = compress(data, BestSpeed, dfZlib)
  doAssert uncompress(packed, dfZlib) == data
  start = now()
  var inflated = 0'u64
  for i in 0 ..< 192:
    let decoded = uncompress(packed, dfZlib)
    inflated += uint64(decoded.len + ord(decoded[(i * 521) mod data.len]))
  report("zippy-inflate", inflated, now() - start)

  start = now()
  var deflated = 0'u64
  for i in 0 ..< 96:
    let encoded = compress(data, BestSpeed, dfZlib)
    deflated += uint64(encoded.len + ord(encoded[(i * 521) mod encoded.len]))
  report("zippy-deflate", deflated, now() - start)

  var corpus = "["
  for i in 0 ..< 256:
    if i > 0:
      corpus.add ","
    corpus.add("{\"id\":" & $i & ",\"name\":\"row-" & $i & "\",\"active\":true}")
  corpus.add "]"
  start = now()
  var sum = 0'u64
  for i in 0 ..< 240:
    let parsed = parseJson(corpus)
    sum += uint64(parsed.len + int(parsed[i mod parsed.len]["id"].getInt()))
  report("nim-stdlib-json", sum, now() - start)

for sample in 0 ..< 6:
  main()
