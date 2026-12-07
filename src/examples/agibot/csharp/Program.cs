using UwRosV2.Platform;
internal static class Program {
    private static bool Check(byte[] data) {
        ulong bits;
        if (!Observation.ReadBits_position(data, data.Length, out bits) || bits != 4602678819172646912UL) return false;
        if (Observation.ReadBits_position(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_velocity(data, data.Length, out bits) || bits != 13821547256400052224UL) return false;
        if (Observation.ReadBits_velocity(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_effort(data, data.Length, out bits) || bits != 4610560118520545280UL) return false;
        if (Observation.ReadBits_effort(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_error_code(data, data.Length, out bits) || bits != 257UL) return false;
        if (Observation.ReadBits_error_code(data, data.Length - 1, out bits)) return false;
        return true;
    }
    public static int Main() {
        if (!Check(Observation.SampleFrame())) return 1;
        if (!Check(new byte[]{0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x06, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xd0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xfc, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x01})) return 2;
        return 0;
    }
}
