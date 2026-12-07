package example;
import u2rosv2.platform.booster.Observation;
public final class Main {
    private static void check(byte[] data) {
        Long v_rpy = Observation.readBits_rpy(data, data.length, 1);
        if (v_rpy == null || v_rpy.longValue() != 1048576000L) throw new RuntimeException("rpy");
        if (Observation.readBits_rpy(data, data.length - 1, 1) != null) throw new RuntimeException("trunc");
        Long v_gyro = Observation.readBits_gyro(data, data.length, 1);
        if (v_gyro == null || v_gyro.longValue() != 3217031168L) throw new RuntimeException("gyro");
        if (Observation.readBits_gyro(data, data.length - 1, 1) != null) throw new RuntimeException("trunc");
        Long v_acc = Observation.readBits_acc(data, data.length, 1);
        if (v_acc == null || v_acc.longValue() != 1092354048L) throw new RuntimeException("acc");
        if (Observation.readBits_acc(data, data.length - 1, 1) != null) throw new RuntimeException("trunc");
    }
    public static void main(String[] args) {
        check(Observation.sampleFrame());
        check(new byte[]{(byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x3e, (byte)0x80, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0xbf, (byte)0xc0, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x41, (byte)0x1c, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00});
    }
}
