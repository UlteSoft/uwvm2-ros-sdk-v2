import fanuc_observation as obs
def check(data):
    assert obs.read_force_x(data) == -2.5
    assert obs.read_force_x(data[:-1]) is None
    assert obs.read_force_z(data) == 8.25
    assert obs.read_force_z(data[:-1]) is None
    assert obs.read_moment_z(data) == -0.125
    assert obs.read_moment_z(data[:-1]) is None
    assert obs.read_fs_type(data) == 2
    assert obs.read_fs_type(data[:-1]) is None
check(obs.encode_sample())
check(bytes([0, 0, 0, 0, 192, 32, 0, 0, 0, 0, 0, 0, 65, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 190, 0, 0, 0, 0, 0, 0, 2]))
