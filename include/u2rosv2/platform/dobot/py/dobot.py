"""Dobot Wasm imports. Link the operations in use with wrpy.py --ros-operation dobot.<field>."""
from _uwros_runtime import raw


def version():
    return raw("dobot.version")


def profile():
    return raw("dobot.profile")


def decode(type_id, memory, source, size, output, capacity, result_size):
    return raw("dobot.wire.decode", type_id, memory, source, size, output, capacity, result_size)


def encode(type_id, memory, source, size, output, capacity, result_size):
    return raw("dobot.wire.encode", type_id, memory, source, size, output, capacity, result_size)


def feedback_submit(handle, memory, source, size, output, capacity, result_size):
    return raw("dobot.feedback.submit", handle, memory, source, size, output, capacity, result_size)


def feedback_take(handle, memory, source, size, output, capacity, result_size):
    return raw("dobot.feedback.take", handle, memory, source, size, output, capacity, result_size)


def command_submit(handle, memory, source, size, output, capacity, result_size):
    return raw("dobot.command.submit", handle, memory, source, size, output, capacity, result_size)


def command_result(handle, memory, source, size, output, capacity, result_size):
    return raw("dobot.command.result", handle, memory, source, size, output, capacity, result_size)
