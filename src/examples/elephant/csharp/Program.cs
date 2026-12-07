using UwRosV2.Platform;
internal static class Program {
    private static bool Check(byte[] data) {
        ulong bits;
        if (!Observation.ReadBits_status(data, data.Length, out bits) || bits != 1UL) return false;
        if (Observation.ReadBits_status(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_pin1(data, data.Length, out bits) || bits != 255UL) return false;
        if (Observation.ReadBits_pin1(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_pin2(data, data.Length, out bits) || bits != 2UL) return false;
        if (Observation.ReadBits_pin2(data, data.Length - 1, out bits)) return false;
        return true;
    }
    public static int Main() {
        if (!Check(Observation.SampleFrame())) return 1;
        return 0;
    }
}
