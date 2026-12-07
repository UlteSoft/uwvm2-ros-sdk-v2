"""BostonDynamics Wasm imports. Link the operations in use with wrpy.py --ros-operation boston_dynamics.<field>."""
from _uwros_runtime import raw


def version():
    return raw("boston_dynamics.version")


def profile():
    return raw("boston_dynamics.profile")


def decode(type_id, memory, source, size, output, capacity, result_size):
    return raw("boston_dynamics.wire.decode", type_id, memory, source, size, output, capacity, result_size)


def encode(type_id, memory, source, size, output, capacity, result_size):
    return raw("boston_dynamics.wire.encode", type_id, memory, source, size, output, capacity, result_size)


def feedback_submit(handle, memory, source, size, output, capacity, result_size):
    return raw("boston_dynamics.feedback.submit", handle, memory, source, size, output, capacity, result_size)


def feedback_take(handle, memory, source, size, output, capacity, result_size):
    return raw("boston_dynamics.feedback.take", handle, memory, source, size, output, capacity, result_size)


def command_submit(handle, memory, source, size, output, capacity, result_size):
    return raw("boston_dynamics.command.submit", handle, memory, source, size, output, capacity, result_size)


def command_result(handle, memory, source, size, output, capacity, result_size):
    return raw("boston_dynamics.command.result", handle, memory, source, size, output, capacity, result_size)
