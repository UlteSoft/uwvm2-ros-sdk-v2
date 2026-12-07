"""ros Wasm platform extension imports."""
from _uwros_runtime import raw
def version(): return raw("ros.version")
def profile(): return raw("ros.profile")
def decode(type_id, memory, source, size, output, capacity, result_size):
    return raw("ros.wire.decode", type_id, memory, source, size, output, capacity, result_size)
def encode(type_id, memory, source, size, output, capacity, result_size):
    return raw("ros.wire.encode", type_id, memory, source, size, output, capacity, result_size)
