import universal_robots_observation as obs
def check(data):
    assert obs.read_status(data) == 3
    assert obs.read_status(data[:-1]) is None
check(obs.encode_sample())
check(bytes([0, 0, 0, 0, 3]))
