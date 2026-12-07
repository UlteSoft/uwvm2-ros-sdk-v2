import ufactory_observation as obs
def check(data):
    assert obs.read_digital_1(data) == 1
    assert obs.read_digital_1(data[:-1]) is None
    assert obs.read_digital_2(data) == 0
    assert obs.read_digital_2(data[:-1]) is None
    assert obs.read_analog_1(data) == 1.25
    assert obs.read_analog_1(data[:-1]) is None
    assert obs.read_analog_2(data) == 3.5
    assert obs.read_analog_2(data[:-1]) is None
check(obs.encode_sample())
