"""ufactory Wasm platform extension imports."""
from _uwros_runtime import raw
def version(): return raw("ufactory.version")
def profile(): return raw("ufactory.profile")
def decode(type_id, memory, source, size, output, capacity, result_size):
    return raw("ufactory.wire.decode", type_id, memory, source, size, output, capacity, result_size)
def encode(type_id, memory, source, size, output, capacity, result_size):
    return raw("ufactory.wire.encode", type_id, memory, source, size, output, capacity, result_size)
