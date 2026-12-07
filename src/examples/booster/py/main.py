import booster_observation as obs
def check(data):
    assert obs.read_rpy(data, 1) == 0.25
    assert obs.read_rpy(data[:-1], 1) is None
    assert obs.read_rpy(data, -1) is None
    assert obs.read_gyro(data, 1) == -1.5
    assert obs.read_gyro(data[:-1], 1) is None
    assert obs.read_gyro(data, -1) is None
    assert obs.read_acc(data, 1) == 9.75
    assert obs.read_acc(data[:-1], 1) is None
    assert obs.read_acc(data, -1) is None
check(obs.encode_sample())
check(bytes([0, 0, 0, 0, 0, 0, 0, 0, 62, 128, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 191, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 65, 28, 0, 0, 0, 0, 0, 0]))
