import pal_observation as obs
def check(data):
    assert obs.read_charge_state(data) == 3
    assert obs.read_charge_state(data[:-1]) is None
    assert obs.read_battery_percentage(data) == 67.5
    assert obs.read_battery_percentage(data[:-1]) is None
check(obs.encode_sample())
