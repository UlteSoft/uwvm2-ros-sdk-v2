import elephant_observation as obs
def check(data):
    assert obs.read_status(data) == True
    assert obs.read_status(data[:-1]) is None
    assert obs.read_pin1(data) == -1
    assert obs.read_pin1(data[:-1]) is None
    assert obs.read_pin2(data) == 2
    assert obs.read_pin2(data[:-1]) is None
check(obs.encode_sample())
