using UwRosV2.Platform;
internal static class Program {
    private static bool Check(byte[] data) {
        ulong bits;
        if (!Observation.ReadBits_timestamp(data, data.Length, out bits) || bits != 4294967302UL) return false;
        if (Observation.ReadBits_timestamp(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_q(data, data.Length, 1, out bits) || bits != 13817043656772681728UL) return false;
        if (Observation.ReadBits_q(data, data.Length - 1, 1, out bits)) return false;
        if (!Observation.ReadBits_q_dot(data, data.Length, 1, out bits) || bits != 4602678819172646912UL) return false;
        if (Observation.ReadBits_q_dot(data, data.Length - 1, 1, out bits)) return false;
        if (!Observation.ReadBits_lf_touch(data, data.Length, out bits) || bits != 4598175219545276416UL) return false;
        if (Observation.ReadBits_lf_touch(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_rf_touch(data, data.Length, out bits) || bits != 4604930618986332160UL) return false;
        if (Observation.ReadBits_rf_touch(data, data.Length - 1, out bits)) return false;
        return true;
    }
    public static int Main() {
        if (!Check(Observation.SampleFrame())) return 1;
        return 0;
    }
}
