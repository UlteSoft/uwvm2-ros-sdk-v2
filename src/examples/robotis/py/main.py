import robotis_observation as obs
def check(data):
    assert obs.read_bumper(data) == 3
    assert obs.read_bumper(data[:-1]) is None
    assert obs.read_left_encoder(data) == -105
    assert obs.read_left_encoder(data[:-1]) is None
    assert obs.read_right_encoder(data) == 300
    assert obs.read_right_encoder(data[:-1]) is None
    assert obs.read_battery(data) == 12.25
    assert obs.read_battery(data[:-1]) is None
check(obs.encode_sample())
