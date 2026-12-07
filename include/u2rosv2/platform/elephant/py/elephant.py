"""Elephant Wasm imports. Link the operations in use with wrpy.py --ros-operation elephant.<field>."""
from _uwros_runtime import raw


def version():
    return raw("elephant.version")


def profile():
    return raw("elephant.profile")


def decode(type_id, memory, source, size, output, capacity, result_size):
    return raw("elephant.wire.decode", type_id, memory, source, size, output, capacity, result_size)


def encode(type_id, memory, source, size, output, capacity, result_size):
    return raw("elephant.wire.encode", type_id, memory, source, size, output, capacity, result_size)


def feedback_submit(handle, memory, source, size, output, capacity, result_size):
    return raw("elephant.feedback.submit", handle, memory, source, size, output, capacity, result_size)


def feedback_take(handle, memory, source, size, output, capacity, result_size):
    return raw("elephant.feedback.take", handle, memory, source, size, output, capacity, result_size)


def command_submit(handle, memory, source, size, output, capacity, result_size):
    return raw("elephant.command.submit", handle, memory, source, size, output, capacity, result_size)


def command_result(handle, memory, source, size, output, capacity, result_size):
    return raw("elephant.command.result", handle, memory, source, size, output, capacity, result_size)
