using UwRosV2.Platform;
internal static class Program {
    private static bool Check(byte[] data) {
        ulong bits;
        if (!Observation.ReadBits_level(data, data.Length, out bits) || bits != 2UL) return false;
        if (Observation.ReadBits_level(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_group(data, data.Length, out bits) || bits != 3UL) return false;
        if (Observation.ReadBits_group(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_index(data, data.Length, out bits) || bits != 4294967289UL) return false;
        if (Observation.ReadBits_index(data, data.Length - 1, out bits)) return false;
        return true;
    }
    public static int Main() {
        if (!Check(Observation.SampleFrame())) return 1;
        return 0;
    }
}
