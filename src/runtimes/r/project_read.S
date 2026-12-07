/* Copy an arbitrary range of the passive project segment into guest memory. */
#if __SIZEOF_POINTER__ == 8
#define PTR i64
#else
#define PTR i32
#endif
    .text
    .globl wros_r_project_read
    .type wros_r_project_read,@function
wros_r_project_read:
    .functype wros_r_project_read (PTR, i32, i32) -> ()
    local.get 0
    local.get 1
    local.get 2
    memory.init WROS_R_PROJECT_SEGMENT, 0
    end_function
