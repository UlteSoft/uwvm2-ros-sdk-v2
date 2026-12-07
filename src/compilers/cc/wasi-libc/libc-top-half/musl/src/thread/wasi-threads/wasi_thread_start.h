/* The wasm64 thread-spawn i32 carries the memory-zero record offset and
 * its four-bit logical tag in the low bits left free by alignment. */
#define WASI_THREAD_START_ALIGNMENT 16
#define WASI_THREAD_START_TAG_MASK 15
