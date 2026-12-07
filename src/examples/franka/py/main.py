import franka_observation as obs
def check(data):
    assert obs.read_position(data, 1) == -1.0
    assert obs.read_position(data[:-1], 1) is None
    assert obs.read_position(data, -1) is None
    assert obs.read_desired_position(data, 1) == 1.0
    assert obs.read_desired_position(data[:-1], 1) is None
    assert obs.read_desired_position(data, -1) is None
    assert obs.read_commanded_position(data, 1) == -1.0
    assert obs.read_commanded_position(data[:-1], 1) is None
    assert obs.read_commanded_position(data, -1) is None
    assert obs.read_commanded_velocity(data, 1) == -0.0625
    assert obs.read_commanded_velocity(data[:-1], 1) is None
    assert obs.read_commanded_velocity(data, -1) is None
    assert obs.read_commanded_acceleration(data, 1) == -0.25
    assert obs.read_commanded_acceleration(data[:-1], 1) is None
    assert obs.read_commanded_acceleration(data, -1) is None
check(obs.encode_sample())
check(bytes([0, 0, 0, 0, 63, 242, 0, 0, 0, 0, 0, 0, 191, 240, 0, 0, 0, 0, 0, 0, 191, 232, 0, 0, 0, 0, 0, 0, 63, 240, 0, 0, 0, 0, 0, 0, 63, 208, 0, 0, 0, 0, 0, 0, 191, 240, 0, 0, 0, 0, 0, 0, 63, 160, 0, 0, 0, 0, 0, 0, 191, 176, 0, 0, 0, 0, 0, 0, 63, 192, 0, 0, 0, 0, 0, 0, 191, 208, 0, 0, 0, 0, 0, 0]))
