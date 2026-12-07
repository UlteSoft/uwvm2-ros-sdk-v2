/** Copy project bytes from a passive data segment into the primary memory. */
#if __SIZEOF_POINTER__ == 8
#define PTR i64
#else
#define PTR i32
#endif
    .text
    .globl wrjs_project_read
    .type wrjs_project_read,@function
wrjs_project_read:
    .functype wrjs_project_read (PTR, i32, i32) -> ()
    local.get 0
    local.get 1
    local.get 2
    memory.init WRJS_PROJECT_SEGMENT, 0
    end_function
