package u2rosv2.platform.universal_robots;

import org.teavm.interop.Address;
import org.teavm.interop.Import;

/** Complete Wasm extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for universal_robots. */
public final class Robot {
    private Robot() {}

    public static final String EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.universal_robots.v1";
    public static final int DEFAULT_VERSION = (int)(459520L);
    public static final int DEFAULT_PROFILE_ID = (int)(3501097133L);
    public static final boolean HAS_PROFILE = true;
    public static final boolean HAS_RT = false;
    public static final long BIG_ENDIAN_CDR_FLAG = 1L << 32;
    public static final long RMW_BUFFER_FLAG = 1L << 33;
    public static final int PROFILE_COUNT = 1;
    public static final int WIRE_TYPE_COUNT = 3;
    public static final int OFFICIAL_RECORD_COUNT = 96;
    public static final int OFFICIAL_CONSTANT_COUNT = 114;
    public static final int ROUTE_COUNT = 3;
    public static final int ROUTE_SAMPLE_COUNT = 3;
    public static final int FEEDBACK_ROUTE_COUNT = 1;
    public static final int COMMAND_ROUTE_COUNT = 2;
    public static final int RT_OP_COUNT = 0;
    public static final int NATIVE_METHOD_COUNT = 16;
    public static final int PROFILE_UR_ROS2_7_3_0 = (int)(3501097133L);
    public static final int WIRE_TYPE_UR_DASHBOARD_MSGS_SAFETYSTATUS = (int)(1L);
    public static final int WIRE_TYPE_UR_DASHBOARD_MSGS_ROBOTMODE = (int)(2L);
    public static final int WIRE_TYPE_UR_DASHBOARD_MSGS_PROGRAMSTATE = (int)(3L);
    public static final String CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_MANUAL = "MANUAL";
    public static final String CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_AUTOMATIC = "AUTOMATIC";
    public static final String CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_DRAFT = "DRAFT";
    public static final String CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_FINAL = "FINAL";
    public static final String CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_STOPPED = "STOPPED";
    public static final String CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PLAYING = "PLAYING";
    public static final String CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PAUSED = "PAUSED";
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_NO_CONTROLLER = -1;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_DISCONNECTED = 0;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_CONFIRM_SAFETY = 1;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BOOTING = 2;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_OFF = 3;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_ON = 4;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_IDLE = 5;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BACKDRIVE = 6;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_RUNNING = 7;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_UPDATING_FIRMWARE = 8;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_NORMAL = 1;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_REDUCED = 2;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_PROTECTIVE_STOP = 3;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_RECOVERY = 4;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SAFEGUARD_STOP = 5;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_EMERGENCY_STOP = 6;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_ROBOT_EMERGENCY_STOP = 7;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VIOLATION = 8;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_FAULT = 9;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VALIDATE_JOINT_ID = 10;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_UNDEFINED_SAFETY_MODE = 11;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_AUTOMATIC_MODE_SAFEGUARD_STOP = 12;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_THREE_POSITION_ENABLING_STOP = 13;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_NORMAL = 1;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_REDUCED = 2;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROTECTIVE_STOP = 3;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_RECOVERY = 4;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFEGUARD_STOP = 5;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_EMERGENCY_STOP = 6;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_ROBOT_EMERGENCY_STOP = 7;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VIOLATION = 8;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_FAULT = 9;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VALIDATE_JOINT_ID = 10;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_UNDEFINED_SAFETY_MODE = 11;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_AUTOMATIC_MODE_SAFEGUARD_STOP = 12;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_THREE_POSITION_ENABLING_STOP = 13;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_TP_THREE_POSITION_ENABLING_STOP = 14;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_EMERGENCY_STOP = 15;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_SAFEGUARD_STOP = 16;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_WAITING_FOR_PARAMETERS = 17;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_AUTOMATIC_MODE_SAFEGUARD_STOP = 18;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_SAFEGUARD_STOP = 19;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_EMERGENCY_STOP = 20;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFETY_API_SAFEGUARD_STOP = 22;
    public static final int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IO_PLANE_STOP = 23;
    public static final String CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_PROGRAMMER = "PROGRAMMER";
    public static final String CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_OPERATOR = "OPERATOR";
    public static final String CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_NONE = "NONE";
    public static final String CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_LOCKED = "LOCKED";
    public static final String CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_RESTRICTED = "RESTRICTED";
    public static final String CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_CONTROLLER = "controller";
    public static final String CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SOFTWARE = "software";
    public static final String CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SYSTEM = "system";
    public static final int CONST_UR_MSGS_MSG_ANALOG_CURRENT = 0;
    public static final int CONST_UR_MSGS_MSG_ANALOG_VOLTAGE = 1;
    public static final int CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_CURRENT = 0;
    public static final int CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_VOLTAGE = 1;
    public static final int CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_BOOTLOADER_MODE = 249;
    public static final int CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_RUNNING_MODE = 253;
    public static final int CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_IDLE_MODE = 255;
    public static final int CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_TO_ORIGIN = 1;
    public static final int CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_NO_TRANSFORM = 2;
    public static final int CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_VELOCITY_TO_X_Y = 3;
    public static final int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT0 = 0;
    public static final int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT1 = 1;
    public static final int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT0 = 0;
    public static final int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT1 = 1;
    public static final int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT2 = 2;
    public static final int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT3 = 3;
    public static final int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT4 = 4;
    public static final int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT5 = 5;
    public static final int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT6 = 6;
    public static final int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT7 = 7;
    public static final int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT0 = 8;
    public static final int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT1 = 9;
    public static final int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT2 = 10;
    public static final int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT3 = 11;
    public static final int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT4 = 12;
    public static final int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT5 = 13;
    public static final int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT6 = 14;
    public static final int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT7 = 15;
    public static final int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT0 = 16;
    public static final int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT1 = 17;
    public static final int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT0 = 18;
    public static final int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT1 = 19;
    public static final int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT2 = 20;
    public static final int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT3 = 21;
    public static final int CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_DIGITAL_OUT = 1;
    public static final int CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_FLAG = 2;
    public static final int CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_ANALOG_OUT = 3;
    public static final int CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE = 4;
    public static final int CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE_T2 = 5;
    public static final int CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_OFF = 0;
    public static final int CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_ON = 1;
    public static final int CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_0V = 0;
    public static final int CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_12V = 12;
    public static final int CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_24V = 24;
    public static final int CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_48V = 48;
    public static final int CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_GOAL_TOOL_CONTACT = 0;
    public static final int CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_SUCCESSFUL = 0;
    public static final int CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_GOAL = -1;
    public static final int CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_JOINTS = -2;
    public static final int CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_OLD_HEADER_TIMESTAMP = -3;
    public static final int CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_PATH_TOLERANCE_VIOLATED = -4;
    public static final int CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_GOAL_TOLERANCE_VIOLATED = -5;
    public static final int CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_TRIGGERED = 0;
    public static final int CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_NOT_TRIGGERED = 1;

    private static String officialRecordChunk(int idx) {
        switch (idx) {
            case 0: return ",ur_dashboard_msgs/msg/OperationalMode,ur_dashboard_msgs/msg/ProgramInformation,ur_dashboard_msgs/msg/ProgramState,ur_dashboard_msgs/msg/RobotMode,ur_dashboard_msgs/msg/SafetyMode,ur_dashboard_msgs/msg/SafetyStatus,ur_dashboard_msgs/msg/UserRole,ur_dashboard_msgs/msg/VersionInformation,ur_dashboard_msgs/srv/AddToLog_Request,ur_dashboard_msgs/srv/AddToLog_Response,ur_dashboard_msgs/srv/DownloadProgram_Request,ur_dashboard_msgs/srv/DownloadProgram_Response,ur_dashboard_msgs/srv/DownloadSupportFile_Request,ur_dashboard_msgs/srv/DownloadSupportFile_Response,ur_dashboard_msgs/srv/GenerateFlightReport_Request,ur_dashboard_msgs/srv/GenerateFlightReport_Response,ur_dashboard_msgs/srv/GenerateSupportFile_Request,ur_dashboard_msgs/srv/GenerateSupportFile_Response,ur_dashboard_msgs/srv/GetLoadedProgram_Request,ur_dashboard_msgs/srv/GetLoadedProgram_Response,ur_dashboard_msgs/srv/GetOperationalMode_Request,ur_dashboard_msgs/srv/GetOperationalMode_Response,ur_dashboard_msgs/srv/GetPolyScopeVersion_Request,ur_dashboard_msgs/srv/GetPolyScopeVersion_Response,ur_dashboard_msgs/srv/GetProgramState_Request,ur_dashboard_msgs/srv/GetProgramState_Response,ur_dashboard_msgs/srv/GetPrograms_Request,ur_dashboard_msgs/srv/GetPrograms_Response,ur_dashboard_msgs/srv/GetRobotMode_Request,ur_dashboard_msgs/srv/GetRobotMode_Response,ur_dashboard_msgs/srv/GetRobotModel_Request,ur_dashboard_msgs/srv/GetRobotModel_Response,ur_dashboard_msgs/srv/GetSafetyMode_Request,ur_dashboard_msgs/srv/GetSafetyMode_Response,ur_dashboard_msgs/srv/GetSafetyStatus_Request,ur_dashboard_msgs/srv/GetSafetyStatus_Response,ur_dashboard_msgs/srv/GetSerialNumber_Request,ur_dashboard_msgs/srv/GetSerialNumber_Response,ur_dashboard_msgs/srv/GetUserRole_Request,ur_dashboard_msgs/srv/GetUserRole_Response,";
            case 1: return ",ur_dashboard_msgs/srv/IsInRemoteControl_Request,ur_dashboard_msgs/srv/IsInRemoteControl_Response,ur_dashboard_msgs/srv/IsProgramRunning_Request,ur_dashboard_msgs/srv/IsProgramRunning_Response,ur_dashboard_msgs/srv/IsProgramSaved_Request,ur_dashboard_msgs/srv/IsProgramSaved_Response,ur_dashboard_msgs/srv/Load_Request,ur_dashboard_msgs/srv/Load_Response,ur_dashboard_msgs/srv/Popup_Request,ur_dashboard_msgs/srv/Popup_Response,ur_dashboard_msgs/srv/RawRequest_Request,ur_dashboard_msgs/srv/RawRequest_Response,ur_dashboard_msgs/srv/SetOperationalMode_Request,ur_dashboard_msgs/srv/SetOperationalMode_Response,ur_dashboard_msgs/srv/SetUserRole_Request,ur_dashboard_msgs/srv/SetUserRole_Response,ur_dashboard_msgs/srv/UploadProgram_Request,ur_dashboard_msgs/srv/UploadProgram_Response,ur_dashboard_msgs/action/SetMode_Goal,ur_dashboard_msgs/action/SetMode_Result,ur_dashboard_msgs/action/SetMode_Feedback,ur_msgs/msg/Analog,ur_msgs/msg/Digital,ur_msgs/msg/FrictionModelParameters,ur_msgs/msg/IOStates,ur_msgs/msg/MasterboardDataMsg,ur_msgs/msg/RobotModeDataMsg,ur_msgs/msg/RobotStateRTMsg,ur_msgs/msg/ToolDataMsg,ur_msgs/msg/ToolDataT1Msg,ur_msgs/msg/ToolDataT2Msg,ur_msgs/srv/GetRobotSoftwareVersion_Request,ur_msgs/srv/GetRobotSoftwareVersion_Response,ur_msgs/srv/SetAnalogOutput_Request,ur_msgs/srv/SetAnalogOutput_Response,ur_msgs/srv/SetForceMode_Request,ur_msgs/srv/SetForceMode_Response,ur_msgs/srv/SetFrictionModelParameters_Request,ur_msgs/srv/SetFrictionModelParameters_Response,ur_msgs/srv/SetGravity_Request,ur_msgs/srv/SetGravity_Response,ur_msgs/srv/SetIO_Request,ur_msgs/srv/SetIO_Response,ur_msgs/srv/SetPayload_Request,ur_msgs/srv/SetPayload_Response,ur_msgs/srv/SetSpeedSliderFraction_Request,ur_msgs/srv/SetSpeedSliderFraction_Response,";
            case 2: return ",ur_msgs/action/FollowJointTrajectoryUntil_Goal,ur_msgs/action/FollowJointTrajectoryUntil_Result,ur_msgs/action/FollowJointTrajectoryUntil_Feedback,ur_msgs/action/SendScript_Goal,ur_msgs/action/SendScript_Result,ur_msgs/action/SendScript_Feedback,ur_msgs/action/ToolContact_Goal,ur_msgs/action/ToolContact_Result,ur_msgs/action/ToolContact_Feedback,";
            default: return "";
        }
    }
    private static String routeChunk(int idx) {
        switch (idx) {
            case 0: return ",/universal_robots/read,/universal_robots/call,/universal_robots/publish,";
            default: return "";
        }
    }
    private static String feedbackRouteChunk(int idx) {
        switch (idx) {
            case 0: return ",/universal_robots/read,";
            default: return "";
        }
    }
    private static String commandRouteChunk(int idx) {
        switch (idx) {
            case 0: return ",/universal_robots/call,/universal_robots/publish,";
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
        for (int i = 0; i < 3; ++i) fillChunkSet(OFFICIAL_RECORD_SET, officialRecordChunk(i));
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

    @Import(name = "wros_java_plat_universal_robots_version")
    public static native int rawVersion();
    @Import(name = "wros_java_plat_universal_robots_profile")
    public static native int rawProfile();
    @Import(name = "wros_java_plat_universal_robots_wire_decode")
    public static native int rawDecode(long typeId, int memory, long src, long size, long out, long cap, long written);
    @Import(name = "wros_java_plat_universal_robots_wire_encode")
    public static native int rawEncode(long typeAndOrder, int memory, long src, long size, long out, long cap, long written);
    @Import(name = "wros_java_plat_universal_robots_feedback_submit")
    public static native int rawFeedbackSubmit(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_universal_robots_feedback_take")
    public static native int rawFeedbackTake(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_universal_robots_command_submit")
    public static native int rawCommandSubmit(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_universal_robots_command_result")
    public static native int rawCommandResult(long cap, int memory, long req, long size, long out, long capOut, long written);

    private static final byte[] SAMPLE_FRAME_BYTES = new byte[]{(byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x03};
    public static byte[] sampleFrame() {
        return SAMPLE_FRAME_BYTES.clone();
    }

    public static final class ObservationRecord {
        private byte[] wire;
        private int[] positions;
        public int encodedSize() { return wire == null ? SAMPLE_FRAME_BYTES.length : wire.length; }
        public int status;

        public static ObservationRecord sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.status = 3;
            return rec;
        }

        private static final int[] OBS_REQS_FLAT = new int[]{0, 0};

        public static ObservationRecord decode(byte[] data) {
            if (data == null) return null;
            long[] bits = new long[1];
            data = data.clone();
            int[] positions = new int[bits.length];
            if (!Observation.projectBatch(data, data.length, 1, OBS_REQS_FLAT, bits, positions)) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data; rec.positions = positions;
            rec.status = (int)(byte)(bits[0] & 0xffL);
            return rec;
        }

        public int encode(byte[] out) {
            byte[] frame = wire == null ? SAMPLE_FRAME_BYTES : wire;
            if (out == null || out.length < frame.length) return -1;
            System.arraycopy(frame, 0, out, 0, frame.length);
            int at0 = wire == null ? 4 : positions[0];
            out[at0] = (byte)(this.status & 0xff);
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
    public static final int DOMAIN_CONTROL_HZ = 500;
    public static final int UR_MODE_POWER_OFF = 3;
    public static final int UR_MODE_IDLE = 5;
    public static final int UR_MODE_RUNNING = 7;
    public static final int UR_SAFETY_NORMAL = 1;
    public static final int UR_SAFETY_PROTECTIVE_STOP = 3;
    public static final int UR_PROG_STOPPED = 0;
    public static final int UR_PROG_PLAYING = 1;
    public static final int UR_TOOL_VOLTAGE_24V = 24;
    private static int readI32Le(byte[] b, int off) {
        return (b[off] & 0xff) | ((b[off + 1] & 0xff) << 8) | ((b[off + 2] & 0xff) << 16) | ((b[off + 3] & 0xff) << 24);
    }
    private static void writeI32Le(byte[] b, int off, int v) {
        b[off] = (byte)(v & 0xff); b[off + 1] = (byte)((v >>> 8) & 0xff);
        b[off + 2] = (byte)((v >>> 16) & 0xff); b[off + 3] = (byte)((v >>> 24) & 0xff);
    }

    public static final class UrDashboardModeCmd {
        public static final int MAGIC = 1465000449;
        public int dashboardOpCode;
        public int robotModeTarget;
        public int safetyResetBit;
        public int programSlotId;
        public int speedSliderPct;
        public UrDashboardModeCmd() {
            this.dashboardOpCode = 1;
            this.robotModeTarget = 7;
            this.safetyResetBit = 1;
            this.programSlotId = 12;
            this.speedSliderPct = 80;
        }
        public static UrDashboardModeCmd sample() { return new UrDashboardModeCmd(); }
        public boolean validate() {
            if (this.dashboardOpCode < 0 || this.dashboardOpCode > 8) return false;
            if (this.robotModeTarget < 0 || this.robotModeTarget > 8) return false;
            if (this.safetyResetBit < 0 || this.safetyResetBit > 1) return false;
            if (this.programSlotId < 0 || this.programSlotId > 1024) return false;
            if (this.speedSliderPct < 1 || this.speedSliderPct > 100) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.dashboardOpCode);
            writeI32Le(out, 8, this.robotModeTarget);
            writeI32Le(out, 12, this.safetyResetBit);
            writeI32Le(out, 16, this.programSlotId);
            writeI32Le(out, 20, this.speedSliderPct);
            return 24;
        }
        public static UrDashboardModeCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            UrDashboardModeCmd r = new UrDashboardModeCmd();
            r.dashboardOpCode = readI32Le(data, 4);
            r.robotModeTarget = readI32Le(data, 8);
            r.safetyResetBit = readI32Le(data, 12);
            r.programSlotId = readI32Le(data, 16);
            r.speedSliderPct = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class UrRtdeServoJCmd {
        public static final int MAGIC = 1465000450;
        public int axisIndex;
        public int qDesMrad;
        public int dqDesMradS;
        public int lookaheadMs;
        public int gainP;
        public UrRtdeServoJCmd() {
            this.axisIndex = 2;
            this.qDesMrad = 1570;
            this.dqDesMradS = 900;
            this.lookaheadMs = 100;
            this.gainP = 300;
        }
        public static UrRtdeServoJCmd sample() { return new UrRtdeServoJCmd(); }
        public boolean validate() {
            if (this.axisIndex < 0 || this.axisIndex > 5) return false;
            if (this.qDesMrad < -6283 || this.qDesMrad > 6283) return false;
            if (this.dqDesMradS < -3300 || this.dqDesMradS > 3300) return false;
            if (this.lookaheadMs < 30 || this.lookaheadMs > 200) return false;
            if (this.gainP < 100 || this.gainP > 2000) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.axisIndex);
            writeI32Le(out, 8, this.qDesMrad);
            writeI32Le(out, 12, this.dqDesMradS);
            writeI32Le(out, 16, this.lookaheadMs);
            writeI32Le(out, 20, this.gainP);
            return 24;
        }
        public static UrRtdeServoJCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            UrRtdeServoJCmd r = new UrRtdeServoJCmd();
            r.axisIndex = readI32Le(data, 4);
            r.qDesMrad = readI32Le(data, 8);
            r.dqDesMradS = readI32Le(data, 12);
            r.lookaheadMs = readI32Le(data, 16);
            r.gainP = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class UrToolIoPayloadCmd {
        public static final int MAGIC = 1465000451;
        public int toolVoltageV;
        public int doutPinIdx;
        public int doutLevelBit;
        public int payloadMassG;
        public int aoutPermille;
        public UrToolIoPayloadCmd() {
            this.toolVoltageV = 24;
            this.doutPinIdx = 2;
            this.doutLevelBit = 1;
            this.payloadMassG = 1250;
            this.aoutPermille = 500;
        }
        public static UrToolIoPayloadCmd sample() { return new UrToolIoPayloadCmd(); }
        public boolean validate() {
            if (this.toolVoltageV < 0 || this.toolVoltageV > 24) return false;
            if (this.doutPinIdx < 0 || this.doutPinIdx > 17) return false;
            if (this.doutLevelBit < 0 || this.doutLevelBit > 1) return false;
            if (this.payloadMassG < 0 || this.payloadMassG > 20000) return false;
            if (this.aoutPermille < 0 || this.aoutPermille > 1000) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.toolVoltageV);
            writeI32Le(out, 8, this.doutPinIdx);
            writeI32Le(out, 12, this.doutLevelBit);
            writeI32Le(out, 16, this.payloadMassG);
            writeI32Le(out, 20, this.aoutPermille);
            return 24;
        }
        public static UrToolIoPayloadCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            UrToolIoPayloadCmd r = new UrToolIoPayloadCmd();
            r.toolVoltageV = readI32Le(data, 4);
            r.doutPinIdx = readI32Le(data, 8);
            r.doutLevelBit = readI32Le(data, 12);
            r.payloadMassG = readI32Le(data, 16);
            r.aoutPermille = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class UrRtdeReceiveTelemetry {
        public static final int MAGIC = 1465000452;
        public int robotModeCode;
        public int safetyModeCode;
        public int programRunning;
        public int actualQMrad;
        public int speedScalingPct;
        public UrRtdeReceiveTelemetry() {
            this.robotModeCode = 7;
            this.safetyModeCode = 1;
            this.programRunning = 1;
            this.actualQMrad = 1569;
            this.speedScalingPct = 80;
        }
        public static UrRtdeReceiveTelemetry sample() { return new UrRtdeReceiveTelemetry(); }
        public boolean validate() {
            if (this.robotModeCode < 0 || this.robotModeCode > 8) return false;
            if (this.safetyModeCode < 1 || this.safetyModeCode > 11) return false;
            if (this.programRunning < 0 || this.programRunning > 1) return false;
            if (this.actualQMrad < -6283 || this.actualQMrad > 6283) return false;
            if (this.speedScalingPct < 0 || this.speedScalingPct > 100) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.robotModeCode);
            writeI32Le(out, 8, this.safetyModeCode);
            writeI32Le(out, 12, this.programRunning);
            writeI32Le(out, 16, this.actualQMrad);
            writeI32Le(out, 20, this.speedScalingPct);
            return 24;
        }
        public static UrRtdeReceiveTelemetry decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            UrRtdeReceiveTelemetry r = new UrRtdeReceiveTelemetry();
            r.robotModeCode = readI32Le(data, 4);
            r.safetyModeCode = readI32Le(data, 8);
            r.programRunning = readI32Le(data, 12);
            r.actualQMrad = readI32Le(data, 16);
            r.speedScalingPct = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class UrDashboardClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public UrDashboardClient(RobotClient client) { this.client = client; }
        public IoResult powerOnAndReleaseBrakesIo(UrDashboardModeCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int powerOnAndReleaseBrakes(UrDashboardModeCmd cmd, byte[] dst) {
            IoResult r = powerOnAndReleaseBrakesIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class UrRtdeControlClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public UrRtdeControlClient(RobotClient client) { this.client = client; }
        public IoResult sendRtdeServoJIo(UrRtdeServoJCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int sendRtdeServoJ(UrRtdeServoJCmd cmd, byte[] dst) {
            IoResult r = sendRtdeServoJIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class UrToolIoClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public UrToolIoClient(RobotClient client) { this.client = client; }
        public IoResult setToolVoltageAndPayloadIo(UrToolIoPayloadCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int setToolVoltageAndPayload(UrToolIoPayloadCmd cmd, byte[] dst) {
            IoResult r = setToolVoltageAndPayloadIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class UrRtdeReceiveClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public UrRtdeReceiveClient(RobotClient client) { this.client = client; }
        public IoResult readRtdeAndSafetyStatusIo(UrRtdeReceiveTelemetry cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitFeedbackSeqIo(seq, wire, dst);
        }
        public int readRtdeAndSafetyStatus(UrRtdeReceiveTelemetry cmd, byte[] dst) {
            IoResult r = readRtdeAndSafetyStatusIo(cmd, dst);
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
            case 0: return ",RTDEControlInterface::moveJ,RTDEControlInterface::moveL,RTDEControlInterface::servoJ,RTDEControlInterface::speedJ,RTDEControlInterface::stopJ,RTDEControlInterface::setPayload,RTDEControlInterface::zeroFtSensor,RTDEReceiveInterface::getActualQ,RTDEReceiveInterface::getRobotMode,RTDEReceiveInterface::getSafetyMode,DashboardClient::powerOn,DashboardClient::brakeRelease,DashboardClient::play,DashboardClient::stop,DashboardClient::unlockProtectiveStop,RTDEIOInterface::setStandardDigitalOut,";
            default: return "";
        }
    }
    private static String nativeGroupChunk(int idx) {
        switch (idx) {
            case 0: return ",ur_dashboard_msgs,ur_msgs,";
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
