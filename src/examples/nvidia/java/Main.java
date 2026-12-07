package example;
import u2rosv2.platform.nvidia.Observation;
public final class Main {
    private static void check(byte[] data) {
        Long v_left_ticks = Observation.readBits_left_ticks(data, data.length);
        if (v_left_ticks == null || v_left_ticks.longValue() != 305419896L) throw new RuntimeException("left_ticks");
        if (Observation.readBits_left_ticks(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_right_ticks = Observation.readBits_right_ticks(data, data.length);
        if (v_right_ticks == null || v_right_ticks.longValue() != 7654321L) throw new RuntimeException("right_ticks");
        if (Observation.readBits_right_ticks(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_encoder_timestamp = Observation.readBits_encoder_timestamp(data, data.length);
        if (v_encoder_timestamp == null || v_encoder_timestamp.longValue() != 4294967301L) throw new RuntimeException("encoder_timestamp");
        if (Observation.readBits_encoder_timestamp(data, data.length - 1) != null) throw new RuntimeException("trunc");
    }
    public static void main(String[] args) {
        check(Observation.sampleFrame());
        check(new byte[]{(byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x06, (byte)0x66, (byte)0x72, (byte)0x61, (byte)0x6d, (byte)0x65, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x12, (byte)0x34, (byte)0x56, (byte)0x78, (byte)0x00, (byte)0x74, (byte)0xcb, (byte)0xb1, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x05});
    }
}
