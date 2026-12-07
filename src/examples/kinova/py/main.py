import kinova_observation as obs
def check(data):
    assert obs.read_feedback_id_identifier(data) == 1234
    assert obs.read_feedback_id_identifier(data[:-1]) is None
    assert obs.read_jitter_comm(data) == 150
    assert obs.read_jitter_comm(data[:-1]) is None
    assert obs.read_voltage(data) == 47.5
    assert obs.read_voltage(data[:-1]) is None
    assert obs.read_temperature_motor(data) == 42.25
    assert obs.read_temperature_motor(data[:-1]) is None
check(obs.encode_sample())
