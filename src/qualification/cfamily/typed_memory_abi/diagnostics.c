#if defined(WRONG_PRIMARY)
#if __SIZEOF_POINTER__ == 4
typedef unsigned wasm64(0) *invalid_primary;
#else
typedef unsigned wasm32(0) *invalid_primary;
#endif
#elif defined(DYNAMIC_INDEX)
unsigned runtime_index(unsigned i) { return __builtin_wasm_memory_size32(i); }
#elif defined(IMPLICIT_OWNER)
typedef unsigned wasm32(1) *first;
typedef unsigned wasm32(2) *second;
first implicit_owner(second p) { return p; }
#elif defined(MISSING_OWNER)
__attribute__((export_name("read"))) unsigned read_missing(const unsigned wasm32(1) *p) {
    return *p;
}
#elif defined(UNTAGGED_OWNER)
__builtin_wasm_memory_define(1, 64, 16, 0, 1, 2, "untagged");
__attribute__((export_name("extract"))) unsigned long long extract(const unsigned wasm64_adm16(1) *p) {
    return __builtin_wasm_memtag_pointer_extract(p);
}
#elif defined(SIGNATURE_BITS)
#include <stdint.h>
#if SIGNATURE_BITS == 32
typedef uint32_t carrier;
#else
typedef uint64_t carrier;
#endif
__attribute__((import_module("app.signature"), import_name("native_pointer")))
carrier native_call(uint32_t value);
__attribute__((export_name("_start"))) void check_signature(void) {
    (void)native_call(1);
}
#endif
