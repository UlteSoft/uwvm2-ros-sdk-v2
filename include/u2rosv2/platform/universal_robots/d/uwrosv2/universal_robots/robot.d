module uwrosv2.universal_robots.robot;
public import uwrosv2.universal_robots.observation;

enum string EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.universal_robots.v1";
enum uint DEFAULT_VERSION = 459520u;
enum uint DEFAULT_PROFILE_ID = 3501097133u;
enum bool HAS_PROFILE = true;
enum bool HAS_RT = false;
enum ulong BIG_ENDIAN_CDR_FLAG = 1UL << 32;
enum ulong RMW_BUFFER_FLAG = 1UL << 33;
enum size_t WIRE_TYPE_COUNT = 3;
enum size_t PROFILE_COUNT = 1;
enum size_t OFFICIAL_RECORD_COUNT = 96;
enum size_t OFFICIAL_CONSTANT_COUNT = 114;
enum size_t ROUTE_COUNT = 3;
enum size_t ROUTE_SAMPLE_COUNT = 3;
enum size_t FEEDBACK_ROUTE_COUNT = 1;
enum size_t COMMAND_ROUTE_COUNT = 2;
enum size_t RT_OP_COUNT = 0;
enum size_t NATIVE_METHOD_COUNT = 16;
enum uint PROFILE_UR_ROS2_7_3_0 = 3501097133u;
enum uint WIRE_TYPE_UR_DASHBOARD_MSGS_SAFETYSTATUS = 1u;
enum uint WIRE_TYPE_UR_DASHBOARD_MSGS_ROBOTMODE = 2u;
enum uint WIRE_TYPE_UR_DASHBOARD_MSGS_PROGRAMSTATE = 3u;
enum string CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_MANUAL = "MANUAL";
enum string CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_AUTOMATIC = "AUTOMATIC";
enum string CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_DRAFT = "DRAFT";
enum string CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_FINAL = "FINAL";
enum string CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_STOPPED = "STOPPED";
enum string CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PLAYING = "PLAYING";
enum string CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PAUSED = "PAUSED";
enum int CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_NO_CONTROLLER = -1;
enum int CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_DISCONNECTED = 0;
enum int CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_CONFIRM_SAFETY = 1;
enum int CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BOOTING = 2;
enum int CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_OFF = 3;
enum int CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_ON = 4;
enum int CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_IDLE = 5;
enum int CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BACKDRIVE = 6;
enum int CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_RUNNING = 7;
enum int CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_UPDATING_FIRMWARE = 8;
enum int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_NORMAL = 1;
enum int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_REDUCED = 2;
enum int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_PROTECTIVE_STOP = 3;
enum int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_RECOVERY = 4;
enum int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SAFEGUARD_STOP = 5;
enum int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_EMERGENCY_STOP = 6;
enum int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_ROBOT_EMERGENCY_STOP = 7;
enum int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VIOLATION = 8;
enum int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_FAULT = 9;
enum int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VALIDATE_JOINT_ID = 10;
enum int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_UNDEFINED_SAFETY_MODE = 11;
enum int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_AUTOMATIC_MODE_SAFEGUARD_STOP = 12;
enum int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_THREE_POSITION_ENABLING_STOP = 13;
enum int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_NORMAL = 1;
enum int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_REDUCED = 2;
enum int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROTECTIVE_STOP = 3;
enum int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_RECOVERY = 4;
enum int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFEGUARD_STOP = 5;
enum int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_EMERGENCY_STOP = 6;
enum int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_ROBOT_EMERGENCY_STOP = 7;
enum int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VIOLATION = 8;
enum int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_FAULT = 9;
enum int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VALIDATE_JOINT_ID = 10;
enum int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_UNDEFINED_SAFETY_MODE = 11;
enum int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_AUTOMATIC_MODE_SAFEGUARD_STOP = 12;
enum int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_THREE_POSITION_ENABLING_STOP = 13;
enum int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_TP_THREE_POSITION_ENABLING_STOP = 14;
enum int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_EMERGENCY_STOP = 15;
enum int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_SAFEGUARD_STOP = 16;
enum int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_WAITING_FOR_PARAMETERS = 17;
enum int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_AUTOMATIC_MODE_SAFEGUARD_STOP = 18;
enum int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_SAFEGUARD_STOP = 19;
enum int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_EMERGENCY_STOP = 20;
enum int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFETY_API_SAFEGUARD_STOP = 22;
enum int CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IO_PLANE_STOP = 23;
enum string CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_PROGRAMMER = "PROGRAMMER";
enum string CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_OPERATOR = "OPERATOR";
enum string CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_NONE = "NONE";
enum string CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_LOCKED = "LOCKED";
enum string CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_RESTRICTED = "RESTRICTED";
enum string CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_CONTROLLER = "controller";
enum string CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SOFTWARE = "software";
enum string CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SYSTEM = "system";
enum int CONST_UR_MSGS_MSG_ANALOG_CURRENT = 0;
enum int CONST_UR_MSGS_MSG_ANALOG_VOLTAGE = 1;
enum int CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_CURRENT = 0;
enum int CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_VOLTAGE = 1;
enum int CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_BOOTLOADER_MODE = 249;
enum int CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_RUNNING_MODE = 253;
enum int CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_IDLE_MODE = 255;
enum int CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_TO_ORIGIN = 1;
enum int CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_NO_TRANSFORM = 2;
enum int CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_VELOCITY_TO_X_Y = 3;
enum int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT0 = 0;
enum int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT1 = 1;
enum int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT0 = 0;
enum int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT1 = 1;
enum int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT2 = 2;
enum int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT3 = 3;
enum int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT4 = 4;
enum int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT5 = 5;
enum int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT6 = 6;
enum int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT7 = 7;
enum int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT0 = 8;
enum int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT1 = 9;
enum int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT2 = 10;
enum int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT3 = 11;
enum int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT4 = 12;
enum int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT5 = 13;
enum int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT6 = 14;
enum int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT7 = 15;
enum int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT0 = 16;
enum int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT1 = 17;
enum int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT0 = 18;
enum int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT1 = 19;
enum int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT2 = 20;
enum int CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT3 = 21;
enum int CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_DIGITAL_OUT = 1;
enum int CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_FLAG = 2;
enum int CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_ANALOG_OUT = 3;
enum int CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE = 4;
enum int CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE_T2 = 5;
enum int CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_OFF = 0;
enum int CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_ON = 1;
enum int CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_0V = 0;
enum int CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_12V = 12;
enum int CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_24V = 24;
enum int CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_48V = 48;
enum int CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_GOAL_TOOL_CONTACT = 0;
enum int CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_SUCCESSFUL = 0;
enum int CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_GOAL = -1;
enum int CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_JOINTS = -2;
enum int CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_OLD_HEADER_TIMESTAMP = -3;
enum int CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_PATH_TOLERANCE_VIOLATED = -4;
enum int CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_GOAL_TOLERANCE_VIOLATED = -5;
enum int CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_TRIGGERED = 0;
enum int CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_NOT_TRIGGERED = 1;

@nogc nothrow bool wrosChunkContains(scope const(string)[] chunks, scope const(char)[] name) {
    if (name.length == 0) return false;
    foreach (k; 0 .. name.length) if (name[k] == ',') return false;
    foreach (c; 0 .. chunks.length) {
        auto ch = chunks[c];
        if (ch.length < name.length + 2) continue;
        foreach (pos; 0 .. ch.length - name.length - 1) {
            if (ch[pos] == ',' && ch[pos + 1 + name.length] == ',' && ch[pos + 1 .. pos + 1 + name.length] == name) return true;
        }
    }
    return false;
}
@nogc nothrow bool hasOfficialRecord(scope const(char)[] name) {
    static immutable string[3] chunks = [
        ",ur_dashboard_msgs/msg/OperationalMode,ur_dashboard_msgs/msg/ProgramInformation,ur_dashboard_msgs/msg/ProgramState,ur_dashboard_msgs/msg/RobotMode,ur_dashboard_msgs/msg/SafetyMode,ur_dashboard_msgs/msg/SafetyStatus,ur_dashboard_msgs/msg/UserRole,ur_dashboard_msgs/msg/VersionInformation,ur_dashboard_msgs/srv/AddToLog_Request,ur_dashboard_msgs/srv/AddToLog_Response,ur_dashboard_msgs/srv/DownloadProgram_Request,ur_dashboard_msgs/srv/DownloadProgram_Response,ur_dashboard_msgs/srv/DownloadSupportFile_Request,ur_dashboard_msgs/srv/DownloadSupportFile_Response,ur_dashboard_msgs/srv/GenerateFlightReport_Request,ur_dashboard_msgs/srv/GenerateFlightReport_Response,ur_dashboard_msgs/srv/GenerateSupportFile_Request,ur_dashboard_msgs/srv/GenerateSupportFile_Response,ur_dashboard_msgs/srv/GetLoadedProgram_Request,ur_dashboard_msgs/srv/GetLoadedProgram_Response,ur_dashboard_msgs/srv/GetOperationalMode_Request,ur_dashboard_msgs/srv/GetOperationalMode_Response,ur_dashboard_msgs/srv/GetPolyScopeVersion_Request,ur_dashboard_msgs/srv/GetPolyScopeVersion_Response,ur_dashboard_msgs/srv/GetProgramState_Request,ur_dashboard_msgs/srv/GetProgramState_Response,ur_dashboard_msgs/srv/GetPrograms_Request,ur_dashboard_msgs/srv/GetPrograms_Response,ur_dashboard_msgs/srv/GetRobotMode_Request,ur_dashboard_msgs/srv/GetRobotMode_Response,ur_dashboard_msgs/srv/GetRobotModel_Request,ur_dashboard_msgs/srv/GetRobotModel_Response,ur_dashboard_msgs/srv/GetSafetyMode_Request,ur_dashboard_msgs/srv/GetSafetyMode_Response,ur_dashboard_msgs/srv/GetSafetyStatus_Request,ur_dashboard_msgs/srv/GetSafetyStatus_Response,ur_dashboard_msgs/srv/GetSerialNumber_Request,ur_dashboard_msgs/srv/GetSerialNumber_Response,ur_dashboard_msgs/srv/GetUserRole_Request,ur_dashboard_msgs/srv/GetUserRole_Response,",
        ",ur_dashboard_msgs/srv/IsInRemoteControl_Request,ur_dashboard_msgs/srv/IsInRemoteControl_Response,ur_dashboard_msgs/srv/IsProgramRunning_Request,ur_dashboard_msgs/srv/IsProgramRunning_Response,ur_dashboard_msgs/srv/IsProgramSaved_Request,ur_dashboard_msgs/srv/IsProgramSaved_Response,ur_dashboard_msgs/srv/Load_Request,ur_dashboard_msgs/srv/Load_Response,ur_dashboard_msgs/srv/Popup_Request,ur_dashboard_msgs/srv/Popup_Response,ur_dashboard_msgs/srv/RawRequest_Request,ur_dashboard_msgs/srv/RawRequest_Response,ur_dashboard_msgs/srv/SetOperationalMode_Request,ur_dashboard_msgs/srv/SetOperationalMode_Response,ur_dashboard_msgs/srv/SetUserRole_Request,ur_dashboard_msgs/srv/SetUserRole_Response,ur_dashboard_msgs/srv/UploadProgram_Request,ur_dashboard_msgs/srv/UploadProgram_Response,ur_dashboard_msgs/action/SetMode_Goal,ur_dashboard_msgs/action/SetMode_Result,ur_dashboard_msgs/action/SetMode_Feedback,ur_msgs/msg/Analog,ur_msgs/msg/Digital,ur_msgs/msg/FrictionModelParameters,ur_msgs/msg/IOStates,ur_msgs/msg/MasterboardDataMsg,ur_msgs/msg/RobotModeDataMsg,ur_msgs/msg/RobotStateRTMsg,ur_msgs/msg/ToolDataMsg,ur_msgs/msg/ToolDataT1Msg,ur_msgs/msg/ToolDataT2Msg,ur_msgs/srv/GetRobotSoftwareVersion_Request,ur_msgs/srv/GetRobotSoftwareVersion_Response,ur_msgs/srv/SetAnalogOutput_Request,ur_msgs/srv/SetAnalogOutput_Response,ur_msgs/srv/SetForceMode_Request,ur_msgs/srv/SetForceMode_Response,ur_msgs/srv/SetFrictionModelParameters_Request,ur_msgs/srv/SetFrictionModelParameters_Response,ur_msgs/srv/SetGravity_Request,ur_msgs/srv/SetGravity_Response,ur_msgs/srv/SetIO_Request,ur_msgs/srv/SetIO_Response,ur_msgs/srv/SetPayload_Request,ur_msgs/srv/SetPayload_Response,ur_msgs/srv/SetSpeedSliderFraction_Request,ur_msgs/srv/SetSpeedSliderFraction_Response,",
        ",ur_msgs/action/FollowJointTrajectoryUntil_Goal,ur_msgs/action/FollowJointTrajectoryUntil_Result,ur_msgs/action/FollowJointTrajectoryUntil_Feedback,ur_msgs/action/SendScript_Goal,ur_msgs/action/SendScript_Result,ur_msgs/action/SendScript_Feedback,ur_msgs/action/ToolContact_Goal,ur_msgs/action/ToolContact_Result,ur_msgs/action/ToolContact_Feedback,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasRoute(scope const(char)[] endpoint) {
    static immutable string[1] chunks = [
        ",/universal_robots/read,/universal_robots/call,/universal_robots/publish,"
    ];
    return wrosChunkContains(chunks[], endpoint);
}
@nogc nothrow string routeRole(scope const(char)[] endpoint) {
    static immutable string[1] fb = [
        ",/universal_robots/read,"
    ];
    static immutable string[1] cmd = [
        ",/universal_robots/call,/universal_robots/publish,"
    ];
    if (wrosChunkContains(fb[], endpoint)) return "feedback";
    if (wrosChunkContains(cmd[], endpoint)) return "command";
    return "";
}
@nogc nothrow ulong agpPageCount(ulong totalLen, uint pageCap) {
    if (totalLen == 0 || pageCap == 0) return 0;
    ulong c = cast(ulong)pageCap;
    return (totalLen - 1) / c + 1;
}
@nogc nothrow string rtOpName(uint typeId) {
    return "";
}

struct AgpPage {
    uint flags;
    ulong totalLen;
    uint pageOffset;
    uint pageLen;
    const(ubyte)[] payload;
    @nogc nothrow static size_t encode(uint flags, ulong totalLen, uint pageOffset, scope const(ubyte)[] payload, scope ubyte[] outBuf) {
        if (cast(ulong)payload.length > 0xffffffffUL) return 0;
        if (cast(ulong)pageOffset + cast(ulong)payload.length > totalLen) return 0;
        if (cast(ulong)outBuf.length < 24UL + cast(ulong)payload.length) return 0;
        size_t need = 24 + payload.length;
        outBuf[0] = 0x41; outBuf[1] = 0x47; outBuf[2] = 0x50; outBuf[3] = 0x01;
        foreach (i; 0 .. 4) outBuf[4 + i] = cast(ubyte)((flags >> (8 * i)) & 0xffu);
        foreach (i; 0 .. 8) outBuf[8 + i] = cast(ubyte)((totalLen >> (8 * i)) & 0xffUL);
        foreach (i; 0 .. 4) outBuf[16 + i] = cast(ubyte)((pageOffset >> (8 * i)) & 0xffu);
        uint plen = cast(uint)payload.length;
        foreach (i; 0 .. 4) outBuf[20 + i] = cast(ubyte)((plen >> (8 * i)) & 0xffu);
        if (payload.length) outBuf[24 .. need] = payload[];
        return need;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] frame, out AgpPage res) {
        res = AgpPage.init;
        if (frame.length < 24 || frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01) return false;
        uint flags = 0, off = 0, plen = 0; ulong tlen = 0;
        foreach (i; 0 .. 4) flags |= cast(uint)frame[4 + i] << (8 * i);
        foreach (i; 0 .. 8) tlen |= cast(ulong)frame[8 + i] << (8 * i);
        foreach (i; 0 .. 4) off |= cast(uint)frame[16 + i] << (8 * i);
        foreach (i; 0 .. 4) plen |= cast(uint)frame[20 + i] << (8 * i);
        if (24UL + cast(ulong)plen != cast(ulong)frame.length) return false;
        if (cast(ulong)off + cast(ulong)plen > tlen) return false;
        res.flags = flags; res.totalLen = tlen; res.pageOffset = off; res.pageLen = plen; res.payload = frame[24 .. $];
        return true;
    }
}

extern(C) @nogc nothrow {
    uint uwrosv2_d_plat_universal_robots_version();
    uint uwrosv2_d_plat_universal_robots_profile();
    uint uwrosv2_d_plat_universal_robots_encode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_universal_robots_decode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_universal_robots_feedback_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_universal_robots_feedback_take(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_universal_robots_command_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_universal_robots_command_result(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
}

struct ObservationRecord {
    private ubyte[8] wire;
    private size_t[1] positions;
    private size_t wireSize;
    byte status;
    @nogc nothrow static ObservationRecord sample() {
        ObservationRecord rec;
        rec.status = 3;
        return rec;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out ObservationRecord rec) {
        rec = ObservationRecord.init;
        if (data.length > rec.wire.length) return false;
        rec.wire[0 .. data.length] = data[];
        rec.wireSize = data.length;
        if (!read_status(data, rec.status, &rec.positions[0])) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        auto frame = wireSize ? wire[0 .. wireSize] : SAMPLE_FRAME[];
        if (outBuf.length < frame.length) return 0;
        outBuf[0 .. frame.length] = frame;
        size_t at0 = wireSize ? positions[0] : 4;
        outBuf[at0] = cast(ubyte)status;
        return frame.length;
    }
}

struct DriverEnvelope {
    @nogc nothrow static size_t encodeCommand(ulong sequence, scope const(ubyte)[] payload, scope ubyte[] outBuf) {
        if (outBuf.length < 8 || payload.length > outBuf.length - 8) return 0;
        foreach (i; 0 .. 8) outBuf[i] = cast(ubyte)((sequence >> (8 * i)) & 0xffUL);
        if (payload.length) outBuf[8 .. 8 + payload.length] = payload[];
        return 8 + payload.length;
    }
    @nogc nothrow static bool decodeFeedback(scope const(ubyte)[] frame, out ulong sequence, out const(ubyte)[] payload) {
        sequence = 0; payload = frame[0 .. 0];
        if (frame.length < 8) return false;
        foreach (i; 0 .. 8) sequence |= cast(ulong)frame[i] << (8 * i);
        payload = frame[8 .. $];
        return true;
    }
}

struct RobotClient {
    uint memoryIndex = 0;
    ulong capability = 0;
    @nogc nothrow uint hostVersion() const { return uwrosv2_d_plat_universal_robots_version(); }
    @nogc nothrow uint hostProfile() const { return uwrosv2_d_plat_universal_robots_profile(); }
    @nogc nothrow uint encodeWire(uint typeId, bool bigEndian, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_universal_robots_encode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint decodeWire(uint typeId, bool rmwBuffer, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (rmwBuffer ? RMW_BUFFER_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_universal_robots_decode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_universal_robots_feedback_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackTake(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_universal_robots_feedback_take(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_universal_robots_command_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandResult(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_universal_robots_command_result(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint submitCommandSeq(ulong seq, scope const(ubyte)[] payload, scope ubyte[] dst, out ulong written) const {
        written = 0;
        if (payload.length > 512) return 22u;
        ubyte[520] env;
        size_t n = DriverEnvelope.encodeCommand(seq, payload, env[]);
        if (n == 0) return 22u;
        return commandSubmit(env[0 .. n], dst, written);
    }
    @nogc nothrow uint submitFeedbackSeq(ulong seq, scope const(ubyte)[] payload, scope ubyte[] dst, out ulong written) const {
        written = 0;
        if (payload.length > 512) return 22u;
        ubyte[520] env;
        size_t n = DriverEnvelope.encodeCommand(seq, payload, env[]);
        if (n == 0) return 22u;
        return feedbackSubmit(env[0 .. n], dst, written);
    }
    @nogc nothrow uint encodeObservationWire(ref const ObservationRecord rec, uint typeId, bool bigEndian, scope ubyte[] dst, out ulong written) const {
        written = 0;
        ubyte[8] raw;
        size_t n = rec.encode(raw[]);
        if (n == 0) return 22u;
        return encodeWire(typeId, bigEndian, raw[0 .. n], dst, written);
    }
}

enum size_t DOMAIN_DOF = 6;
enum uint DOMAIN_CONTROL_HZ = 500u;
enum int UR_MODE_POWER_OFF = 3;
enum int UR_MODE_IDLE = 5;
enum int UR_MODE_RUNNING = 7;
enum int UR_SAFETY_NORMAL = 1;
enum int UR_SAFETY_PROTECTIVE_STOP = 3;
enum int UR_PROG_STOPPED = 0;
enum int UR_PROG_PLAYING = 1;
enum int UR_TOOL_VOLTAGE_24V = 24;

@nogc nothrow int wrosReadI32Le(scope const(ubyte)[] b, size_t off) {
    uint u = cast(uint)b[off] | (cast(uint)b[off + 1] << 8) | (cast(uint)b[off + 2] << 16) | (cast(uint)b[off + 3] << 24);
    return cast(int)u;
}
@nogc nothrow void wrosWriteI32Le(scope ubyte[] b, size_t off, int v) {
    uint u = cast(uint)v;
    b[off] = cast(ubyte)(u & 0xffu); b[off + 1] = cast(ubyte)((u >> 8) & 0xffu);
    b[off + 2] = cast(ubyte)((u >> 16) & 0xffu); b[off + 3] = cast(ubyte)((u >> 24) & 0xffu);
}

struct UrDashboardModeCmd {
    enum int MAGIC = 1465000449;
    int dashboardOpCode;
    int robotModeTarget;
    int safetyResetBit;
    int programSlotId;
    int speedSliderPct;
    @nogc nothrow static UrDashboardModeCmd sample() {
        UrDashboardModeCmd r;
        r.dashboardOpCode = 1;
        r.robotModeTarget = 7;
        r.safetyResetBit = 1;
        r.programSlotId = 12;
        r.speedSliderPct = 80;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (dashboardOpCode < 0 || dashboardOpCode > 8) return false;
        if (robotModeTarget < 0 || robotModeTarget > 8) return false;
        if (safetyResetBit < 0 || safetyResetBit > 1) return false;
        if (programSlotId < 0 || programSlotId > 1024) return false;
        if (speedSliderPct < 1 || speedSliderPct > 100) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, dashboardOpCode);
        wrosWriteI32Le(outBuf, 8, robotModeTarget);
        wrosWriteI32Le(outBuf, 12, safetyResetBit);
        wrosWriteI32Le(outBuf, 16, programSlotId);
        wrosWriteI32Le(outBuf, 20, speedSliderPct);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out UrDashboardModeCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.dashboardOpCode = wrosReadI32Le(data, 4);
        outRec.robotModeTarget = wrosReadI32Le(data, 8);
        outRec.safetyResetBit = wrosReadI32Le(data, 12);
        outRec.programSlotId = wrosReadI32Le(data, 16);
        outRec.speedSliderPct = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct UrRtdeServoJCmd {
    enum int MAGIC = 1465000450;
    int axisIndex;
    int qDesMrad;
    int dqDesMradS;
    int lookaheadMs;
    int gainP;
    @nogc nothrow static UrRtdeServoJCmd sample() {
        UrRtdeServoJCmd r;
        r.axisIndex = 2;
        r.qDesMrad = 1570;
        r.dqDesMradS = 900;
        r.lookaheadMs = 100;
        r.gainP = 300;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (axisIndex < 0 || axisIndex > 5) return false;
        if (qDesMrad < -6283 || qDesMrad > 6283) return false;
        if (dqDesMradS < -3300 || dqDesMradS > 3300) return false;
        if (lookaheadMs < 30 || lookaheadMs > 200) return false;
        if (gainP < 100 || gainP > 2000) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, axisIndex);
        wrosWriteI32Le(outBuf, 8, qDesMrad);
        wrosWriteI32Le(outBuf, 12, dqDesMradS);
        wrosWriteI32Le(outBuf, 16, lookaheadMs);
        wrosWriteI32Le(outBuf, 20, gainP);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out UrRtdeServoJCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.axisIndex = wrosReadI32Le(data, 4);
        outRec.qDesMrad = wrosReadI32Le(data, 8);
        outRec.dqDesMradS = wrosReadI32Le(data, 12);
        outRec.lookaheadMs = wrosReadI32Le(data, 16);
        outRec.gainP = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct UrToolIoPayloadCmd {
    enum int MAGIC = 1465000451;
    int toolVoltageV;
    int doutPinIdx;
    int doutLevelBit;
    int payloadMassG;
    int aoutPermille;
    @nogc nothrow static UrToolIoPayloadCmd sample() {
        UrToolIoPayloadCmd r;
        r.toolVoltageV = 24;
        r.doutPinIdx = 2;
        r.doutLevelBit = 1;
        r.payloadMassG = 1250;
        r.aoutPermille = 500;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (toolVoltageV < 0 || toolVoltageV > 24) return false;
        if (doutPinIdx < 0 || doutPinIdx > 17) return false;
        if (doutLevelBit < 0 || doutLevelBit > 1) return false;
        if (payloadMassG < 0 || payloadMassG > 20000) return false;
        if (aoutPermille < 0 || aoutPermille > 1000) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, toolVoltageV);
        wrosWriteI32Le(outBuf, 8, doutPinIdx);
        wrosWriteI32Le(outBuf, 12, doutLevelBit);
        wrosWriteI32Le(outBuf, 16, payloadMassG);
        wrosWriteI32Le(outBuf, 20, aoutPermille);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out UrToolIoPayloadCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.toolVoltageV = wrosReadI32Le(data, 4);
        outRec.doutPinIdx = wrosReadI32Le(data, 8);
        outRec.doutLevelBit = wrosReadI32Le(data, 12);
        outRec.payloadMassG = wrosReadI32Le(data, 16);
        outRec.aoutPermille = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct UrRtdeReceiveTelemetry {
    enum int MAGIC = 1465000452;
    int robotModeCode;
    int safetyModeCode;
    int programRunning;
    int actualQMrad;
    int speedScalingPct;
    @nogc nothrow static UrRtdeReceiveTelemetry sample() {
        UrRtdeReceiveTelemetry r;
        r.robotModeCode = 7;
        r.safetyModeCode = 1;
        r.programRunning = 1;
        r.actualQMrad = 1569;
        r.speedScalingPct = 80;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (robotModeCode < 0 || robotModeCode > 8) return false;
        if (safetyModeCode < 1 || safetyModeCode > 11) return false;
        if (programRunning < 0 || programRunning > 1) return false;
        if (actualQMrad < -6283 || actualQMrad > 6283) return false;
        if (speedScalingPct < 0 || speedScalingPct > 100) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, robotModeCode);
        wrosWriteI32Le(outBuf, 8, safetyModeCode);
        wrosWriteI32Le(outBuf, 12, programRunning);
        wrosWriteI32Le(outBuf, 16, actualQMrad);
        wrosWriteI32Le(outBuf, 20, speedScalingPct);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out UrRtdeReceiveTelemetry outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.robotModeCode = wrosReadI32Le(data, 4);
        outRec.safetyModeCode = wrosReadI32Le(data, 8);
        outRec.programRunning = wrosReadI32Le(data, 12);
        outRec.actualQMrad = wrosReadI32Le(data, 16);
        outRec.speedScalingPct = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct UrDashboardClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint powerOnAndReleaseBrakes(ref const UrDashboardModeCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct UrRtdeControlClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint sendRtdeServoJ(ref const UrRtdeServoJCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct UrToolIoClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint setToolVoltageAndPayload(ref const UrToolIoPayloadCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct UrRtdeReceiveClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint readRtdeAndSafetyStatus(ref const UrRtdeReceiveTelemetry cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitFeedbackSeq(seq, wire[], dst, written);
    }
}

enum size_t MUJOCO_SUBMIT_BYTES = 288;
enum size_t MUJOCO_RESULT_BYTES = 40;
enum ulong MUJOCO_STATUS_OUT_OF_RANGE = 13UL;
enum string MUJOCO_MODEL = "scene.xml";
enum string MUJOCO_JOINT = "shoulder_pan_joint";
enum string MUJOCO_ACTUATOR = "shoulder_pan";
enum string MUJOCO_ACTUATION = "actuator";
enum size_t MUJOCO_NQ = 6;
enum size_t MUJOCO_NV = 6;
enum size_t MUJOCO_NU = 6;
enum uint MUJOCO_DIRECT_STEPS = 128u;

@nogc nothrow bool hasNativeMethod(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",RTDEControlInterface::moveJ,RTDEControlInterface::moveL,RTDEControlInterface::servoJ,RTDEControlInterface::speedJ,RTDEControlInterface::stopJ,RTDEControlInterface::setPayload,RTDEControlInterface::zeroFtSensor,RTDEReceiveInterface::getActualQ,RTDEReceiveInterface::getRobotMode,RTDEReceiveInterface::getSafetyMode,DashboardClient::powerOn,DashboardClient::brakeRelease,DashboardClient::play,DashboardClient::stop,DashboardClient::unlockProtectiveStop,RTDEIOInterface::setStandardDigitalOut,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasNativeGroup(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",ur_dashboard_msgs,ur_msgs,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow void wrosWriteU64Le(scope ubyte[] b, size_t off, ulong v) {
    foreach (i; 0 .. 8) b[off + i] = cast(ubyte)((v >> (8 * i)) & 0xffUL);
}
@nogc nothrow ulong wrosReadU64Le(scope const(ubyte)[] b, size_t off) {
    ulong r = 0UL;
    foreach (i; 0 .. 8) r |= (cast(ulong)b[off + i]) << (8 * i);
    return r;
}
@nogc nothrow bool mujocoAdmitTargetMrad(int angleMrad) {
    return angleMrad >= -1000 && angleMrad <= 1000;
}
@nogc nothrow int mujocoComputePdMilli(int targetMrad, int qposMrad, int qvelMradS) {
    long diff = cast(long)targetMrad - cast(long)qposMrad;
    long num = 2000L * diff - 100L * cast(long)qvelMradS;
    long q = num / 1000L;
    if (q > 1000L) return 1000;
    if (q < -1000L) return -1000;
    return cast(int)q;
}
@nogc nothrow size_t mujocoEncodeDriverSubmit(ulong seq, ulong deadlineNs, int angleMrad, scope ubyte[] outBuf) {
    static immutable ubyte[288] tmpl = [
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x08, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x13, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x73, 0x69, 0x6d, 0x75, 0x6c, 0x61, 0x74, 0x69, 0x6f, 0x6e, 0x2e, 0x70, 0x6f, 0x73, 0x69, 0x74,
        0x69, 0x6f, 0x6e, 0x20, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x24, 0xae, 0x95, 0x88, 0x42,
        0x51, 0x20, 0xe8, 0xf9, 0x80, 0x6a, 0x7c, 0xb1, 0x67, 0x77, 0x99, 0xb1, 0x4c, 0xe7, 0xd9, 0x15,
        0xe8, 0x2f, 0xc3, 0x3b, 0x7e, 0xf6, 0xb1, 0x69, 0x7e, 0xbc, 0xc4, 0x19, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x73, 0x69, 0x6d, 0x75, 0x6c, 0x61, 0x74, 0x69, 0x6f, 0x6e, 0x2e, 0x72, 0x61,
        0x64, 0x69, 0x61, 0x6e, 0x2e, 0x6c, 0x6f, 0x67, 0x69, 0x63, 0x61, 0x6c, 0x20, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0xdd, 0x64, 0x8e, 0xc1, 0xe0, 0x0b, 0xb0, 0xac, 0x63, 0x44, 0x0e, 0x21,
        0x22, 0xc9, 0xe3, 0xdc, 0x9b, 0xe9, 0xe6, 0x35, 0xff, 0x3b, 0xb2, 0xf7, 0x7c, 0x8a, 0x45, 0x3a,
        0x20, 0x04, 0xaa, 0x24, 0x10, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x73, 0x69, 0x6d, 0x75,
        0x6c, 0x61, 0x74, 0x69, 0x6f, 0x6e, 0x2e, 0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x04, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x6c, 0x65, 0x36, 0x34, 0x08, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    ];
    if (outBuf.length < 288 || !mujocoAdmitTargetMrad(angleMrad)) return 0;
    foreach (i; 0 .. 288) outBuf[i] = tmpl[i];
    wrosWriteU64Le(outBuf, 0, seq);
    wrosWriteU64Le(outBuf, 8, deadlineNs);
    wrosWriteU64Le(outBuf, 32, seq);
    union Bits { double d; ulong u; }
    Bits bs; bs.d = cast(double)angleMrad / 1000.0;
    wrosWriteU64Le(outBuf, 256, bs.u);
    wrosWriteU64Le(outBuf, 280, deadlineNs);
    return 288;
}
struct MujocoDriverResult {
    ulong remoteStatus;
    ulong bodyLen;
    ulong echoedSeq;
}
@nogc nothrow bool mujocoDecodeDriverResult(scope const(ubyte)[] data, out MujocoDriverResult outRes) {
    if (data.length < 24) return false;
    outRes.remoteStatus = wrosReadU64Le(data, 0);
    outRes.bodyLen = wrosReadU64Le(data, 8);
    outRes.echoedSeq = wrosReadU64Le(data, 16);
    return true;
}
