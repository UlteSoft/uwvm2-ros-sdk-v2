"""Flexiv Wasm imports. Link the operations in use with wrpy.py --ros-operation flexiv.<field>."""
from _uwros_runtime import raw


def version():
    return raw("flexiv.version")


def profile():
    return raw("flexiv.profile")


def decode(type_id, memory, source, size, output, capacity, result_size):
    return raw("flexiv.wire.decode", type_id, memory, source, size, output, capacity, result_size)


def encode(type_id, memory, source, size, output, capacity, result_size):
    return raw("flexiv.wire.encode", type_id, memory, source, size, output, capacity, result_size)


def feedback_submit(handle, memory, source, size, output, capacity, result_size):
    return raw("flexiv.feedback.submit", handle, memory, source, size, output, capacity, result_size)


def feedback_take(handle, memory, source, size, output, capacity, result_size):
    return raw("flexiv.feedback.take", handle, memory, source, size, output, capacity, result_size)


def command_submit(handle, memory, source, size, output, capacity, result_size):
    return raw("flexiv.command.submit", handle, memory, source, size, output, capacity, result_size)


def command_result(handle, memory, source, size, output, capacity, result_size):
    return raw("flexiv.command.result", handle, memory, source, size, output, capacity, result_size)
