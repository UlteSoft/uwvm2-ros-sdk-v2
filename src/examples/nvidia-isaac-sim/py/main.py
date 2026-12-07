import nvidia_isaac_sim_observation as obs
def check(data):
    assert obs.read_clock_sec(data) == 5
    assert obs.read_clock_sec(data[:-1]) is None
    assert obs.read_clock_nanosec(data) == 62500000
    assert obs.read_clock_nanosec(data[:-1]) is None
check(obs.encode_sample())
check(bytes([0, 0, 0, 0, 0, 0, 0, 5, 3, 185, 172, 160]))
