package example;
import u2rosv2.platform.deep_robotics.Observation;
public final class Main {
    private static void check(byte[] data) {
        Long v_roll = Observation.readBits_roll(data, data.length);
        if (v_roll == null || v_roll.longValue() != 1048576000L) throw new RuntimeException("roll");
        if (Observation.readBits_roll(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_yaw = Observation.readBits_yaw(data, data.length);
        if (v_yaw == null || v_yaw.longValue() != 3208642560L) throw new RuntimeException("yaw");
        if (Observation.readBits_yaw(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_omega_z = Observation.readBits_omega_z(data, data.length);
        if (v_omega_z == null || v_omega_z.longValue() != 1069547520L) throw new RuntimeException("omega_z");
        if (Observation.readBits_omega_z(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_acc_z = Observation.readBits_acc_z(data, data.length);
        if (v_acc_z == null || v_acc_z.longValue() != 1092091904L) throw new RuntimeException("acc_z");
        if (Observation.readBits_acc_z(data, data.length - 1) != null) throw new RuntimeException("trunc");
    }
    public static void main(String[] args) {
        check(Observation.sampleFrame());
        check(new byte[]{(byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x3e, (byte)0x80, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0xbf, (byte)0x40, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x3f, (byte)0xc0, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x41, (byte)0x18, (byte)0x00, (byte)0x00});
    }
}
