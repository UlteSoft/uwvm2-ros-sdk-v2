import flexiv_observation as obs
def check(data):
    assert obs.read_pin(data) == 6
    assert obs.read_pin(data[:-1]) is None
    assert obs.read_state(data) == True
    assert obs.read_state(data[:-1]) is None
check(obs.encode_sample())
check(bytes([0, 0, 0, 0, 6, 1]))
