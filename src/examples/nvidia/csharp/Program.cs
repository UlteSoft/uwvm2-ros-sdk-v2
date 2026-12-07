using UwRosV2.Platform;
internal static class Program {
    private static bool Check(byte[] data) {
        ulong bits;
        if (!Observation.ReadBits_left_ticks(data, data.Length, out bits) || bits != 305419896UL) return false;
        if (Observation.ReadBits_left_ticks(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_right_ticks(data, data.Length, out bits) || bits != 7654321UL) return false;
        if (Observation.ReadBits_right_ticks(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_encoder_timestamp(data, data.Length, out bits) || bits != 4294967301UL) return false;
        if (Observation.ReadBits_encoder_timestamp(data, data.Length - 1, out bits)) return false;
        return true;
    }
    public static int Main() {
        if (!Check(Observation.SampleFrame())) return 1;
        if (!Check(new byte[]{0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x06, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00, 0x12, 0x34, 0x56, 0x78, 0x00, 0x74, 0xcb, 0xb1, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x05})) return 2;
        return 0;
    }
}
