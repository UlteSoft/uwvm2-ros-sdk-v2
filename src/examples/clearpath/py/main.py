import clearpath_observation as obs
def check(data):
    assert obs.read_state(data) == 3
    assert obs.read_state(data[:-1]) is None
check(obs.encode_sample())
