#if __SIZEOF_POINTER__ == 8
#define PTR i64
#else
#define PTR i32
#endif
    .text
    .globl wrlua_project_read
    .type wrlua_project_read,@function
wrlua_project_read:
    .functype wrlua_project_read (PTR, i32, i32) -> ()
    local.get 0
    local.get 1
    local.get 2
    memory.init WRLUA_PROJECT_SEGMENT, 0
    end_function
