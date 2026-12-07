"""nvidia-isaac-ros Wasm platform extension imports."""
from _uwros_runtime import raw
def version(): return raw("nvidia_isaac_ros.version")
def profile(): return raw("nvidia_isaac_ros.profile")
def decode(type_id, memory, source, size, output, capacity, result_size):
    return raw("nvidia_isaac_ros.wire.decode", type_id, memory, source, size, output, capacity, result_size)
def encode(type_id, memory, source, size, output, capacity, result_size):
    return raw("nvidia_isaac_ros.wire.encode", type_id, memory, source, size, output, capacity, result_size)
