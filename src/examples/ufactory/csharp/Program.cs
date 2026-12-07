using UwRosV2.Platform;
internal static class Program {
    private static bool Check(byte[] data) {
        ulong bits;
        if (!Observation.ReadBits_digital_1(data, data.Length, out bits) || bits != 1UL) return false;
        if (Observation.ReadBits_digital_1(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_digital_2(data, data.Length, out bits) || bits != 0UL) return false;
        if (Observation.ReadBits_digital_2(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_analog_1(data, data.Length, out bits) || bits != 1067450368UL) return false;
        if (Observation.ReadBits_analog_1(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_analog_2(data, data.Length, out bits) || bits != 1080033280UL) return false;
        if (Observation.ReadBits_analog_2(data, data.Length - 1, out bits)) return false;
        return true;
    }
    public static int Main() {
        if (!Check(Observation.SampleFrame())) return 1;
        return 0;
    }
}
