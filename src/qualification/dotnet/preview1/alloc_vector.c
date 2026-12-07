#include <stdint.h>
#include <mono/metadata/exception.h>
#include <mono/metadata/object.h>

_Static_assert(sizeof(uintptr_t) == 4, "requires the pinned Mono wasm32 AOT ABI");

extern MonoArray *mono_array_new_specific(MonoVTable *, uintptr_t);
extern void mini_llvmonly_throw_exception(MonoObject *);

/**
 * Forward the pinned Mono 10.0.15 AOT vector entry to its native collector.
 * The runtime initializes the object header and vector length. Its LLVM-only
 * exception entry receives the corresponding managed allocation failure.
 */
MonoArray *wros_mono_alloc_vector(uintptr_t, uintptr_t)
    __asm__("aot_wrapper_alloc_1_AllocVector_obj_iiii");

MonoArray *wros_mono_alloc_vector(uintptr_t vtable, uintptr_t length)
{
    if (length > INTPTR_MAX) {
        mini_llvmonly_throw_exception((MonoObject *)mono_get_exception_overflow());
        __builtin_unreachable();
    }
    MonoArray *array = mono_array_new_specific((MonoVTable *)vtable, length);
    if (!array) {
        mini_llvmonly_throw_exception((MonoObject *)mono_get_exception_out_of_memory());
        __builtin_unreachable();
    }
    return array;
}
