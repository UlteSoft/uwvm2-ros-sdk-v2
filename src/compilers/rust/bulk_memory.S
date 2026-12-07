/* Preserve the C ABI and its zero-length behavior. The VM validates the
   complete tagged ranges before a bulk operation changes any bytes. */
#if __SIZEOF_POINTER__ == 8
#define PTR i64
#define EMPTY i64.eqz
#else
#define PTR i32
#define EMPTY i32.eqz
#endif

.macro copy_function name
    .section .text.\name,"",@
    .weak \name
\name:
    .functype \name (PTR, PTR, PTR) -> (PTR)
    local.get 2
    EMPTY
    i32.eqz
    if
        local.get 0
        local.get 1
        local.get 2
        memory.copy 0, 0
    end_if
    local.get 0
    end_function
.endm

copy_function memcpy
copy_function memmove

.section .text.memset,"",@
.weak memset
memset:
    .functype memset (PTR, i32, PTR) -> (PTR)
    local.get 2
    EMPTY
    i32.eqz
    if
        local.get 0
        local.get 1
        local.get 2
        memory.fill 0
    end_if
    local.get 0
    end_function
