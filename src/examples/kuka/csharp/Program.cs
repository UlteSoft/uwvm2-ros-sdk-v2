using UwRosV2.Platform;
internal static class Program {
    private static bool Check(byte[] data) {
        ulong bits;
        if (!Observation.ReadBits_cycle_time(data, data.Length, out bits) || bits != 2UL) return false;
        if (Observation.ReadBits_cycle_time(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_drives_powered(data, data.Length, out bits) || bits != 1UL) return false;
        if (Observation.ReadBits_drives_powered(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_guard_stop(data, data.Length, out bits) || bits != 0UL) return false;
        if (Observation.ReadBits_guard_stop(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_operation_mode(data, data.Length, out bits) || bits != 3UL) return false;
        if (Observation.ReadBits_operation_mode(data, data.Length - 1, out bits)) return false;
        return true;
    }
    public static int Main() {
        if (!Check(Observation.SampleFrame())) return 1;
        if (!Check(new byte[]{0x00, 0x00, 0x00, 0x00, 0x00, 0x02, 0x01, 0x00, 0x00, 0x00, 0x00, 0x03, 0x00})) return 2;
        return 0;
    }
}
