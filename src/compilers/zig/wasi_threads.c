/** @file
 * @brief Typed Wasm futex operations used by Zig's WASIp1 I/O implementation.
 */
#include <stdint.h>

/** Wait for a 32-bit word to change, using the guest memory's address type. */
uint32_t wros_zig_wait32(const uint32_t *address, int32_t expected, int64_t timeout_ns) {
    return __builtin_wasm_memory_atomic_wait32((int *)address, expected, timeout_ns);
}

/** Wake up to count guest threads waiting on address and return the number woken. */
uint32_t wros_zig_notify(const uint32_t *address, uint32_t count) {
    return __builtin_wasm_memory_atomic_notify((int *)address, count);
}
