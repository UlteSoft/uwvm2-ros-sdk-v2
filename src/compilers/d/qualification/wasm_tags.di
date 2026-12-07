/// Logical tags of the default Wasm memory, using the layout selected by the VM.
module wasm_tags;

private enum width = size_t.sizeof == 8 ? "64" : "32";

pragma(mangle, "llvm.wasm.memtag.status.i" ~ width)
extern(C) size_t tagStatus(uint memory) nothrow @nogc;

pragma(mangle, "llvm.wasm.memtag.extract.i" ~ width)
extern(C) size_t pointerTag(uint memory, const(void)* value) nothrow @nogc;
