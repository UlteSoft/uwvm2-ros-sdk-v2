package example;
import u2rosv2.platform.robotis.Observation;
public final class Main {
    private static void check(byte[] data) {
        Long v_bumper = Observation.readBits_bumper(data, data.length);
        if (v_bumper == null || v_bumper.longValue() != 3L) throw new RuntimeException("bumper");
        if (Observation.readBits_bumper(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_left_encoder = Observation.readBits_left_encoder(data, data.length);
        if (v_left_encoder == null || v_left_encoder.longValue() != 4294967191L) throw new RuntimeException("left_encoder");
        if (Observation.readBits_left_encoder(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_right_encoder = Observation.readBits_right_encoder(data, data.length);
        if (v_right_encoder == null || v_right_encoder.longValue() != 300L) throw new RuntimeException("right_encoder");
        if (Observation.readBits_right_encoder(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_battery = Observation.readBits_battery(data, data.length);
        if (v_battery == null || v_battery.longValue() != 1094975488L) throw new RuntimeException("battery");
        if (Observation.readBits_battery(data, data.length - 1) != null) throw new RuntimeException("trunc");
    }
    public static void main(String[] args) {
        check(Observation.sampleFrame());
    }
}
