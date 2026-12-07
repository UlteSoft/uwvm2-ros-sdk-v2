package example;
import u2rosv2.platform.unitree.Observation;
public final class Main {
    private static void check(byte[] data) {
        Long v_soc = Observation.readBits_soc(data, data.length);
        if (v_soc == null || v_soc.longValue() != 85L) throw new RuntimeException("soc");
        if (Observation.readBits_soc(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_current = Observation.readBits_current(data, data.length);
        if (v_current == null || v_current.longValue() != 4294966046L) throw new RuntimeException("current");
        if (Observation.readBits_current(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_cycle = Observation.readBits_cycle(data, data.length);
        if (v_cycle == null || v_cycle.longValue() != 42L) throw new RuntimeException("cycle");
        if (Observation.readBits_cycle(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_cell_vol = Observation.readBits_cell_vol(data, data.length, 1);
        if (v_cell_vol == null || v_cell_vol.longValue() != 3980L) throw new RuntimeException("cell_vol");
        if (Observation.readBits_cell_vol(data, data.length - 1, 1) != null) throw new RuntimeException("trunc");
    }
    public static void main(String[] args) {
        check(Observation.sampleFrame());
        check(new byte[]{(byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x55, (byte)0xff, (byte)0xff, (byte)0xfb, (byte)0x1e, (byte)0x00, (byte)0x2a, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x0f, (byte)0x8c, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00});
    }
}
