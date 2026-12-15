package u2rosv2.platform.agilex;

import org.teavm.interop.Address;
import org.teavm.interop.Import;

/** Complete Wasm extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for agilex. */
public final class Robot {
    private Robot() {}

    public static final String EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.agilex.v1";
    public static final int DEFAULT_VERSION = (int)(771L);
    public static final int DEFAULT_PROFILE_ID = (int)(3566125322L);
    public static final boolean HAS_PROFILE = true;
    public static final boolean HAS_RT = false;
    public static final long BIG_ENDIAN_CDR_FLAG = 1L << 32;
    public static final long RMW_BUFFER_FLAG = 1L << 33;
    public static final int PROFILE_COUNT = 14;
    public static final int WIRE_TYPE_COUNT = 20;
    public static final int OFFICIAL_RECORD_COUNT = 20;
    public static final int OFFICIAL_CONSTANT_COUNT = 14;
    public static final int ROUTE_COUNT = 89;
    public static final int ROUTE_SAMPLE_COUNT = 16;
    public static final int FEEDBACK_ROUTE_COUNT = 66;
    public static final int COMMAND_ROUTE_COUNT = 23;
    public static final int RT_OP_COUNT = 0;
    public static final int NATIVE_METHOD_COUNT = 16;
    public static final int PROFILE_BUNKER_ROS2_0_1_0 = (int)(4088204024L);
    public static final int PROFILE_BUNKER_ROS_0_3_3 = (int)(1158266563L);
    public static final int PROFILE_HUNTER_ROS2_0_0_0 = (int)(602953770L);
    public static final int PROFILE_HUNTER_ROS_0_0_0 = (int)(2556491372L);
    public static final int PROFILE_LIMO_ROS2_0_0_1 = (int)(1803409470L);
    public static final int PROFILE_LIMO_ROS_0_0_0 = (int)(2011160489L);
    public static final int PROFILE_RANGER_ROS2_0_0_1 = (int)(3843848140L);
    public static final int PROFILE_RANGER_ROS_0_1_0 = (int)(1994716960L);
    public static final int PROFILE_SCOUT_MINI_OMNI_ROS_0_3_3 = (int)(3115481864L);
    public static final int PROFILE_SCOUT_ROS2_0_1_0 = (int)(2966649747L);
    public static final int PROFILE_SCOUT_ROS_0_3_3 = (int)(3566125322L);
    public static final int PROFILE_TITAN_ROS_0_1_0 = (int)(371417601L);
    public static final int PROFILE_TRACER_ROS2_0_1_0 = (int)(3984242740L);
    public static final int PROFILE_TRACER_ROS_0_0_0 = (int)(1704217659L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = (int)(330273489L);
    public static final int WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTBMSSTATUS = (int)(756478153L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_HEADER = (int)(1051438685L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = (int)(1403995258L);
    public static final int WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTSTATUS = (int)(1545351409L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = (int)(1571244019L);
    public static final int WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE = (int)(1872740098L);
    public static final int WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTLIGHTSTATE = (int)(1904982770L);
    public static final int WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY = (int)(1939916691L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE = (int)(2430634955L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = (int)(2728878210L);
    public static final int WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = (int)(2749373673L);
    public static final int WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTMOTORSTATE = (int)(3246500489L);
    public static final int WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTLIGHTCMD = (int)(3284720527L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = (int)(3542516987L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE = (int)(3617021779L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = (int)(3634546013L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED = (int)(3741478445L);
    public static final int WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTDRIVERSTATE = (int)(3772078606L);
    public static final int WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTRSSTATUS = (int)(4263365726L);
    public static final int CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_BREATH = 2;
    public static final int CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CONST_OFF = 0;
    public static final int CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CONST_ON = 1;
    public static final int CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CUSTOM = 3;
    public static final int CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_LIGHT_ID_FRONT = 0;
    public static final int CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_LIGHT_ID_REAR = 1;
    public static final int CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_FRONT_LEFT = 1;
    public static final int CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_FRONT_RIGHT = 0;
    public static final int CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_REAR_LEFT = 3;
    public static final int CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_REAR_RIGHT = 2;
    public static final int CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_BASE_STATE_NORMAL = 0;
    public static final int CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_BASE_STATE_ESTOP = 1;
    public static final int CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_CONTROL_MODE_RC = 0;
    public static final int CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_CONTROL_MODE_CAN = 1;

    private static String officialRecordChunk(int idx) {
        switch (idx) {
            case 0: return ",builtin_interfaces/msg/Time,geometry_msgs/msg/Point,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistWithCovariance,geometry_msgs/msg/Vector3,nav_msgs/msg/Odometry,scout_msgs/msg/ScoutBmsStatus,scout_msgs/msg/ScoutDriverState,scout_msgs/msg/ScoutLightCmd,scout_msgs/msg/ScoutLightState,scout_msgs/msg/ScoutMotorState,scout_msgs/msg/ScoutRsStatus,scout_msgs/msg/ScoutStatus,std_msgs/msg/Header,tf2_msgs/msg/TFMessage,";
            default: return "";
        }
    }
    private static String routeChunk(int idx) {
        switch (idx) {
            case 0: return ",/bunker_rc_state,/bunker_status,/odom,/tf,/bms_status_msg,/bunker_status,/reset_odom_integrator,/ranger_light_control,/scout_light_control,/light_control,/scout_light_control,/cmd_vel,/cmd_vel,/cmd_vel,/cmd_vel,/cmd_vel,";
            default: return "";
        }
    }
    private static String feedbackRouteChunk(int idx) {
        switch (idx) {
            case 0: return ",/bunker_rc_state,/bunker_status,/odom,/tf,/bms_status_msg,";
            default: return "";
        }
    }
    private static String commandRouteChunk(int idx) {
        switch (idx) {
            case 0: return ",/reset_odom_integrator,/ranger_light_control,/scout_light_control,/light_control,/cmd_vel,";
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

    @Import(name = "wros_java_plat_agilex_version")
    public static native int rawVersion();
    @Import(name = "wros_java_plat_agilex_profile")
    public static native int rawProfile();
    @Import(name = "wros_java_plat_agilex_wire_decode")
    public static native int rawDecode(long typeId, int memory, long src, long size, long out, long cap, long written);
    @Import(name = "wros_java_plat_agilex_wire_encode")
    public static native int rawEncode(long typeAndOrder, int memory, long src, long size, long out, long cap, long written);
    @Import(name = "wros_java_plat_agilex_feedback_submit")
    public static native int rawFeedbackSubmit(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_agilex_feedback_take")
    public static native int rawFeedbackTake(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_agilex_command_submit")
    public static native int rawCommandSubmit(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_agilex_command_result")
    public static native int rawCommandResult(long cap, int memory, long req, long size, long out, long capOut, long written);

    private static final byte[] SAMPLE_FRAME_BYTES = new byte[]{(byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x60, (byte)0x52, (byte)0x40, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x20, (byte)0x48, (byte)0x40, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0xf8, (byte)0xbf, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x02, (byte)0x00, (byte)0x00, (byte)0x00};
    public static byte[] sampleFrame() {
        return SAMPLE_FRAME_BYTES.clone();
    }

    public static final class ObservationRecord {
        private byte[] wire;
        private int[] positions;
        public int encodedSize() { return wire == null ? SAMPLE_FRAME_BYTES.length : wire.length; }
        public double soc;
        public double battery_voltage;
        public double battery_current;
        public int alarm_status_1;

        public static ObservationRecord sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.soc = 73.5;
            rec.battery_voltage = 48.25;
            rec.battery_current = -1.5;
            rec.alarm_status_1 = 2;
            return rec;
        }

        private static final int[] OBS_REQS_FLAT = new int[]{0, 0, 2, 0, 3, 0, 5, 0};

        public static ObservationRecord decode(byte[] data) {
            if (data == null) return null;
            long[] bits = new long[4];
            data = data.clone();
            int[] positions = new int[bits.length];
            if (!Observation.projectBatch(data, data.length, 0, OBS_REQS_FLAT, bits, positions)) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data; rec.positions = positions;
            rec.soc = Double.longBitsToDouble(bits[0]);
            rec.battery_voltage = Double.longBitsToDouble(bits[1]);
            rec.battery_current = Double.longBitsToDouble(bits[2]);
            rec.alarm_status_1 = (int)(bits[3] & 0xffL);
            return rec;
        }

        public int encode(byte[] out) {
            byte[] frame = wire == null ? SAMPLE_FRAME_BYTES : wire;
            if (out == null || out.length < frame.length) return -1;
            System.arraycopy(frame, 0, out, 0, frame.length);
            int at0 = wire == null ? 0 : positions[0];
            { long bw = Double.doubleToRawLongBits(this.soc);
              out[at0 + 0] = (byte)((bw >>> 0) & 0xffL);
              out[at0 + 1] = (byte)((bw >>> 8) & 0xffL);
              out[at0 + 2] = (byte)((bw >>> 16) & 0xffL);
              out[at0 + 3] = (byte)((bw >>> 24) & 0xffL);
              out[at0 + 4] = (byte)((bw >>> 32) & 0xffL);
              out[at0 + 5] = (byte)((bw >>> 40) & 0xffL);
              out[at0 + 6] = (byte)((bw >>> 48) & 0xffL);
              out[at0 + 7] = (byte)((bw >>> 56) & 0xffL);
            }
            int at1 = wire == null ? 16 : positions[1];
            { long bw = Double.doubleToRawLongBits(this.battery_voltage);
              out[at1 + 0] = (byte)((bw >>> 0) & 0xffL);
              out[at1 + 1] = (byte)((bw >>> 8) & 0xffL);
              out[at1 + 2] = (byte)((bw >>> 16) & 0xffL);
              out[at1 + 3] = (byte)((bw >>> 24) & 0xffL);
              out[at1 + 4] = (byte)((bw >>> 32) & 0xffL);
              out[at1 + 5] = (byte)((bw >>> 40) & 0xffL);
              out[at1 + 6] = (byte)((bw >>> 48) & 0xffL);
              out[at1 + 7] = (byte)((bw >>> 56) & 0xffL);
            }
            int at2 = wire == null ? 24 : positions[2];
            { long bw = Double.doubleToRawLongBits(this.battery_current);
              out[at2 + 0] = (byte)((bw >>> 0) & 0xffL);
              out[at2 + 1] = (byte)((bw >>> 8) & 0xffL);
              out[at2 + 2] = (byte)((bw >>> 16) & 0xffL);
              out[at2 + 3] = (byte)((bw >>> 24) & 0xffL);
              out[at2 + 4] = (byte)((bw >>> 32) & 0xffL);
              out[at2 + 5] = (byte)((bw >>> 40) & 0xffL);
              out[at2 + 6] = (byte)((bw >>> 48) & 0xffL);
              out[at2 + 7] = (byte)((bw >>> 56) & 0xffL);
            }
            int at3 = wire == null ? 40 : positions[3];
            out[at3] = (byte)(this.alarm_status_1 & 0xff);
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
    public static final int DOMAIN_DOF = 6;
    public static final int DOMAIN_CONTROL_HZ = 200;
    public static final int AGILEX_CTRL_IDLE = 0;
    public static final int AGILEX_CTRL_CAN = 1;
    public static final int AGILEX_CTRL_RC = 2;
    public static final int AGILEX_LIGHT_CONST_ON = 1;
    public static final int AGILEX_LIGHT_BREATH = 2;
    public static final int AGILEX_PARK_OFF = 0;
    public static final int AGILEX_PARK_ON = 1;
    public static final int AGILEX_GRIPPER_ENABLE = 1;
    private static int readI32Le(byte[] b, int off) {
        return (b[off] & 0xff) | ((b[off + 1] & 0xff) << 8) | ((b[off + 2] & 0xff) << 16) | ((b[off + 3] & 0xff) << 24);
    }
    private static void writeI32Le(byte[] b, int off, int v) {
        b[off] = (byte)(v & 0xff); b[off + 1] = (byte)((v >>> 8) & 0xff);
        b[off + 2] = (byte)((v >>> 16) & 0xff); b[off + 3] = (byte)((v >>> 24) & 0xff);
    }

    public static final class AgilexChassisModeCmd {
        public static final int MAGIC = 1464992513;
        public int ctrlModeCode;
        public int parkBrakeFlag;
        public int canBusIdx;
        public int baseStateReq;
        public int watchdogMs;
        public AgilexChassisModeCmd() {
            this.ctrlModeCode = 1;
            this.parkBrakeFlag = 0;
            this.canBusIdx = 0;
            this.baseStateReq = 1;
            this.watchdogMs = 100;
        }
        public static AgilexChassisModeCmd sample() { return new AgilexChassisModeCmd(); }
        public boolean validate() {
            if (this.ctrlModeCode < 0 || this.ctrlModeCode > 3) return false;
            if (this.parkBrakeFlag < 0 || this.parkBrakeFlag > 1) return false;
            if (this.canBusIdx < 0 || this.canBusIdx > 3) return false;
            if (this.baseStateReq < 0 || this.baseStateReq > 4) return false;
            if (this.watchdogMs < 20 || this.watchdogMs > 2000) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.ctrlModeCode);
            writeI32Le(out, 8, this.parkBrakeFlag);
            writeI32Le(out, 12, this.canBusIdx);
            writeI32Le(out, 16, this.baseStateReq);
            writeI32Le(out, 20, this.watchdogMs);
            return 24;
        }
        public static AgilexChassisModeCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            AgilexChassisModeCmd r = new AgilexChassisModeCmd();
            r.ctrlModeCode = readI32Le(data, 4);
            r.parkBrakeFlag = readI32Le(data, 8);
            r.canBusIdx = readI32Le(data, 12);
            r.baseStateReq = readI32Le(data, 16);
            r.watchdogMs = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class AgilexTwistArmCmd {
        public static final int MAGIC = 1464992514;
        public int driveModeCode;
        public int armJointIdx;
        public int linearXMmS;
        public int angularZMradS;
        public int jointPosMrad;
        public AgilexTwistArmCmd() {
            this.driveModeCode = 1;
            this.armJointIdx = 0;
            this.linearXMmS = 600;
            this.angularZMradS = 300;
            this.jointPosMrad = 420;
        }
        public static AgilexTwistArmCmd sample() { return new AgilexTwistArmCmd(); }
        public boolean validate() {
            if (this.driveModeCode < 0 || this.driveModeCode > 3) return false;
            if (this.armJointIdx < 0 || this.armJointIdx > 5) return false;
            if (this.linearXMmS < -3000 || this.linearXMmS > 3000) return false;
            if (this.angularZMradS < -2500 || this.angularZMradS > 2500) return false;
            if (this.jointPosMrad < -3142 || this.jointPosMrad > 3142) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.driveModeCode);
            writeI32Le(out, 8, this.armJointIdx);
            writeI32Le(out, 12, this.linearXMmS);
            writeI32Le(out, 16, this.angularZMradS);
            writeI32Le(out, 20, this.jointPosMrad);
            return 24;
        }
        public static AgilexTwistArmCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            AgilexTwistArmCmd r = new AgilexTwistArmCmd();
            r.driveModeCode = readI32Le(data, 4);
            r.armJointIdx = readI32Le(data, 8);
            r.linearXMmS = readI32Le(data, 12);
            r.angularZMradS = readI32Le(data, 16);
            r.jointPosMrad = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class AgilexPiperGripperCmd {
        public static final int MAGIC = 1464992515;
        public int gripperEnableFlag;
        public int strokeUm;
        public int effortMn;
        public int lightModeCode;
        public int lightPct;
        public AgilexPiperGripperCmd() {
            this.gripperEnableFlag = 1;
            this.strokeUm = 35000;
            this.effortMn = 15000;
            this.lightModeCode = 1;
            this.lightPct = 80;
        }
        public static AgilexPiperGripperCmd sample() { return new AgilexPiperGripperCmd(); }
        public boolean validate() {
            if (this.gripperEnableFlag < 0 || this.gripperEnableFlag > 1) return false;
            if (this.strokeUm < 0 || this.strokeUm > 70000) return false;
            if (this.effortMn < 500 || this.effortMn > 50000) return false;
            if (this.lightModeCode < 0 || this.lightModeCode > 3) return false;
            if (this.lightPct < 0 || this.lightPct > 100) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.gripperEnableFlag);
            writeI32Le(out, 8, this.strokeUm);
            writeI32Le(out, 12, this.effortMn);
            writeI32Le(out, 16, this.lightModeCode);
            writeI32Le(out, 20, this.lightPct);
            return 24;
        }
        public static AgilexPiperGripperCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            AgilexPiperGripperCmd r = new AgilexPiperGripperCmd();
            r.gripperEnableFlag = readI32Le(data, 4);
            r.strokeUm = readI32Le(data, 8);
            r.effortMn = readI32Le(data, 12);
            r.lightModeCode = readI32Le(data, 16);
            r.lightPct = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class AgilexPlatformTelemetry {
        public static final int MAGIC = 1464992516;
        public int ctrlModeCode;
        public int bmsVoltageMv;
        public int bmsCurrentMa;
        public int measVelMmS;
        public int faultCodeWord;
        public AgilexPlatformTelemetry() {
            this.ctrlModeCode = 1;
            this.bmsVoltageMv = 26400;
            this.bmsCurrentMa = 3200;
            this.measVelMmS = 595;
            this.faultCodeWord = 0;
        }
        public static AgilexPlatformTelemetry sample() { return new AgilexPlatformTelemetry(); }
        public boolean validate() {
            if (this.ctrlModeCode < 0 || this.ctrlModeCode > 3) return false;
            if (this.bmsVoltageMv < 20000 || this.bmsVoltageMv > 30500) return false;
            if (this.bmsCurrentMa < -50000 || this.bmsCurrentMa > 50000) return false;
            if (this.measVelMmS < -3000 || this.measVelMmS > 3000) return false;
            if (this.faultCodeWord < 0 || this.faultCodeWord > 65535) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.ctrlModeCode);
            writeI32Le(out, 8, this.bmsVoltageMv);
            writeI32Le(out, 12, this.bmsCurrentMa);
            writeI32Le(out, 16, this.measVelMmS);
            writeI32Le(out, 20, this.faultCodeWord);
            return 24;
        }
        public static AgilexPlatformTelemetry decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            AgilexPlatformTelemetry r = new AgilexPlatformTelemetry();
            r.ctrlModeCode = readI32Le(data, 4);
            r.bmsVoltageMv = readI32Le(data, 8);
            r.bmsCurrentMa = readI32Le(data, 12);
            r.measVelMmS = readI32Le(data, 16);
            r.faultCodeWord = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class AgilexChassisModeClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public AgilexChassisModeClient(RobotClient client) { this.client = client; }
        public IoResult enableCanControlModeIo(AgilexChassisModeCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int enableCanControlMode(AgilexChassisModeCmd cmd, byte[] dst) {
            IoResult r = enableCanControlModeIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class AgilexMobilityArmClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public AgilexMobilityArmClient(RobotClient client) { this.client = client; }
        public IoResult sendMotionTwistOrJointIo(AgilexTwistArmCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int sendMotionTwistOrJoint(AgilexTwistArmCmd cmd, byte[] dst) {
            IoResult r = sendMotionTwistOrJointIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class AgilexPiperGripperClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public AgilexPiperGripperClient(RobotClient client) { this.client = client; }
        public IoResult setGripperAndLightsIo(AgilexPiperGripperCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int setGripperAndLights(AgilexPiperGripperCmd cmd, byte[] dst) {
            IoResult r = setGripperAndLightsIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class AgilexPlatformTelemetryClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public AgilexPlatformTelemetryClient(RobotClient client) { this.client = client; }
        public IoResult decodeBmsAndMotionIo(AgilexPlatformTelemetry cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitFeedbackSeqIo(seq, wire, dst);
        }
        public int decodeBmsAndMotion(AgilexPlatformTelemetry cmd, byte[] dst) {
            IoResult r = decodeBmsAndMotionIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final int MUJOCO_SUBMIT_BYTES = 288;
    public static final int MUJOCO_RESULT_BYTES = 40;
    public static final long MUJOCO_STATUS_OUT_OF_RANGE = 13L;
    public static final int MUJOCO_NQ = 8;
    public static final int MUJOCO_NV = 8;
    public static final int MUJOCO_NU = 7;
    public static final int MUJOCO_DIRECT_STEPS = 128;
    private static String nativeMethodChunk(int idx) {
        switch (idx) {
            case 0: return ",ScoutBase::Connect,ScoutBase::EnableCommandedMode,ScoutBase::SetMotionCommand,ScoutBase::SetLightCommand,ScoutBase::GetRobotState,ScoutBase::GetActuatorState,ScoutBase::GetBmsStatus,ScoutBase::ResetErrorStatus,PiperInterface::EnableArm,PiperInterface::DisableArm,PiperInterface::JointCtrl,PiperInterface::EndPoseCtrl,PiperInterface::GripperCtrl,PiperInterface::EmergencyStop,PiperInterface::GetArmStatus,PiperInterface::GetJointFeedback,";
            default: return "";
        }
    }
    private static String nativeGroupChunk(int idx) {
        switch (idx) {
            case 0: return ",scout_msgs,piper_msgs,ugv_sdk,";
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
