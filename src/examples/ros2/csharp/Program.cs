using UwRosV2.Platform;
internal static class Program {
    private static bool Check(byte[] data) {
        ulong bits;
        if (!Observation.ReadBits_sec(data, data.Length, out bits) || bits != 4294967294UL) return false;
        if (Observation.ReadBits_sec(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_nanosec(data, data.Length, out bits) || bits != 300000000UL) return false;
        if (Observation.ReadBits_nanosec(data, data.Length - 1, out bits)) return false;
        return true;
    }
    public static int Main() {
        if (!Check(Observation.SampleFrame())) return 1;
        if (!Check(new byte[]{0x00, 0x00, 0x00, 0x00, 0xff, 0xff, 0xff, 0xfe, 0x11, 0xe1, 0xa3, 0x00})) return 2;
        return 0;
    }
}
