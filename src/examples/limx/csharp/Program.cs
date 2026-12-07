using UwRosV2.Platform;
internal static class Program {
    private static bool Check(byte[] data) {
        ulong bits;
        if (!Observation.ReadBits_estimate_height(data, data.Length, out bits) || bits != 4603804719079489536UL) return false;
        if (Observation.ReadBits_estimate_height(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_header_seq(data, data.Length, out bits) || bits != 524UL) return false;
        if (Observation.ReadBits_header_seq(data, data.Length - 1, out bits)) return false;
        return true;
    }
    public static int Main() {
        if (!Check(Observation.SampleFrame())) return 1;
        return 0;
    }
}
