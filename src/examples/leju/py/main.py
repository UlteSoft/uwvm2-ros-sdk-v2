import leju_observation as obs
def check(data):
    assert obs.read_voltage(data) == 48750
    assert obs.read_voltage(data[:-1]) is None
    assert obs.read_current(data) == -2100
    assert obs.read_current(data[:-1]) is None
    assert obs.read_percentage(data) == 65
    assert obs.read_percentage(data[:-1]) is None
    assert obs.read_temperatures(data, 1) == -3
    assert obs.read_temperatures(data[:-1], 1) is None
    assert obs.read_temperatures(data, -1) is None
check(obs.encode_sample())
