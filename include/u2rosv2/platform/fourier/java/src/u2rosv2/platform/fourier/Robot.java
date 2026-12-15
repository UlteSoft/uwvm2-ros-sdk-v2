package u2rosv2.platform.fourier;

import org.teavm.interop.Address;
import org.teavm.interop.Import;

/** Complete Wasm extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for fourier. */
public final class Robot {
    private Robot() {}

    public static final String EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.fourier.v1";
    public static final int DEFAULT_VERSION = (int)(262401L);
    public static final int DEFAULT_PROFILE_ID = (int)(2370013281L);
    public static final boolean HAS_PROFILE = true;
    public static final boolean HAS_RT = false;
    public static final long BIG_ENDIAN_CDR_FLAG = 1L << 32;
    public static final long RMW_BUFFER_FLAG = 1L << 33;
    public static final int PROFILE_COUNT = 107;
    public static final int WIRE_TYPE_COUNT = 45;
    public static final int OFFICIAL_RECORD_COUNT = 45;
    public static final int OFFICIAL_CONSTANT_COUNT = 13;
    public static final int ROUTE_COUNT = 7172;
    public static final int ROUTE_SAMPLE_COUNT = 16;
    public static final int FEEDBACK_ROUTE_COUNT = 229;
    public static final int COMMAND_ROUTE_COUNT = 6943;
    public static final int RT_OP_COUNT = 0;
    public static final int NATIVE_METHOD_COUNT = 16;
    public static final int PROFILE_AURORA_CLIENT_0_1_1 = (int)(2892376631L);
    public static final int PROFILE_AURORA_CLIENT_0_1_8 = (int)(2741378060L);
    public static final int PROFILE_AURORA_1_3_0 = (int)(2011830247L);
    public static final int PROFILE_AURORA_1_3_0_MAIN = (int)(2376261751L);
    public static final int PROFILE_AURORA_4_0_6 = (int)(3978289731L);
    public static final int PROFILE_AURORA_4_0_6_INTEGRATION = (int)(4240708892L);
    public static final int PROFILE_AURORA_4_1_0 = (int)(2353235662L);
    public static final int PROFILE_AURORA_4_1_1 = (int)(2370013281L);
    public static final int PROFILE_AURORA_4_1_1_PREMERGE = (int)(3803469215L);
    public static final int PROFILE_DEXHAND_0_2_2 = (int)(2943553531L);
    public static final int PROFILE_DEXHAND_0_2_4 = (int)(3044219245L);
    public static final int PROFILE_DHX_0_0_2 = (int)(1420821209L);
    public static final int PROFILE_DYNALINK_GR1_0_0_0 = (int)(1436029982L);
    public static final int PROFILE_DYNALINK_GR2_0_0_0 = (int)(1218649427L);
    public static final int PROFILE_DYNALINK_M4_0_0_0 = (int)(1017925311L);
    public static final int PROFILE_DYNALINK_N1_4_0_0 = (int)(3786196247L);
    public static final int PROFILE_FSA_CPP_2_0_0_2 = (int)(1514622335L);
    public static final int PROFILE_FSA_CPP_3_0_0_15 = (int)(411255628L);
    public static final int PROFILE_FSA_0_1_1 = (int)(578879137L);
    public static final int PROFILE_FSA_0_2_4 = (int)(3668693491L);
    public static final int PROFILE_FSA_0_2_6 = (int)(3702248729L);
    public static final int PROFILE_FSA_0_2_7 = (int)(3685471110L);
    public static final int PROFILE_FSA_0_2_8 = (int)(3870024919L);
    public static final int PROFILE_FSA_0_2_9 = (int)(3853247300L);
    public static final int PROFILE_FSA_0_3_1 = (int)(4174293867L);
    public static final int PROFILE_FSA_0_3_10 = (int)(139968577L);
    public static final int PROFILE_FSA_0_3_11 = (int)(123190958L);
    public static final int PROFILE_FSA_0_3_12 = (int)(106413339L);
    public static final int PROFILE_FSA_0_3_13 = (int)(89635720L);
    public static final int PROFILE_FSA_0_3_14 = (int)(207079053L);
    public static final int PROFILE_FSA_0_3_15 = (int)(190301434L);
    public static final int PROFILE_FSA_0_3_16 = (int)(173523815L);
    public static final int PROFILE_FSA_0_3_17 = (int)(156746196L);
    public static final int PROFILE_FSA_0_3_2 = (int)(4191071486L);
    public static final int PROFILE_FSA_0_3_3 = (int)(4207849105L);
    public static final int PROFILE_FSA_0_3_6 = (int)(4258181962L);
    public static final int PROFILE_FSA_0_3_7 = (int)(4274959581L);
    public static final int PROFILE_FSA_0_3_8 = (int)(4023295296L);
    public static final int PROFILE_FSA_0_3_9 = (int)(4040072915L);
    public static final int PROFILE_GRX_CLIENT_0_1_0 = (int)(2637727115L);
    public static final int PROFILE_GRX_CLIENT_0_1_1 = (int)(2620949496L);
    public static final int PROFILE_GRX_CLIENT_0_1_1_RC_3 = (int)(3537502543L);
    public static final int PROFILE_GRX_CLIENT_0_1_1_RC_6 = (int)(3453614448L);
    public static final int PROFILE_GRX_CLIENT_0_1_2 = (int)(2671282353L);
    public static final int PROFILE_GRX_CLIENT_0_1_3 = (int)(2654504734L);
    public static final int PROFILE_GRX_CLIENT_0_1_4 = (int)(2704837591L);
    public static final int PROFILE_GRX_CLIENT_0_1_5 = (int)(2688059972L);
    public static final int PROFILE_GRX_CLIENT_0_2_0_DEVEL = (int)(2570195493L);
    public static final int PROFILE_GRX_CLIENT_0_2_0_MAIN = (int)(4250951320L);
    public static final int PROFILE_GRX_CLIENT_0_2_0A1 = (int)(2055065136L);
    public static final int PROFILE_GRX_CLIENT_0_2_0A3 = (int)(2088620374L);
    public static final int PROFILE_GRX_CLIENT_0_2_0A4 = (int)(2138953231L);
    public static final int PROFILE_GRX_CLIENT_0_2_0A5 = (int)(2122175612L);
    public static final int PROFILE_GRX_CLIENT_0_2_0A6 = (int)(2172508469L);
    public static final int PROFILE_GRX_CLIENT_0_2_0A7 = (int)(2155730850L);
    public static final int PROFILE_GRX_CLIENT_0_2_0A8 = (int)(2206063707L);
    public static final int PROFILE_GRX_DDS_0_1_0B0 = (int)(89502285L);
    public static final int PROFILE_GRX_DDS_0_1_2B0 = (int)(3666791687L);
    public static final int PROFILE_GRX_DDS_0_1_3B0 = (int)(3818782136L);
    public static final int PROFILE_GRX_DDS_0_1_4B0 = (int)(1216222561L);
    public static final int PROFILE_GRX_DDS_0_1_5B0 = (int)(3795812666L);
    public static final int PROFILE_GRX_DDS_0_1_6B0 = (int)(2645976731L);
    public static final int PROFILE_GRX_DDS_0_1_7B0 = (int)(660877708L);
    public static final int PROFILE_GRX_DDS_0_1_8B0 = (int)(2353285429L);
    public static final int PROFILE_GRX_DDS_0_1_9B0 = (int)(627565646L);
    public static final int PROFILE_GRX_DDS_0_2_1A0 = (int)(2549930728L);
    public static final int PROFILE_GRX_DDS_0_2_2A0 = (int)(1206630649L);
    public static final int PROFILE_GRX_DDS_0_2_3A0 = (int)(986543986L);
    public static final int PROFILE_GRX_DDS_0_2_3B0 = (int)(885731177L);
    public static final int PROFILE_GRX_DDS_0_2_4A0 = (int)(1643297115L);
    public static final int PROFILE_GRX_DDS_0_2_4B0 = (int)(3488290752L);
    public static final int PROFILE_GRX_DDS_0_2_5_DEV1 = (int)(3026990059L);
    public static final int PROFILE_GRX_DDS_0_2_5B0 = (int)(1178422479L);
    public static final int PROFILE_GRX_DDS_0_2_6_DEV1 = (int)(3331445604L);
    public static final int PROFILE_GRX_DDS_0_2_6_DEV2 = (int)(3381778461L);
    public static final int PROFILE_GRX_DDS_0_2_6B0 = (int)(2328258414L);
    public static final int PROFILE_GRX_DDS_0_2_7A0 = (int)(2007358942L);
    public static final int PROFILE_GRX_DDS_0_2_7B0 = (int)(1906546133L);
    public static final int PROFILE_GRX_DDS_0_2_8_DEV1 = (int)(962966290L);
    public static final int PROFILE_GRX_DDS_0_2_8A0 = (int)(2622535367L);
    public static final int PROFILE_GRX_DDS_0_2_8B0 = (int)(172561708L);
    public static final int PROFILE_GRX_DEPLOY_0_0_0 = (int)(1209231448L);
    public static final int PROFILE_NOETIC_0_0_0 = (int)(2478883527L);
    public static final int PROFILE_NOETIC_0_0_0_FEATURE_STAND = (int)(3090560993L);
    public static final int PROFILE_ROCS_1_1_3 = (int)(2261680913L);
    public static final int PROFILE_ROCS_1_1_4 = (int)(2278458532L);
    public static final int PROFILE_ROCS_1_2_0 = (int)(341653109L);
    public static final int PROFILE_ROCS_1_2_1 = (int)(324875490L);
    public static final int PROFILE_ROCS_1_2_2 = (int)(308097871L);
    public static final int PROFILE_ROCS_1_2_3 = (int)(291320252L);
    public static final int PROFILE_ROCS_1_2_4 = (int)(274542633L);
    public static final int PROFILE_ROCS_1_2_6 = (int)(240987395L);
    public static final int PROFILE_ROCS_1_2_7 = (int)(224209776L);
    public static final int PROFILE_ROCS_1_2_8 = (int)(475874061L);
    public static final int PROFILE_ROCS_1_3_0 = (int)(2910900622L);
    public static final int PROFILE_ROCS_1_3_1 = (int)(2927678241L);
    public static final int PROFILE_ROCS_1_3_10 = (int)(3318498243L);
    public static final int PROFILE_ROCS_1_3_11 = (int)(3301720624L);
    public static final int PROFILE_ROCS_1_3_2 = (int)(2877345384L);
    public static final int PROFILE_ROCS_1_3_3 = (int)(2894123003L);
    public static final int PROFILE_ROCS_1_3_4 = (int)(2978011098L);
    public static final int PROFILE_ROCS_1_3_5 = (int)(2994788717L);
    public static final int PROFILE_ROCS_1_3_6 = (int)(2944455860L);
    public static final int PROFILE_ROCS_1_3_7 = (int)(2961233479L);
    public static final int PROFILE_ROCS_1_3_8 = (int)(2776679670L);
    public static final int PROFILE_ROCS_1_3_9 = (int)(2793457289L);
    public static final int PROFILE_WEBOTS_0_0_1 = (int)(2437704512L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE_RESULT = (int)(55612778L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND = (int)(266683178L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_LEASERESULT = (int)(291363906L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES_RESULT = (int)(330320585L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODEENTRY = (int)(365132990L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND_RESULT = (int)(439292324L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTMATCHSTATUS = (int)(533032029L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND_RESULT = (int)(576723152L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_MESSAGEHEADER = (int)(769455799L);
    public static final int WIRE_TYPE_FOURIER_BRIDGE_MSG_RESULT = (int)(869664793L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE_RESULT = (int)(995209720L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA = (int)(1180376929L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES = (int)(1188020143L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANSTATEENTRY = (int)(1201726192L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA = (int)(1260248895L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE = (int)(1520577427L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND = (int)(1602578552L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE = (int)(1616528380L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_ROBOTINFO = (int)(1764886989L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLLERPARAM = (int)(1799113704L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA_RESULT = (int)(1983510070L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATEENTRY = (int)(2112844464L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_STATEINFO = (int)(2245434116L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE = (int)(2283311854L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPSTATE = (int)(2375212114L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANCOMMAND = (int)(2486149816L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE = (int)(2565791024L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND_RESULT = (int)(2728161305L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_OPERATIONRESULT = (int)(2734410941L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND = (int)(2788916863L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE_RESULT = (int)(2954359500L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND = (int)(3088926404L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA_RESULT = (int)(3236017369L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_GROUPOVERRIDEPARAM = (int)(3236428031L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTSTATUS = (int)(3326552388L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND_RESULT = (int)(3355762774L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_CONNECTIONOPTIONS = (int)(3577675531L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_LEASEOPTION = (int)(3627151910L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_AUTHORITYRESOURCESTATUS = (int)(4017605162L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE_RESULT = (int)(4069950077L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA_RESULT = (int)(4158059459L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_JOINTCOMMAND = (int)(4186617398L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPCOMMAND = (int)(4189478350L);
    public static final int WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA = (int)(4255332106L);
    public static final int WIRE_TYPE_FOURIER_BRIDGE_MSG_ARGUMENTS = (int)(4294830324L);
    public static final int CONST_FOURIER_FSMSTATE_PASSIVE = 0;
    public static final int CONST_FOURIER_FSMSTATE_PD_STAND = 1;
    public static final int CONST_FOURIER_FSMSTATE_WALK = 2;
    public static final int CONST_FOURIER_FSMSTATE_RL_LOCOMOTION = 10;
    public static final int CONST_FOURIER_UPPERBODYMODE_IDLE = 0;
    public static final int CONST_FOURIER_UPPERBODYMODE_ACTUATED = 1;
    public static final int CONST_FOURIER_HANDSIDE_LEFT = 0;
    public static final int CONST_FOURIER_HANDSIDE_RIGHT = 1;
    public static final int CONST_FOURIER_CONTROLMODE_TORQUE = 0;
    public static final int CONST_FOURIER_CONTROLMODE_VELOCITY = 1;
    public static final int CONST_FOURIER_CONTROLMODE_POSITION = 2;
    public static final int CONST_FOURIER_CONTROLMODE_PD_IMPEDANCE = 3;
    public static final int CONST_FOURIER_AURORASTATUS_OK = 0;

    private static String officialRecordChunk(int idx) {
        switch (idx) {
            case 0: return ",fourier_aurora/msg/AuroraState,fourier_aurora/msg/AuroraState_Result,fourier_aurora/msg/AuthorityResourceStatus,fourier_aurora/msg/BaseData,fourier_aurora/msg/BaseData_Result,fourier_aurora/msg/CartesianCommand,fourier_aurora/msg/CartesianStateEntry,fourier_aurora/msg/ConnectionOptions,fourier_aurora/msg/ContactData,fourier_aurora/msg/ContactData_Result,fourier_aurora/msg/ControlGroupCommand,fourier_aurora/msg/ControlGroupCommand_Result,fourier_aurora/msg/ControlGroupState,fourier_aurora/msg/ControlGroupStateEntry,fourier_aurora/msg/ControlGroupState_Result,fourier_aurora/msg/ControllerParam,fourier_aurora/msg/EndpointMatchStatus,fourier_aurora/msg/EndpointStatus,fourier_aurora/msg/ErrorCodeEntry,fourier_aurora/msg/ErrorCodes,fourier_aurora/msg/ErrorCodes_Result,fourier_aurora/msg/EstimatorData,fourier_aurora/msg/EstimatorData_Result,fourier_aurora/msg/GroupOverrideParam,fourier_aurora/msg/JointCommand,fourier_aurora/msg/LeaseOption,fourier_aurora/msg/LeaseResult,fourier_aurora/msg/MessageHeader,fourier_aurora/msg/MotionCommand,fourier_aurora/msg/MotionCommand_Result,fourier_aurora/msg/MotionState,fourier_aurora/msg/MotionState_Result,fourier_aurora/msg/MotorConfigurationCommand,fourier_aurora/msg/MotorConfigurationCommand_Result,fourier_aurora/msg/MotorConfigurationGroupCommand,fourier_aurora/msg/MotorConfigurationGroupState,fourier_aurora/msg/MotorConfigurationState,fourier_aurora/msg/MotorConfigurationState_Result,fourier_aurora/msg/OperationResult,fourier_aurora/msg/RobotInfo,fourier_aurora/msg/StateInfo,fourier_aurora/msg/SubControllerCommand,fourier_aurora/msg/SubControllerCommand_Result,fourier_bridge/msg/Arguments,fourier_bridge/msg/Result,";
            default: return "";
        }
    }
    private static String routeChunk(int idx) {
        switch (idx) {
            case 0: return ",/aurora_state,/base_data_pub,/contact_data_pub,/dds/aurora_state,/dds/base_data_pub,/dds/contact_data_pub,/fourier_aurora_client/AuroraClient/get_base_data,/fourier_aurora_client/AuroraClient/get_cartesian_state,/fourier_aurora_client/AuroraClient/get_contact_data,/fourier_aurora_client/AuroraClient/get_fsm_state,/fourier_aurora_client/AuroraClient/get_group_state,/fourier_aurora_client/AuroraClient/close,/fourier_aurora_client/AuroraClient/set_fsm_state,/fourier_aurora_client/AuroraClient/set_joint_positions,/fourier_aurora_client/AuroraClient/set_motor_cfg,/fourier_aurora_client/AuroraClient/set_stand_pose,";
            default: return "";
        }
    }
    private static String feedbackRouteChunk(int idx) {
        switch (idx) {
            case 0: return ",/aurora_state,/base_data_pub,/contact_data_pub,/dds/aurora_state,/dds/base_data_pub,/dds/contact_data_pub,";
            default: return "";
        }
    }
    private static String commandRouteChunk(int idx) {
        switch (idx) {
            case 0: return ",/fourier_aurora_client/AuroraClient/get_base_data,/fourier_aurora_client/AuroraClient/get_cartesian_state,/fourier_aurora_client/AuroraClient/get_contact_data,/fourier_aurora_client/AuroraClient/get_fsm_state,/fourier_aurora_client/AuroraClient/get_group_state,/fourier_aurora_client/AuroraClient/close,/fourier_aurora_client/AuroraClient/set_fsm_state,/fourier_aurora_client/AuroraClient/set_joint_positions,/fourier_aurora_client/AuroraClient/set_motor_cfg,/fourier_aurora_client/AuroraClient/set_stand_pose,";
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

    @Import(name = "wros_java_plat_fourier_version")
    public static native int rawVersion();
    @Import(name = "wros_java_plat_fourier_profile")
    public static native int rawProfile();
    @Import(name = "wros_java_plat_fourier_wire_decode")
    public static native int rawDecode(long typeId, int memory, long src, long size, long out, long cap, long written);
    @Import(name = "wros_java_plat_fourier_wire_encode")
    public static native int rawEncode(long typeAndOrder, int memory, long src, long size, long out, long cap, long written);
    @Import(name = "wros_java_plat_fourier_feedback_submit")
    public static native int rawFeedbackSubmit(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_fourier_feedback_take")
    public static native int rawFeedbackTake(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_fourier_command_submit")
    public static native int rawCommandSubmit(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_fourier_command_result")
    public static native int rawCommandResult(long cap, int memory, long req, long size, long out, long capOut, long written);

    private static final byte[] SAMPLE_FRAME_BYTES = new byte[]{(byte)0x4a, (byte)0xbe, (byte)0xc5, (byte)0x2f, (byte)0x17, (byte)0xed, (byte)0xd1, (byte)0x1f, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x06, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x02, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0xbf, (byte)0xc0, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x3f, (byte)0xe0, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x3f, (byte)0xd0, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x3f, (byte)0xe8, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00};
    public static byte[] sampleFrame() {
        return SAMPLE_FRAME_BYTES.clone();
    }

    public static final class ObservationRecord {
        private byte[] wire;
        private int[] positions;
        public int encodedSize() { return wire == null ? SAMPLE_FRAME_BYTES.length : wire.length; }
        public long timestamp;
        public double q;
        public double q_dot;
        public double lf_touch;
        public double rf_touch;

        public static ObservationRecord sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.timestamp = 4294967302L;
            rec.q = -0.125;
            rec.q_dot = 0.5;
            rec.lf_touch = 0.25;
            rec.rf_touch = 0.75;
            return rec;
        }

        private static final int[] OBS_REQS_FLAT = new int[]{0, 0, 2, 1, 3, 1, 7, 0, 8, 0};

        public static ObservationRecord decode(byte[] data) {
            if (data == null) return null;
            long[] bits = new long[5];
            data = data.clone();
            int[] positions = new int[bits.length];
            if (!Observation.projectBatch(data, data.length, 2, OBS_REQS_FLAT, bits, positions)) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data; rec.positions = positions;
            rec.timestamp = bits[0];
            rec.q = Double.longBitsToDouble(bits[1]);
            rec.q_dot = Double.longBitsToDouble(bits[2]);
            rec.lf_touch = Double.longBitsToDouble(bits[3]);
            rec.rf_touch = Double.longBitsToDouble(bits[4]);
            return rec;
        }

        public int encode(byte[] out) {
            byte[] frame = wire == null ? SAMPLE_FRAME_BYTES : wire;
            if (out == null || out.length < frame.length) return -1;
            System.arraycopy(frame, 0, out, 0, frame.length);
            int at0 = wire == null ? 8 : positions[0];
            { long bw = ((long)this.timestamp);
              out[at0 + 0] = (byte)((bw >>> 56) & 0xffL);
              out[at0 + 1] = (byte)((bw >>> 48) & 0xffL);
              out[at0 + 2] = (byte)((bw >>> 40) & 0xffL);
              out[at0 + 3] = (byte)((bw >>> 32) & 0xffL);
              out[at0 + 4] = (byte)((bw >>> 24) & 0xffL);
              out[at0 + 5] = (byte)((bw >>> 16) & 0xffL);
              out[at0 + 6] = (byte)((bw >>> 8) & 0xffL);
              out[at0 + 7] = (byte)((bw >>> 0) & 0xffL);
            }
            int at1 = wire == null ? 28 : positions[1];
            { long bw = Double.doubleToRawLongBits(this.q);
              out[at1 + 0] = (byte)((bw >>> 56) & 0xffL);
              out[at1 + 1] = (byte)((bw >>> 48) & 0xffL);
              out[at1 + 2] = (byte)((bw >>> 40) & 0xffL);
              out[at1 + 3] = (byte)((bw >>> 32) & 0xffL);
              out[at1 + 4] = (byte)((bw >>> 24) & 0xffL);
              out[at1 + 5] = (byte)((bw >>> 16) & 0xffL);
              out[at1 + 6] = (byte)((bw >>> 8) & 0xffL);
              out[at1 + 7] = (byte)((bw >>> 0) & 0xffL);
            }
            int at2 = wire == null ? 44 : positions[2];
            { long bw = Double.doubleToRawLongBits(this.q_dot);
              out[at2 + 0] = (byte)((bw >>> 56) & 0xffL);
              out[at2 + 1] = (byte)((bw >>> 48) & 0xffL);
              out[at2 + 2] = (byte)((bw >>> 40) & 0xffL);
              out[at2 + 3] = (byte)((bw >>> 32) & 0xffL);
              out[at2 + 4] = (byte)((bw >>> 24) & 0xffL);
              out[at2 + 5] = (byte)((bw >>> 16) & 0xffL);
              out[at2 + 6] = (byte)((bw >>> 8) & 0xffL);
              out[at2 + 7] = (byte)((bw >>> 0) & 0xffL);
            }
            int at3 = wire == null ? 132 : positions[3];
            { long bw = Double.doubleToRawLongBits(this.lf_touch);
              out[at3 + 0] = (byte)((bw >>> 56) & 0xffL);
              out[at3 + 1] = (byte)((bw >>> 48) & 0xffL);
              out[at3 + 2] = (byte)((bw >>> 40) & 0xffL);
              out[at3 + 3] = (byte)((bw >>> 32) & 0xffL);
              out[at3 + 4] = (byte)((bw >>> 24) & 0xffL);
              out[at3 + 5] = (byte)((bw >>> 16) & 0xffL);
              out[at3 + 6] = (byte)((bw >>> 8) & 0xffL);
              out[at3 + 7] = (byte)((bw >>> 0) & 0xffL);
            }
            int at4 = wire == null ? 140 : positions[4];
            { long bw = Double.doubleToRawLongBits(this.rf_touch);
              out[at4 + 0] = (byte)((bw >>> 56) & 0xffL);
              out[at4 + 1] = (byte)((bw >>> 48) & 0xffL);
              out[at4 + 2] = (byte)((bw >>> 40) & 0xffL);
              out[at4 + 3] = (byte)((bw >>> 32) & 0xffL);
              out[at4 + 4] = (byte)((bw >>> 24) & 0xffL);
              out[at4 + 5] = (byte)((bw >>> 16) & 0xffL);
              out[at4 + 6] = (byte)((bw >>> 8) & 0xffL);
              out[at4 + 7] = (byte)((bw >>> 0) & 0xffL);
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
    public static final int DOMAIN_DOF = 32;
    public static final int DOMAIN_CONTROL_HZ = 500;
    public static final int FOURIER_FSM_PASSIVE = 0;
    public static final int FOURIER_FSM_STAND_UP = 1;
    public static final int FOURIER_FSM_WALK = 2;
    public static final int FOURIER_FSM_RL_CONTROL = 10;
    public static final int FOURIER_PD_LOW_LEVEL = 1;
    public static final int FOURIER_HAND_LEFT = 0;
    public static final int FOURIER_HAND_RIGHT = 1;
    public static final int FOURIER_UPPER_ACTIVE = 1;
    private static int readI32Le(byte[] b, int off) {
        return (b[off] & 0xff) | ((b[off + 1] & 0xff) << 8) | ((b[off + 2] & 0xff) << 16) | ((b[off + 3] & 0xff) << 24);
    }
    private static void writeI32Le(byte[] b, int off, int v) {
        b[off] = (byte)(v & 0xff); b[off + 1] = (byte)((v >>> 8) & 0xff);
        b[off + 2] = (byte)((v >>> 16) & 0xff); b[off + 3] = (byte)((v >>> 24) & 0xff);
    }

    public static final class FourierFsmStateCmd {
        public static final int MAGIC = 1464995073;
        public int fsmStateCode;
        public int upperModeCode;
        public int vxCmdMmS;
        public int vyawMradS;
        public int safetyStandBit;
        public FourierFsmStateCmd() {
            this.fsmStateCode = 2;
            this.upperModeCode = 1;
            this.vxCmdMmS = 500;
            this.vyawMradS = 0;
            this.safetyStandBit = 1;
        }
        public static FourierFsmStateCmd sample() { return new FourierFsmStateCmd(); }
        public boolean validate() {
            if (this.fsmStateCode < 0 || this.fsmStateCode > 12) return false;
            if (this.upperModeCode < 0 || this.upperModeCode > 4) return false;
            if (this.vxCmdMmS < -1500 || this.vxCmdMmS > 2000) return false;
            if (this.vyawMradS < -1500 || this.vyawMradS > 1500) return false;
            if (this.safetyStandBit < 0 || this.safetyStandBit > 1) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.fsmStateCode);
            writeI32Le(out, 8, this.upperModeCode);
            writeI32Le(out, 12, this.vxCmdMmS);
            writeI32Le(out, 16, this.vyawMradS);
            writeI32Le(out, 20, this.safetyStandBit);
            return 24;
        }
        public static FourierFsmStateCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            FourierFsmStateCmd r = new FourierFsmStateCmd();
            r.fsmStateCode = readI32Le(data, 4);
            r.upperModeCode = readI32Le(data, 8);
            r.vxCmdMmS = readI32Le(data, 12);
            r.vyawMradS = readI32Le(data, 16);
            r.safetyStandBit = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class FourierWholeBodyPdCmd {
        public static final int MAGIC = 1464995074;
        public int bodySegmentCode;
        public int jointIndex;
        public int qDesMrad;
        public int dqDesMradS;
        public int kpGainMilli;
        public FourierWholeBodyPdCmd() {
            this.bodySegmentCode = 0;
            this.jointIndex = 5;
            this.qDesMrad = 250;
            this.dqDesMradS = 400;
            this.kpGainMilli = 120000;
        }
        public static FourierWholeBodyPdCmd sample() { return new FourierWholeBodyPdCmd(); }
        public boolean validate() {
            if (this.bodySegmentCode < 0 || this.bodySegmentCode > 4) return false;
            if (this.jointIndex < 0 || this.jointIndex > 31) return false;
            if (this.qDesMrad < -3142 || this.qDesMrad > 3142) return false;
            if (this.dqDesMradS < -8000 || this.dqDesMradS > 8000) return false;
            if (this.kpGainMilli < 0 || this.kpGainMilli > 600000) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.bodySegmentCode);
            writeI32Le(out, 8, this.jointIndex);
            writeI32Le(out, 12, this.qDesMrad);
            writeI32Le(out, 16, this.dqDesMradS);
            writeI32Le(out, 20, this.kpGainMilli);
            return 24;
        }
        public static FourierWholeBodyPdCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            FourierWholeBodyPdCmd r = new FourierWholeBodyPdCmd();
            r.bodySegmentCode = readI32Le(data, 4);
            r.jointIndex = readI32Le(data, 8);
            r.qDesMrad = readI32Le(data, 12);
            r.dqDesMradS = readI32Le(data, 16);
            r.kpGainMilli = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class FourierDexHandCmd {
        public static final int MAGIC = 1464995075;
        public int handSideCode;
        public int fingerIdx;
        public int anglePermille;
        public int forceCapMn;
        public int speedPermille;
        public FourierDexHandCmd() {
            this.handSideCode = 1;
            this.fingerIdx = 0;
            this.anglePermille = 650;
            this.forceCapMn = 6000;
            this.speedPermille = 500;
        }
        public static FourierDexHandCmd sample() { return new FourierDexHandCmd(); }
        public boolean validate() {
            if (this.handSideCode < 0 || this.handSideCode > 1) return false;
            if (this.fingerIdx < 0 || this.fingerIdx > 5) return false;
            if (this.anglePermille < 0 || this.anglePermille > 1000) return false;
            if (this.forceCapMn < 200 || this.forceCapMn > 20000) return false;
            if (this.speedPermille < 10 || this.speedPermille > 1000) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.handSideCode);
            writeI32Le(out, 8, this.fingerIdx);
            writeI32Le(out, 12, this.anglePermille);
            writeI32Le(out, 16, this.forceCapMn);
            writeI32Le(out, 20, this.speedPermille);
            return 24;
        }
        public static FourierDexHandCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            FourierDexHandCmd r = new FourierDexHandCmd();
            r.handSideCode = readI32Le(data, 4);
            r.fingerIdx = readI32Le(data, 8);
            r.anglePermille = readI32Le(data, 12);
            r.forceCapMn = readI32Le(data, 16);
            r.speedPermille = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class FourierAuroraTelemetry {
        public static final int MAGIC = 1464995076;
        public int fsmStateCode;
        public int baseVxMmS;
        public int jointQMrad;
        public int imuPitchMrad;
        public int battSocPct;
        public FourierAuroraTelemetry() {
            this.fsmStateCode = 2;
            this.baseVxMmS = 495;
            this.jointQMrad = 248;
            this.imuPitchMrad = 15;
            this.battSocPct = 91;
        }
        public static FourierAuroraTelemetry sample() { return new FourierAuroraTelemetry(); }
        public boolean validate() {
            if (this.fsmStateCode < 0 || this.fsmStateCode > 12) return false;
            if (this.baseVxMmS < -2000 || this.baseVxMmS > 2500) return false;
            if (this.jointQMrad < -3142 || this.jointQMrad > 3142) return false;
            if (this.imuPitchMrad < -1570 || this.imuPitchMrad > 1570) return false;
            if (this.battSocPct < 0 || this.battSocPct > 100) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.fsmStateCode);
            writeI32Le(out, 8, this.baseVxMmS);
            writeI32Le(out, 12, this.jointQMrad);
            writeI32Le(out, 16, this.imuPitchMrad);
            writeI32Le(out, 20, this.battSocPct);
            return 24;
        }
        public static FourierAuroraTelemetry decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            FourierAuroraTelemetry r = new FourierAuroraTelemetry();
            r.fsmStateCode = readI32Le(data, 4);
            r.baseVxMmS = readI32Le(data, 8);
            r.jointQMrad = readI32Le(data, 12);
            r.imuPitchMrad = readI32Le(data, 16);
            r.battSocPct = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class FourierFsmLifecycleClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public FourierFsmLifecycleClient(RobotClient client) { this.client = client; }
        public IoResult setAuroraFsmStateIo(FourierFsmStateCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int setAuroraFsmState(FourierFsmStateCmd cmd, byte[] dst) {
            IoResult r = setAuroraFsmStateIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class FourierWholeBodyPdClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public FourierWholeBodyPdClient(RobotClient client) { this.client = client; }
        public IoResult setJointPdCommandIo(FourierWholeBodyPdCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int setJointPdCommand(FourierWholeBodyPdCmd cmd, byte[] dst) {
            IoResult r = setJointPdCommandIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class FourierDexHandClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public FourierDexHandClient(RobotClient client) { this.client = client; }
        public IoResult setDexHandFingersIo(FourierDexHandCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int setDexHandFingers(FourierDexHandCmd cmd, byte[] dst) {
            IoResult r = setDexHandFingersIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class FourierAuroraTelemetryClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public FourierAuroraTelemetryClient(RobotClient client) { this.client = client; }
        public IoResult decodeAuroraStateIo(FourierAuroraTelemetry cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitFeedbackSeqIo(seq, wire, dst);
        }
        public int decodeAuroraState(FourierAuroraTelemetry cmd, byte[] dst) {
            IoResult r = decodeAuroraStateIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final int MUJOCO_SUBMIT_BYTES = 288;
    public static final int MUJOCO_RESULT_BYTES = 40;
    public static final long MUJOCO_STATUS_OUT_OF_RANGE = 13L;
    public static final int MUJOCO_NQ = 30;
    public static final int MUJOCO_NV = 29;
    public static final int MUJOCO_NU = 23;
    public static final int MUJOCO_DIRECT_STEPS = 128;
    private static String nativeMethodChunk(int idx) {
        switch (idx) {
            case 0: return ",AuroraClient::Init,AuroraClient::SetFsmState,AuroraClient::GetFsmState,AuroraClient::SetVelocityCommand,AuroraClient::SetJointPosition,AuroraClient::SetJointPd,AuroraClient::SetUpperBodyMode,AuroraClient::GetJointPosition,AuroraClient::GetJointVelocity,AuroraClient::GetJointEffort,AuroraClient::GetBaseRpy,AuroraClient::GetBaseOmega,AuroraClient::SetDexHand,AuroraClient::GetDexHandState,AuroraClient::Close,AuroraClient::GetBatteryState,";
            default: return "";
        }
    }
    private static String nativeGroupChunk(int idx) {
        switch (idx) {
            case 0: return ",fourier_aurora,lcm_wire,";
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
