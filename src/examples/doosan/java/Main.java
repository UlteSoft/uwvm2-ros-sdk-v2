package example;
import u2rosv2.platform.doosan.Observation;
public final class Main {
    private static void check(byte[] data) {
        Long v_level = Observation.readBits_level(data, data.length);
        if (v_level == null || v_level.longValue() != 2L) throw new RuntimeException("level");
        if (Observation.readBits_level(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_group = Observation.readBits_group(data, data.length);
        if (v_group == null || v_group.longValue() != 3L) throw new RuntimeException("group");
        if (Observation.readBits_group(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_index = Observation.readBits_index(data, data.length);
        if (v_index == null || v_index.longValue() != 4294967289L) throw new RuntimeException("index");
        if (Observation.readBits_index(data, data.length - 1) != null) throw new RuntimeException("trunc");
    }
    public static void main(String[] args) {
        check(Observation.sampleFrame());
    }
}
