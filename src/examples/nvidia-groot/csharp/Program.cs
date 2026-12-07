using UwRosV2.Platform;
internal static class Program {
    private static bool Check(byte[] data) {
        ulong bits;
        if (!Observation.ReadBits_eef_9d(data, data.Length, 1, out bits) || bits != 1040187392UL) return false;
        if (Observation.ReadBits_eef_9d(data, data.Length - 1, 1, out bits)) return false;
        if (!Observation.ReadBits_gripper_position(data, data.Length, out bits) || bits != 1061158912UL) return false;
        if (Observation.ReadBits_gripper_position(data, data.Length - 1, out bits)) return false;
        if (!Observation.ReadBits_joint_position(data, data.Length, 1, out bits) || bits != 3196059648UL) return false;
        if (Observation.ReadBits_joint_position(data, data.Length - 1, 1, out bits)) return false;
        return true;
    }
    public static int Main() {
        if (!Check(Observation.SampleFrame())) return 1;
        return 0;
    }
}
