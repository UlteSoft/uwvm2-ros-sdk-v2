"""nvidia-groot Wasm platform extension imports."""
from _uwros_runtime import raw
def version(): return raw("nvidia_groot.version")
def profile(): return raw("nvidia_groot.profile")
def decode(type_id, memory, source, size, output, capacity, result_size):
    return raw("nvidia_groot.wire.decode", type_id, memory, source, size, output, capacity, result_size)
def encode(type_id, memory, source, size, output, capacity, result_size):
    return raw("nvidia_groot.wire.encode", type_id, memory, source, size, output, capacity, result_size)
