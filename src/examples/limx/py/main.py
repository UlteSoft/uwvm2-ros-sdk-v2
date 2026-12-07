import limx_observation as obs
def check(data):
    assert obs.read_estimate_height(data) == 0.625
    assert obs.read_estimate_height(data[:-1]) is None
    assert obs.read_header_seq(data) == 524
    assert obs.read_header_seq(data[:-1]) is None
check(obs.encode_sample())
