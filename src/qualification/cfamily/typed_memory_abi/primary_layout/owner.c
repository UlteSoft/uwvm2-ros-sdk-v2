/* The peers import this secondary memory as their own memory zero. */
__builtin_wasm_memory_define(1, 64, 16, 1, 128, 132, "storage");

unsigned long long storage_pages(void) {
    typedef unsigned char wasm64_adm16(1) *storage_ptr;
    return __builtin_wasm_memory_size_for((storage_ptr)0);
}
