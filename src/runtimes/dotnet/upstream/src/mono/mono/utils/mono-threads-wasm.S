#include "config.h"

#if __SIZEOF_POINTER__ != TARGET_SIZEOF_VOID_P
#error "Mono stack assembly and the runtime target must use the same pointer width"
#endif

#if defined(__wasm64__)
#define WASM_PTR i64
#define WASM_PTR_OP(op) i64.op
#else
#define WASM_PTR i32
#define WASM_PTR_OP(op) i32.op
#endif

.globl get_wasm_stack_low
.globl get_wasm_stack_high

get_wasm_stack_low:
  .functype get_wasm_stack_low () -> (WASM_PTR)
  global.get __stack_low@GOT
  // align up to 16 bytes
  WASM_PTR_OP(const) 0xF
  WASM_PTR_OP(add)
  WASM_PTR_OP(const) -0x10
  WASM_PTR_OP(and)
  end_function

get_wasm_stack_high:
  .functype get_wasm_stack_high () -> (WASM_PTR)
  global.get __stack_high@GOT
  end_function
