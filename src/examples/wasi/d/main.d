import uwrosv2.wasi.observation;
bool check(scope const(ubyte)[] data) {
    { ubyte v; if (!read_fs_filetype(data, v) || v != 4) return false;
      if (read_fs_filetype(data[0 .. $ - 1], v)) return false; }
    { ushort v; if (!read_fs_flags(data, v) || v != 1) return false;
      if (read_fs_flags(data[0 .. $ - 1], v)) return false; }
    { ulong v; if (!read_fs_rights_base(data, v) || v != 66UL) return false;
      if (read_fs_rights_base(data[0 .. $ - 1], v)) return false; }
    { ulong v; if (!read_fs_rights_inheriting(data, v) || v != 4294967297UL) return false;
      if (read_fs_rights_inheriting(data[0 .. $ - 1], v)) return false; }
    return true;
}
int main() {
    if (!check(SAMPLE_FRAME[])) return 1;
    return 0;
}
