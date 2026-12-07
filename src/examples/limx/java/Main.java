package example;
import u2rosv2.platform.limx.Observation;
public final class Main {
    private static void check(byte[] data) {
        Long v_estimate_height = Observation.readBits_estimate_height(data, data.length);
        if (v_estimate_height == null || v_estimate_height.longValue() != 4603804719079489536L) throw new RuntimeException("estimate_height");
        if (Observation.readBits_estimate_height(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_header_seq = Observation.readBits_header_seq(data, data.length);
        if (v_header_seq == null || v_header_seq.longValue() != 524L) throw new RuntimeException("header_seq");
        if (Observation.readBits_header_seq(data, data.length - 1) != null) throw new RuntimeException("trunc");
    }
    public static void main(String[] args) {
        check(Observation.sampleFrame());
    }
}
