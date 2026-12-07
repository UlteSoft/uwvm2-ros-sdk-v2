package example;
import u2rosv2.platform.kuka.Observation;
public final class Main {
    private static void check(byte[] data) {
        Long v_cycle_time = Observation.readBits_cycle_time(data, data.length);
        if (v_cycle_time == null || v_cycle_time.longValue() != 2L) throw new RuntimeException("cycle_time");
        if (Observation.readBits_cycle_time(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_drives_powered = Observation.readBits_drives_powered(data, data.length);
        if (v_drives_powered == null || v_drives_powered.longValue() != 1L) throw new RuntimeException("drives_powered");
        if (Observation.readBits_drives_powered(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_guard_stop = Observation.readBits_guard_stop(data, data.length);
        if (v_guard_stop == null || v_guard_stop.longValue() != 0L) throw new RuntimeException("guard_stop");
        if (Observation.readBits_guard_stop(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_operation_mode = Observation.readBits_operation_mode(data, data.length);
        if (v_operation_mode == null || v_operation_mode.longValue() != 3L) throw new RuntimeException("operation_mode");
        if (Observation.readBits_operation_mode(data, data.length - 1) != null) throw new RuntimeException("trunc");
    }
    public static void main(String[] args) {
        check(Observation.sampleFrame());
        check(new byte[]{(byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x02, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x03, (byte)0x00});
    }
}
