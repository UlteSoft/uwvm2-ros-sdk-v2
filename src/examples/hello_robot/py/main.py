import hello_robot_observation as obs
def check(data):
    assert obs.read_ax(data) == 0.5
    assert obs.read_ax(data[:-1]) is None
    assert obs.read_az(data) == 9.5
    assert obs.read_az(data[:-1]) is None
    assert obs.read_a0(data) == -120
    assert obs.read_a0(data[:-1]) is None
    assert obs.read_single_tap_count(data) == 513
    assert obs.read_single_tap_count(data[:-1]) is None
    assert obs.read_timestamp(data) == 305419896
    assert obs.read_timestamp(data[:-1]) is None
check(obs.encode_sample())
