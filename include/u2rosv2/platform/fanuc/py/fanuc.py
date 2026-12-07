"""Fanuc Wasm imports. Link the operations in use with wrpy.py --ros-operation fanuc.<field>."""
from _uwros_runtime import raw


def version():
    return raw("fanuc.version")


def profile():
    return raw("fanuc.profile")


def decode(type_id, memory, source, size, output, capacity, result_size):
    return raw("fanuc.wire.decode", type_id, memory, source, size, output, capacity, result_size)


def encode(type_id, memory, source, size, output, capacity, result_size):
    return raw("fanuc.wire.encode", type_id, memory, source, size, output, capacity, result_size)


def feedback_submit(handle, memory, source, size, output, capacity, result_size):
    return raw("fanuc.feedback.submit", handle, memory, source, size, output, capacity, result_size)


def feedback_take(handle, memory, source, size, output, capacity, result_size):
    return raw("fanuc.feedback.take", handle, memory, source, size, output, capacity, result_size)


def command_submit(handle, memory, source, size, output, capacity, result_size):
    return raw("fanuc.command.submit", handle, memory, source, size, output, capacity, result_size)


def command_result(handle, memory, source, size, output, capacity, result_size):
    return raw("fanuc.command.result", handle, memory, source, size, output, capacity, result_size)
