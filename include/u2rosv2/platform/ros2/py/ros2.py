"""ros2 Wasm platform extension imports."""
from _uwros_runtime import raw
def version(): return raw("ros2.version")
def profile(): return raw("ros2.profile")
def decode(type_id, memory, source, size, output, capacity, result_size):
    return raw("ros2.wire.decode", type_id, memory, source, size, output, capacity, result_size)
def encode(type_id, memory, source, size, output, capacity, result_size):
    return raw("ros2.wire.encode", type_id, memory, source, size, output, capacity, result_size)
