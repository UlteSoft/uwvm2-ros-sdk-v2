"""HelloRobot Wasm imports. Link the operations in use with wrpy.py --ros-operation hello_robot.<field>."""
from _uwros_runtime import raw


def version():
    return raw("hello_robot.version")


def profile():
    return raw("hello_robot.profile")


def decode(type_id, memory, source, size, output, capacity, result_size):
    return raw("hello_robot.wire.decode", type_id, memory, source, size, output, capacity, result_size)


def encode(type_id, memory, source, size, output, capacity, result_size):
    return raw("hello_robot.wire.encode", type_id, memory, source, size, output, capacity, result_size)


def feedback_submit(handle, memory, source, size, output, capacity, result_size):
    return raw("hello_robot.feedback.submit", handle, memory, source, size, output, capacity, result_size)


def feedback_take(handle, memory, source, size, output, capacity, result_size):
    return raw("hello_robot.feedback.take", handle, memory, source, size, output, capacity, result_size)


def command_submit(handle, memory, source, size, output, capacity, result_size):
    return raw("hello_robot.command.submit", handle, memory, source, size, output, capacity, result_size)


def command_result(handle, memory, source, size, output, capacity, result_size):
    return raw("hello_robot.command.result", handle, memory, source, size, output, capacity, result_size)
