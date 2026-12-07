"""unitree Wasm platform extension imports."""
from _uwros_runtime import raw
def version(): return raw("unitree.version")
def profile(): return raw("unitree.profile")
def decode(type_id, memory, source, size, output, capacity, result_size):
    return raw("unitree.wire.decode", type_id, memory, source, size, output, capacity, result_size)
def encode(type_id, memory, source, size, output, capacity, result_size):
    return raw("unitree.wire.encode", type_id, memory, source, size, output, capacity, result_size)
