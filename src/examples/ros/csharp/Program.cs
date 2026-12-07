using UwRosV2.Platform;
internal static class Program {
    private static bool Check(byte[] data) {
        ulong bits;
        if (!Observation.ReadBits_x(data, data.Length, out bits) || bits != 4602678819172646912UL) return false;
        if (Observation.ReadBits_x(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_y(data, data.Length, out bits) || bits != 13826050856027422720UL) return false;
        if (Observation.ReadBits_y(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_z(data, data.Length, out bits) || bits != 4602678819172646912UL) return false;
        if (Observation.ReadBits_z(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_w(data, data.Length, out bits) || bits != 4602678819172646912UL) return false;
        if (Observation.ReadBits_w(data, data.Length - 1, out bits)) return false;
        return true;
    }
    public static int Main() {
        if (!Check(Observation.SampleFrame())) return 1;
        if (!Check(new byte[]{0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xe0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00})) return 2;
        return 0;
    }
}
