"""Booster Wasm imports. Link the operations in use with wrpy.py --ros-operation booster.<field>."""
from _uwros_runtime import raw


def version():
    return raw("booster.version")


def profile():
    return raw("booster.profile")


def decode(type_id, memory, source, size, output, capacity, result_size):
    return raw("booster.wire.decode", type_id, memory, source, size, output, capacity, result_size)


def encode(type_id, memory, source, size, output, capacity, result_size):
    return raw("booster.wire.encode", type_id, memory, source, size, output, capacity, result_size)


def feedback_submit(handle, memory, source, size, output, capacity, result_size):
    return raw("booster.feedback.submit", handle, memory, source, size, output, capacity, result_size)


def feedback_take(handle, memory, source, size, output, capacity, result_size):
    return raw("booster.feedback.take", handle, memory, source, size, output, capacity, result_size)


def command_submit(handle, memory, source, size, output, capacity, result_size):
    return raw("booster.command.submit", handle, memory, source, size, output, capacity, result_size)


def command_result(handle, memory, source, size, output, capacity, result_size):
    return raw("booster.command.result", handle, memory, source, size, output, capacity, result_size)
