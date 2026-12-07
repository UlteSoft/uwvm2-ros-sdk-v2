"""ubtech Wasm platform extension imports."""
from _uwros_runtime import raw
def version(): return raw("ubtech.version")
def profile(): return raw("ubtech.profile")
def decode(type_id, memory, source, size, output, capacity, result_size):
    return raw("ubtech.wire.decode", type_id, memory, source, size, output, capacity, result_size)
def encode(type_id, memory, source, size, output, capacity, result_size):
    return raw("ubtech.wire.encode", type_id, memory, source, size, output, capacity, result_size)
