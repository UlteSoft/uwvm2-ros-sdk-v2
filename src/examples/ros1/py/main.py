import ros1_observation as obs
def check(data):
    assert obs.read_data_sec(data) == 301
    assert obs.read_data_sec(data[:-1]) is None
    assert obs.read_data_nsec(data) == 750000000
    assert obs.read_data_nsec(data[:-1]) is None
check(obs.encode_sample())
