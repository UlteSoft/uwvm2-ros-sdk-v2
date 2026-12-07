import nvidia_groot_observation as obs
def check(data):
    assert obs.read_eef_9d(data, 1) == 0.125
    assert obs.read_eef_9d(data[:-1], 1) is None
    assert obs.read_eef_9d(data, -1) is None
    assert obs.read_gripper_position(data) == 0.75
    assert obs.read_gripper_position(data[:-1]) is None
    assert obs.read_joint_position(data, 1) == -0.25
    assert obs.read_joint_position(data[:-1], 1) is None
    assert obs.read_joint_position(data, -1) is None
check(obs.encode_sample())
