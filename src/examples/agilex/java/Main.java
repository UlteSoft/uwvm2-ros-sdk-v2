package example;
import u2rosv2.platform.agilex.Observation;
public final class Main {
    private static void check(byte[] data) {
        Long v_soc = Observation.readBits_soc(data, data.length);
        if (v_soc == null || v_soc.longValue() != 4634872519633928192L) throw new RuntimeException("soc");
        if (Observation.readBits_soc(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_battery_voltage = Observation.readBits_battery_voltage(data, data.length);
        if (v_battery_voltage == null || v_battery_voltage.longValue() != 4631987401122643968L) throw new RuntimeException("battery_voltage");
        if (Observation.readBits_battery_voltage(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_battery_current = Observation.readBits_battery_current(data, data.length);
        if (v_battery_current == null || v_battery_current.longValue() != -4613937818241073152L) throw new RuntimeException("battery_current");
        if (Observation.readBits_battery_current(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_alarm_status_1 = Observation.readBits_alarm_status_1(data, data.length);
        if (v_alarm_status_1 == null || v_alarm_status_1.longValue() != 2L) throw new RuntimeException("alarm_status_1");
        if (Observation.readBits_alarm_status_1(data, data.length - 1) != null) throw new RuntimeException("trunc");
    }
    public static void main(String[] args) {
        check(Observation.sampleFrame());
    }
}
