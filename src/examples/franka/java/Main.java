package example;
import u2rosv2.platform.franka.Observation;
public final class Main {
    private static void check(byte[] data) {
        Long v_position = Observation.readBits_position(data, data.length, 1);
        if (v_position == null || v_position.longValue() != -4616189618054758400L) throw new RuntimeException("position");
        if (Observation.readBits_position(data, data.length - 1, 1) != null) throw new RuntimeException("trunc");
        Long v_desired_position = Observation.readBits_desired_position(data, data.length, 1);
        if (v_desired_position == null || v_desired_position.longValue() != 4607182418800017408L) throw new RuntimeException("desired_position");
        if (Observation.readBits_desired_position(data, data.length - 1, 1) != null) throw new RuntimeException("trunc");
        Long v_commanded_position = Observation.readBits_commanded_position(data, data.length, 1);
        if (v_commanded_position == null || v_commanded_position.longValue() != -4616189618054758400L) throw new RuntimeException("commanded_position");
        if (Observation.readBits_commanded_position(data, data.length - 1, 1) != null) throw new RuntimeException("trunc");
        Long v_commanded_velocity = Observation.readBits_commanded_velocity(data, data.length, 1);
        if (v_commanded_velocity == null || v_commanded_velocity.longValue() != -4634204016564240384L) throw new RuntimeException("commanded_velocity");
        if (Observation.readBits_commanded_velocity(data, data.length - 1, 1) != null) throw new RuntimeException("trunc");
        Long v_commanded_acceleration = Observation.readBits_commanded_acceleration(data, data.length, 1);
        if (v_commanded_acceleration == null || v_commanded_acceleration.longValue() != -4625196817309499392L) throw new RuntimeException("commanded_acceleration");
        if (Observation.readBits_commanded_acceleration(data, data.length - 1, 1) != null) throw new RuntimeException("trunc");
    }
    public static void main(String[] args) {
        check(Observation.sampleFrame());
        check(new byte[]{(byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x3f, (byte)0xf2, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0xbf, (byte)0xf0, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0xbf, (byte)0xe8, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x3f, (byte)0xf0, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x3f, (byte)0xd0, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0xbf, (byte)0xf0, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x3f, (byte)0xa0, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0xbf, (byte)0xb0, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x3f, (byte)0xc0, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0xbf, (byte)0xd0, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00});
    }
}
