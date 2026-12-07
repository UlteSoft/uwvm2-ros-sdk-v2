"""AgileX Wasm imports. Link the operations in use with wrpy.py --ros-operation agilex.<field>."""
from _uwros_runtime import raw


def version():
    return raw("agilex.version")


def profile():
    return raw("agilex.profile")


def decode(type_id, memory, source, size, output, capacity, result_size):
    return raw("agilex.wire.decode", type_id, memory, source, size, output, capacity, result_size)


def encode(type_id, memory, source, size, output, capacity, result_size):
    return raw("agilex.wire.encode", type_id, memory, source, size, output, capacity, result_size)


def feedback_submit(handle, memory, source, size, output, capacity, result_size):
    return raw("agilex.feedback.submit", handle, memory, source, size, output, capacity, result_size)


def feedback_take(handle, memory, source, size, output, capacity, result_size):
    return raw("agilex.feedback.take", handle, memory, source, size, output, capacity, result_size)


def command_submit(handle, memory, source, size, output, capacity, result_size):
    return raw("agilex.command.submit", handle, memory, source, size, output, capacity, result_size)


def command_result(handle, memory, source, size, output, capacity, result_size):
    return raw("agilex.command.result", handle, memory, source, size, output, capacity, result_size)
