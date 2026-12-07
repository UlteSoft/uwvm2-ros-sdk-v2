import agilex_observation as obs
def check(data):
    assert obs.read_soc(data) == 73.5
    assert obs.read_soc(data[:-1]) is None
    assert obs.read_battery_voltage(data) == 48.25
    assert obs.read_battery_voltage(data[:-1]) is None
    assert obs.read_battery_current(data) == -1.5
    assert obs.read_battery_current(data[:-1]) is None
    assert obs.read_alarm_status_1(data) == 2
    assert obs.read_alarm_status_1(data[:-1]) is None
check(obs.encode_sample())
