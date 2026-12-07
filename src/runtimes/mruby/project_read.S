#if __SIZEOF_POINTER__ == 8
#define PTR i64
#else
#define PTR i32
#endif
    .text
    .globl wrruby_project_read
    .type wrruby_project_read,@function
wrruby_project_read:
    .functype wrruby_project_read (PTR, i32, i32) -> ()
    local.get 0
    local.get 1
    local.get 2
    memory.init WRRUBY_PROJECT_SEGMENT, 0
    end_function
