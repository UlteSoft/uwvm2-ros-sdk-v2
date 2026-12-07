package example;
import u2rosv2.platform.wasi.Observation;
public final class Main {
    private static void check(byte[] data) {
        Long v_fs_filetype = Observation.readBits_fs_filetype(data, data.length);
        if (v_fs_filetype == null || v_fs_filetype.longValue() != 4L) throw new RuntimeException("fs_filetype");
        if (Observation.readBits_fs_filetype(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_fs_flags = Observation.readBits_fs_flags(data, data.length);
        if (v_fs_flags == null || v_fs_flags.longValue() != 1L) throw new RuntimeException("fs_flags");
        if (Observation.readBits_fs_flags(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_fs_rights_base = Observation.readBits_fs_rights_base(data, data.length);
        if (v_fs_rights_base == null || v_fs_rights_base.longValue() != 66L) throw new RuntimeException("fs_rights_base");
        if (Observation.readBits_fs_rights_base(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_fs_rights_inheriting = Observation.readBits_fs_rights_inheriting(data, data.length);
        if (v_fs_rights_inheriting == null || v_fs_rights_inheriting.longValue() != 4294967297L) throw new RuntimeException("fs_rights_inheriting");
        if (Observation.readBits_fs_rights_inheriting(data, data.length - 1) != null) throw new RuntimeException("trunc");
    }
    public static void main(String[] args) {
        check(Observation.sampleFrame());
    }
}
