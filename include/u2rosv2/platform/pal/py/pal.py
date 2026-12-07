"""pal Wasm platform extension imports."""
from _uwros_runtime import raw
def version(): return raw("pal.version")
def profile(): return raw("pal.profile")
def decode(type_id, memory, source, size, output, capacity, result_size):
    return raw("pal.wire.decode", type_id, memory, source, size, output, capacity, result_size)
def encode(type_id, memory, source, size, output, capacity, result_size):
    return raw("pal.wire.encode", type_id, memory, source, size, output, capacity, result_size)
