package u2rosv2.platform.wasi;

import org.teavm.interop.Address;
import org.teavm.interop.Import;

/** Complete Wasm extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for wasi. */
public final class Robot {
    private Robot() {}

    public static final String EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.wasi.v1";
    public static final int DEFAULT_VERSION = (int)(256L);
    public static final int DEFAULT_PROFILE_ID = (int)(127807053L);
    public static final boolean HAS_PROFILE = true;
    public static final boolean HAS_RT = false;
    public static final long BIG_ENDIAN_CDR_FLAG = 1L << 32;
    public static final long RMW_BUFFER_FLAG = 1L << 33;
    public static final int PROFILE_COUNT = 1;
    public static final int WIRE_TYPE_COUNT = 1;
    public static final int OFFICIAL_RECORD_COUNT = 18;
    public static final int OFFICIAL_CONSTANT_COUNT = 13;
    public static final int ROUTE_COUNT = 3;
    public static final int ROUTE_SAMPLE_COUNT = 3;
    public static final int FEEDBACK_ROUTE_COUNT = 1;
    public static final int COMMAND_ROUTE_COUNT = 2;
    public static final int RT_OP_COUNT = 0;
    public static final int NATIVE_METHOD_COUNT = 18;
    public static final int PROFILE_WASIP1_0_1_0 = (int)(127807053L);
    public static final int WIRE_TYPE_WASI_FDSTAT_T = (int)(1L);
    public static final int CONST_WASI_FDSTAT_T_FILETYPE_UNKNOWN = 0;
    public static final int CONST_WASI_FDSTAT_T_FILETYPE_BLOCK_DEVICE = 1;
    public static final int CONST_WASI_FDSTAT_T_FILETYPE_CHARACTER_DEVICE = 2;
    public static final int CONST_WASI_FDSTAT_T_FILETYPE_DIRECTORY = 3;
    public static final int CONST_WASI_FDSTAT_T_FILETYPE_REGULAR_FILE = 4;
    public static final int CONST_WASI_FDSTAT_T_FILETYPE_SOCKET_DGRAM = 5;
    public static final int CONST_WASI_FDSTAT_T_FILETYPE_SOCKET_STREAM = 6;
    public static final int CONST_WASI_FDSTAT_T_FILETYPE_SYMBOLIC_LINK = 7;
    public static final int CONST_WASI_FDSTAT_T_FDFLAG_APPEND = 1;
    public static final int CONST_WASI_FDSTAT_T_FDFLAG_DSYNC = 2;
    public static final int CONST_WASI_FDSTAT_T_FDFLAG_NONBLOCK = 4;
    public static final int CONST_WASI_FDSTAT_T_FDFLAG_RSYNC = 8;
    public static final int CONST_WASI_FDSTAT_T_FDFLAG_SYNC = 16;

    private static String officialRecordChunk(int idx) {
        switch (idx) {
            case 0: return ",__wasi_fdstat_t,__wasi_filestat_t,__wasi_prestat_t,__wasi_iovec_t,__wasi_ciovec_t,__wasi_subscription_t,__wasi_event_t,__wasi_subscription_clock_t,__wasi_subscription_fd_readwrite_t,__wasi_dirent_t,__wasi_fdstat_set_flags_arg,__wasi_path_open_arg,__wasi_clockid_t,__wasi_errno_t,__wasi_rights_t,__wasi_whence_t,__wasi_prestat_dir_t,__wasi_exitcode_t,";
            default: return "";
        }
    }
    private static String routeChunk(int idx) {
        switch (idx) {
            case 0: return ",/wasi/read,/wasi/publish,/wasi/call,";
            default: return "";
        }
    }
    private static String feedbackRouteChunk(int idx) {
        switch (idx) {
            case 0: return ",/wasi/read,";
            default: return "";
        }
    }
    private static String commandRouteChunk(int idx) {
        switch (idx) {
            case 0: return ",/wasi/publish,/wasi/call,";
            default: return "";
        }
    }
    private static void fillChunkSet(java.util.HashSet<String> set, String ch) {
        int s = 0, n = ch.length();
        while (s < n) {
            int c = ch.indexOf(',', s);
            if (c < 0) c = n;
            if (c > s) set.add(ch.substring(s, c));
            s = c + 1;
        }
    }
    private static final java.util.HashSet<String> OFFICIAL_RECORD_SET = new java.util.HashSet<>();
    private static final java.util.HashSet<String> ROUTE_SET = new java.util.HashSet<>();
    private static final java.util.HashSet<String> FEEDBACK_ROUTE_SET = new java.util.HashSet<>();
    private static final java.util.HashSet<String> COMMAND_ROUTE_SET = new java.util.HashSet<>();
    static {
        for (int i = 0; i < 1; ++i) fillChunkSet(OFFICIAL_RECORD_SET, officialRecordChunk(i));
        for (int i = 0; i < 1; ++i) fillChunkSet(ROUTE_SET, routeChunk(i));
        for (int i = 0; i < 1; ++i) fillChunkSet(FEEDBACK_ROUTE_SET, feedbackRouteChunk(i));
        for (int i = 0; i < 1; ++i) fillChunkSet(COMMAND_ROUTE_SET, commandRouteChunk(i));
    }
    public static boolean hasOfficialRecord(String name) {
        return name != null && !name.isEmpty() && OFFICIAL_RECORD_SET.contains(name);
    }
    public static boolean hasRoute(String endpoint) {
        return endpoint != null && !endpoint.isEmpty() && ROUTE_SET.contains(endpoint);
    }
    public static String routeRole(String endpoint) {
        if (endpoint == null || endpoint.isEmpty()) return null;
        if (FEEDBACK_ROUTE_SET.contains(endpoint)) return "feedback";
        if (COMMAND_ROUTE_SET.contains(endpoint)) return "command";
        return null;
    }
    public static long agpPageCount(long totalLen, int pageCap) {
        if (totalLen == 0L || pageCap == 0) return 0L;
        long c = pageCap & 0xFFFFFFFFL;
        return Long.divideUnsigned(totalLen - 1L, c) + 1L;
    }
    public static String rtOpName(int typeId) {
        return null;
    }

    public static final class AgpPage {
        public final int flags;
        public final long totalLen;
        public final int pageOffset;
        public final int pageLen;
        public final byte[] payload;
        public AgpPage(int flags, long totalLen, int pageOffset, int pageLen, byte[] payload) {
            this.flags = flags; this.totalLen = totalLen; this.pageOffset = pageOffset;
            this.pageLen = pageLen; this.payload = payload;
        }
        public static int encode(int flags, long totalLen, int pageOffset, byte[] payload, byte[] out) {
            int plen = payload == null ? 0 : payload.length;
            long offU = ((long)pageOffset) & 0xffffffffL;
            if (Long.compareUnsigned(offU + (long)plen, totalLen) > 0 || out == null || (long)out.length < 24L + (long)plen) return -1;
            out[0] = (byte)0x41; out[1] = (byte)0x47; out[2] = (byte)0x50; out[3] = (byte)0x01;
            out[4] = (byte)flags; out[5] = (byte)(flags >>> 8); out[6] = (byte)(flags >>> 16); out[7] = (byte)(flags >>> 24);
            out[8] = (byte)totalLen; out[9] = (byte)(totalLen >>> 8); out[10] = (byte)(totalLen >>> 16); out[11] = (byte)(totalLen >>> 24);
            out[12] = (byte)(totalLen >>> 32); out[13] = (byte)(totalLen >>> 40); out[14] = (byte)(totalLen >>> 48); out[15] = (byte)(totalLen >>> 56);
            out[16] = (byte)pageOffset; out[17] = (byte)(pageOffset >>> 8); out[18] = (byte)(pageOffset >>> 16); out[19] = (byte)(pageOffset >>> 24);
            out[20] = (byte)plen; out[21] = (byte)(plen >>> 8); out[22] = (byte)(plen >>> 16); out[23] = (byte)(plen >>> 24);
            if (plen > 0) System.arraycopy(payload, 0, out, 24, plen);
            return 24 + plen;
        }
        public static AgpPage decode(byte[] frame) {
            if (frame == null || frame.length < 24 || frame[0] != (byte)0x41 || frame[1] != (byte)0x47 || frame[2] != (byte)0x50 || frame[3] != (byte)0x01) return null;
            int flags = (frame[4] & 0xff) | ((frame[5] & 0xff) << 8) | ((frame[6] & 0xff) << 16) | ((frame[7] & 0xff) << 24);
            long tlen = (frame[8] & 0xffL) | ((long)(frame[9] & 0xff) << 8) | ((long)(frame[10] & 0xff) << 16) | ((long)(frame[11] & 0xff) << 24) |
                ((long)(frame[12] & 0xff) << 32) | ((long)(frame[13] & 0xff) << 40) | ((long)(frame[14] & 0xff) << 48) | ((long)(frame[15] & 0xff) << 56);
            int off = (frame[16] & 0xff) | ((frame[17] & 0xff) << 8) | ((frame[18] & 0xff) << 16) | ((frame[19] & 0xff) << 24);
            int plen = (frame[20] & 0xff) | ((frame[21] & 0xff) << 8) | ((frame[22] & 0xff) << 16) | ((frame[23] & 0xff) << 24);
            long plenU = ((long)plen) & 0xffffffffL;
            long offU = ((long)off) & 0xffffffffL;
            if (24L + plenU != (long)frame.length || Long.compareUnsigned(offU + plenU, tlen) > 0) return null;
            byte[] pay = new byte[frame.length - 24];
            if (pay.length > 0) System.arraycopy(frame, 24, pay, 0, pay.length);
            return new AgpPage(flags, tlen, off, plen, pay);
        }
    }

    @Import(name = "wros_java_addr")
    private static native long addrOf(Address p);

    @Import(name = "wros_java_plat_wasi_version")
    public static native int rawVersion();
    @Import(name = "wros_java_plat_wasi_profile")
    public static native int rawProfile();
    @Import(name = "wros_java_plat_wasi_wire_decode")
    public static native int rawDecode(long typeId, int memory, long src, long size, long out, long cap, long written);
    @Import(name = "wros_java_plat_wasi_wire_encode")
    public static native int rawEncode(long typeAndOrder, int memory, long src, long size, long out, long cap, long written);
    @Import(name = "wros_java_plat_wasi_feedback_submit")
    public static native int rawFeedbackSubmit(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_wasi_feedback_take")
    public static native int rawFeedbackTake(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_wasi_command_submit")
    public static native int rawCommandSubmit(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_wasi_command_result")
    public static native int rawCommandResult(long cap, int memory, long req, long size, long out, long capOut, long written);

    private static final byte[] SAMPLE_FRAME_BYTES = new byte[]{(byte)0x04, (byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x42, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00};
    public static byte[] sampleFrame() {
        return SAMPLE_FRAME_BYTES.clone();
    }

    public static final class ObservationRecord {
        private byte[] wire;
        private int[] positions;
        public int encodedSize() { return wire == null ? SAMPLE_FRAME_BYTES.length : wire.length; }
        public int fs_filetype;
        public int fs_flags;
        public long fs_rights_base;
        public long fs_rights_inheriting;

        public static ObservationRecord sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.fs_filetype = 4;
            rec.fs_flags = 1;
            rec.fs_rights_base = 66L;
            rec.fs_rights_inheriting = 4294967297L;
            return rec;
        }

        private static final int[] OBS_REQS_FLAT = new int[]{0, 0, 2, 0, 4, 0, 5, 0};

        public static ObservationRecord decode(byte[] data) {
            if (data == null) return null;
            long[] bits = new long[4];
            data = data.clone();
            int[] positions = new int[bits.length];
            if (!Observation.projectBatch(data, data.length, 0, OBS_REQS_FLAT, bits, positions)) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data; rec.positions = positions;
            rec.fs_filetype = (int)(bits[0] & 0xffL);
            rec.fs_flags = (int)(bits[1] & 0xffffL);
            rec.fs_rights_base = bits[2];
            rec.fs_rights_inheriting = bits[3];
            return rec;
        }

        public int encode(byte[] out) {
            byte[] frame = wire == null ? SAMPLE_FRAME_BYTES : wire;
            if (out == null || out.length < frame.length) return -1;
            System.arraycopy(frame, 0, out, 0, frame.length);
            int at0 = wire == null ? 0 : positions[0];
            out[at0] = (byte)(this.fs_filetype & 0xff);
            int at1 = wire == null ? 2 : positions[1];
            { long bw = ((long)this.fs_flags);
              out[at1 + 0] = (byte)((bw >>> 0) & 0xffL);
              out[at1 + 1] = (byte)((bw >>> 8) & 0xffL);
            }
            int at2 = wire == null ? 8 : positions[2];
            { long bw = ((long)this.fs_rights_base);
              out[at2 + 0] = (byte)((bw >>> 0) & 0xffL);
              out[at2 + 1] = (byte)((bw >>> 8) & 0xffL);
              out[at2 + 2] = (byte)((bw >>> 16) & 0xffL);
              out[at2 + 3] = (byte)((bw >>> 24) & 0xffL);
              out[at2 + 4] = (byte)((bw >>> 32) & 0xffL);
              out[at2 + 5] = (byte)((bw >>> 40) & 0xffL);
              out[at2 + 6] = (byte)((bw >>> 48) & 0xffL);
              out[at2 + 7] = (byte)((bw >>> 56) & 0xffL);
            }
            int at3 = wire == null ? 16 : positions[3];
            { long bw = ((long)this.fs_rights_inheriting);
              out[at3 + 0] = (byte)((bw >>> 0) & 0xffL);
              out[at3 + 1] = (byte)((bw >>> 8) & 0xffL);
              out[at3 + 2] = (byte)((bw >>> 16) & 0xffL);
              out[at3 + 3] = (byte)((bw >>> 24) & 0xffL);
              out[at3 + 4] = (byte)((bw >>> 32) & 0xffL);
              out[at3 + 5] = (byte)((bw >>> 40) & 0xffL);
              out[at3 + 6] = (byte)((bw >>> 48) & 0xffL);
              out[at3 + 7] = (byte)((bw >>> 56) & 0xffL);
            }
            return frame.length;
        }
    }

    public static final class DriverEnvelope {
        private DriverEnvelope() {}

        public static int encodeCommand(long sequence, byte[] payload, byte[] out) {
            int plen = payload == null ? 0 : payload.length;
            if (out == null || (long)out.length < 8L + (long)plen) return -1;
            out[0] = (byte)sequence; out[1] = (byte)(sequence >>> 8); out[2] = (byte)(sequence >>> 16); out[3] = (byte)(sequence >>> 24);
            out[4] = (byte)(sequence >>> 32); out[5] = (byte)(sequence >>> 40); out[6] = (byte)(sequence >>> 48); out[7] = (byte)(sequence >>> 56);
            if (plen > 0) System.arraycopy(payload, 0, out, 8, plen);
            return 8 + plen;
        }

        public static long decodeFeedbackSeq(byte[] frame) {
            if (frame == null || frame.length < 8) return -1L;
            return (frame[0] & 0xffL) | ((long)(frame[1] & 0xff) << 8) | ((long)(frame[2] & 0xff) << 16) | ((long)(frame[3] & 0xff) << 24) |
                ((long)(frame[4] & 0xff) << 32) | ((long)(frame[5] & 0xff) << 40) | ((long)(frame[6] & 0xff) << 48) | ((long)(frame[7] & 0xff) << 56);
        }

        public static byte[] decodeFeedbackPayload(byte[] frame) {
            if (frame == null || frame.length < 8) return null;
            byte[] out = new byte[frame.length - 8];
            System.arraycopy(frame, 8, out, 0, out.length);
            return out;
        }
    }

    public static final class IoResult {
        public final int status;
        public final int written;
        public IoResult(int status, int written) { this.status = status; this.written = written; }
    }

    public static final class RobotClient {
        public final int memoryIndex;
        public final long capability;
        public int lastStatus;
        public int lastWritten;

        public RobotClient(int memoryIndex, long capability) {
            this.memoryIndex = memoryIndex;
            this.capability = capability;
        }

        public int version() { return rawVersion(); }
        public int profile() { return rawProfile(); }

        public int encodeWire(int typeId, boolean bigEndian, byte[] src, byte[] dst) {
            byte[] s = (src != null && src.length > 0) ? src : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = src == null ? 0L : (long)src.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            long sel = (((long)typeId) & 0xffffffffL) | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0L);
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }
            int st = rawEncode(sel, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return st == 0 ? this.lastWritten : -st;
        }

        public int decodeWire(int typeId, boolean rmwBuffer, byte[] src, byte[] dst) {
            byte[] s = (src != null && src.length > 0) ? src : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = src == null ? 0L : (long)src.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            long sel = (((long)typeId) & 0xffffffffL) | (rmwBuffer ? RMW_BUFFER_FLAG : 0L);
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }
            int st = rawDecode(sel, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return st == 0 ? this.lastWritten : -st;
        }

        public IoResult feedbackSubmitIo(byte[] req, byte[] dst) {
            byte[] s = (req != null && req.length > 0) ? req : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = req == null ? 0L : (long)req.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
            int st = rawFeedbackSubmit(this.capability, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return new IoResult(st, this.lastWritten);
        }

        public int feedbackSubmit(byte[] req, byte[] dst) {
            IoResult r = feedbackSubmitIo(req, dst);
            return r.status == 0 ? r.written : -r.status;
        }

        public IoResult feedbackTakeIo(byte[] req, byte[] dst) {
            byte[] s = (req != null && req.length > 0) ? req : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = req == null ? 0L : (long)req.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
            int st = rawFeedbackTake(this.capability, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return new IoResult(st, this.lastWritten);
        }

        public int feedbackTake(byte[] req, byte[] dst) {
            IoResult r = feedbackTakeIo(req, dst);
            return r.status == 0 ? r.written : -r.status;
        }

        public IoResult commandSubmitIo(byte[] req, byte[] dst) {
            byte[] s = (req != null && req.length > 0) ? req : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = req == null ? 0L : (long)req.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
            int st = rawCommandSubmit(this.capability, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return new IoResult(st, this.lastWritten);
        }

        public int commandSubmit(byte[] req, byte[] dst) {
            IoResult r = commandSubmitIo(req, dst);
            return r.status == 0 ? r.written : -r.status;
        }

        public IoResult commandResultIo(byte[] req, byte[] dst) {
            byte[] s = (req != null && req.length > 0) ? req : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = req == null ? 0L : (long)req.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
            int st = rawCommandResult(this.capability, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return new IoResult(st, this.lastWritten);
        }

        public int commandResult(byte[] req, byte[] dst) {
            IoResult r = commandResultIo(req, dst);
            return r.status == 0 ? r.written : -r.status;
        }

        public ObservationRecord decodeObservation(byte[] data) { return ObservationRecord.decode(data); }
        public int encodeObservation(ObservationRecord rec, byte[] out) { return rec.encode(out); }
        public IoResult submitCommandSeqIo(long seq, byte[] payload, byte[] dst) {
            int plen = payload == null ? 0 : payload.length;
            byte[] env = new byte[8 + plen];
            DriverEnvelope.encodeCommand(seq, payload, env);
            return commandSubmitIo(env, dst);
        }
        public IoResult submitFeedbackSeqIo(long seq, byte[] payload, byte[] dst) {
            int plen = payload == null ? 0 : payload.length;
            byte[] env = new byte[8 + plen];
            DriverEnvelope.encodeCommand(seq, payload, env);
            return feedbackSubmitIo(env, dst);
        }
        public int submitCommandSeq(long seq, byte[] payload, byte[] dst) {
            IoResult r = submitCommandSeqIo(seq, payload, dst);
            return r.status == 0 ? r.written : -r.status;
        }
        public int submitFeedbackSeq(long seq, byte[] payload, byte[] dst) {
            IoResult r = submitFeedbackSeqIo(seq, payload, dst);
            return r.status == 0 ? r.written : -r.status;
        }
        public int encodeObservationWire(ObservationRecord rec, int typeId, boolean bigEndian, byte[] dst) {
            if (rec == null) { this.lastStatus = 22; return -22; }
            byte[] raw = new byte[rec.encodedSize()];
            int n = rec.encode(raw);
            if (n <= 0) { this.lastStatus = 22; return -22; }
            return encodeWire(typeId, bigEndian, raw, dst);
        }
    }
    public static final int DOMAIN_DOF = 8;
    public static final int DOMAIN_CONTROL_HZ = 1000;
    public static final int WASI_RIGHT_FD_READ = 2;
    public static final int WASI_RIGHT_FD_SEEK = 4;
    public static final int WASI_RIGHT_FD_WRITE = 64;
    public static final int WASI_RIGHT_PATH_OPEN = 8192;
    public static final int WASI_CLOCK_REALTIME = 0;
    public static final int WASI_CLOCK_MONOTONIC = 1;
    public static final int WASI_EVENT_CLOCK = 0;
    public static final int WASI_ERRNO_SUCCESS = 0;
    private static int readI32Le(byte[] b, int off) {
        return (b[off] & 0xff) | ((b[off + 1] & 0xff) << 8) | ((b[off + 2] & 0xff) << 16) | ((b[off + 3] & 0xff) << 24);
    }
    private static void writeI32Le(byte[] b, int off, int v) {
        b[off] = (byte)(v & 0xff); b[off + 1] = (byte)((v >>> 8) & 0xff);
        b[off + 2] = (byte)((v >>> 16) & 0xff); b[off + 3] = (byte)((v >>> 24) & 0xff);
    }

    public static final class WasiRightsModeCmd {
        public static final int MAGIC = 1465000705;
        public int fdNum;
        public int filetypeCode;
        public int fdflagsMask;
        public int rightsBaseMask;
        public int noinheritEnvBit;
        public WasiRightsModeCmd() {
            this.fdNum = 3;
            this.filetypeCode = 3;
            this.fdflagsMask = 4;
            this.rightsBaseMask = 8198;
            this.noinheritEnvBit = 1;
        }
        public static WasiRightsModeCmd sample() { return new WasiRightsModeCmd(); }
        public boolean validate() {
            if (this.fdNum < 0 || this.fdNum > 1024) return false;
            if (this.filetypeCode < 0 || this.filetypeCode > 7) return false;
            if (this.fdflagsMask < 0 || this.fdflagsMask > 31) return false;
            if (this.rightsBaseMask < 0 || this.rightsBaseMask > 65535) return false;
            if (this.noinheritEnvBit < 0 || this.noinheritEnvBit > 1) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.fdNum);
            writeI32Le(out, 8, this.filetypeCode);
            writeI32Le(out, 12, this.fdflagsMask);
            writeI32Le(out, 16, this.rightsBaseMask);
            writeI32Le(out, 20, this.noinheritEnvBit);
            return 24;
        }
        public static WasiRightsModeCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            WasiRightsModeCmd r = new WasiRightsModeCmd();
            r.fdNum = readI32Le(data, 4);
            r.filetypeCode = readI32Le(data, 8);
            r.fdflagsMask = readI32Le(data, 12);
            r.rightsBaseMask = readI32Le(data, 16);
            r.noinheritEnvBit = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class WasiFdReadWriteCmd {
        public static final int MAGIC = 1465000706;
        public int fdNum;
        public int ioOpCode;
        public int iovLenBytes;
        public int seekWhenceCode;
        public int seekOffset;
        public WasiFdReadWriteCmd() {
            this.fdNum = 1;
            this.ioOpCode = 1;
            this.iovLenBytes = 4096;
            this.seekWhenceCode = 0;
            this.seekOffset = 0;
        }
        public static WasiFdReadWriteCmd sample() { return new WasiFdReadWriteCmd(); }
        public boolean validate() {
            if (this.fdNum < 0 || this.fdNum > 1024) return false;
            if (this.ioOpCode < 0 || this.ioOpCode > 3) return false;
            if (this.iovLenBytes < 0 || this.iovLenBytes > 1048576) return false;
            if (this.seekWhenceCode < 0 || this.seekWhenceCode > 2) return false;
            if (this.seekOffset < -1048576 || this.seekOffset > 1048576) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.fdNum);
            writeI32Le(out, 8, this.ioOpCode);
            writeI32Le(out, 12, this.iovLenBytes);
            writeI32Le(out, 16, this.seekWhenceCode);
            writeI32Le(out, 20, this.seekOffset);
            return 24;
        }
        public static WasiFdReadWriteCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            WasiFdReadWriteCmd r = new WasiFdReadWriteCmd();
            r.fdNum = readI32Le(data, 4);
            r.ioOpCode = readI32Le(data, 8);
            r.iovLenBytes = readI32Le(data, 12);
            r.seekWhenceCode = readI32Le(data, 16);
            r.seekOffset = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class WasiClockPollSubCmd {
        public static final int MAGIC = 1465000707;
        public int clockId;
        public int timeoutUs;
        public int precisionUs;
        public int absTimeBit;
        public int subTagId;
        public WasiClockPollSubCmd() {
            this.clockId = 1;
            this.timeoutUs = 10000;
            this.precisionUs = 100;
            this.absTimeBit = 0;
            this.subTagId = 42;
        }
        public static WasiClockPollSubCmd sample() { return new WasiClockPollSubCmd(); }
        public boolean validate() {
            if (this.clockId < 0 || this.clockId > 3) return false;
            if (this.timeoutUs < 1 || this.timeoutUs > 10000000) return false;
            if (this.precisionUs < 0 || this.precisionUs > 100000) return false;
            if (this.absTimeBit < 0 || this.absTimeBit > 1) return false;
            if (this.subTagId < 1 || this.subTagId > 99999) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.clockId);
            writeI32Le(out, 8, this.timeoutUs);
            writeI32Le(out, 12, this.precisionUs);
            writeI32Le(out, 16, this.absTimeBit);
            writeI32Le(out, 20, this.subTagId);
            return 24;
        }
        public static WasiClockPollSubCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            WasiClockPollSubCmd r = new WasiClockPollSubCmd();
            r.clockId = readI32Le(data, 4);
            r.timeoutUs = readI32Le(data, 8);
            r.precisionUs = readI32Le(data, 12);
            r.absTimeBit = readI32Le(data, 16);
            r.subTagId = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class WasiFdStatTelemetry {
        public static final int MAGIC = 1465000708;
        public int fsFiletypeCode;
        public int fsFlagsMask;
        public int bytesXferred;
        public int errnoCode;
        public int monotonicTicksUs;
        public WasiFdStatTelemetry() {
            this.fsFiletypeCode = 4;
            this.fsFlagsMask = 4;
            this.bytesXferred = 4096;
            this.errnoCode = 0;
            this.monotonicTicksUs = 12500;
        }
        public static WasiFdStatTelemetry sample() { return new WasiFdStatTelemetry(); }
        public boolean validate() {
            if (this.fsFiletypeCode < 0 || this.fsFiletypeCode > 7) return false;
            if (this.fsFlagsMask < 0 || this.fsFlagsMask > 31) return false;
            if (this.bytesXferred < 0 || this.bytesXferred > 10485760) return false;
            if (this.errnoCode < 0 || this.errnoCode > 76) return false;
            if (this.monotonicTicksUs < 0 || this.monotonicTicksUs > 10000000) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.fsFiletypeCode);
            writeI32Le(out, 8, this.fsFlagsMask);
            writeI32Le(out, 12, this.bytesXferred);
            writeI32Le(out, 16, this.errnoCode);
            writeI32Le(out, 20, this.monotonicTicksUs);
            return 24;
        }
        public static WasiFdStatTelemetry decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            WasiFdStatTelemetry r = new WasiFdStatTelemetry();
            r.fsFiletypeCode = readI32Le(data, 4);
            r.fsFlagsMask = readI32Le(data, 8);
            r.bytesXferred = readI32Le(data, 12);
            r.errnoCode = readI32Le(data, 16);
            r.monotonicTicksUs = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class WasiCapabilityGrantClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public WasiCapabilityGrantClient(RobotClient client) { this.client = client; }
        public IoResult verifyPreopenFdStatIo(WasiRightsModeCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int verifyPreopenFdStat(WasiRightsModeCmd cmd, byte[] dst) {
            IoResult r = verifyPreopenFdStatIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class WasiDescriptorIoClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public WasiDescriptorIoClient(RobotClient client) { this.client = client; }
        public IoResult executeBoundedFdIoIo(WasiFdReadWriteCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int executeBoundedFdIo(WasiFdReadWriteCmd cmd, byte[] dst) {
            IoResult r = executeBoundedFdIoIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class WasiClockPollClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public WasiClockPollClient(RobotClient client) { this.client = client; }
        public IoResult sampleClockAndPollIo(WasiClockPollSubCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int sampleClockAndPoll(WasiClockPollSubCmd cmd, byte[] dst) {
            IoResult r = sampleClockAndPollIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class WasiFdStatTelemetryClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public WasiFdStatTelemetryClient(RobotClient client) { this.client = client; }
        public IoResult decodeFdStatStructIo(WasiFdStatTelemetry cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitFeedbackSeqIo(seq, wire, dst);
        }
        public int decodeFdStatStruct(WasiFdStatTelemetry cmd, byte[] dst) {
            IoResult r = decodeFdStatStructIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final int MUJOCO_SUBMIT_BYTES = 288;
    public static final int MUJOCO_RESULT_BYTES = 40;
    public static final long MUJOCO_STATUS_OUT_OF_RANGE = 13L;
    public static final int MUJOCO_NQ = 28;
    public static final int MUJOCO_NV = 27;
    public static final int MUJOCO_NU = 21;
    public static final int MUJOCO_DIRECT_STEPS = 128;
    private static String nativeMethodChunk(int idx) {
        switch (idx) {
            case 0: return ",wasi::args_get,wasi::args_sizes_get,wasi::environ_get,wasi::clock_time_get,wasi::clock_res_get,wasi::fd_close,wasi::fd_fdstat_get,wasi::fd_fdstat_set_flags,wasi::fd_prestat_get,wasi::fd_prestat_dir_name,wasi::fd_read,wasi::fd_readdir,wasi::fd_seek,wasi::fd_write,wasi::path_open,wasi::poll_oneoff,wasi::random_get,wasi::proc_exit,";
            default: return "";
        }
    }
    private static String nativeGroupChunk(int idx) {
        switch (idx) {
            case 0: return ",wasi_snapshot_preview1,";
            default: return "";
        }
    }
    public static boolean hasNativeMethod(String name) {
        if (name == null || name.isEmpty() || name.indexOf(',') >= 0) return false;
        String needle = "," + name + ",";
        for (int i = 0; i < 1; ++i) if (nativeMethodChunk(i).contains(needle)) return true;
        return false;
    }
    public static boolean hasNativeGroup(String name) {
        if (name == null || name.isEmpty() || name.indexOf(',') >= 0) return false;
        String needle = "," + name + ",";
        for (int i = 0; i < 1; ++i) if (nativeGroupChunk(i).contains(needle)) return true;
        return false;
    }
    private static final byte[] MUJOCO_SUBMIT_TEMPLATE_288 = new byte[]{
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x08, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x13, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x73, (byte)0x69, (byte)0x6d, (byte)0x75,
        (byte)0x6c, (byte)0x61, (byte)0x74, (byte)0x69, (byte)0x6f, (byte)0x6e, (byte)0x2e, (byte)0x70, (byte)0x6f, (byte)0x73, (byte)0x69, (byte)0x74,
        (byte)0x69, (byte)0x6f, (byte)0x6e, (byte)0x20, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x24,
        (byte)0xae, (byte)0x95, (byte)0x88, (byte)0x42, (byte)0x51, (byte)0x20, (byte)0xe8, (byte)0xf9, (byte)0x80, (byte)0x6a, (byte)0x7c, (byte)0xb1,
        (byte)0x67, (byte)0x77, (byte)0x99, (byte)0xb1, (byte)0x4c, (byte)0xe7, (byte)0xd9, (byte)0x15, (byte)0xe8, (byte)0x2f, (byte)0xc3, (byte)0x3b,
        (byte)0x7e, (byte)0xf6, (byte)0xb1, (byte)0x69, (byte)0x7e, (byte)0xbc, (byte)0xc4, (byte)0x19, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x73, (byte)0x69, (byte)0x6d, (byte)0x75, (byte)0x6c, (byte)0x61, (byte)0x74, (byte)0x69, (byte)0x6f,
        (byte)0x6e, (byte)0x2e, (byte)0x72, (byte)0x61, (byte)0x64, (byte)0x69, (byte)0x61, (byte)0x6e, (byte)0x2e, (byte)0x6c, (byte)0x6f, (byte)0x67,
        (byte)0x69, (byte)0x63, (byte)0x61, (byte)0x6c, (byte)0x20, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0xdd, (byte)0x64, (byte)0x8e, (byte)0xc1, (byte)0xe0, (byte)0x0b, (byte)0xb0, (byte)0xac, (byte)0x63, (byte)0x44, (byte)0x0e, (byte)0x21,
        (byte)0x22, (byte)0xc9, (byte)0xe3, (byte)0xdc, (byte)0x9b, (byte)0xe9, (byte)0xe6, (byte)0x35, (byte)0xff, (byte)0x3b, (byte)0xb2, (byte)0xf7,
        (byte)0x7c, (byte)0x8a, (byte)0x45, (byte)0x3a, (byte)0x20, (byte)0x04, (byte)0xaa, (byte)0x24, (byte)0x10, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x73, (byte)0x69, (byte)0x6d, (byte)0x75, (byte)0x6c, (byte)0x61, (byte)0x74, (byte)0x69,
        (byte)0x6f, (byte)0x6e, (byte)0x2e, (byte)0x6a, (byte)0x6f, (byte)0x69, (byte)0x6e, (byte)0x74, (byte)0x04, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x6c, (byte)0x65, (byte)0x36, (byte)0x34, (byte)0x08, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00
    };
    private static void writeU64Le(byte[] b, int off, long v) {
        for (int i = 0; i < 8; ++i) b[off + i] = (byte)((v >>> (i * 8)) & 0xffL);
    }
    private static long readU64Le(byte[] b, int off) {
        long r = 0L;
        for (int i = 0; i < 8; ++i) r |= ((b[off + i] & 0xffL) << (i * 8));
        return r;
    }
    public static boolean mujocoAdmitTargetMrad(int angleMrad) {
        return angleMrad >= -1000 && angleMrad <= 1000;
    }
    public static int mujocoComputePdMilli(int targetMrad, int qposMrad, int qvelMradS) {
        long diff = (long)targetMrad - (long)qposMrad;
        long num = 2000L * diff - 100L * (long)qvelMradS;
        long q = num / 1000L;
        if (q > 1000L) return 1000;
        if (q < -1000L) return -1000;
        return (int)q;
    }
    public static int mujocoEncodeDriverSubmit(long seq, long deadlineNs, int angleMrad, byte[] out) {
        if (out == null || out.length < 288 || !mujocoAdmitTargetMrad(angleMrad)) return -1;
        System.arraycopy(MUJOCO_SUBMIT_TEMPLATE_288, 0, out, 0, 288);
        writeU64Le(out, 0, seq);
        writeU64Le(out, 8, deadlineNs);
        writeU64Le(out, 32, seq);
        long abits = Double.doubleToRawLongBits(((double)angleMrad) / 1000.0);
        writeU64Le(out, 256, abits);
        writeU64Le(out, 280, deadlineNs);
        return 288;
    }
    public static final class MujocoDriverResult {
        public final long remoteStatus;
        public final long bodyLen;
        public final long echoedSeq;
        public MujocoDriverResult(long remoteStatus, long bodyLen, long echoedSeq) {
            this.remoteStatus = remoteStatus; this.bodyLen = bodyLen; this.echoedSeq = echoedSeq;
        }
    }
    public static MujocoDriverResult mujocoDecodeDriverResult(byte[] frame) {
        if (frame == null || frame.length < 24) return null;
        return new MujocoDriverResult(readU64Le(frame, 0), readU64Le(frame, 8), readU64Le(frame, 16));
    }
}
