using UwRosV2.Platform;
internal static class Program {
    private static bool Check(byte[] data) {
        ulong bits;
        if (!Observation.ReadBits_force_x(data, data.Length, out bits) || bits != 3223322624UL) return false;
        if (Observation.ReadBits_force_x(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_force_z(data, data.Length, out bits) || bits != 1090781184UL) return false;
        if (Observation.ReadBits_force_z(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_moment_z(data, data.Length, out bits) || bits != 3187671040UL) return false;
        if (Observation.ReadBits_moment_z(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_fs_type(data, data.Length, out bits) || bits != 2UL) return false;
        if (Observation.ReadBits_fs_type(data, data.Length - 1, out bits)) return false;
        return true;
    }
    public static int Main() {
        if (!Check(Observation.SampleFrame())) return 1;
        if (!Check(new byte[]{0x00, 0x00, 0x00, 0x00, 0xc0, 0x20, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x41, 0x04, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbe, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02})) return 2;
        return 0;
    }
}
