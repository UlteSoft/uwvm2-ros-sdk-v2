"""trossen Wasm platform extension imports."""
from _uwros_runtime import raw
def version(): return raw("trossen.version")
def profile(): return raw("trossen.profile")
def decode(type_id, memory, source, size, output, capacity, result_size):
    return raw("trossen.wire.decode", type_id, memory, source, size, output, capacity, result_size)
def encode(type_id, memory, source, size, output, capacity, result_size):
    return raw("trossen.wire.encode", type_id, memory, source, size, output, capacity, result_size)
