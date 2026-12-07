/** Copy bytes from the immutable project segment into a guest-owned buffer. */
#if __SIZEOF_POINTER__ == 8
#define PTR i64
#else
#define PTR i32
#endif
    .text
    .globl wrphp_project_read
    .type wrphp_project_read,@function
wrphp_project_read:
    .functype wrphp_project_read (PTR, i32, i32) -> ()
    local.get 0
    local.get 1
    local.get 2
    memory.init WRPHP_PROJECT_SEGMENT, 0
    end_function
