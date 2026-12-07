using UwRosV2.Platform;
internal static class Program {
    private static bool Check(byte[] data) {
        ulong bits;
        if (!Observation.ReadBits_x(data, data.Length, 1, out bits) || bits != 3204448256UL) return false;
        if (Observation.ReadBits_x(data, data.Length - 1, 1, out bits)) return false;
        if (!Observation.ReadBits_y(data, data.Length, 1, out bits) || bits != 1067450368UL) return false;
        if (Observation.ReadBits_y(data, data.Length - 1, 1, out bits)) return false;
        if (!Observation.ReadBits_z(data, data.Length, 1, out bits) || bits != 1061158912UL) return false;
        if (Observation.ReadBits_z(data, data.Length - 1, 1, out bits)) return false;
        return true;
    }
    public static int Main() {
        if (!Check(Observation.SampleFrame())) return 1;
        return 0;
    }
}
