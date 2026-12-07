#if __SIZEOF_POINTER__ == 8
#define PTR i64
#else
#define PTR i32
#endif
    .text
    .globl wrtcl_bundle_read
    .type wrtcl_bundle_read,@function
wrtcl_bundle_read:
    .functype wrtcl_bundle_read (PTR, i32, i32) -> ()
    local.get 0
    local.get 1
    local.get 2
    memory.init WRTCL_BUNDLE_SEGMENT, 0
    end_function

#ifdef WRTCL_UNWIND_STACK
    .globaltype __stack_pointer, PTR
    .globl wrtcl_stack_pointer
    .type wrtcl_stack_pointer,@function
wrtcl_stack_pointer:
    .functype wrtcl_stack_pointer () -> (PTR)
    global.get __stack_pointer
    end_function

    .globl wrtcl_restore_stack
    .type wrtcl_restore_stack,@function
wrtcl_restore_stack:
    .functype wrtcl_restore_stack (PTR) -> ()
    local.get 0
    global.set __stack_pointer
    end_function
#endif
