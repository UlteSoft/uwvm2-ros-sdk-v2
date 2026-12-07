import dobot_observation as obs
def check(data):
    assert obs.read_is_enable(data) == False
    assert obs.read_is_enable(data[:-1]) is None
    assert obs.read_is_connected(data) == True
    assert obs.read_is_connected(data[:-1]) is None
check(obs.encode_sample())
check(bytes([0, 0, 0, 0, 0, 1]))
