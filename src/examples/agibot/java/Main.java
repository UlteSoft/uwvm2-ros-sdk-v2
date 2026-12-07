package example;
import u2rosv2.platform.agibot.Observation;
public final class Main {
    private static void check(byte[] data) {
        Long v_position = Observation.readBits_position(data, data.length);
        if (v_position == null || v_position.longValue() != 4602678819172646912L) throw new RuntimeException("position");
        if (Observation.readBits_position(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_velocity = Observation.readBits_velocity(data, data.length);
        if (v_velocity == null || v_velocity.longValue() != -4625196817309499392L) throw new RuntimeException("velocity");
        if (Observation.readBits_velocity(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_effort = Observation.readBits_effort(data, data.length);
        if (v_effort == null || v_effort.longValue() != 4610560118520545280L) throw new RuntimeException("effort");
        if (Observation.readBits_effort(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_error_code = Observation.readBits_error_code(data, data.length);
        if (v_error_code == null || v_error_code.longValue() != 257L) throw new RuntimeException("error_code");
        if (Observation.readBits_error_code(data, data.length - 1) != null) throw new RuntimeException("trunc");
    }
    public static void main(String[] args) {
        check(Observation.sampleFrame());
        check(new byte[]{(byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x06, (byte)0x66, (byte)0x72, (byte)0x61, (byte)0x6d, (byte)0x65, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x3f, (byte)0xe0, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0xbf, (byte)0xd0, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x3f, (byte)0xfc, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x01});
    }
}
