package example;
import u2rosv2.platform.nvidia_groot.Observation;
public final class Main {
    private static void check(byte[] data) {
        Long v_eef_9d = Observation.readBits_eef_9d(data, data.length, 1);
        if (v_eef_9d == null || v_eef_9d.longValue() != 1040187392L) throw new RuntimeException("eef_9d");
        if (Observation.readBits_eef_9d(data, data.length - 1, 1) != null) throw new RuntimeException("trunc");
        Long v_gripper_position = Observation.readBits_gripper_position(data, data.length);
        if (v_gripper_position == null || v_gripper_position.longValue() != 1061158912L) throw new RuntimeException("gripper_position");
        if (Observation.readBits_gripper_position(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_joint_position = Observation.readBits_joint_position(data, data.length, 1);
        if (v_joint_position == null || v_joint_position.longValue() != 3196059648L) throw new RuntimeException("joint_position");
        if (Observation.readBits_joint_position(data, data.length - 1, 1) != null) throw new RuntimeException("trunc");
    }
    public static void main(String[] args) {
        check(Observation.sampleFrame());
    }
}
