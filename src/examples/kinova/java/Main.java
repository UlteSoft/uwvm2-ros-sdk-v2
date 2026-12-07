package example;
import u2rosv2.platform.kinova.Observation;
public final class Main {
    private static void check(byte[] data) {
        Long v_feedback_id_identifier = Observation.readBits_feedback_id_identifier(data, data.length);
        if (v_feedback_id_identifier == null || v_feedback_id_identifier.longValue() != 1234L) throw new RuntimeException("feedback_id_identifier");
        if (Observation.readBits_feedback_id_identifier(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_jitter_comm = Observation.readBits_jitter_comm(data, data.length);
        if (v_jitter_comm == null || v_jitter_comm.longValue() != 150L) throw new RuntimeException("jitter_comm");
        if (Observation.readBits_jitter_comm(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_voltage = Observation.readBits_voltage(data, data.length);
        if (v_voltage == null || v_voltage.longValue() != 1111359488L) throw new RuntimeException("voltage");
        if (Observation.readBits_voltage(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_temperature_motor = Observation.readBits_temperature_motor(data, data.length);
        if (v_temperature_motor == null || v_temperature_motor.longValue() != 1109983232L) throw new RuntimeException("temperature_motor");
        if (Observation.readBits_temperature_motor(data, data.length - 1) != null) throw new RuntimeException("trunc");
    }
    public static void main(String[] args) {
        check(Observation.sampleFrame());
    }
}
