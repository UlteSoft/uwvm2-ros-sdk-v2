using UwRosV2.Platform;
internal static class Program {
    private static bool Check(byte[] data) {
        ulong bits;
        if (!Observation.ReadBits_rank(data, data.Length, out bits) || bits != 2UL) return false;
        if (Observation.ReadBits_rank(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_dims(data, data.Length, 1, out bits) || bits != 640UL) return false;
        if (Observation.ReadBits_dims(data, data.Length - 1, 1, out bits)) return false;
        return true;
    }
    public static int Main() {
        if (!Check(Observation.SampleFrame())) return 1;
        if (!Check(new byte[]{0x00, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02, 0x80})) return 2;
        return 0;
    }
}
