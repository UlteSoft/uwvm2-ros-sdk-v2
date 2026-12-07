import boston_dynamics_observation as obs
def check(data):
    assert obs.read_x(data, 1) == -0.5
    assert obs.read_x(data[:-1], 1) is None
    assert obs.read_x(data, -1) is None
    assert obs.read_y(data, 1) == 1.25
    assert obs.read_y(data[:-1], 1) is None
    assert obs.read_y(data, -1) is None
    assert obs.read_z(data, 1) == 0.75
    assert obs.read_z(data[:-1], 1) is None
    assert obs.read_z(data, -1) is None
check(obs.encode_sample())
