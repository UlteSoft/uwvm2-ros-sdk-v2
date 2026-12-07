import yaskawa_observation as obs
def check(data):
    assert obs.read_number(data) == 1027
    assert obs.read_number(data[:-1]) is None
    assert obs.read_sub_code(data) == -2
    assert obs.read_sub_code(data[:-1]) is None
    assert obs.read_datetime_sec(data) == -1
    assert obs.read_datetime_sec(data[:-1]) is None
    assert obs.read_datetime_nanosec(data) == 1000
    assert obs.read_datetime_nanosec(data[:-1]) is None
check(obs.encode_sample())
check(bytes([0, 0, 0, 0, 0, 0, 4, 3, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 255, 255, 255, 254, 255, 255, 255, 255, 0, 0, 3, 232]))
