using UwRosV2.Platform;
internal static class Program {
    private static bool Check(byte[] data) {
        ulong bits;
        if (!Observation.ReadBits_charge_state(data, data.Length, out bits) || bits != 3UL) return false;
        if (Observation.ReadBits_charge_state(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_battery_percentage(data, data.Length, out bits) || bits != 1116143616UL) return false;
        if (Observation.ReadBits_battery_percentage(data, data.Length - 1, out bits)) return false;
        return true;
    }
    public static int Main() {
        if (!Check(Observation.SampleFrame())) return 1;
        return 0;
    }
}
