import nvidia_observation as obs
def check(data):
    assert obs.read_left_ticks(data) == 305419896
    assert obs.read_left_ticks(data[:-1]) is None
    assert obs.read_right_ticks(data) == 7654321
    assert obs.read_right_ticks(data[:-1]) is None
    assert obs.read_encoder_timestamp(data) == 4294967301
    assert obs.read_encoder_timestamp(data[:-1]) is None
check(obs.encode_sample())
check(bytes([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 18, 52, 86, 120, 0, 116, 203, 177, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 5]))
