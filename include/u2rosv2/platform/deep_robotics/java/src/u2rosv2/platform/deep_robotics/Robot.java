package u2rosv2.platform.deep_robotics;

import org.teavm.interop.Address;
import org.teavm.interop.Import;

/** Complete Wasm extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for deep_robotics. */
public final class Robot {
    private Robot() {}

    public static final String EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.deep_robotics.v1";
    public static final int DEFAULT_VERSION = (int)(65792L);
    public static final int DEFAULT_PROFILE_ID = (int)(247606524L);
    public static final boolean HAS_PROFILE = true;
    public static final boolean HAS_RT = false;
    public static final long BIG_ENDIAN_CDR_FLAG = 1L << 32;
    public static final long RMW_BUFFER_FLAG = 1L << 33;
    public static final int PROFILE_COUNT = 21;
    public static final int WIRE_TYPE_COUNT = 44;
    public static final int OFFICIAL_RECORD_COUNT = 44;
    public static final int OFFICIAL_CONSTANT_COUNT = 14;
    public static final int ROUTE_COUNT = 435;
    public static final int ROUTE_SAMPLE_COUNT = 16;
    public static final int FEEDBACK_ROUTE_COUNT = 197;
    public static final int COMMAND_ROUTE_COUNT = 238;
    public static final int RT_OP_COUNT = 0;
    public static final int NATIVE_METHOD_COUNT = 16;
    public static final int PROFILE_DR02_MONITOR_1_0_0 = (int)(1560655757L);
    public static final int PROFILE_DR02_PRO_SIM_1_2_0 = (int)(4030549708L);
    public static final int PROFILE_DR02_PRO_1_4_0 = (int)(2278995488L);
    public static final int PROFILE_DR02_STD_SIM_1_2_0 = (int)(4005795130L);
    public static final int PROFILE_DR02_STD_1_3_0 = (int)(2332643467L);
    public static final int PROFILE_DRDDS_1_1_0 = (int)(247606524L);
    public static final int PROFILE_LITE3_TRANSFER_0_0_0 = (int)(3410881450L);
    public static final int PROFILE_LITE3_UDP_0_1_0 = (int)(2832499959L);
    public static final int PROFILE_LITE3_1_3_0 = (int)(3602970516L);
    public static final int PROFILE_M20_MONITOR_1_0_0 = (int)(2963382702L);
    public static final int PROFILE_M20_PRO_1_4_1 = (int)(2960084068L);
    public static final int PROFILE_M20_1_4_1 = (int)(1139889934L);
    public static final int PROFILE_M20S_MONITOR_1_0_0 = (int)(3213968151L);
    public static final int PROFILE_M20S_1_4_1 = (int)(13283751L);
    public static final int PROFILE_ROBOTSERVER_SDK_MONITOR_0_1_0 = (int)(749285645L);
    public static final int PROFILE_S10_MONITOR_1_0_0 = (int)(3586260183L);
    public static final int PROFILE_S10_PIPER_1_0_0 = (int)(1476170863L);
    public static final int PROFILE_S10_1_4_1 = (int)(422194407L);
    public static final int PROFILE_X30_MONITOR_3_0_26 = (int)(4011931858L);
    public static final int PROFILE_X30_ROS1_4_0_0 = (int)(3741754872L);
    public static final int PROFILE_X30_UDP_2_2_90 = (int)(83968907L);
    public static final int WIRE_TYPE_DRDDS_MSG_JOINTSDATACMD = (int)(6503542L);
    public static final int WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_RESPONSE = (int)(88451506L);
    public static final int WIRE_TYPE_DRDDS_MSG_NAVSAT = (int)(320355540L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = (int)(330273489L);
    public static final int WIRE_TYPE_DRDDS_SRV_STDSRVINT32_RESPONSE = (int)(455343043L);
    public static final int WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHT = (int)(500446598L);
    public static final int WIRE_TYPE_DRDDS_MSG_BATTERYDATAVALUE = (int)(898730677L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_HEADER = (int)(1051438685L);
    public static final int WIRE_TYPE_DRDDS_MSG_FAULTEVENTARRAY = (int)(1169682312L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_STRING = (int)(1195749121L);
    public static final int WIRE_TYPE_SENSOR_MSGS_MSG_IMU = (int)(1719955074L);
    public static final int WIRE_TYPE_DRDDS_MSG_IMUDATA = (int)(1833565664L);
    public static final int WIRE_TYPE_DRDDS_MSG_MOTIONINFO = (int)(2075917733L);
    public static final int WIRE_TYPE_DRDDS_MSG_GAITVALUE = (int)(2079150903L);
    public static final int WIRE_TYPE_DRDDS_MSG_STDMSGINT32 = (int)(2207489839L);
    public static final int WIRE_TYPE_DRDDS_MSG_NAVCMDVALUE = (int)(2261145161L);
    public static final int WIRE_TYPE_DRDDS_MSG_JOINTSCMD = (int)(2305776406L);
    public static final int WIRE_TYPE_DRDDS_MSG_IMUDATAVALUE = (int)(2431855057L);
    public static final int WIRE_TYPE_DRDDS_MSG_JOINTS = (int)(2447685958L);
    public static final int WIRE_TYPE_DRDDS_MSG_STEERVALUE = (int)(2508219293L);
    public static final int WIRE_TYPE_DRDDS_MSG_JOINTDATACMD = (int)(2528055727L);
    public static final int WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = (int)(2749373673L);
    public static final int WIRE_TYPE_DRDDS_MSG_JOINTSDATA = (int)(2828764262L);
    public static final int WIRE_TYPE_DRDDS_MSG_STEER = (int)(2889427812L);
    public static final int WIRE_TYPE_DRDDS_MSG_STDMSGFLOAT32 = (int)(2891988608L);
    public static final int WIRE_TYPE_DRDDS_MSG_BATTERYDATA = (int)(2960186268L);
    public static final int WIRE_TYPE_DRDDS_MSG_MOTIONINFOVALUE = (int)(2985065866L);
    public static final int WIRE_TYPE_DRDDS_MSG_MOTIONSTATEVALUE = (int)(3040727479L);
    public static final int WIRE_TYPE_DRDDS_MSG_NAVSATVALUE = (int)(3047259309L);
    public static final int WIRE_TYPE_DRDDS_MSG_JOINTCMDVALUE = (int)(3090543092L);
    public static final int WIRE_TYPE_DRDDS_MSG_JOINTDATA = (int)(3199845825L);
    public static final int WIRE_TYPE_DRDDS_MSG_STDSTATUS = (int)(3224625190L);
    public static final int WIRE_TYPE_DRDDS_MSG_JOINTVALUE = (int)(3412194622L);
    public static final int WIRE_TYPE_DRDDS_MSG_NAVCMD = (int)(3535129880L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = (int)(3542516987L);
    public static final int WIRE_TYPE_DRDDS_MSG_FAULTEVENT = (int)(3551257139L);
    public static final int WIRE_TYPE_DRDDS_MSG_JOINTSDATACMDVALUE = (int)(3644397911L);
    public static final int WIRE_TYPE_DRDDS_MSG_GAIT = (int)(3723199382L);
    public static final int WIRE_TYPE_DRDDS_MSG_METATYPE = (int)(3852858626L);
    public static final int WIRE_TYPE_DRDDS_MSG_MOTIONSTATE = (int)(3862930198L);
    public static final int WIRE_TYPE_DRDDS_SRV_STDSRVINT32_REQUEST = (int)(3865500445L);
    public static final int WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHTVALUE = (int)(3920556359L);
    public static final int WIRE_TYPE_DRDDS_MSG_JOINTSDATAVALUE = (int)(4030343271L);
    public static final int WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_REQUEST = (int)(4082438254L);
    public static final int CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ALERT = 6;
    public static final int CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_CRITICAL = 5;
    public static final int CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_DEBUG = 0;
    public static final int CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_EMERG = 7;
    public static final int CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ERROR = 4;
    public static final int CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_INFO = 1;
    public static final int CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_NOTICE = 2;
    public static final int CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_WARN = 3;
    public static final int CONST_DRDDS_MSG_FAULTEVENT_TYPE_START = 1;
    public static final int CONST_DRDDS_MSG_FAULTEVENT_TYPE_STOP = 2;
    public static final int CONST_DRDDS_MSG_GAIT_GAIT_TROT = 1;
    public static final int CONST_DRDDS_MSG_GAIT_GAIT_PRONK = 2;
    public static final int CONST_DRDDS_MSG_ROBOTSTATE_MODE_STAND = 1;
    public static final int CONST_DRDDS_MSG_ROBOTSTATE_MODE_DAMPING = 0;

    private static String officialRecordChunk(int idx) {
        switch (idx) {
            case 0: return ",builtin_interfaces/msg/Time,drdds/msg/BatteryData,drdds/msg/BatteryDataValue,drdds/msg/FaultEvent,drdds/msg/FaultEventArray,drdds/msg/Gait,drdds/msg/GaitValue,drdds/msg/ImuData,drdds/msg/ImuDataValue,drdds/msg/JointCmdValue,drdds/msg/JointData,drdds/msg/JointDataCmd,drdds/msg/JointValue,drdds/msg/Joints,drdds/msg/JointsCmd,drdds/msg/JointsData,drdds/msg/JointsDataCmd,drdds/msg/JointsDataCmdValue,drdds/msg/JointsDataValue,drdds/msg/LedStatusLight,drdds/msg/LedStatusLightValue,drdds/msg/MetaType,drdds/msg/MotionInfo,drdds/msg/MotionInfoValue,drdds/msg/MotionState,drdds/msg/MotionStateValue,drdds/msg/NavCmd,drdds/msg/NavCmdValue,drdds/msg/NavSat,drdds/msg/NavSatValue,drdds/msg/StdMsgFloat32,drdds/msg/StdMsgInt32,drdds/msg/StdStatus,drdds/msg/Steer,drdds/msg/SteerValue,drdds/srv/StdSrvInt32_Request,drdds/srv/StdSrvInt32_Response,drdds/srv/StdSrvString_Request,drdds/srv/StdSrvString_Response,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Vector3,sensor_msgs/msg/Imu,std_msgs/msg/Header,std_msgs/msg/String,";
            default: return "";
        }
    }
    private static String routeChunk(int idx) {
        switch (idx) {
            case 0: return ",/monitor/3145729/15728640,/monitor/3145730/15728640,/monitor/3145828/15728640,/monitor/3145855/15728640,/IMU_DATA_BASE,/IMU_DATA_HEAD,/monitor/3145730/4194305,/DEVELOPER_MODE,/site_bind/drdds/srv/StdSrvInt32,/DEVELOPER_MODE,/site_bind/drdds/srv/StdSrvInt32,/monitor/3145729/1048578,/monitor/3145729/2097154,/monitor/3145729/3145730,/monitor/3145730/4194306,/monitor/3145828/5,";
            default: return "";
        }
    }
    private static String feedbackRouteChunk(int idx) {
        switch (idx) {
            case 0: return ",/monitor/3145729/15728640,/monitor/3145730/15728640,/monitor/3145828/15728640,/monitor/3145855/15728640,/IMU_DATA_BASE,/IMU_DATA_HEAD,";
            default: return "";
        }
    }
    private static String commandRouteChunk(int idx) {
        switch (idx) {
            case 0: return ",/monitor/3145730/4194305,/DEVELOPER_MODE,/site_bind/drdds/srv/StdSrvInt32,/monitor/3145729/1048578,/monitor/3145729/2097154,/monitor/3145729/3145730,/monitor/3145730/4194306,/monitor/3145828/5,";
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

    @Import(name = "wros_java_plat_deep_robotics_version")
    public static native int rawVersion();
    @Import(name = "wros_java_plat_deep_robotics_profile")
    public static native int rawProfile();
    @Import(name = "wros_java_plat_deep_robotics_wire_decode")
    public static native int rawDecode(long typeId, int memory, long src, long size, long out, long cap, long written);
    @Import(name = "wros_java_plat_deep_robotics_wire_encode")
    public static native int rawEncode(long typeAndOrder, int memory, long src, long size, long out, long cap, long written);
    @Import(name = "wros_java_plat_deep_robotics_feedback_submit")
    public static native int rawFeedbackSubmit(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_deep_robotics_feedback_take")
    public static native int rawFeedbackTake(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_deep_robotics_command_submit")
    public static native int rawCommandSubmit(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_deep_robotics_command_result")
    public static native int rawCommandResult(long cap, int memory, long req, long size, long out, long capOut, long written);

    private static final byte[] SAMPLE_FRAME_BYTES = new byte[]{(byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x80, (byte)0x3e, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x40, (byte)0xbf, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0xc0, (byte)0x3f, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x18, (byte)0x41};
    public static byte[] sampleFrame() {
        return SAMPLE_FRAME_BYTES.clone();
    }

    public static final class ObservationRecord {
        private byte[] wire;
        private int[] positions;
        public int encodedSize() { return wire == null ? SAMPLE_FRAME_BYTES.length : wire.length; }
        public float roll;
        public float yaw;
        public float omega_z;
        public float acc_z;

        public static ObservationRecord sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.roll = 0.25f;
            rec.yaw = -0.75f;
            rec.omega_z = 1.5f;
            rec.acc_z = 9.5f;
            return rec;
        }

        private static final int[] OBS_REQS_FLAT = new int[]{0, 0, 2, 0, 5, 0, 8, 0};

        public static ObservationRecord decode(byte[] data) {
            if (data == null) return null;
            long[] bits = new long[4];
            data = data.clone();
            int[] positions = new int[bits.length];
            if (!Observation.projectBatch(data, data.length, 1, OBS_REQS_FLAT, bits, positions)) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data; rec.positions = positions;
            rec.roll = Float.intBitsToFloat((int)(bits[0] & 0xffffffffL));
            rec.yaw = Float.intBitsToFloat((int)(bits[1] & 0xffffffffL));
            rec.omega_z = Float.intBitsToFloat((int)(bits[2] & 0xffffffffL));
            rec.acc_z = Float.intBitsToFloat((int)(bits[3] & 0xffffffffL));
            return rec;
        }

        public int encode(byte[] out) {
            byte[] frame = wire == null ? SAMPLE_FRAME_BYTES : wire;
            if (out == null || out.length < frame.length) return -1;
            System.arraycopy(frame, 0, out, 0, frame.length);
            int at0 = wire == null ? 4 : positions[0];
            { long bw = (Float.floatToRawIntBits(this.roll) & 0xffffffffL);
              out[at0 + 0] = (byte)((bw >>> 0) & 0xffL);
              out[at0 + 1] = (byte)((bw >>> 8) & 0xffL);
              out[at0 + 2] = (byte)((bw >>> 16) & 0xffL);
              out[at0 + 3] = (byte)((bw >>> 24) & 0xffL);
            }
            if (frame[1] == 0) {
                for (int a = at0, b = at0 + 3; a < b; ++a, --b) {
                    byte tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
            }
            int at1 = wire == null ? 12 : positions[1];
            { long bw = (Float.floatToRawIntBits(this.yaw) & 0xffffffffL);
              out[at1 + 0] = (byte)((bw >>> 0) & 0xffL);
              out[at1 + 1] = (byte)((bw >>> 8) & 0xffL);
              out[at1 + 2] = (byte)((bw >>> 16) & 0xffL);
              out[at1 + 3] = (byte)((bw >>> 24) & 0xffL);
            }
            if (frame[1] == 0) {
                for (int a = at1, b = at1 + 3; a < b; ++a, --b) {
                    byte tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
            }
            int at2 = wire == null ? 24 : positions[2];
            { long bw = (Float.floatToRawIntBits(this.omega_z) & 0xffffffffL);
              out[at2 + 0] = (byte)((bw >>> 0) & 0xffL);
              out[at2 + 1] = (byte)((bw >>> 8) & 0xffL);
              out[at2 + 2] = (byte)((bw >>> 16) & 0xffL);
              out[at2 + 3] = (byte)((bw >>> 24) & 0xffL);
            }
            if (frame[1] == 0) {
                for (int a = at2, b = at2 + 3; a < b; ++a, --b) {
                    byte tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
            }
            int at3 = wire == null ? 36 : positions[3];
            { long bw = (Float.floatToRawIntBits(this.acc_z) & 0xffffffffL);
              out[at3 + 0] = (byte)((bw >>> 0) & 0xffL);
              out[at3 + 1] = (byte)((bw >>> 8) & 0xffL);
              out[at3 + 2] = (byte)((bw >>> 16) & 0xffL);
              out[at3 + 3] = (byte)((bw >>> 24) & 0xffL);
            }
            if (frame[1] == 0) {
                for (int a = at3, b = at3 + 3; a < b; ++a, --b) {
                    byte tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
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
    public static final int DOMAIN_DOF = 12;
    public static final int DOMAIN_CONTROL_HZ = 1000;
    public static final int DR_MODE_PASSIVE = 0;
    public static final int DR_MODE_STAND_UP = 1;
    public static final int DR_MODE_TROT = 2;
    public static final int DR_MODE_JOINT_RT = 4;
    public static final int DR_GAIT_NORMAL = 0;
    public static final int DR_GAIT_STAIRS = 1;
    public static final int DR_PAYLOAD_POWER_ON = 1;
    public static final int DR_IMU_NOMINAL = 0;
    private static int readI32Le(byte[] b, int off) {
        return (b[off] & 0xff) | ((b[off + 1] & 0xff) << 8) | ((b[off + 2] & 0xff) << 16) | ((b[off + 3] & 0xff) << 24);
    }
    private static void writeI32Le(byte[] b, int off, int v) {
        b[off] = (byte)(v & 0xff); b[off + 1] = (byte)((v >>> 8) & 0xff);
        b[off + 2] = (byte)((v >>> 16) & 0xff); b[off + 3] = (byte)((v >>> 24) & 0xff);
    }

    public static final class DeepRoboticsGaitModeCmd {
        public static final int MAGIC = 1464993537;
        public int robotModeCode;
        public int gaitTypeCode;
        public int bodyHeightMm;
        public int standEnableBit;
        public int watchdogMs;
        public DeepRoboticsGaitModeCmd() {
            this.robotModeCode = 2;
            this.gaitTypeCode = 1;
            this.bodyHeightMm = 320;
            this.standEnableBit = 1;
            this.watchdogMs = 100;
        }
        public static DeepRoboticsGaitModeCmd sample() { return new DeepRoboticsGaitModeCmd(); }
        public boolean validate() {
            if (this.robotModeCode < 0 || this.robotModeCode > 6) return false;
            if (this.gaitTypeCode < 0 || this.gaitTypeCode > 4) return false;
            if (this.bodyHeightMm < 180 || this.bodyHeightMm > 480) return false;
            if (this.standEnableBit < 0 || this.standEnableBit > 1) return false;
            if (this.watchdogMs < 10 || this.watchdogMs > 2000) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.robotModeCode);
            writeI32Le(out, 8, this.gaitTypeCode);
            writeI32Le(out, 12, this.bodyHeightMm);
            writeI32Le(out, 16, this.standEnableBit);
            writeI32Le(out, 20, this.watchdogMs);
            return 24;
        }
        public static DeepRoboticsGaitModeCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            DeepRoboticsGaitModeCmd r = new DeepRoboticsGaitModeCmd();
            r.robotModeCode = readI32Le(data, 4);
            r.gaitTypeCode = readI32Le(data, 8);
            r.bodyHeightMm = readI32Le(data, 12);
            r.standEnableBit = readI32Le(data, 16);
            r.watchdogMs = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class DeepRoboticsJointTorqueCmd {
        public static final int MAGIC = 1464993538;
        public int legIndex;
        public int jointIndex;
        public int posQMrad;
        public int velDqMradS;
        public int torqueFfMnm;
        public DeepRoboticsJointTorqueCmd() {
            this.legIndex = 0;
            this.jointIndex = 2;
            this.posQMrad = -780;
            this.velDqMradS = 1500;
            this.torqueFfMnm = 12000;
        }
        public static DeepRoboticsJointTorqueCmd sample() { return new DeepRoboticsJointTorqueCmd(); }
        public boolean validate() {
            if (this.legIndex < 0 || this.legIndex > 3) return false;
            if (this.jointIndex < 0 || this.jointIndex > 11) return false;
            if (this.posQMrad < -3142 || this.posQMrad > 3142) return false;
            if (this.velDqMradS < -12000 || this.velDqMradS > 12000) return false;
            if (this.torqueFfMnm < -80000 || this.torqueFfMnm > 80000) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.legIndex);
            writeI32Le(out, 8, this.jointIndex);
            writeI32Le(out, 12, this.posQMrad);
            writeI32Le(out, 16, this.velDqMradS);
            writeI32Le(out, 20, this.torqueFfMnm);
            return 24;
        }
        public static DeepRoboticsJointTorqueCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            DeepRoboticsJointTorqueCmd r = new DeepRoboticsJointTorqueCmd();
            r.legIndex = readI32Le(data, 4);
            r.jointIndex = readI32Le(data, 8);
            r.posQMrad = readI32Le(data, 12);
            r.velDqMradS = readI32Le(data, 16);
            r.torqueFfMnm = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class DeepRoboticsPayloadIoCmd {
        public static final int MAGIC = 1464993539;
        public int payloadRailBit;
        public int lidarPowerBit;
        public int headlightPct;
        public int gaitStepHeightMm;
        public int auxPortIdx;
        public DeepRoboticsPayloadIoCmd() {
            this.payloadRailBit = 1;
            this.lidarPowerBit = 1;
            this.headlightPct = 75;
            this.gaitStepHeightMm = 90;
            this.auxPortIdx = 1;
        }
        public static DeepRoboticsPayloadIoCmd sample() { return new DeepRoboticsPayloadIoCmd(); }
        public boolean validate() {
            if (this.payloadRailBit < 0 || this.payloadRailBit > 1) return false;
            if (this.lidarPowerBit < 0 || this.lidarPowerBit > 1) return false;
            if (this.headlightPct < 0 || this.headlightPct > 100) return false;
            if (this.gaitStepHeightMm < 20 || this.gaitStepHeightMm > 180) return false;
            if (this.auxPortIdx < 0 || this.auxPortIdx > 7) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.payloadRailBit);
            writeI32Le(out, 8, this.lidarPowerBit);
            writeI32Le(out, 12, this.headlightPct);
            writeI32Le(out, 16, this.gaitStepHeightMm);
            writeI32Le(out, 20, this.auxPortIdx);
            return 24;
        }
        public static DeepRoboticsPayloadIoCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            DeepRoboticsPayloadIoCmd r = new DeepRoboticsPayloadIoCmd();
            r.payloadRailBit = readI32Le(data, 4);
            r.lidarPowerBit = readI32Le(data, 8);
            r.headlightPct = readI32Le(data, 12);
            r.gaitStepHeightMm = readI32Le(data, 16);
            r.auxPortIdx = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class DeepRoboticsStateTelemetry {
        public static final int MAGIC = 1464993540;
        public int robotModeCode;
        public int imuRollMrad;
        public int footContactMask;
        public int battVoltageMv;
        public int jointTempMc;
        public DeepRoboticsStateTelemetry() {
            this.robotModeCode = 2;
            this.imuRollMrad = 8;
            this.footContactMask = 10;
            this.battVoltageMv = 49500;
            this.jointTempMc = 43000;
        }
        public static DeepRoboticsStateTelemetry sample() { return new DeepRoboticsStateTelemetry(); }
        public boolean validate() {
            if (this.robotModeCode < 0 || this.robotModeCode > 6) return false;
            if (this.imuRollMrad < -1570 || this.imuRollMrad > 1570) return false;
            if (this.footContactMask < 0 || this.footContactMask > 15) return false;
            if (this.battVoltageMv < 36000 || this.battVoltageMv > 58800) return false;
            if (this.jointTempMc < -10000 || this.jointTempMc > 95000) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.robotModeCode);
            writeI32Le(out, 8, this.imuRollMrad);
            writeI32Le(out, 12, this.footContactMask);
            writeI32Le(out, 16, this.battVoltageMv);
            writeI32Le(out, 20, this.jointTempMc);
            return 24;
        }
        public static DeepRoboticsStateTelemetry decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            DeepRoboticsStateTelemetry r = new DeepRoboticsStateTelemetry();
            r.robotModeCode = readI32Le(data, 4);
            r.imuRollMrad = readI32Le(data, 8);
            r.footContactMask = readI32Le(data, 12);
            r.battVoltageMv = readI32Le(data, 16);
            r.jointTempMc = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class DeepRoboticsGaitModeClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public DeepRoboticsGaitModeClient(RobotClient client) { this.client = client; }
        public IoResult setLocomotionGaitIo(DeepRoboticsGaitModeCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int setLocomotionGait(DeepRoboticsGaitModeCmd cmd, byte[] dst) {
            IoResult r = setLocomotionGaitIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class DeepRoboticsJointTorqueClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public DeepRoboticsJointTorqueClient(RobotClient client) { this.client = client; }
        public IoResult sendLegJointCommandIo(DeepRoboticsJointTorqueCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int sendLegJointCommand(DeepRoboticsJointTorqueCmd cmd, byte[] dst) {
            IoResult r = sendLegJointCommandIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class DeepRoboticsPayloadIoClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public DeepRoboticsPayloadIoClient(RobotClient client) { this.client = client; }
        public IoResult configurePayloadRailsIo(DeepRoboticsPayloadIoCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int configurePayloadRails(DeepRoboticsPayloadIoCmd cmd, byte[] dst) {
            IoResult r = configurePayloadRailsIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class DeepRoboticsStateTelemetryClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public DeepRoboticsStateTelemetryClient(RobotClient client) { this.client = client; }
        public IoResult decodeImuAndContactIo(DeepRoboticsStateTelemetry cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitFeedbackSeqIo(seq, wire, dst);
        }
        public int decodeImuAndContact(DeepRoboticsStateTelemetry cmd, byte[] dst) {
            IoResult r = decodeImuAndContactIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final int MUJOCO_SUBMIT_BYTES = 288;
    public static final int MUJOCO_RESULT_BYTES = 40;
    public static final long MUJOCO_STATUS_OUT_OF_RANGE = 13L;
    public static final int MUJOCO_NQ = 19;
    public static final int MUJOCO_NV = 18;
    public static final int MUJOCO_NU = 12;
    public static final int MUJOCO_DIRECT_STEPS = 128;
    private static String nativeMethodChunk(int idx) {
        switch (idx) {
            case 0: return ",Sender::SendCmd,Sender::RobotCtl,Sender::AllJointBackZero,Receiver::GetRobotData,Receiver::GetImuData,Receiver::GetJointData,ParseCommand::SetGait,ParseCommand::SendMove,ParseCommand::StandUp,ParseCommand::LieDown,ParseCommand::TriggerDamping,ParseCommand::SetPayloadPower,ParseCommand::YawTurn,ParseCommand::RollPitch,Receiver::GetBatteryData,Receiver::GetFaultEvents,";
            default: return "";
        }
    }
    private static String nativeGroupChunk(int idx) {
        switch (idx) {
            case 0: return ",drdds,dr_sdk,";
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
