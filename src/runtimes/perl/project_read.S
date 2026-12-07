/* Source and length in a passive Wasm segment are i32 for either pointer ABI. */
#if __SIZEOF_POINTER__ == 8
#define PTR i64
#else
#define PTR i32
#endif
    .text
    .globl wros_perl_project_read
    .type wros_perl_project_read,@function
wros_perl_project_read:
    .functype wros_perl_project_read (PTR, i32, i32) -> ()
    local.get 0
    local.get 1
    local.get 2
    memory.init WROS_PERL_PROJECT_SEGMENT, 0
    end_function
