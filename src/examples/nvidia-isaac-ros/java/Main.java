package example;
import u2rosv2.platform.nvidia_isaac_ros.Observation;
public final class Main {
    private static void check(byte[] data) {
        Long v_rank = Observation.readBits_rank(data, data.length);
        if (v_rank == null || v_rank.longValue() != 2L) throw new RuntimeException("rank");
        if (Observation.readBits_rank(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_dims = Observation.readBits_dims(data, data.length, 1);
        if (v_dims == null || v_dims.longValue() != 640L) throw new RuntimeException("dims");
        if (Observation.readBits_dims(data, data.length - 1, 1) != null) throw new RuntimeException("trunc");
    }
    public static void main(String[] args) {
        check(Observation.sampleFrame());
        check(new byte[]{(byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x02, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x02, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x02, (byte)0x80});
    }
}
