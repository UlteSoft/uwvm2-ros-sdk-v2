"""ros1 Wasm platform extension imports."""
from _uwros_runtime import raw
def version(): return raw("ros1.version")
def profile(): return raw("ros1.profile")
def decode(type_id, memory, source, size, output, capacity, result_size):
    return raw("ros1.wire.decode", type_id, memory, source, size, output, capacity, result_size)
def encode(type_id, memory, source, size, output, capacity, result_size):
    return raw("ros1.wire.encode", type_id, memory, source, size, output, capacity, result_size)
