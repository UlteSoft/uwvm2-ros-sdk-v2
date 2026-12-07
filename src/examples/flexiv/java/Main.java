package example;
import u2rosv2.platform.flexiv.Observation;
public final class Main {
    private static void check(byte[] data) {
        Long v_pin = Observation.readBits_pin(data, data.length);
        if (v_pin == null || v_pin.longValue() != 6L) throw new RuntimeException("pin");
        if (Observation.readBits_pin(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_state = Observation.readBits_state(data, data.length);
        if (v_state == null || v_state.longValue() != 1L) throw new RuntimeException("state");
        if (Observation.readBits_state(data, data.length - 1) != null) throw new RuntimeException("trunc");
    }
    public static void main(String[] args) {
        check(Observation.sampleFrame());
        check(new byte[]{(byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x06, (byte)0x01});
    }
}
