package example;
import u2rosv2.platform.realman.Observation;
public final class Main {
    private static void check(byte[] data) {
        Long v_joint_error = Observation.readBits_joint_error(data, data.length, 1);
        if (v_joint_error == null || v_joint_error.longValue() != 258L) throw new RuntimeException("joint_error");
        if (Observation.readBits_joint_error(data, data.length - 1, 1) != null) throw new RuntimeException("trunc");
        Long v_dof = Observation.readBits_dof(data, data.length);
        if (v_dof == null || v_dof.longValue() != 2L) throw new RuntimeException("dof");
        if (Observation.readBits_dof(data, data.length - 1) != null) throw new RuntimeException("trunc");
    }
    public static void main(String[] args) {
        check(Observation.sampleFrame());
        check(new byte[]{(byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x02, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x02, (byte)0x02});
    }
}
