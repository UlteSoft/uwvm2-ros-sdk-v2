"""limx Wasm platform extension imports."""
from _uwros_runtime import raw
def version(): return raw("limx.version")
def profile(): return raw("limx.profile")
def decode(type_id, memory, source, size, output, capacity, result_size):
    return raw("limx.wire.decode", type_id, memory, source, size, output, capacity, result_size)
def encode(type_id, memory, source, size, output, capacity, result_size):
    return raw("limx.wire.encode", type_id, memory, source, size, output, capacity, result_size)
