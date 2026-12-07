import kuka_observation as obs
def check(data):
    assert obs.read_cycle_time(data) == 2
    assert obs.read_cycle_time(data[:-1]) is None
    assert obs.read_drives_powered(data) == True
    assert obs.read_drives_powered(data[:-1]) is None
    assert obs.read_guard_stop(data) == False
    assert obs.read_guard_stop(data[:-1]) is None
    assert obs.read_operation_mode(data) == 3
    assert obs.read_operation_mode(data[:-1]) is None
check(obs.encode_sample())
check(bytes([0, 0, 0, 0, 0, 2, 1, 0, 0, 0, 0, 3, 0]))
