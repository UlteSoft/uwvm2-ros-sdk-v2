"""Doosan Wasm imports. Link the operations in use with wrpy.py --ros-operation doosan.<field>."""
from _uwros_runtime import raw


def version():
    return raw("doosan.version")


def profile():
    return raw("doosan.profile")


def decode(type_id, memory, source, size, output, capacity, result_size):
    return raw("doosan.wire.decode", type_id, memory, source, size, output, capacity, result_size)


def encode(type_id, memory, source, size, output, capacity, result_size):
    return raw("doosan.wire.encode", type_id, memory, source, size, output, capacity, result_size)


def feedback_submit(handle, memory, source, size, output, capacity, result_size):
    return raw("doosan.feedback.submit", handle, memory, source, size, output, capacity, result_size)


def feedback_take(handle, memory, source, size, output, capacity, result_size):
    return raw("doosan.feedback.take", handle, memory, source, size, output, capacity, result_size)


def command_submit(handle, memory, source, size, output, capacity, result_size):
    return raw("doosan.command.submit", handle, memory, source, size, output, capacity, result_size)


def command_result(handle, memory, source, size, output, capacity, result_size):
    return raw("doosan.command.result", handle, memory, source, size, output, capacity, result_size)
