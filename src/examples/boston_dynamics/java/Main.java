package example;
import u2rosv2.platform.boston_dynamics.Observation;
public final class Main {
    private static void check(byte[] data) {
        Long v_x = Observation.readBits_x(data, data.length, 1);
        if (v_x == null || v_x.longValue() != 3204448256L) throw new RuntimeException("x");
        if (Observation.readBits_x(data, data.length - 1, 1) != null) throw new RuntimeException("trunc");
        Long v_y = Observation.readBits_y(data, data.length, 1);
        if (v_y == null || v_y.longValue() != 1067450368L) throw new RuntimeException("y");
        if (Observation.readBits_y(data, data.length - 1, 1) != null) throw new RuntimeException("trunc");
        Long v_z = Observation.readBits_z(data, data.length, 1);
        if (v_z == null || v_z.longValue() != 1061158912L) throw new RuntimeException("z");
        if (Observation.readBits_z(data, data.length - 1, 1) != null) throw new RuntimeException("trunc");
    }
    public static void main(String[] args) {
        check(Observation.sampleFrame());
    }
}
