using UwRosV2.Platform;
internal static class Program {
    private static bool Check(byte[] data) {
        ulong bits;
        if (!Observation.ReadBits_roll(data, data.Length, out bits) || bits != 1048576000UL) return false;
        if (Observation.ReadBits_roll(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_yaw(data, data.Length, out bits) || bits != 3208642560UL) return false;
        if (Observation.ReadBits_yaw(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_omega_z(data, data.Length, out bits) || bits != 1069547520UL) return false;
        if (Observation.ReadBits_omega_z(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_acc_z(data, data.Length, out bits) || bits != 1092091904UL) return false;
        if (Observation.ReadBits_acc_z(data, data.Length - 1, out bits)) return false;
        return true;
    }
    public static int Main() {
        if (!Check(Observation.SampleFrame())) return 1;
        if (!Check(new byte[]{0x00, 0x00, 0x00, 0x00, 0x3e, 0x80, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0x40, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xc0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x41, 0x18, 0x00, 0x00})) return 2;
        return 0;
    }
}
