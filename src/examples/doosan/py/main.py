import doosan_observation as obs
def check(data):
    assert obs.read_level(data) == 2
    assert obs.read_level(data[:-1]) is None
    assert obs.read_group(data) == 3
    assert obs.read_group(data[:-1]) is None
    assert obs.read_index(data) == -7
    assert obs.read_index(data[:-1]) is None
check(obs.encode_sample())
