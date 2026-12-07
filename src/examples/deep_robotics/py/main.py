import deep_robotics_observation as obs
def check(data):
    assert obs.read_roll(data) == 0.25
    assert obs.read_roll(data[:-1]) is None
    assert obs.read_yaw(data) == -0.75
    assert obs.read_yaw(data[:-1]) is None
    assert obs.read_omega_z(data) == 1.5
    assert obs.read_omega_z(data[:-1]) is None
    assert obs.read_acc_z(data) == 9.5
    assert obs.read_acc_z(data[:-1]) is None
check(obs.encode_sample())
check(bytes([0, 0, 0, 0, 62, 128, 0, 0, 0, 0, 0, 0, 191, 64, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 65, 24, 0, 0]))
