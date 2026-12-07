package example;
import u2rosv2.platform.yaskawa.Observation;
public final class Main {
    private static void check(byte[] data) {
        Long v_number = Observation.readBits_number(data, data.length);
        if (v_number == null || v_number.longValue() != 1027L) throw new RuntimeException("number");
        if (Observation.readBits_number(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_sub_code = Observation.readBits_sub_code(data, data.length);
        if (v_sub_code == null || v_sub_code.longValue() != 4294967294L) throw new RuntimeException("sub_code");
        if (Observation.readBits_sub_code(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_datetime_sec = Observation.readBits_datetime_sec(data, data.length);
        if (v_datetime_sec == null || v_datetime_sec.longValue() != 4294967295L) throw new RuntimeException("datetime_sec");
        if (Observation.readBits_datetime_sec(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_datetime_nanosec = Observation.readBits_datetime_nanosec(data, data.length);
        if (v_datetime_nanosec == null || v_datetime_nanosec.longValue() != 1000L) throw new RuntimeException("datetime_nanosec");
        if (Observation.readBits_datetime_nanosec(data, data.length - 1) != null) throw new RuntimeException("trunc");
    }
    public static void main(String[] args) {
        check(Observation.sampleFrame());
        check(new byte[]{(byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x04, (byte)0x03, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x06, (byte)0x66, (byte)0x72, (byte)0x61, (byte)0x6d, (byte)0x65, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0xff, (byte)0xff, (byte)0xff, (byte)0xfe, (byte)0xff, (byte)0xff, (byte)0xff, (byte)0xff, (byte)0x00, (byte)0x00, (byte)0x03, (byte)0xe8});
    }
}
