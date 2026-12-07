using UwRosV2.Platform;
internal static class Program {
    private static bool Check(byte[] data) {
        ulong bits;
        if (!Observation.ReadBits_position(data, data.Length, 1, out bits) || bits != 13830554455654793216UL) return false;
        if (Observation.ReadBits_position(data, data.Length - 1, 1, out bits)) return false;
        if (!Observation.ReadBits_desired_position(data, data.Length, 1, out bits) || bits != 4607182418800017408UL) return false;
        if (Observation.ReadBits_desired_position(data, data.Length - 1, 1, out bits)) return false;
        if (!Observation.ReadBits_commanded_position(data, data.Length, 1, out bits) || bits != 13830554455654793216UL) return false;
        if (Observation.ReadBits_commanded_position(data, data.Length - 1, 1, out bits)) return false;
        if (!Observation.ReadBits_commanded_velocity(data, data.Length, 1, out bits) || bits != 13812540057145311232UL) return false;
        if (Observation.ReadBits_commanded_velocity(data, data.Length - 1, 1, out bits)) return false;
        if (!Observation.ReadBits_commanded_acceleration(data, data.Length, 1, out bits) || bits != 13821547256400052224UL) return false;
        if (Observation.ReadBits_commanded_acceleration(data, data.Length - 1, 1, out bits)) return false;
        return true;
    }
    public static int Main() {
        if (!Check(Observation.SampleFrame())) return 1;
        if (!Check(new byte[]{0x00, 0x00, 0x00, 0x00, 0x3f, 0xf2, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xf0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xe8, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xf0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xd0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xf0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xa0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xb0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xc0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xd0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00})) return 2;
        return 0;
    }
}
