/* Copy bytes from the embedded project to a buffer in the selected memory ABI. */
#if __SIZEOF_POINTER__ == 8
#define PTR i64
#else
#define PTR i32
#endif
    .text
    .globl wros_ecl_project_read
    .type wros_ecl_project_read,@function
wros_ecl_project_read:
    .functype wros_ecl_project_read (PTR, i32, i32) -> ()
    local.get 0
    local.get 1
    local.get 2
    memory.init WROS_ECL_PROJECT_INDEX, 0
    end_function
