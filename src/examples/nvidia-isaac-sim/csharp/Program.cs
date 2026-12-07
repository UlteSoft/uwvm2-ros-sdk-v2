using UwRosV2.Platform;
internal static class Program {
    private static bool Check(byte[] data) {
        ulong bits;
        if (!Observation.ReadBits_clock_sec(data, data.Length, out bits) || bits != 5UL) return false;
        if (Observation.ReadBits_clock_sec(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_clock_nanosec(data, data.Length, out bits) || bits != 62500000UL) return false;
        if (Observation.ReadBits_clock_nanosec(data, data.Length - 1, out bits)) return false;
        return true;
    }
    public static int Main() {
        if (!Check(Observation.SampleFrame())) return 1;
        if (!Check(new byte[]{0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x05, 0x03, 0xb9, 0xac, 0xa0})) return 2;
        return 0;
    }
}
