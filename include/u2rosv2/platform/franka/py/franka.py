"""Franka Wasm imports. Link the operations in use with wrpy.py --ros-operation franka.<field>."""
from _uwros_runtime import raw


def version():
    return raw("franka.version")


def profile():
    return raw("franka.profile")


def decode(type_id, memory, source, size, output, capacity, result_size):
    return raw("franka.wire.decode", type_id, memory, source, size, output, capacity, result_size)


def encode(type_id, memory, source, size, output, capacity, result_size):
    return raw("franka.wire.encode", type_id, memory, source, size, output, capacity, result_size)


def feedback_submit(handle, memory, source, size, output, capacity, result_size):
    return raw("franka.feedback.submit", handle, memory, source, size, output, capacity, result_size)


def feedback_take(handle, memory, source, size, output, capacity, result_size):
    return raw("franka.feedback.take", handle, memory, source, size, output, capacity, result_size)


def command_submit(handle, memory, source, size, output, capacity, result_size):
    return raw("franka.command.submit", handle, memory, source, size, output, capacity, result_size)


def command_result(handle, memory, source, size, output, capacity, result_size):
    return raw("franka.command.result", handle, memory, source, size, output, capacity, result_size)


def compute(type_id, memory, source, size, output, capacity, result_size):
    return raw("franka.rt.compute", type_id, memory, source, size, output, capacity, result_size)


def validate(type_id, memory, source, size, output, capacity, result_size):
    return raw("franka.rt.validate", type_id, memory, source, size, output, capacity, result_size)
