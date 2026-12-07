"""wasi Wasm platform extension imports."""
from _uwros_runtime import raw
def version(): return raw("wasi.version")
def profile(): return raw("wasi.profile")
def decode(type_id, memory, source, size, output, capacity, result_size):
    return raw("wasi.wire.decode", type_id, memory, source, size, output, capacity, result_size)
def encode(type_id, memory, source, size, output, capacity, result_size):
    return raw("wasi.wire.encode", type_id, memory, source, size, output, capacity, result_size)
