"""robotis Wasm platform extension imports."""
from _uwros_runtime import raw
def version(): return raw("robotis.version")
def profile(): return raw("robotis.profile")
def decode(type_id, memory, source, size, output, capacity, result_size):
    return raw("robotis.wire.decode", type_id, memory, source, size, output, capacity, result_size)
def encode(type_id, memory, source, size, output, capacity, result_size):
    return raw("robotis.wire.encode", type_id, memory, source, size, output, capacity, result_size)
