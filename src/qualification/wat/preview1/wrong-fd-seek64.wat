(module
  ;; fd remains i32 in the 64-bit Preview 1 extension.
  (import "wasi_snapshot_preview1" "fd_seek_wasm64" (func (param i64 i64 i32 i64) (result i32)))
  (memory i64 1))
