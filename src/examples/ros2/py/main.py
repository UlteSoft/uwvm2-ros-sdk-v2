import ros2_observation as obs
def check(data):
    assert obs.read_sec(data) == -2
    assert obs.read_sec(data[:-1]) is None
    assert obs.read_nanosec(data) == 300000000
    assert obs.read_nanosec(data[:-1]) is None
check(obs.encode_sample())
check(bytes([0, 0, 0, 0, 255, 255, 255, 254, 17, 225, 163, 0]))
