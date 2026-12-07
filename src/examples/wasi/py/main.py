import wasi_observation as obs
def check(data):
    assert obs.read_fs_filetype(data) == 4
    assert obs.read_fs_filetype(data[:-1]) is None
    assert obs.read_fs_flags(data) == 1
    assert obs.read_fs_flags(data[:-1]) is None
    assert obs.read_fs_rights_base(data) == 66
    assert obs.read_fs_rights_base(data[:-1]) is None
    assert obs.read_fs_rights_inheriting(data) == 4294967297
    assert obs.read_fs_rights_inheriting(data[:-1]) is None
check(obs.encode_sample())
