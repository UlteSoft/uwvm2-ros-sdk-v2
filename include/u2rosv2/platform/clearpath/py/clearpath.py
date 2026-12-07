"""Clearpath Wasm imports. Link the operations in use with wrpy.py --ros-operation clearpath.<field>."""
from _uwros_runtime import raw


def version():
    return raw("clearpath.version")


def profile():
    return raw("clearpath.profile")


def decode(type_id, memory, source, size, output, capacity, result_size):
    return raw("clearpath.wire.decode", type_id, memory, source, size, output, capacity, result_size)


def encode(type_id, memory, source, size, output, capacity, result_size):
    return raw("clearpath.wire.encode", type_id, memory, source, size, output, capacity, result_size)


def feedback_submit(handle, memory, source, size, output, capacity, result_size):
    return raw("clearpath.feedback.submit", handle, memory, source, size, output, capacity, result_size)


def feedback_take(handle, memory, source, size, output, capacity, result_size):
    return raw("clearpath.feedback.take", handle, memory, source, size, output, capacity, result_size)


def command_submit(handle, memory, source, size, output, capacity, result_size):
    return raw("clearpath.command.submit", handle, memory, source, size, output, capacity, result_size)


def command_result(handle, memory, source, size, output, capacity, result_size):
    return raw("clearpath.command.result", handle, memory, source, size, output, capacity, result_size)
