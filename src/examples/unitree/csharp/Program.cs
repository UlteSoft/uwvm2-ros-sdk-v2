using UwRosV2.Platform;
internal static class Program {
    private static bool Check(byte[] data) {
        ulong bits;
        if (!Observation.ReadBits_soc(data, data.Length, out bits) || bits != 85UL) return false;
        if (Observation.ReadBits_soc(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_current(data, data.Length, out bits) || bits != 4294966046UL) return false;
        if (Observation.ReadBits_current(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_cycle(data, data.Length, out bits) || bits != 42UL) return false;
        if (Observation.ReadBits_cycle(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_cell_vol(data, data.Length, 1, out bits) || bits != 3980UL) return false;
        if (Observation.ReadBits_cell_vol(data, data.Length - 1, 1, out bits)) return false;
        return true;
    }
    public static int Main() {
        if (!Check(Observation.SampleFrame())) return 1;
        if (!Check(new byte[]{0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x55, 0xff, 0xff, 0xfb, 0x1e, 0x00, 0x2a, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x0f, 0x8c, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00})) return 2;
        return 0;
    }
}
