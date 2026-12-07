"""AgiBot Wasm imports. Link the operations in use with wrpy.py --ros-operation agibot.<field>."""
from _uwros_runtime import raw


def version():
    return raw("agibot.version")


def decode(type_id, memory, source, size, output, capacity, result_size):
    return raw("agibot.cdr.decode", type_id, memory, source, size, output, capacity, result_size)


def encode(type_id, memory, source, size, output, capacity, result_size):
    return raw("agibot.cdr.encode", type_id, memory, source, size, output, capacity, result_size)


def feedback_submit(handle, memory, source, size, output, capacity, result_size):
    return raw("agibot.feedback.submit", handle, memory, source, size, output, capacity, result_size)


def feedback_take(handle, memory, source, size, output, capacity, result_size):
    return raw("agibot.feedback.take", handle, memory, source, size, output, capacity, result_size)


def command_submit(handle, memory, source, size, output, capacity, result_size):
    return raw("agibot.command.submit", handle, memory, source, size, output, capacity, result_size)


def command_result(handle, memory, source, size, output, capacity, result_size):
    return raw("agibot.command.result", handle, memory, source, size, output, capacity, result_size)
