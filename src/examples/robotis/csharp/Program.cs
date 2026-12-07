using UwRosV2.Platform;
internal static class Program {
    private static bool Check(byte[] data) {
        ulong bits;
        if (!Observation.ReadBits_bumper(data, data.Length, out bits) || bits != 3UL) return false;
        if (Observation.ReadBits_bumper(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_left_encoder(data, data.Length, out bits) || bits != 4294967191UL) return false;
        if (Observation.ReadBits_left_encoder(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_right_encoder(data, data.Length, out bits) || bits != 300UL) return false;
        if (Observation.ReadBits_right_encoder(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_battery(data, data.Length, out bits) || bits != 1094975488UL) return false;
        if (Observation.ReadBits_battery(data, data.Length - 1, out bits)) return false;
        return true;
    }
    public static int Main() {
        if (!Check(Observation.SampleFrame())) return 1;
        return 0;
    }
}
