"""realman Wasm platform extension imports."""
from _uwros_runtime import raw
def version(): return raw("realman.version")
def profile(): return raw("realman.profile")
def decode(type_id, memory, source, size, output, capacity, result_size):
    return raw("realman.wire.decode", type_id, memory, source, size, output, capacity, result_size)
def encode(type_id, memory, source, size, output, capacity, result_size):
    return raw("realman.wire.encode", type_id, memory, source, size, output, capacity, result_size)
