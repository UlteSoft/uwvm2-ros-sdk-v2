"""universal_robots Wasm platform extension imports."""
from _uwros_runtime import raw
def version(): return raw("universal_robots.version")
def profile(): return raw("universal_robots.profile")
def decode(type_id, memory, source, size, output, capacity, result_size):
    return raw("universal_robots.wire.decode", type_id, memory, source, size, output, capacity, result_size)
def encode(type_id, memory, source, size, output, capacity, result_size):
    return raw("universal_robots.wire.encode", type_id, memory, source, size, output, capacity, result_size)
