using UwRosV2.Platform;
internal static class Program {
    private static bool Check(byte[] data) {
        ulong bits;
        if (!Observation.ReadBits_soc(data, data.Length, out bits) || bits != 4634872519633928192UL) return false;
        if (Observation.ReadBits_soc(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_battery_voltage(data, data.Length, out bits) || bits != 4631987401122643968UL) return false;
        if (Observation.ReadBits_battery_voltage(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_battery_current(data, data.Length, out bits) || bits != 13832806255468478464UL) return false;
        if (Observation.ReadBits_battery_current(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_alarm_status_1(data, data.Length, out bits) || bits != 2UL) return false;
        if (Observation.ReadBits_alarm_status_1(data, data.Length - 1, out bits)) return false;
        return true;
    }
    public static int Main() {
        if (!Check(Observation.SampleFrame())) return 1;
        return 0;
    }
}
