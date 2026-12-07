package example;
import u2rosv2.platform.fanuc.Observation;
public final class Main {
    private static void check(byte[] data) {
        Long v_force_x = Observation.readBits_force_x(data, data.length);
        if (v_force_x == null || v_force_x.longValue() != 3223322624L) throw new RuntimeException("force_x");
        if (Observation.readBits_force_x(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_force_z = Observation.readBits_force_z(data, data.length);
        if (v_force_z == null || v_force_z.longValue() != 1090781184L) throw new RuntimeException("force_z");
        if (Observation.readBits_force_z(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_moment_z = Observation.readBits_moment_z(data, data.length);
        if (v_moment_z == null || v_moment_z.longValue() != 3187671040L) throw new RuntimeException("moment_z");
        if (Observation.readBits_moment_z(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_fs_type = Observation.readBits_fs_type(data, data.length);
        if (v_fs_type == null || v_fs_type.longValue() != 2L) throw new RuntimeException("fs_type");
        if (Observation.readBits_fs_type(data, data.length - 1) != null) throw new RuntimeException("trunc");
    }
    public static void main(String[] args) {
        check(Observation.sampleFrame());
        check(new byte[]{(byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0xc0, (byte)0x20, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x41, (byte)0x04, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0xbe, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x02});
    }
}
