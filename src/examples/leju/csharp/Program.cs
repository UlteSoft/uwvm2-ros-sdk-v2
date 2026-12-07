using UwRosV2.Platform;
internal static class Program {
    private static bool Check(byte[] data) {
        ulong bits;
        if (!Observation.ReadBits_voltage(data, data.Length, out bits) || bits != 48750UL) return false;
        if (Observation.ReadBits_voltage(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_current(data, data.Length, out bits) || bits != 4294965196UL) return false;
        if (Observation.ReadBits_current(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_percentage(data, data.Length, out bits) || bits != 65UL) return false;
        if (Observation.ReadBits_percentage(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_temperatures(data, data.Length, 1, out bits) || bits != 65533UL) return false;
        if (Observation.ReadBits_temperatures(data, data.Length - 1, 1, out bits)) return false;
        return true;
    }
    public static int Main() {
        if (!Check(Observation.SampleFrame())) return 1;
        return 0;
    }
}
