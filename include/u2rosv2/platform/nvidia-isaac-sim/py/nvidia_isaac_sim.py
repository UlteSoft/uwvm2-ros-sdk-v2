"""nvidia-isaac-sim Wasm platform extension imports."""
from _uwros_runtime import raw
def version(): return raw("nvidia_isaac_sim.version")
def profile(): return raw("nvidia_isaac_sim.profile")
def decode(type_id, memory, source, size, output, capacity, result_size):
    return raw("nvidia_isaac_sim.wire.decode", type_id, memory, source, size, output, capacity, result_size)
def encode(type_id, memory, source, size, output, capacity, result_size):
    return raw("nvidia_isaac_sim.wire.encode", type_id, memory, source, size, output, capacity, result_size)
