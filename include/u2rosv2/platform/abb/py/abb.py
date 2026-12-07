"""abb Wasm platform extension imports."""
from _uwros_runtime import raw
def version(): return raw("abb.version")
def profile(): return raw("abb.profile")
def decode(type_id, memory, source, size, output, capacity, result_size):
    return raw("abb.wire.decode", type_id, memory, source, size, output, capacity, result_size)
def encode(type_id, memory, source, size, output, capacity, result_size):
    return raw("abb.wire.encode", type_id, memory, source, size, output, capacity, result_size)
