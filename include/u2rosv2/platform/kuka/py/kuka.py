"""Kuka Wasm imports. Link the operations in use with wrpy.py --ros-operation kuka.<field>."""
from _uwros_runtime import raw


def version():
    return raw("kuka.version")


def profile():
    return raw("kuka.profile")


def decode(type_id, memory, source, size, output, capacity, result_size):
    return raw("kuka.wire.decode", type_id, memory, source, size, output, capacity, result_size)


def encode(type_id, memory, source, size, output, capacity, result_size):
    return raw("kuka.wire.encode", type_id, memory, source, size, output, capacity, result_size)


def feedback_submit(handle, memory, source, size, output, capacity, result_size):
    return raw("kuka.feedback.submit", handle, memory, source, size, output, capacity, result_size)


def feedback_take(handle, memory, source, size, output, capacity, result_size):
    return raw("kuka.feedback.take", handle, memory, source, size, output, capacity, result_size)


def command_submit(handle, memory, source, size, output, capacity, result_size):
    return raw("kuka.command.submit", handle, memory, source, size, output, capacity, result_size)


def command_result(handle, memory, source, size, output, capacity, result_size):
    return raw("kuka.command.result", handle, memory, source, size, output, capacity, result_size)
