package example;
import u2rosv2.platform.ros.Observation;
public final class Main {
    private static void check(byte[] data) {
        Long v_x = Observation.readBits_x(data, data.length);
        if (v_x == null || v_x.longValue() != 4602678819172646912L) throw new RuntimeException("x");
        if (Observation.readBits_x(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_y = Observation.readBits_y(data, data.length);
        if (v_y == null || v_y.longValue() != -4620693217682128896L) throw new RuntimeException("y");
        if (Observation.readBits_y(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_z = Observation.readBits_z(data, data.length);
        if (v_z == null || v_z.longValue() != 4602678819172646912L) throw new RuntimeException("z");
        if (Observation.readBits_z(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_w = Observation.readBits_w(data, data.length);
        if (v_w == null || v_w.longValue() != 4602678819172646912L) throw new RuntimeException("w");
        if (Observation.readBits_w(data, data.length - 1) != null) throw new RuntimeException("trunc");
    }
    public static void main(String[] args) {
        check(Observation.sampleFrame());
        check(new byte[]{(byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x3f, (byte)0xe0, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0xbf, (byte)0xe0, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x3f, (byte)0xe0, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x3f, (byte)0xe0, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00});
    }
}
