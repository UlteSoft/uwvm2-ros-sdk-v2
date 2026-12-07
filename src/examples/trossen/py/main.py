import trossen_observation as obs
def check(data):
    assert obs.read_temps(data, 1) == 41
    assert obs.read_temps(data[:-1], 1) is None
    assert obs.read_temps(data, -1) is None
check(obs.encode_sample())
