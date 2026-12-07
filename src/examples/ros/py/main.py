import ros_observation as obs
def check(data):
    assert obs.read_x(data) == 0.5
    assert obs.read_x(data[:-1]) is None
    assert obs.read_y(data) == -0.5
    assert obs.read_y(data[:-1]) is None
    assert obs.read_z(data) == 0.5
    assert obs.read_z(data[:-1]) is None
    assert obs.read_w(data) == 0.5
    assert obs.read_w(data[:-1]) is None
check(obs.encode_sample())
check(bytes([0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 191, 224, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0]))
check(obs.SAMPLE_FRAME[4:])
