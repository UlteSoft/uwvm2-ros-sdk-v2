"""leju Wasm platform extension imports."""
from _uwros_runtime import raw
def version(): return raw("leju.version")
def profile(): return raw("leju.profile")
def decode(type_id, memory, source, size, output, capacity, result_size):
    return raw("leju.wire.decode", type_id, memory, source, size, output, capacity, result_size)
def encode(type_id, memory, source, size, output, capacity, result_size):
    return raw("leju.wire.encode", type_id, memory, source, size, output, capacity, result_size)
