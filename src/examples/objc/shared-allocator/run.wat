(module
  (import "app.left" "_initialize" (func $left_init))
  (import "app.right" "_initialize" (func $right_init))
  (import "app.right" "right_run" (func $exchange))
  (func (export "_start")
    call $left_init
    call $right_init
    call $exchange))
