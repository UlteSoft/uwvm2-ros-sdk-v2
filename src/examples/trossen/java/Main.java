package example;
import u2rosv2.platform.trossen.Observation;
public final class Main {
    private static void check(byte[] data) {
        Long v_temps = Observation.readBits_temps(data, data.length, 1);
        if (v_temps == null || v_temps.longValue() != 41L) throw new RuntimeException("temps");
        if (Observation.readBits_temps(data, data.length - 1, 1) != null) throw new RuntimeException("trunc");
    }
    public static void main(String[] args) {
        check(Observation.sampleFrame());
    }
}
