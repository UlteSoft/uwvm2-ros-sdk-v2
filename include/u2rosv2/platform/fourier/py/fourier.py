"""Fourier Wasm imports. Link the operations in use with wrpy.py --ros-operation fourier.<field>."""
from _uwros_runtime import raw


def version():
    return raw("fourier.version")


def profile():
    return raw("fourier.profile")


def decode(type_id, memory, source, size, output, capacity, result_size):
    return raw("fourier.wire.decode", type_id, memory, source, size, output, capacity, result_size)


def encode(type_id, memory, source, size, output, capacity, result_size):
    return raw("fourier.wire.encode", type_id, memory, source, size, output, capacity, result_size)


def feedback_submit(handle, memory, source, size, output, capacity, result_size):
    return raw("fourier.feedback.submit", handle, memory, source, size, output, capacity, result_size)


def feedback_take(handle, memory, source, size, output, capacity, result_size):
    return raw("fourier.feedback.take", handle, memory, source, size, output, capacity, result_size)


def command_submit(handle, memory, source, size, output, capacity, result_size):
    return raw("fourier.command.submit", handle, memory, source, size, output, capacity, result_size)


def command_result(handle, memory, source, size, output, capacity, result_size):
    return raw("fourier.command.result", handle, memory, source, size, output, capacity, result_size)
