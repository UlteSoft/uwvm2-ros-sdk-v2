using UwRosV2.Platform;
internal static class Program {
    private static bool Check(byte[] data) {
        ulong bits;
        if (!Observation.ReadBits_number(data, data.Length, out bits) || bits != 1027UL) return false;
        if (Observation.ReadBits_number(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_sub_code(data, data.Length, out bits) || bits != 4294967294UL) return false;
        if (Observation.ReadBits_sub_code(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_datetime_sec(data, data.Length, out bits) || bits != 4294967295UL) return false;
        if (Observation.ReadBits_datetime_sec(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_datetime_nanosec(data, data.Length, out bits) || bits != 1000UL) return false;
        if (Observation.ReadBits_datetime_nanosec(data, data.Length - 1, out bits)) return false;
        return true;
    }
    public static int Main() {
        if (!Check(Observation.SampleFrame())) return 1;
        if (!Check(new byte[]{0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x04, 0x03, 0x00, 0x00, 0x00, 0x06, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00, 0xff, 0xff, 0xff, 0xfe, 0xff, 0xff, 0xff, 0xff, 0x00, 0x00, 0x03, 0xe8})) return 2;
        return 0;
    }
}
