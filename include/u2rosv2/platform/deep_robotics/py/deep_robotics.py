"""DeepRobotics Wasm imports. Link the operations in use with wrpy.py --ros-operation deep_robotics.<field>."""
from _uwros_runtime import raw


def version():
    return raw("deep_robotics.version")


def profile():
    return raw("deep_robotics.profile")


def decode(type_id, memory, source, size, output, capacity, result_size):
    return raw("deep_robotics.wire.decode", type_id, memory, source, size, output, capacity, result_size)


def encode(type_id, memory, source, size, output, capacity, result_size):
    return raw("deep_robotics.wire.encode", type_id, memory, source, size, output, capacity, result_size)


def feedback_submit(handle, memory, source, size, output, capacity, result_size):
    return raw("deep_robotics.feedback.submit", handle, memory, source, size, output, capacity, result_size)


def feedback_take(handle, memory, source, size, output, capacity, result_size):
    return raw("deep_robotics.feedback.take", handle, memory, source, size, output, capacity, result_size)


def command_submit(handle, memory, source, size, output, capacity, result_size):
    return raw("deep_robotics.command.submit", handle, memory, source, size, output, capacity, result_size)


def command_result(handle, memory, source, size, output, capacity, result_size):
    return raw("deep_robotics.command.result", handle, memory, source, size, output, capacity, result_size)
