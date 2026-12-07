import fourier_observation as obs
def check(data):
    assert obs.read_timestamp(data) == 4294967302
    assert obs.read_timestamp(data[:-1]) is None
    assert obs.read_q(data, 1) == -0.125
    assert obs.read_q(data[:-1], 1) is None
    assert obs.read_q(data, -1) is None
    assert obs.read_q_dot(data, 1) == 0.5
    assert obs.read_q_dot(data[:-1], 1) is None
    assert obs.read_q_dot(data, -1) is None
    assert obs.read_lf_touch(data) == 0.25
    assert obs.read_lf_touch(data[:-1]) is None
    assert obs.read_rf_touch(data) == 0.75
    assert obs.read_rf_touch(data[:-1]) is None
check(obs.encode_sample())
