using UwRosV2.Platform;
internal static class Program {
    private static bool Check(byte[] data) {
        ulong bits;
        if (!Observation.ReadBits_feedback_id_identifier(data, data.Length, out bits) || bits != 1234UL) return false;
        if (Observation.ReadBits_feedback_id_identifier(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_jitter_comm(data, data.Length, out bits) || bits != 150UL) return false;
        if (Observation.ReadBits_jitter_comm(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_voltage(data, data.Length, out bits) || bits != 1111359488UL) return false;
        if (Observation.ReadBits_voltage(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_temperature_motor(data, data.Length, out bits) || bits != 1109983232UL) return false;
        if (Observation.ReadBits_temperature_motor(data, data.Length - 1, out bits)) return false;
        return true;
    }
    public static int Main() {
        if (!Check(Observation.SampleFrame())) return 1;
        return 0;
    }
}
