"""yaskawa Wasm platform extension imports."""
from _uwros_runtime import raw
def version(): return raw("yaskawa.version")
def profile(): return raw("yaskawa.profile")
def decode(type_id, memory, source, size, output, capacity, result_size):
    return raw("yaskawa.wire.decode", type_id, memory, source, size, output, capacity, result_size)
def encode(type_id, memory, source, size, output, capacity, result_size):
    return raw("yaskawa.wire.encode", type_id, memory, source, size, output, capacity, result_size)
