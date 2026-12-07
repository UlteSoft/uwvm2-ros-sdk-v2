import realman_observation as obs
def check(data):
    assert obs.read_joint_error(data, 1) == 258
    assert obs.read_joint_error(data[:-1], 1) is None
    assert obs.read_joint_error(data, -1) is None
    assert obs.read_dof(data) == 2
    assert obs.read_dof(data[:-1]) is None
check(obs.encode_sample())
check(bytes([0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 1, 2, 2]))
