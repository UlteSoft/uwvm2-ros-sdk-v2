using UwRosV2.Platform;
internal static class Program {
    private static bool Check(byte[] data) {
        ulong bits;
        if (!Observation.ReadBits_fs_filetype(data, data.Length, out bits) || bits != 4UL) return false;
        if (Observation.ReadBits_fs_filetype(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_fs_flags(data, data.Length, out bits) || bits != 1UL) return false;
        if (Observation.ReadBits_fs_flags(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_fs_rights_base(data, data.Length, out bits) || bits != 66UL) return false;
        if (Observation.ReadBits_fs_rights_base(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_fs_rights_inheriting(data, data.Length, out bits) || bits != 4294967297UL) return false;
        if (Observation.ReadBits_fs_rights_inheriting(data, data.Length - 1, out bits)) return false;
        return true;
    }
    public static int Main() {
        if (!Check(Observation.SampleFrame())) return 1;
        return 0;
    }
}
