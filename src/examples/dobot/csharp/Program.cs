using UwRosV2.Platform;
internal static class Program {
    private static bool Check(byte[] data) {
        ulong bits;
        if (!Observation.ReadBits_is_enable(data, data.Length, out bits) || bits != 0UL) return false;
        if (Observation.ReadBits_is_enable(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_is_connected(data, data.Length, out bits) || bits != 1UL) return false;
        if (Observation.ReadBits_is_connected(data, data.Length - 1, out bits)) return false;
        return true;
    }
    public static int Main() {
        if (!Check(Observation.SampleFrame())) return 1;
        if (!Check(new byte[]{0x00, 0x00, 0x00, 0x00, 0x00, 0x01})) return 2;
        return 0;
    }
}
