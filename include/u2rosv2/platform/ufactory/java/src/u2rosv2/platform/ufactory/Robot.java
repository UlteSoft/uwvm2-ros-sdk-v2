package u2rosv2.platform.ufactory;

import org.teavm.interop.Address;
import org.teavm.interop.Import;

/** Complete Wasm extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for ufactory. */
public final class Robot {
    private Robot() {}

    public static final String EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.ufactory.v1";
    public static final int DEFAULT_VERSION = (int)(65536L);
    public static final int DEFAULT_PROFILE_ID = (int)(740312003L);
    public static final boolean HAS_PROFILE = true;
    public static final boolean HAS_RT = false;
    public static final long BIG_ENDIAN_CDR_FLAG = 1L << 32;
    public static final long RMW_BUFFER_FLAG = 1L << 33;
    public static final int PROFILE_COUNT = 2;
    public static final int WIRE_TYPE_COUNT = 1;
    public static final int OFFICIAL_RECORD_COUNT = 20;
    public static final int OFFICIAL_CONSTANT_COUNT = 13;
    public static final int ROUTE_COUNT = 6;
    public static final int ROUTE_SAMPLE_COUNT = 6;
    public static final int FEEDBACK_ROUTE_COUNT = 2;
    public static final int COMMAND_ROUTE_COUNT = 4;
    public static final int RT_OP_COUNT = 0;
    public static final int NATIVE_METHOD_COUNT = 16;
    public static final int PROFILE_XARM_ROS2_2_0_0 = (int)(2924500240L);
    public static final int PROFILE_XARM_ROS_1_0_0 = (int)(740312003L);
    public static final int WIRE_TYPE_XARM_MSGS_IOSTATE = (int)(1L);
    public static final int CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_POS_TRAJ = 0;
    public static final int CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_SERVO_J = 1;
    public static final int CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_TEACH_J = 2;
    public static final int CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_CART_VEL = 5;
    public static final int CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_SPORT = 1;
    public static final int CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_READY = 2;
    public static final int CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_STOP = 4;
    public static final int CONST_XARM_MSGS_MSG_IOSTATE_DIGITAL_PORT_COUNT = 8;
    public static final int CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_PAUSE = 3;
    public static final int CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_SYS_ERROR = 5;
    public static final int CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_CART_LINEAR = 4;
    public static final int CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_JOG = 6;
    public static final int CONST_XARM_MSGS_MSG_IOSTATE_CGPIO_INPUT_COUNT = 16;

    private static String officialRecordChunk(int idx) {
        switch (idx) {
            case 0: return ",xarm_msgs/IOState,xarm_msgs/msg/IOState,xarm_msgs/msg/RobotMsg,xarm_msgs/msg/CIOState,xarm_msgs/msg/MoveVelocity,xarm_msgs/srv/MoveJoint_Request,xarm_msgs/srv/MoveJoint_Response,xarm_msgs/srv/MoveCartesian_Request,xarm_msgs/srv/MoveCartesian_Response,xarm_msgs/srv/SetInt16_Request,xarm_msgs/srv/SetInt16_Response,xarm_msgs/srv/GripperMove_Request,xarm_msgs/srv/GripperMove_Response,xarm_msgs/srv/SetDigitalIO_Request,xarm_msgs/srv/SetDigitalIO_Response,xarm_msgs/msg/FtcSnapshot,xarm_msgs/srv/SetFloat32_Request,xarm_msgs/srv/SetFloat32_Response,xarm_msgs/srv/Call_Request,xarm_msgs/srv/Call_Response,";
            default: return "";
        }
    }
    private static String routeChunk(int idx) {
        switch (idx) {
            case 0: return ",/ufactory/read,/ufactory/read,/ufactory/call,/ufactory/publish,/ufactory/call,/ufactory/publish,";
            default: return "";
        }
    }
    private static String feedbackRouteChunk(int idx) {
        switch (idx) {
            case 0: return ",/ufactory/read,";
            default: return "";
        }
    }
    private static String commandRouteChunk(int idx) {
        switch (idx) {
            case 0: return ",/ufactory/call,/ufactory/publish,";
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

    @Import(name = "wros_java_plat_ufactory_version")
    public static native int rawVersion();
    @Import(name = "wros_java_plat_ufactory_profile")
    public static native int rawProfile();
    @Import(name = "wros_java_plat_ufactory_wire_decode")
    public static native int rawDecode(long typeId, int memory, long src, long size, long out, long cap, long written);
    @Import(name = "wros_java_plat_ufactory_wire_encode")
    public static native int rawEncode(long typeAndOrder, int memory, long src, long size, long out, long cap, long written);
    @Import(name = "wros_java_plat_ufactory_feedback_submit")
    public static native int rawFeedbackSubmit(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_ufactory_feedback_take")
    public static native int rawFeedbackTake(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_ufactory_command_submit")
    public static native int rawCommandSubmit(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_ufactory_command_result")
    public static native int rawCommandResult(long cap, int memory, long req, long size, long out, long capOut, long written);

    private static final byte[] SAMPLE_FRAME_BYTES = new byte[]{(byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0xa0, (byte)0x3f, (byte)0x00, (byte)0x00, (byte)0x60, (byte)0x40};
    public static byte[] sampleFrame() {
        return SAMPLE_FRAME_BYTES.clone();
    }

    public static final class ObservationRecord {
        private byte[] wire;
        private int[] positions;
        public int encodedSize() { return wire == null ? SAMPLE_FRAME_BYTES.length : wire.length; }
        public int digital_1;
        public int digital_2;
        public float analog_1;
        public float analog_2;

        public static ObservationRecord sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.digital_1 = 1;
            rec.digital_2 = 0;
            rec.analog_1 = 1.25f;
            rec.analog_2 = 3.5f;
            return rec;
        }

        private static final int[] OBS_REQS_FLAT = new int[]{0, 0, 1, 0, 2, 0, 3, 0};

        public static ObservationRecord decode(byte[] data) {
            if (data == null) return null;
            long[] bits = new long[4];
            data = data.clone();
            int[] positions = new int[bits.length];
            if (!Observation.projectBatch(data, data.length, 0, OBS_REQS_FLAT, bits, positions)) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data; rec.positions = positions;
            rec.digital_1 = (int)(bits[0] & 0xffffffffL);
            rec.digital_2 = (int)(bits[1] & 0xffffffffL);
            rec.analog_1 = Float.intBitsToFloat((int)(bits[2] & 0xffffffffL));
            rec.analog_2 = Float.intBitsToFloat((int)(bits[3] & 0xffffffffL));
            return rec;
        }

        public int encode(byte[] out) {
            byte[] frame = wire == null ? SAMPLE_FRAME_BYTES : wire;
            if (out == null || out.length < frame.length) return -1;
            System.arraycopy(frame, 0, out, 0, frame.length);
            int at0 = wire == null ? 0 : positions[0];
            { long bw = ((long)this.digital_1);
              out[at0 + 0] = (byte)((bw >>> 0) & 0xffL);
              out[at0 + 1] = (byte)((bw >>> 8) & 0xffL);
              out[at0 + 2] = (byte)((bw >>> 16) & 0xffL);
              out[at0 + 3] = (byte)((bw >>> 24) & 0xffL);
            }
            int at1 = wire == null ? 4 : positions[1];
            { long bw = ((long)this.digital_2);
              out[at1 + 0] = (byte)((bw >>> 0) & 0xffL);
              out[at1 + 1] = (byte)((bw >>> 8) & 0xffL);
              out[at1 + 2] = (byte)((bw >>> 16) & 0xffL);
              out[at1 + 3] = (byte)((bw >>> 24) & 0xffL);
            }
            int at2 = wire == null ? 8 : positions[2];
            { long bw = (Float.floatToRawIntBits(this.analog_1) & 0xffffffffL);
              out[at2 + 0] = (byte)((bw >>> 0) & 0xffL);
              out[at2 + 1] = (byte)((bw >>> 8) & 0xffL);
              out[at2 + 2] = (byte)((bw >>> 16) & 0xffL);
              out[at2 + 3] = (byte)((bw >>> 24) & 0xffL);
            }
            int at3 = wire == null ? 12 : positions[3];
            { long bw = (Float.floatToRawIntBits(this.analog_2) & 0xffffffffL);
              out[at3 + 0] = (byte)((bw >>> 0) & 0xffL);
              out[at3 + 1] = (byte)((bw >>> 8) & 0xffL);
              out[at3 + 2] = (byte)((bw >>> 16) & 0xffL);
              out[at3 + 3] = (byte)((bw >>> 24) & 0xffL);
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
    public static final int DOMAIN_DOF = 7;
    public static final int DOMAIN_CONTROL_HZ = 250;
    public static final int XARM_MODE_POS_TRAJ = 0;
    public static final int XARM_MODE_SERVO_J = 1;
    public static final int XARM_MODE_JOINT_TEACH = 2;
    public static final int XARM_MODE_CART_VEL = 5;
    public static final int XARM_STATE_SPORT = 1;
    public static final int XARM_STATE_READY = 2;
    public static final int XARM_STATE_STOP = 4;
    public static final int XARM_ERR_NONE = 0;
    private static int readI32Le(byte[] b, int off) {
        return (b[off] & 0xff) | ((b[off + 1] & 0xff) << 8) | ((b[off + 2] & 0xff) << 16) | ((b[off + 3] & 0xff) << 24);
    }
    private static void writeI32Le(byte[] b, int off, int v) {
        b[off] = (byte)(v & 0xff); b[off + 1] = (byte)((v >>> 8) & 0xff);
        b[off + 2] = (byte)((v >>> 16) & 0xff); b[off + 3] = (byte)((v >>> 24) & 0xff);
    }

    public static final class XArmAxisStateModeCmd {
        public static final int MAGIC = 1464999937;
        public int motionEnableBit;
        public int ctrlModeCode;
        public int robotStateReq;
        public int cleanErrorBit;
        public int axisDofCnt;
        public XArmAxisStateModeCmd() {
            this.motionEnableBit = 1;
            this.ctrlModeCode = 1;
            this.robotStateReq = 0;
            this.cleanErrorBit = 1;
            this.axisDofCnt = 7;
        }
        public static XArmAxisStateModeCmd sample() { return new XArmAxisStateModeCmd(); }
        public boolean validate() {
            if (this.motionEnableBit < 0 || this.motionEnableBit > 1) return false;
            if (this.ctrlModeCode < 0 || this.ctrlModeCode > 7) return false;
            if (this.robotStateReq < 0 || this.robotStateReq > 5) return false;
            if (this.cleanErrorBit < 0 || this.cleanErrorBit > 1) return false;
            if (this.axisDofCnt < 5 || this.axisDofCnt > 7) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.motionEnableBit);
            writeI32Le(out, 8, this.ctrlModeCode);
            writeI32Le(out, 12, this.robotStateReq);
            writeI32Le(out, 16, this.cleanErrorBit);
            writeI32Le(out, 20, this.axisDofCnt);
            return 24;
        }
        public static XArmAxisStateModeCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            XArmAxisStateModeCmd r = new XArmAxisStateModeCmd();
            r.motionEnableBit = readI32Le(data, 4);
            r.ctrlModeCode = readI32Le(data, 8);
            r.robotStateReq = readI32Le(data, 12);
            r.cleanErrorBit = readI32Le(data, 16);
            r.axisDofCnt = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class XArmServoJointCmd {
        public static final int MAGIC = 1464999938;
        public int servoStreamBit;
        public int axisIndex;
        public int angleMdeg;
        public int speedMdegS;
        public int accMdegS2;
        public XArmServoJointCmd() {
            this.servoStreamBit = 1;
            this.axisIndex = 2;
            this.angleMdeg = 45000;
            this.speedMdegS = 30000;
            this.accMdegS2 = 60000;
        }
        public static XArmServoJointCmd sample() { return new XArmServoJointCmd(); }
        public boolean validate() {
            if (this.servoStreamBit < 0 || this.servoStreamBit > 1) return false;
            if (this.axisIndex < 0 || this.axisIndex > 6) return false;
            if (this.angleMdeg < -360000 || this.angleMdeg > 360000) return false;
            if (this.speedMdegS < 100 || this.speedMdegS > 180000) return false;
            if (this.accMdegS2 < 100 || this.accMdegS2 > 500000) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.servoStreamBit);
            writeI32Le(out, 8, this.axisIndex);
            writeI32Le(out, 12, this.angleMdeg);
            writeI32Le(out, 16, this.speedMdegS);
            writeI32Le(out, 20, this.accMdegS2);
            return 24;
        }
        public static XArmServoJointCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            XArmServoJointCmd r = new XArmServoJointCmd();
            r.servoStreamBit = readI32Le(data, 4);
            r.axisIndex = readI32Le(data, 8);
            r.angleMdeg = readI32Le(data, 12);
            r.speedMdegS = readI32Le(data, 16);
            r.accMdegS2 = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class XArmGripperIoCmd {
        public static final int MAGIC = 1464999939;
        public int gripperEnableBit;
        public int gripperPosTicks;
        public int gripperSpeedTicks;
        public int tgpioDoMask;
        public int cgpioDoMask;
        public XArmGripperIoCmd() {
            this.gripperEnableBit = 1;
            this.gripperPosTicks = 450;
            this.gripperSpeedTicks = 1500;
            this.tgpioDoMask = 1;
            this.cgpioDoMask = 2;
        }
        public static XArmGripperIoCmd sample() { return new XArmGripperIoCmd(); }
        public boolean validate() {
            if (this.gripperEnableBit < 0 || this.gripperEnableBit > 1) return false;
            if (this.gripperPosTicks < 0 || this.gripperPosTicks > 850) return false;
            if (this.gripperSpeedTicks < 100 || this.gripperSpeedTicks > 5000) return false;
            if (this.tgpioDoMask < 0 || this.tgpioDoMask > 3) return false;
            if (this.cgpioDoMask < 0 || this.cgpioDoMask > 255) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.gripperEnableBit);
            writeI32Le(out, 8, this.gripperPosTicks);
            writeI32Le(out, 12, this.gripperSpeedTicks);
            writeI32Le(out, 16, this.tgpioDoMask);
            writeI32Le(out, 20, this.cgpioDoMask);
            return 24;
        }
        public static XArmGripperIoCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            XArmGripperIoCmd r = new XArmGripperIoCmd();
            r.gripperEnableBit = readI32Le(data, 4);
            r.gripperPosTicks = readI32Le(data, 8);
            r.gripperSpeedTicks = readI32Le(data, 12);
            r.tgpioDoMask = readI32Le(data, 16);
            r.cgpioDoMask = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class XArmRealtimeTelemetry {
        public static final int MAGIC = 1464999940;
        public int errCode;
        public int warnCode;
        public int digitalIoWord;
        public int measQMdeg;
        public int collisionSens;
        public XArmRealtimeTelemetry() {
            this.errCode = 0;
            this.warnCode = 0;
            this.digitalIoWord = 1;
            this.measQMdeg = 44990;
            this.collisionSens = 3;
        }
        public static XArmRealtimeTelemetry sample() { return new XArmRealtimeTelemetry(); }
        public boolean validate() {
            if (this.errCode < 0 || this.errCode > 255) return false;
            if (this.warnCode < 0 || this.warnCode > 255) return false;
            if (this.digitalIoWord < 0 || this.digitalIoWord > 65535) return false;
            if (this.measQMdeg < -360000 || this.measQMdeg > 360000) return false;
            if (this.collisionSens < 0 || this.collisionSens > 5) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.errCode);
            writeI32Le(out, 8, this.warnCode);
            writeI32Le(out, 12, this.digitalIoWord);
            writeI32Le(out, 16, this.measQMdeg);
            writeI32Le(out, 20, this.collisionSens);
            return 24;
        }
        public static XArmRealtimeTelemetry decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            XArmRealtimeTelemetry r = new XArmRealtimeTelemetry();
            r.errCode = readI32Le(data, 4);
            r.warnCode = readI32Le(data, 8);
            r.digitalIoWord = readI32Le(data, 12);
            r.measQMdeg = readI32Le(data, 16);
            r.collisionSens = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class XArmMotionStateClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public XArmMotionStateClient(RobotClient client) { this.client = client; }
        public IoResult enableAndConfigureModeIo(XArmAxisStateModeCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int enableAndConfigureMode(XArmAxisStateModeCmd cmd, byte[] dst) {
            IoResult r = enableAndConfigureModeIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class XArmServoMotionClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public XArmServoMotionClient(RobotClient client) { this.client = client; }
        public IoResult sendServoJointSetpointIo(XArmServoJointCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int sendServoJointSetpoint(XArmServoJointCmd cmd, byte[] dst) {
            IoResult r = sendServoJointSetpointIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class XArmGripperCioClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public XArmGripperCioClient(RobotClient client) { this.client = client; }
        public IoResult controlGripperAndGpioIo(XArmGripperIoCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int controlGripperAndGpio(XArmGripperIoCmd cmd, byte[] dst) {
            IoResult r = controlGripperAndGpioIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class XArmRealtimeTelemetryClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public XArmRealtimeTelemetryClient(RobotClient client) { this.client = client; }
        public IoResult decodeIoAndErrorStateIo(XArmRealtimeTelemetry cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitFeedbackSeqIo(seq, wire, dst);
        }
        public int decodeIoAndErrorState(XArmRealtimeTelemetry cmd, byte[] dst) {
            IoResult r = decodeIoAndErrorStateIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final int MUJOCO_SUBMIT_BYTES = 288;
    public static final int MUJOCO_RESULT_BYTES = 40;
    public static final long MUJOCO_STATUS_OUT_OF_RANGE = 13L;
    public static final int MUJOCO_NQ = 6;
    public static final int MUJOCO_NV = 6;
    public static final int MUJOCO_NU = 6;
    public static final int MUJOCO_DIRECT_STEPS = 128;
    private static String nativeMethodChunk(int idx) {
        switch (idx) {
            case 0: return ",XArmAPI::motion_enable,XArmAPI::set_mode,XArmAPI::set_state,XArmAPI::clean_error,XArmAPI::clean_warn,XArmAPI::set_servo_angle,XArmAPI::set_servo_angle_j,XArmAPI::set_position,XArmAPI::set_servo_cartesian,XArmAPI::set_gripper_enable,XArmAPI::set_gripper_position,XArmAPI::set_tgpio_digital,XArmAPI::set_cgpio_digital,XArmAPI::get_state,XArmAPI::get_err_warn_code,XArmAPI::emergency_stop,";
            default: return "";
        }
    }
    private static String nativeGroupChunk(int idx) {
        switch (idx) {
            case 0: return ",xarm_msgs,xarm_api,XArmAPI,";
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
