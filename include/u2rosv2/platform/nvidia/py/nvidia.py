"""nvidia Wasm platform extension imports."""
from _uwros_runtime import raw
def version(): return raw("nvidia.version")
def profile(): return raw("nvidia.profile")
def decode(type_id, memory, source, size, output, capacity, result_size):
    return raw("nvidia.wire.decode", type_id, memory, source, size, output, capacity, result_size)
def encode(type_id, memory, source, size, output, capacity, result_size):
    return raw("nvidia.wire.encode", type_id, memory, source, size, output, capacity, result_size)
