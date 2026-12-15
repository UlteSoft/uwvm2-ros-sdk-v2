//! Complete universal_robots Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.

pub const extension_module = "uwvm_ros_v2.platform_extension.universal_robots.v1";
pub const default_version: u32 = 459520;
pub const default_profile_id: u32 = 3501097133;
pub const has_profile: bool = true;
pub const has_rt: bool = false;
pub const big_endian_cdr_flag: u64 = 1 << 32;
pub const rmw_buffer_flag: u64 = 1 << 33;
pub const wire_type_count: usize = 3;
pub const profile_count: usize = 1;
pub const official_record_count: usize = 96;
pub const official_constant_count: usize = 114;
pub const route_count: usize = 3;
pub const route_sample_count: usize = 3;
pub const feedback_route_count: usize = 1;
pub const command_route_count: usize = 2;
pub const rt_op_count: usize = 0;
pub const native_method_count: usize = 16;

pub const profiles = struct {
    pub const PROFILE_UR_ROS2_7_3_0: u32 = 3501097133;
};

pub const wire_types = struct {
    pub const WIRE_TYPE_UR_DASHBOARD_MSGS_SAFETYSTATUS: u32 = 1;
    pub const WIRE_TYPE_UR_DASHBOARD_MSGS_ROBOTMODE: u32 = 2;
    pub const WIRE_TYPE_UR_DASHBOARD_MSGS_PROGRAMSTATE: u32 = 3;
};

pub const official_constants = struct {
    pub const CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_MANUAL: []const u8 = "MANUAL";
    pub const CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_AUTOMATIC: []const u8 = "AUTOMATIC";
    pub const CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_DRAFT: []const u8 = "DRAFT";
    pub const CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_FINAL: []const u8 = "FINAL";
    pub const CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_STOPPED: []const u8 = "STOPPED";
    pub const CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PLAYING: []const u8 = "PLAYING";
    pub const CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PAUSED: []const u8 = "PAUSED";
    pub const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_NO_CONTROLLER: i32 = -1;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_DISCONNECTED: i32 = 0;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_CONFIRM_SAFETY: i32 = 1;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BOOTING: i32 = 2;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_OFF: i32 = 3;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_ON: i32 = 4;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_IDLE: i32 = 5;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BACKDRIVE: i32 = 6;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_RUNNING: i32 = 7;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_UPDATING_FIRMWARE: i32 = 8;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_NORMAL: i32 = 1;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_REDUCED: i32 = 2;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_PROTECTIVE_STOP: i32 = 3;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_RECOVERY: i32 = 4;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SAFEGUARD_STOP: i32 = 5;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_EMERGENCY_STOP: i32 = 6;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_ROBOT_EMERGENCY_STOP: i32 = 7;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VIOLATION: i32 = 8;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_FAULT: i32 = 9;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VALIDATE_JOINT_ID: i32 = 10;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_UNDEFINED_SAFETY_MODE: i32 = 11;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_AUTOMATIC_MODE_SAFEGUARD_STOP: i32 = 12;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_THREE_POSITION_ENABLING_STOP: i32 = 13;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_NORMAL: i32 = 1;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_REDUCED: i32 = 2;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROTECTIVE_STOP: i32 = 3;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_RECOVERY: i32 = 4;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFEGUARD_STOP: i32 = 5;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_EMERGENCY_STOP: i32 = 6;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_ROBOT_EMERGENCY_STOP: i32 = 7;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VIOLATION: i32 = 8;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_FAULT: i32 = 9;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VALIDATE_JOINT_ID: i32 = 10;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_UNDEFINED_SAFETY_MODE: i32 = 11;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_AUTOMATIC_MODE_SAFEGUARD_STOP: i32 = 12;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_THREE_POSITION_ENABLING_STOP: i32 = 13;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_TP_THREE_POSITION_ENABLING_STOP: i32 = 14;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_EMERGENCY_STOP: i32 = 15;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_SAFEGUARD_STOP: i32 = 16;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_WAITING_FOR_PARAMETERS: i32 = 17;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_AUTOMATIC_MODE_SAFEGUARD_STOP: i32 = 18;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_SAFEGUARD_STOP: i32 = 19;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_EMERGENCY_STOP: i32 = 20;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFETY_API_SAFEGUARD_STOP: i32 = 22;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IO_PLANE_STOP: i32 = 23;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_PROGRAMMER: []const u8 = "PROGRAMMER";
    pub const CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_OPERATOR: []const u8 = "OPERATOR";
    pub const CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_NONE: []const u8 = "NONE";
    pub const CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_LOCKED: []const u8 = "LOCKED";
    pub const CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_RESTRICTED: []const u8 = "RESTRICTED";
    pub const CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_CONTROLLER: []const u8 = "controller";
    pub const CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SOFTWARE: []const u8 = "software";
    pub const CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SYSTEM: []const u8 = "system";
    pub const CONST_UR_MSGS_MSG_ANALOG_CURRENT: i32 = 0;
    pub const CONST_UR_MSGS_MSG_ANALOG_VOLTAGE: i32 = 1;
    pub const CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_CURRENT: i32 = 0;
    pub const CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_VOLTAGE: i32 = 1;
    pub const CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_BOOTLOADER_MODE: i32 = 249;
    pub const CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_RUNNING_MODE: i32 = 253;
    pub const CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_IDLE_MODE: i32 = 255;
    pub const CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_TO_ORIGIN: i32 = 1;
    pub const CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_NO_TRANSFORM: i32 = 2;
    pub const CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_VELOCITY_TO_X_Y: i32 = 3;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT0: i32 = 0;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT1: i32 = 1;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT0: i32 = 0;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT1: i32 = 1;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT2: i32 = 2;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT3: i32 = 3;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT4: i32 = 4;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT5: i32 = 5;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT6: i32 = 6;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT7: i32 = 7;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT0: i32 = 8;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT1: i32 = 9;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT2: i32 = 10;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT3: i32 = 11;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT4: i32 = 12;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT5: i32 = 13;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT6: i32 = 14;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT7: i32 = 15;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT0: i32 = 16;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT1: i32 = 17;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT0: i32 = 18;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT1: i32 = 19;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT2: i32 = 20;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT3: i32 = 21;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_DIGITAL_OUT: i32 = 1;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_FLAG: i32 = 2;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_ANALOG_OUT: i32 = 3;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE: i32 = 4;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE_T2: i32 = 5;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_OFF: i32 = 0;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_ON: i32 = 1;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_0V: i32 = 0;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_12V: i32 = 12;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_24V: i32 = 24;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_48V: i32 = 48;
    pub const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_GOAL_TOOL_CONTACT: i32 = 0;
    pub const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_SUCCESSFUL: i32 = 0;
    pub const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_GOAL: i32 = -1;
    pub const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_JOINTS: i32 = -2;
    pub const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_OLD_HEADER_TIMESTAMP: i32 = -3;
    pub const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_PATH_TOLERANCE_VIOLATED: i32 = -4;
    pub const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_GOAL_TOLERANCE_VIOLATED: i32 = -5;
    pub const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_TRIGGERED: i32 = 0;
    pub const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_NOT_TRIGGERED: i32 = 1;
};

const official_record_chunks = [_][]const u8{
    ",ur_dashboard_msgs/msg/OperationalMode,ur_dashboard_msgs/msg/ProgramInformation,ur_dashboard_msgs/msg/ProgramState,ur_dashboard_msgs/msg/RobotMode,ur_dashboard_msgs/msg/SafetyMode,ur_dashboard_msgs/msg/SafetyStatus,ur_dashboard_msgs/msg/UserRole,ur_dashboard_msgs/msg/VersionInformation,ur_dashboard_msgs/srv/AddToLog_Request,ur_dashboard_msgs/srv/AddToLog_Response,ur_dashboard_msgs/srv/DownloadProgram_Request,ur_dashboard_msgs/srv/DownloadProgram_Response,ur_dashboard_msgs/srv/DownloadSupportFile_Request,ur_dashboard_msgs/srv/DownloadSupportFile_Response,ur_dashboard_msgs/srv/GenerateFlightReport_Request,ur_dashboard_msgs/srv/GenerateFlightReport_Response,ur_dashboard_msgs/srv/GenerateSupportFile_Request,ur_dashboard_msgs/srv/GenerateSupportFile_Response,ur_dashboard_msgs/srv/GetLoadedProgram_Request,ur_dashboard_msgs/srv/GetLoadedProgram_Response,ur_dashboard_msgs/srv/GetOperationalMode_Request,ur_dashboard_msgs/srv/GetOperationalMode_Response,ur_dashboard_msgs/srv/GetPolyScopeVersion_Request,ur_dashboard_msgs/srv/GetPolyScopeVersion_Response,ur_dashboard_msgs/srv/GetProgramState_Request,ur_dashboard_msgs/srv/GetProgramState_Response,ur_dashboard_msgs/srv/GetPrograms_Request,ur_dashboard_msgs/srv/GetPrograms_Response,ur_dashboard_msgs/srv/GetRobotMode_Request,ur_dashboard_msgs/srv/GetRobotMode_Response,ur_dashboard_msgs/srv/GetRobotModel_Request,ur_dashboard_msgs/srv/GetRobotModel_Response,ur_dashboard_msgs/srv/GetSafetyMode_Request,ur_dashboard_msgs/srv/GetSafetyMode_Response,ur_dashboard_msgs/srv/GetSafetyStatus_Request,ur_dashboard_msgs/srv/GetSafetyStatus_Response,ur_dashboard_msgs/srv/GetSerialNumber_Request,ur_dashboard_msgs/srv/GetSerialNumber_Response,ur_dashboard_msgs/srv/GetUserRole_Request,ur_dashboard_msgs/srv/GetUserRole_Response,",
    ",ur_dashboard_msgs/srv/IsInRemoteControl_Request,ur_dashboard_msgs/srv/IsInRemoteControl_Response,ur_dashboard_msgs/srv/IsProgramRunning_Request,ur_dashboard_msgs/srv/IsProgramRunning_Response,ur_dashboard_msgs/srv/IsProgramSaved_Request,ur_dashboard_msgs/srv/IsProgramSaved_Response,ur_dashboard_msgs/srv/Load_Request,ur_dashboard_msgs/srv/Load_Response,ur_dashboard_msgs/srv/Popup_Request,ur_dashboard_msgs/srv/Popup_Response,ur_dashboard_msgs/srv/RawRequest_Request,ur_dashboard_msgs/srv/RawRequest_Response,ur_dashboard_msgs/srv/SetOperationalMode_Request,ur_dashboard_msgs/srv/SetOperationalMode_Response,ur_dashboard_msgs/srv/SetUserRole_Request,ur_dashboard_msgs/srv/SetUserRole_Response,ur_dashboard_msgs/srv/UploadProgram_Request,ur_dashboard_msgs/srv/UploadProgram_Response,ur_dashboard_msgs/action/SetMode_Goal,ur_dashboard_msgs/action/SetMode_Result,ur_dashboard_msgs/action/SetMode_Feedback,ur_msgs/msg/Analog,ur_msgs/msg/Digital,ur_msgs/msg/FrictionModelParameters,ur_msgs/msg/IOStates,ur_msgs/msg/MasterboardDataMsg,ur_msgs/msg/RobotModeDataMsg,ur_msgs/msg/RobotStateRTMsg,ur_msgs/msg/ToolDataMsg,ur_msgs/msg/ToolDataT1Msg,ur_msgs/msg/ToolDataT2Msg,ur_msgs/srv/GetRobotSoftwareVersion_Request,ur_msgs/srv/GetRobotSoftwareVersion_Response,ur_msgs/srv/SetAnalogOutput_Request,ur_msgs/srv/SetAnalogOutput_Response,ur_msgs/srv/SetForceMode_Request,ur_msgs/srv/SetForceMode_Response,ur_msgs/srv/SetFrictionModelParameters_Request,ur_msgs/srv/SetFrictionModelParameters_Response,ur_msgs/srv/SetGravity_Request,ur_msgs/srv/SetGravity_Response,ur_msgs/srv/SetIO_Request,ur_msgs/srv/SetIO_Response,ur_msgs/srv/SetPayload_Request,ur_msgs/srv/SetPayload_Response,ur_msgs/srv/SetSpeedSliderFraction_Request,ur_msgs/srv/SetSpeedSliderFraction_Response,",
    ",ur_msgs/action/FollowJointTrajectoryUntil_Goal,ur_msgs/action/FollowJointTrajectoryUntil_Result,ur_msgs/action/FollowJointTrajectoryUntil_Feedback,ur_msgs/action/SendScript_Goal,ur_msgs/action/SendScript_Result,ur_msgs/action/SendScript_Feedback,ur_msgs/action/ToolContact_Goal,ur_msgs/action/ToolContact_Result,ur_msgs/action/ToolContact_Feedback,",
};
const route_chunks = [_][]const u8{
    ",/universal_robots/read,/universal_robots/call,/universal_robots/publish,",
};
const feedback_route_chunks = [_][]const u8{
    ",/universal_robots/read,",
};
const command_route_chunks = [_][]const u8{
    ",/universal_robots/call,/universal_robots/publish,",
};

fn chunkContains(chunks: []const []const u8, name: []const u8) bool {
    if (name.len == 0 or std.mem.indexOfScalar(u8, name, ',') != null) return false;
    for (chunks) |ch| {
        if (ch.len < name.len + 2) continue;
        const limit = ch.len - name.len - 1;
        var pos: usize = 0;
        while (pos < limit) {
            const rel = std.mem.indexOfScalar(u8, ch[pos..limit], ',') orelse break;
            const idx = pos + rel;
            if (std.mem.eql(u8, ch[idx + 1 .. idx + 1 + name.len], name) and ch[idx + 1 + name.len] == ',') return true;
            pos = idx + 1;
        }
    }
    return false;
}

pub fn hasOfficialRecord(name: []const u8) bool { return chunkContains(&official_record_chunks, name); }
pub fn hasRoute(endpoint: []const u8) bool { return chunkContains(&route_chunks, endpoint); }
pub fn routeRole(endpoint: []const u8) ?[]const u8 {
    if (chunkContains(&feedback_route_chunks, endpoint)) return "feedback";
    if (chunkContains(&command_route_chunks, endpoint)) return "command";
    return null;
}
pub fn agpPageCount(total_len: u64, page_cap: u32) u64 {
    if (total_len == 0 or page_cap == 0) return 0;
    const cap: u64 = @intCast(page_cap);
    return (total_len - 1) / cap + 1;
}

pub fn rtOpName(type_id: u32) ?[]const u8 {
    _ = type_id; return null;
}

pub const AgpPage = struct {
    pub const header_len: usize = 24;
    flags: u32,
    total_len: u64,
    page_offset: u32,
    page_len: u32,
    payload: []const u8,

    pub fn encode(flags: u32, total_len: u64, page_offset: u32, payload: []const u8, out: []u8) ?usize {
        if (@as(u64, payload.len) > 0xffffffff) return null;
        if (@as(u64, page_offset) + @as(u64, payload.len) > total_len) return null;
        if (@as(u64, out.len) < 24 + @as(u64, payload.len)) return null;
        const need: usize = 24 + payload.len;
        out[0] = 0x41; out[1] = 0x47; out[2] = 0x50; out[3] = 0x01;
        std.mem.writeInt(u32, out[4..8], flags, .little);
        std.mem.writeInt(u64, out[8..16], total_len, .little);
        std.mem.writeInt(u32, out[16..20], page_offset, .little);
        std.mem.writeInt(u32, out[20..24], @intCast(payload.len), .little);
        if (payload.len > 0) @memcpy(out[24..need], payload);
        return need;
    }

    pub fn decode(frame: []const u8) ?AgpPage {
        if (frame.len < 24 or frame[0] != 0x41 or frame[1] != 0x47 or frame[2] != 0x50 or frame[3] != 0x01) return null;
        const flags = std.mem.readInt(u32, frame[4..8], .little);
        const total_len = std.mem.readInt(u64, frame[8..16], .little);
        const off = std.mem.readInt(u32, frame[16..20], .little);
        const plen = std.mem.readInt(u32, frame[20..24], .little);
        if (24 + @as(u64, plen) != @as(u64, frame.len)) return null;
        if (@as(u64, off) + @as(u64, plen) > total_len) return null;
        return .{ .flags = flags, .total_len = total_len, .page_offset = off, .page_len = plen, .payload = frame[24..] };
    }
};

pub const ext = struct {
    pub extern "uwvm_ros_v2.platform_extension.universal_robots.v1" fn version() u32;
    pub extern "uwvm_ros_v2.platform_extension.universal_robots.v1" fn profile() u32;
    pub extern "uwvm_ros_v2.platform_extension.universal_robots.v1" fn @"wire.decode"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.universal_robots.v1" fn @"wire.encode"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub const decode = @"wire.decode";
    pub const encode = @"wire.encode";
    pub extern "uwvm_ros_v2.platform_extension.universal_robots.v1" fn @"feedback.submit"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.universal_robots.v1" fn @"feedback.take"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.universal_robots.v1" fn @"command.submit"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.universal_robots.v1" fn @"command.result"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub const feedbackSubmit = @"feedback.submit";
    pub const feedbackTake = @"feedback.take";
    pub const commandSubmit = @"command.submit";
    pub const commandResult = @"command.result";
};

const Field = struct { w: u8, r: i16, k: u8 };
const layout = [_]Field{ .{ .w = 1, .r = 1, .k = 0 } };
pub const sample_frame = [_]u8{ 0x00, 0x01, 0x00, 0x00, 0x03 };

fn word(b: []const u8, w: usize, big_e: bool) u64 {
    const end: std.builtin.Endian = if (big_e) .big else .little;
    return switch (w) {
        1 => b[0],
        2 => std.mem.readInt(u16, b[0..2], end),
        4 => std.mem.readInt(u32, b[0..4], end),
        8 => std.mem.readInt(u64, b[0..8], end),
        else => blk: {
            var res: u64 = 0;
            var i: usize = 0;
            while (i < w) : (i += 1) {
                const byte = b[if (big_e) w - 1 - i else i];
                res |= (@as(u64, byte) << @intCast(8 * i));
            }
            break :blk res;
        },
    };
}

fn obsValidUtf8(s: []const u8, forbid_nul: bool) bool {
    var i: usize = 0;
    while (i + 8 <= s.len) {
        const w = @as(*align(1) const u64, @ptrCast(s[i..][0..8])).*; 
        if ((w & 0x8080808080808080) != 0) break;
        if (forbid_nul and ((~(w +% 0x7f7f7f7f7f7f7f7f) & 0x8080808080808080) != 0)) return false;
        i += 8;
    }
    while (i < s.len) {
        const b = s[i];
        if (b < 0x80) {
            if (forbid_nul and b == 0) return false;
            i += 1;
        } else if (b >= 0xc2 and b <= 0xdf) {
            if (i + 2 > s.len or (s[i + 1] & 0xc0) != 0x80) return false;
            i += 2;
        } else if (b >= 0xe0 and b <= 0xef) {
            if (i + 3 > s.len) return false;
            const b1 = s[i + 1];
            if ((b1 & 0xc0) != 0x80 or (s[i + 2] & 0xc0) != 0x80) return false;
            if ((b == 0xe0 and b1 < 0xa0) or (b == 0xed and b1 >= 0xa0)) return false;
            i += 3;
        } else if (b >= 0xf0 and b <= 0xf4) {
            if (i + 4 > s.len) return false;
            const b1 = s[i + 1];
            if ((b1 & 0xc0) != 0x80 or (s[i + 2] & 0xc0) != 0x80 or (s[i + 3] & 0xc0) != 0x80) return false;
            if ((b == 0xf0 and b1 < 0x90) or (b == 0xf4 and b1 > 0x8f)) return false;
            i += 4;
        } else return false;
    }
    return true;
}

fn projectBatch(data: []const u8, fmt: u8, reqs: []const [2]usize, results: []u64, positions: ?[]usize) bool {
    if (results.len < reqs.len) return false;
    const cdr = (fmt == 1) or (fmt == 3 and data.len != 32);
    var big_e = (fmt == 2);
    var prefix: usize = 0;
    var tail: usize = 0;
    if (cdr) {
        if (data.len < 4 or data[0] != 0 or data[1] > 1 or data[2] != 0 or data[3] > 3) return false;
        big_e = (data[1] == 0);
        prefix = 4;
        tail = data[3];
    } else if (fmt == 2) {
        if (data.len < 8 or word(data[0..8], 8, true) != 0x4abec52f17edd11f) return false;
        prefix = 8;
    }
    const body = data[prefix..];
    var off: usize = 0;
    var saved: usize = 0;
    var found_total: usize = 0;
    for (layout, 0..) |f, j| {
        if (f.w != 0 and f.w != 1 and f.w != 2 and f.w != 4 and f.w != 8) return false;
        var count: usize = 0;
        if (f.r > 0) { count = @intCast(f.r); }
        else if (f.r == 0) {
            const pad = if (cdr) (0 -% off) & 3 else 0;
            if (pad > body.len - off) return false;
            off += pad;
            if (4 > body.len - off) return false;
            const cu = word(body[off..off+4], 4, big_e);
            if (cu > 0x7fffffff) return false;
            count = @intCast(cu);
            off += 4;
        } else if (f.r == -1) { count = saved; }
        else {
            if (f.w == 0 or f.r == -32768) return false;
            const stride: usize = @as(usize, @intCast(-1 - @as(i32, f.r))) * f.w;
            if (stride == 0 or (body.len - off) % stride != 0) return false;
            count = (body.len - off) / f.w;
        }
        if (f.w == 0) {
            var s: usize = 0;
            while (s < count) : (s += 1) {
                const pad = if (cdr) (0 -% off) & 3 else 0;
                if (pad > body.len - off) return false;
                off += pad;
                if (4 > body.len - off) return false;
                const slen_u = word(body[off..off+4], 4, big_e);
                off += 4;
                if (slen_u > body.len - off) return false;
                const slen: usize = @intCast(slen_u);
                if (cdr) {
                    if (slen == 0 or body[off + slen - 1] != 0) return false;
                    if (!obsValidUtf8(body[off .. off + slen - 1], true)) return false;
                } else if (!obsValidUtf8(body[off .. off + slen], false)) return false;
                off += slen;
            }
            continue;
        }
        if (count == 0) continue;
        const pad = if (cdr) (0 -% off) & (f.w - 1) else 0;
        if (pad > body.len - off) return false;
        off += pad;
        if (count > (body.len - off) / f.w) return false;
        const elems = body[off .. off + count * f.w];
        off += count * f.w;
        if (f.k == 2) {
            if (f.w != 4) return false;
            const c = word(elems[0..4], 4, big_e);
            if (c > 0x7fffffff) return false;
            saved = @intCast(c);
        } else if (f.k == 1) {
            for (elems) |eb| { if (eb > 1) return false; }
        }
        for (reqs, 0..) |req, q| {
            if (req[0] == j and req[1] < count) {
                results[q] = word(elems[req[1] * f.w .. req[1] * f.w + f.w], f.w, big_e);
                if (positions) |pos| pos[q] = prefix + off - elems.len + req[1] * f.w;
                found_total += 1;
            }
        }
    }
    const left = body.len - off;
    const exp_tail = (0 -% off) & 3;
    if (found_total != reqs.len or left != tail or (tail != 0 and tail != exp_tail)) return false;
    return true;
}

fn project(data: []const u8, fmt: u8, wanted: usize, index: usize) ?u64 {
    var res = [_]u64{0};
    const reqs = [_][2]usize{.{ wanted, index }};
    if (!projectBatch(data, fmt, &reqs, &res, null)) return null;
    return res[0];
}

pub const ObservationRecord = struct {
    wire: [8]u8 = @splat(0),
    positions: [1]usize = @splat(0),
    wire_len: usize = 0,
    status: i8,

    pub fn sample() ObservationRecord {
        return .{
            .status = 3,
        };
    }

    pub fn decode(data: []const u8) ?ObservationRecord {
        const reqs = [_][2]usize{ .{ 0, 0 } };
        var bits: [1]u64 = undefined;
        var positions: [1]usize = undefined;
        var wire: [8]u8 = @splat(0);
        if (data.len > wire.len) return null;
        @memcpy(wire[0..data.len], data);
        if (!projectBatch(data, 1, &reqs, &bits, &positions)) return null;
        return .{
            .wire = wire, .positions = positions, .wire_len = data.len,
            .status = @as(i8, @bitCast(@as(u8, @truncate(bits[0])))),
        };
    }

    pub fn encode(self: ObservationRecord, out: []u8) ?usize {
        if (self.wire_len > self.wire.len) return null;
        const frame: []const u8 = if (self.wire_len == 0) &sample_frame else self.wire[0..self.wire_len];
        if (out.len < frame.len) return null;
        @memcpy(out[0..frame.len], frame);
        const at0: usize = if (self.wire_len == 0) 4 else self.positions[0];
        if (at0 > frame.len or 1 > frame.len - at0) return null;
        out[at0] = @bitCast(self.status);
        return frame.len;
    }
};

const std = @import("std");

pub const DriverEnvelope = struct {
    pub fn encodeCommand(sequence: u64, payload: []const u8, out: []u8) ?usize {
        if (out.len < 8 or payload.len > out.len - 8) return null;
        std.mem.writeInt(u64, out[0..8], sequence, .little);
        if (payload.len > 0) @memcpy(out[8 .. 8 + payload.len], payload);
        return 8 + payload.len;
    }

    pub fn decodeFeedback(frame: []const u8) ?struct { seq: u64, payload: []const u8 } {
        if (frame.len < 8) return null;
        const seq = std.mem.readInt(u64, frame[0..8], .little);
        return .{ .seq = seq, .payload = frame[8..] };
    }
};

pub const IoResult = struct {
    status: u32,
    written: usize,
};

pub const RobotClient = struct {
    memory_index: u32 = 0,
    capability: u64 = 0,

    pub fn init(memory_index: u32, capability: u64) RobotClient {
        return .{ .memory_index = memory_index, .capability = capability };
    }

    pub fn version(_: RobotClient) u32 {
        return ext.version();
    }

    pub fn profile(_: RobotClient) u32 {
        return ext.profile();
    }

    pub fn encodeWire(self: RobotClient, type_id: u32, big_endian: bool, src: []const u8, dst: []u8) !usize {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (src.len == 0) &dummy[0] else &src[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        const sel: u64 = @as(u64, type_id) | (if (big_endian) big_endian_cdr_flag else 0);
        if (self.memory_index != 0) return error.HostError;
        const st = ext.encode(sel, self.memory_index, sp, src.len, dp, dst.len, @intFromPtr(&written));
        if (st != 0) return error.HostError;
        return @intCast(written);
    }

    pub fn decodeWire(self: RobotClient, type_id: u32, rmw_buffer: bool, src: []const u8, dst: []u8) !usize {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (src.len == 0) &dummy[0] else &src[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        const sel: u64 = @as(u64, type_id) | (if (rmw_buffer) rmw_buffer_flag else 0);
        if (self.memory_index != 0) return error.HostError;
        const st = ext.decode(sel, self.memory_index, sp, src.len, dp, dst.len, @intFromPtr(&written));
        if (st != 0) return error.HostError;
        return @intCast(written);
    }

    pub fn feedbackSubmitIo(self: RobotClient, req: []const u8, dst: []u8) IoResult {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        if (self.memory_index != 0) return .{ .status = 22, .written = 0 };
        const st = ext.feedbackSubmit(self.capability, self.memory_index, sp, req.len, dp, dst.len, @intFromPtr(&written));
        return .{ .status = st, .written = @intCast(written) };
    }

    pub fn feedbackSubmit(self: RobotClient, req: []const u8, dst: []u8) !usize {
        const r = self.feedbackSubmitIo(req, dst);
        if (r.status != 0) return error.HostError;
        return r.written;
    }

    pub fn feedbackTakeIo(self: RobotClient, req: []const u8, dst: []u8) IoResult {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        if (self.memory_index != 0) return .{ .status = 22, .written = 0 };
        const st = ext.feedbackTake(self.capability, self.memory_index, sp, req.len, dp, dst.len, @intFromPtr(&written));
        return .{ .status = st, .written = @intCast(written) };
    }

    pub fn feedbackTake(self: RobotClient, req: []const u8, dst: []u8) !usize {
        const r = self.feedbackTakeIo(req, dst);
        if (r.status != 0) return error.HostError;
        return r.written;
    }

    pub fn commandSubmitIo(self: RobotClient, req: []const u8, dst: []u8) IoResult {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        if (self.memory_index != 0) return .{ .status = 22, .written = 0 };
        const st = ext.commandSubmit(self.capability, self.memory_index, sp, req.len, dp, dst.len, @intFromPtr(&written));
        return .{ .status = st, .written = @intCast(written) };
    }

    pub fn commandSubmit(self: RobotClient, req: []const u8, dst: []u8) !usize {
        const r = self.commandSubmitIo(req, dst);
        if (r.status != 0) return error.HostError;
        return r.written;
    }

    pub fn commandResultIo(self: RobotClient, req: []const u8, dst: []u8) IoResult {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        if (self.memory_index != 0) return .{ .status = 22, .written = 0 };
        const st = ext.commandResult(self.capability, self.memory_index, sp, req.len, dp, dst.len, @intFromPtr(&written));
        return .{ .status = st, .written = @intCast(written) };
    }

    pub fn commandResult(self: RobotClient, req: []const u8, dst: []u8) !usize {
        const r = self.commandResultIo(req, dst);
        if (r.status != 0) return error.HostError;
        return r.written;
    }

    pub fn submitCommandSeqIo(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) IoResult {
        var env: [520]u8 = undefined;
        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return .{ .status = 22, .written = 0 };
        return self.commandSubmitIo(env[0..n], dst);
    }

    pub fn submitFeedbackSeqIo(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) IoResult {
        var env: [520]u8 = undefined;
        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return .{ .status = 22, .written = 0 };
        return self.feedbackSubmitIo(env[0..n], dst);
    }

    pub fn submitCommandSeq(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) !usize {
        var env: [520]u8 = undefined;
        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return error.InvalidInput;
        return self.commandSubmit(env[0..n], dst);
    }

    pub fn submitFeedbackSeq(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) !usize {
        var env: [520]u8 = undefined;
        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return error.InvalidInput;
        return self.feedbackSubmit(env[0..n], dst);
    }

    pub fn encodeObservationWire(self: RobotClient, rec: ObservationRecord, type_id: u32, big_endian: bool, dst: []u8) !usize {
        var raw: [8]u8 = undefined;
        const n = rec.encode(&raw) orelse return error.InvalidInput;
        return self.encodeWire(type_id, big_endian, raw[0..n], dst);
    }

    pub fn decodeObservation(_: RobotClient, data: []const u8) ?ObservationRecord {
        return ObservationRecord.decode(data);
    }

    pub fn encodeObservation(_: RobotClient, rec: ObservationRecord, out: []u8) ?usize {
        return rec.encode(out);
    }
};

pub const domain_dof: usize = 6;
pub const domain_control_hz: u32 = 500;
pub const domain_enums = struct {
    pub const UR_MODE_POWER_OFF: i32 = 3;
    pub const UR_MODE_IDLE: i32 = 5;
    pub const UR_MODE_RUNNING: i32 = 7;
    pub const UR_SAFETY_NORMAL: i32 = 1;
    pub const UR_SAFETY_PROTECTIVE_STOP: i32 = 3;
    pub const UR_PROG_STOPPED: i32 = 0;
    pub const UR_PROG_PLAYING: i32 = 1;
    pub const UR_TOOL_VOLTAGE_24V: i32 = 24;
};

fn readI32Le(b: []const u8, off: usize) i32 {
    const u: u32 = @as(u32, b[off]) | (@as(u32, b[off + 1]) << 8) | (@as(u32, b[off + 2]) << 16) | (@as(u32, b[off + 3]) << 24);
    return @bitCast(u);
}
fn writeI32Le(b: []u8, off: usize, v: i32) void {
    const u: u32 = @bitCast(v);
    b[off] = @truncate(u);
    b[off + 1] = @truncate(u >> 8);
    b[off + 2] = @truncate(u >> 16);
    b[off + 3] = @truncate(u >> 24);
}

pub const UrDashboardModeCmd = struct {
    pub const magic: i32 = 1465000449;
    pub const wire_bytes: usize = 24;
    dashboard_op_code: i32,
    robot_mode_target: i32,
    safety_reset_bit: i32,
    program_slot_id: i32,
    speed_slider_pct: i32,

    pub fn sample() UrDashboardModeCmd {
        return .{
            .dashboard_op_code = 1,
            .robot_mode_target = 7,
            .safety_reset_bit = 1,
            .program_slot_id = 12,
            .speed_slider_pct = 80,
        };
    }
    pub fn invalidSample() UrDashboardModeCmd {
        return .{
            .dashboard_op_code = 77,
            .robot_mode_target = 7,
            .safety_reset_bit = 1,
            .program_slot_id = 12,
            .speed_slider_pct = 80,
        };
    }
    pub fn validate(self: UrDashboardModeCmd) bool {
        if (self.dashboard_op_code < 0 or self.dashboard_op_code > 8) return false;
        if (self.robot_mode_target < 0 or self.robot_mode_target > 8) return false;
        if (self.safety_reset_bit < 0 or self.safety_reset_bit > 1) return false;
        if (self.program_slot_id < 0 or self.program_slot_id > 1024) return false;
        if (self.speed_slider_pct < 1 or self.speed_slider_pct > 100) return false;
        return true;
    }
    pub fn encode(self: UrDashboardModeCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.dashboard_op_code);
        writeI32Le(out, 8, self.robot_mode_target);
        writeI32Le(out, 12, self.safety_reset_bit);
        writeI32Le(out, 16, self.program_slot_id);
        writeI32Le(out, 20, self.speed_slider_pct);
        return 24;
    }
    pub fn decode(data: []const u8) ?UrDashboardModeCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = UrDashboardModeCmd{
            .dashboard_op_code = readI32Le(data, 4),
            .robot_mode_target = readI32Le(data, 8),
            .safety_reset_bit = readI32Le(data, 12),
            .program_slot_id = readI32Le(data, 16),
            .speed_slider_pct = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const UrRtdeServoJCmd = struct {
    pub const magic: i32 = 1465000450;
    pub const wire_bytes: usize = 24;
    axis_index: i32,
    q_des_mrad: i32,
    dq_des_mrad_s: i32,
    lookahead_ms: i32,
    gain_p: i32,

    pub fn sample() UrRtdeServoJCmd {
        return .{
            .axis_index = 2,
            .q_des_mrad = 1570,
            .dq_des_mrad_s = 900,
            .lookahead_ms = 100,
            .gain_p = 300,
        };
    }
    pub fn invalidSample() UrRtdeServoJCmd {
        return .{
            .axis_index = 12,
            .q_des_mrad = 1570,
            .dq_des_mrad_s = 900,
            .lookahead_ms = 100,
            .gain_p = 300,
        };
    }
    pub fn validate(self: UrRtdeServoJCmd) bool {
        if (self.axis_index < 0 or self.axis_index > 5) return false;
        if (self.q_des_mrad < -6283 or self.q_des_mrad > 6283) return false;
        if (self.dq_des_mrad_s < -3300 or self.dq_des_mrad_s > 3300) return false;
        if (self.lookahead_ms < 30 or self.lookahead_ms > 200) return false;
        if (self.gain_p < 100 or self.gain_p > 2000) return false;
        return true;
    }
    pub fn encode(self: UrRtdeServoJCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.axis_index);
        writeI32Le(out, 8, self.q_des_mrad);
        writeI32Le(out, 12, self.dq_des_mrad_s);
        writeI32Le(out, 16, self.lookahead_ms);
        writeI32Le(out, 20, self.gain_p);
        return 24;
    }
    pub fn decode(data: []const u8) ?UrRtdeServoJCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = UrRtdeServoJCmd{
            .axis_index = readI32Le(data, 4),
            .q_des_mrad = readI32Le(data, 8),
            .dq_des_mrad_s = readI32Le(data, 12),
            .lookahead_ms = readI32Le(data, 16),
            .gain_p = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const UrToolIoPayloadCmd = struct {
    pub const magic: i32 = 1465000451;
    pub const wire_bytes: usize = 24;
    tool_voltage_v: i32,
    dout_pin_idx: i32,
    dout_level_bit: i32,
    payload_mass_g: i32,
    aout_permille: i32,

    pub fn sample() UrToolIoPayloadCmd {
        return .{
            .tool_voltage_v = 24,
            .dout_pin_idx = 2,
            .dout_level_bit = 1,
            .payload_mass_g = 1250,
            .aout_permille = 500,
        };
    }
    pub fn invalidSample() UrToolIoPayloadCmd {
        return .{
            .tool_voltage_v = 60,
            .dout_pin_idx = 2,
            .dout_level_bit = 1,
            .payload_mass_g = 1250,
            .aout_permille = 500,
        };
    }
    pub fn validate(self: UrToolIoPayloadCmd) bool {
        if (self.tool_voltage_v < 0 or self.tool_voltage_v > 24) return false;
        if (self.dout_pin_idx < 0 or self.dout_pin_idx > 17) return false;
        if (self.dout_level_bit < 0 or self.dout_level_bit > 1) return false;
        if (self.payload_mass_g < 0 or self.payload_mass_g > 20000) return false;
        if (self.aout_permille < 0 or self.aout_permille > 1000) return false;
        return true;
    }
    pub fn encode(self: UrToolIoPayloadCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.tool_voltage_v);
        writeI32Le(out, 8, self.dout_pin_idx);
        writeI32Le(out, 12, self.dout_level_bit);
        writeI32Le(out, 16, self.payload_mass_g);
        writeI32Le(out, 20, self.aout_permille);
        return 24;
    }
    pub fn decode(data: []const u8) ?UrToolIoPayloadCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = UrToolIoPayloadCmd{
            .tool_voltage_v = readI32Le(data, 4),
            .dout_pin_idx = readI32Le(data, 8),
            .dout_level_bit = readI32Le(data, 12),
            .payload_mass_g = readI32Le(data, 16),
            .aout_permille = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const UrRtdeReceiveTelemetry = struct {
    pub const magic: i32 = 1465000452;
    pub const wire_bytes: usize = 24;
    robot_mode_code: i32,
    safety_mode_code: i32,
    program_running: i32,
    actual_q_mrad: i32,
    speed_scaling_pct: i32,

    pub fn sample() UrRtdeReceiveTelemetry {
        return .{
            .robot_mode_code = 7,
            .safety_mode_code = 1,
            .program_running = 1,
            .actual_q_mrad = 1569,
            .speed_scaling_pct = 80,
        };
    }
    pub fn invalidSample() UrRtdeReceiveTelemetry {
        return .{
            .robot_mode_code = 99,
            .safety_mode_code = 1,
            .program_running = 1,
            .actual_q_mrad = 1569,
            .speed_scaling_pct = 80,
        };
    }
    pub fn validate(self: UrRtdeReceiveTelemetry) bool {
        if (self.robot_mode_code < 0 or self.robot_mode_code > 8) return false;
        if (self.safety_mode_code < 1 or self.safety_mode_code > 11) return false;
        if (self.program_running < 0 or self.program_running > 1) return false;
        if (self.actual_q_mrad < -6283 or self.actual_q_mrad > 6283) return false;
        if (self.speed_scaling_pct < 0 or self.speed_scaling_pct > 100) return false;
        return true;
    }
    pub fn encode(self: UrRtdeReceiveTelemetry, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.robot_mode_code);
        writeI32Le(out, 8, self.safety_mode_code);
        writeI32Le(out, 12, self.program_running);
        writeI32Le(out, 16, self.actual_q_mrad);
        writeI32Le(out, 20, self.speed_scaling_pct);
        return 24;
    }
    pub fn decode(data: []const u8) ?UrRtdeReceiveTelemetry {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = UrRtdeReceiveTelemetry{
            .robot_mode_code = readI32Le(data, 4),
            .safety_mode_code = readI32Le(data, 8),
            .program_running = readI32Le(data, 12),
            .actual_q_mrad = readI32Le(data, 16),
            .speed_scaling_pct = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const UrDashboardClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) UrDashboardClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn powerOnAndReleaseBrakesIo(self: *UrDashboardClient, cmd: UrDashboardModeCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn powerOnAndReleaseBrakes(self: *UrDashboardClient, cmd: UrDashboardModeCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const UrRtdeControlClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) UrRtdeControlClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn sendRtdeServoJIo(self: *UrRtdeControlClient, cmd: UrRtdeServoJCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn sendRtdeServoJ(self: *UrRtdeControlClient, cmd: UrRtdeServoJCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const UrToolIoClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) UrToolIoClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn setToolVoltageAndPayloadIo(self: *UrToolIoClient, cmd: UrToolIoPayloadCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn setToolVoltageAndPayload(self: *UrToolIoClient, cmd: UrToolIoPayloadCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const UrRtdeReceiveClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) UrRtdeReceiveClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn readRtdeAndSafetyStatusIo(self: *UrRtdeReceiveClient, cmd: UrRtdeReceiveTelemetry, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitFeedbackSeqIo(seq, &wire, dst);
    }
    pub fn readRtdeAndSafetyStatus(self: *UrRtdeReceiveClient, cmd: UrRtdeReceiveTelemetry, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitFeedbackSeq(seq, &wire, dst);
    }
};

const native_method_chunks = [_][]const u8{
    ",RTDEControlInterface::moveJ,RTDEControlInterface::moveL,RTDEControlInterface::servoJ,RTDEControlInterface::speedJ,RTDEControlInterface::stopJ,RTDEControlInterface::setPayload,RTDEControlInterface::zeroFtSensor,RTDEReceiveInterface::getActualQ,RTDEReceiveInterface::getRobotMode,RTDEReceiveInterface::getSafetyMode,DashboardClient::powerOn,DashboardClient::brakeRelease,DashboardClient::play,DashboardClient::stop,DashboardClient::unlockProtectiveStop,RTDEIOInterface::setStandardDigitalOut,",
};
const native_group_chunks = [_][]const u8{
    ",ur_dashboard_msgs,ur_msgs,",
};
pub fn hasNativeMethod(name: []const u8) bool { return chunkContains(&native_method_chunks, name); }
pub fn hasNativeGroup(name: []const u8) bool { return chunkContains(&native_group_chunks, name); }
pub const native_group_count: usize = 2;
pub const mujoco_submit_bytes: usize = 288;
pub const mujoco_result_bytes: usize = 40;
pub const mujoco_status_out_of_range: u64 = 13;
pub const mujoco_model: []const u8 = "scene.xml";
pub const mujoco_joint: []const u8 = "shoulder_pan_joint";
pub const mujoco_actuator: []const u8 = "shoulder_pan";
pub const mujoco_actuation: []const u8 = "actuator";
pub const mujoco_nq: usize = 6;
pub const mujoco_nv: usize = 6;
pub const mujoco_nu: usize = 6;
pub const mujoco_direct_steps: u32 = 128;
pub const mujoco_direct_pos_urad: i64 = 10815;

const mujoco_submit_template_288 = [288]u8{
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
};

pub fn mujocoAdmitTargetMrad(angle_mrad: i32) bool {
    return angle_mrad >= -1000 and angle_mrad <= 1000;
}

pub fn mujocoComputePdMilli(target_mrad: i32, qpos_mrad: i32, qvel_mrad_s: i32) i32 {
    const diff: i64 = @as(i64, target_mrad) - @as(i64, qpos_mrad);
    const num: i64 = 2000 * diff - 100 * @as(i64, qvel_mrad_s);
    const q: i64 = @divTrunc(num, 1000);
    if (q > 1000) return 1000;
    if (q < -1000) return -1000;
    return @intCast(q);
}

pub fn mujocoEncodeDriverSubmit(seq: u64, deadline_ns: u64, angle_mrad: i32, out: []u8) ?usize {
    if (out.len < 288 or !mujocoAdmitTargetMrad(angle_mrad)) return null;
    @memcpy(out[0..288], &mujoco_submit_template_288);
    std.mem.writeInt(u64, out[0..8], seq, .little);
    std.mem.writeInt(u64, out[8..16], deadline_ns, .little);
    std.mem.writeInt(u64, out[32..40], seq, .little);
    const abits: u64 = @bitCast(@as(f64, @floatFromInt(angle_mrad)) / 1000.0);
    std.mem.writeInt(u64, out[256..264], abits, .little);
    std.mem.writeInt(u64, out[280..288], deadline_ns, .little);
    return 288;
}

pub const MujocoDriverResult = struct {
    remote_status: u64,
    body_len: u64,
    echoed_seq: u64,
};

pub fn mujocoDecodeDriverResult(frame: []const u8) ?MujocoDriverResult {
    if (frame.len < 24) return null;
    return .{
        .remote_status = std.mem.readInt(u64, frame[0..8], .little),
        .body_len = std.mem.readInt(u64, frame[8..16], .little),
        .echoed_seq = std.mem.readInt(u64, frame[16..24], .little),
    };
}
