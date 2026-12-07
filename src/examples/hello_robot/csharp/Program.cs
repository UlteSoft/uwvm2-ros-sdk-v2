using UwRosV2.Platform;
internal static class Program {
    private static bool Check(byte[] data) {
        ulong bits;
        if (!Observation.ReadBits_ax(data, data.Length, out bits) || bits != 1056964608UL) return false;
        if (Observation.ReadBits_ax(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_az(data, data.Length, out bits) || bits != 1092091904UL) return false;
        if (Observation.ReadBits_az(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_a0(data, data.Length, out bits) || bits != 65416UL) return false;
        if (Observation.ReadBits_a0(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_single_tap_count(data, data.Length, out bits) || bits != 513UL) return false;
        if (Observation.ReadBits_single_tap_count(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_timestamp(data, data.Length, out bits) || bits != 305419896UL) return false;
        if (Observation.ReadBits_timestamp(data, data.Length - 1, out bits)) return false;
        return true;
    }
    public static int Main() {
        if (!Check(Observation.SampleFrame())) return 1;
        return 0;
    }
}
