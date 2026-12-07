using UwRosV2.Platform;
internal static class Program {
    private static bool Check(byte[] data) {
        ulong bits;
        if (!Observation.ReadBits_data_sec(data, data.Length, out bits) || bits != 301UL) return false;
        if (Observation.ReadBits_data_sec(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_data_nsec(data, data.Length, out bits) || bits != 750000000UL) return false;
        if (Observation.ReadBits_data_nsec(data, data.Length - 1, out bits)) return false;
        return true;
    }
    public static int Main() {
        if (!Check(Observation.SampleFrame())) return 1;
        return 0;
    }
}
