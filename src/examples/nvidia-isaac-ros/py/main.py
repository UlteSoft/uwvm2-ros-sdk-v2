import nvidia_isaac_ros_observation as obs
def check(data):
    assert obs.read_rank(data) == 2
    assert obs.read_rank(data[:-1]) is None
    assert obs.read_dims(data, 1) == 640
    assert obs.read_dims(data[:-1], 1) is None
    assert obs.read_dims(data, -1) is None
check(obs.encode_sample())
check(bytes([0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 2, 128]))
