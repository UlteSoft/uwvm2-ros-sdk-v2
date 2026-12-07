using UwRosV2.Platform;
internal static class Program {
    private static bool Check(byte[] data) {
        ulong bits;
        if (!Observation.ReadBits_x(data, data.Length, out bits) || bits != 1095237632UL) return false;
        if (Observation.ReadBits_x(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_y(data, data.Length, out bits) || bits != 3224371200UL) return false;
        if (Observation.ReadBits_y(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_z(data, data.Length, out bits) || bits != 1056964608UL) return false;
        if (Observation.ReadBits_z(data, data.Length - 1, out bits)) return false;
        return true;
    }
    public static int Main() {
        if (!Check(Observation.SampleFrame())) return 1;
        return 0;
    }
}
