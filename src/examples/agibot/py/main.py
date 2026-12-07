import agibot_observation as obs
def check(data):
    assert obs.read_position(data) == 0.5
    assert obs.read_position(data[:-1]) is None
    assert obs.read_velocity(data) == -0.25
    assert obs.read_velocity(data[:-1]) is None
    assert obs.read_effort(data) == 1.75
    assert obs.read_effort(data[:-1]) is None
    assert obs.read_error_code(data) == 257
    assert obs.read_error_code(data[:-1]) is None
check(obs.encode_sample())
check(bytes([0, 0, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 191, 208, 0, 0, 0, 0, 0, 0, 63, 252, 0, 0, 0, 0, 0, 0, 1, 1]))
