/** Self-contained Wasm64/WasmMTE platform bindings, ObservationRecord, DriverEnvelope, and RobotClient for universal_robots. */

export const EXTENSION_MODULE: string = "uwvm_ros_v2.platform_extension.universal_robots.v1";
export const DEFAULT_VERSION: u32 = 459520;
export const DEFAULT_PROFILE_ID: u32 = 3501097133;
export const HAS_PROFILE: bool = true;
export const HAS_RT: bool = false;
export const BIG_ENDIAN_CDR_FLAG: u64 = (<u64>1) << 32;
export const RMW_BUFFER_FLAG: u64 = (<u64>1) << 33;
export const PROFILE_COUNT: i32 = 1;
export const WIRE_TYPE_COUNT: i32 = 3;
export const OFFICIAL_RECORD_COUNT: i32 = 96;
export const OFFICIAL_CONSTANT_COUNT: i32 = 114;
export const ROUTE_COUNT: i32 = 3;
export const ROUTE_SAMPLE_COUNT: i32 = 3;
export const FEEDBACK_ROUTE_COUNT: i32 = 1;
export const COMMAND_ROUTE_COUNT: i32 = 2;
export const RT_OP_COUNT: i32 = 0;
export const NATIVE_METHOD_COUNT: i32 = 16;
export const PROFILE_UR_ROS2_7_3_0: u32 = 3501097133;
export const WIRE_TYPE_UR_DASHBOARD_MSGS_SAFETYSTATUS: u32 = 1;
export const WIRE_TYPE_UR_DASHBOARD_MSGS_ROBOTMODE: u32 = 2;
export const WIRE_TYPE_UR_DASHBOARD_MSGS_PROGRAMSTATE: u32 = 3;
export const CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_MANUAL: string = "MANUAL";
export const CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_AUTOMATIC: string = "AUTOMATIC";
export const CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_DRAFT: string = "DRAFT";
export const CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_FINAL: string = "FINAL";
export const CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_STOPPED: string = "STOPPED";
export const CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PLAYING: string = "PLAYING";
export const CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PAUSED: string = "PAUSED";
export const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_NO_CONTROLLER: i32 = -1;
export const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_DISCONNECTED: i32 = 0;
export const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_CONFIRM_SAFETY: i32 = 1;
export const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BOOTING: i32 = 2;
export const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_OFF: i32 = 3;
export const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_ON: i32 = 4;
export const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_IDLE: i32 = 5;
export const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BACKDRIVE: i32 = 6;
export const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_RUNNING: i32 = 7;
export const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_UPDATING_FIRMWARE: i32 = 8;
export const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_NORMAL: i32 = 1;
export const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_REDUCED: i32 = 2;
export const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_PROTECTIVE_STOP: i32 = 3;
export const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_RECOVERY: i32 = 4;
export const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SAFEGUARD_STOP: i32 = 5;
export const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_EMERGENCY_STOP: i32 = 6;
export const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_ROBOT_EMERGENCY_STOP: i32 = 7;
export const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VIOLATION: i32 = 8;
export const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_FAULT: i32 = 9;
export const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VALIDATE_JOINT_ID: i32 = 10;
export const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_UNDEFINED_SAFETY_MODE: i32 = 11;
export const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_AUTOMATIC_MODE_SAFEGUARD_STOP: i32 = 12;
export const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_THREE_POSITION_ENABLING_STOP: i32 = 13;
export const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_NORMAL: i32 = 1;
export const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_REDUCED: i32 = 2;
export const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROTECTIVE_STOP: i32 = 3;
export const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_RECOVERY: i32 = 4;
export const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFEGUARD_STOP: i32 = 5;
export const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_EMERGENCY_STOP: i32 = 6;
export const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_ROBOT_EMERGENCY_STOP: i32 = 7;
export const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VIOLATION: i32 = 8;
export const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_FAULT: i32 = 9;
export const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VALIDATE_JOINT_ID: i32 = 10;
export const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_UNDEFINED_SAFETY_MODE: i32 = 11;
export const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_AUTOMATIC_MODE_SAFEGUARD_STOP: i32 = 12;
export const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_THREE_POSITION_ENABLING_STOP: i32 = 13;
export const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_TP_THREE_POSITION_ENABLING_STOP: i32 = 14;
export const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_EMERGENCY_STOP: i32 = 15;
export const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_SAFEGUARD_STOP: i32 = 16;
export const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_WAITING_FOR_PARAMETERS: i32 = 17;
export const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_AUTOMATIC_MODE_SAFEGUARD_STOP: i32 = 18;
export const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_SAFEGUARD_STOP: i32 = 19;
export const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_EMERGENCY_STOP: i32 = 20;
export const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFETY_API_SAFEGUARD_STOP: i32 = 22;
export const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IO_PLANE_STOP: i32 = 23;
export const CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_PROGRAMMER: string = "PROGRAMMER";
export const CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_OPERATOR: string = "OPERATOR";
export const CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_NONE: string = "NONE";
export const CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_LOCKED: string = "LOCKED";
export const CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_RESTRICTED: string = "RESTRICTED";
export const CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_CONTROLLER: string = "controller";
export const CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SOFTWARE: string = "software";
export const CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SYSTEM: string = "system";
export const CONST_UR_MSGS_MSG_ANALOG_CURRENT: i32 = 0;
export const CONST_UR_MSGS_MSG_ANALOG_VOLTAGE: i32 = 1;
export const CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_CURRENT: i32 = 0;
export const CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_VOLTAGE: i32 = 1;
export const CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_BOOTLOADER_MODE: i32 = 249;
export const CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_RUNNING_MODE: i32 = 253;
export const CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_IDLE_MODE: i32 = 255;
export const CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_TO_ORIGIN: i32 = 1;
export const CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_NO_TRANSFORM: i32 = 2;
export const CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_VELOCITY_TO_X_Y: i32 = 3;
export const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT0: i32 = 0;
export const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT1: i32 = 1;
export const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT0: i32 = 0;
export const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT1: i32 = 1;
export const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT2: i32 = 2;
export const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT3: i32 = 3;
export const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT4: i32 = 4;
export const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT5: i32 = 5;
export const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT6: i32 = 6;
export const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT7: i32 = 7;
export const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT0: i32 = 8;
export const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT1: i32 = 9;
export const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT2: i32 = 10;
export const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT3: i32 = 11;
export const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT4: i32 = 12;
export const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT5: i32 = 13;
export const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT6: i32 = 14;
export const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT7: i32 = 15;
export const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT0: i32 = 16;
export const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT1: i32 = 17;
export const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT0: i32 = 18;
export const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT1: i32 = 19;
export const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT2: i32 = 20;
export const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT3: i32 = 21;
export const CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_DIGITAL_OUT: i32 = 1;
export const CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_FLAG: i32 = 2;
export const CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_ANALOG_OUT: i32 = 3;
export const CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE: i32 = 4;
export const CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE_T2: i32 = 5;
export const CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_OFF: i32 = 0;
export const CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_ON: i32 = 1;
export const CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_0V: i32 = 0;
export const CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_12V: i32 = 12;
export const CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_24V: i32 = 24;
export const CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_48V: i32 = 48;
export const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_GOAL_TOOL_CONTACT: i32 = 0;
export const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_SUCCESSFUL: i32 = 0;
export const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_GOAL: i32 = -1;
export const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_JOINTS: i32 = -2;
export const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_OLD_HEADER_TIMESTAMP: i32 = -3;
export const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_PATH_TOLERANCE_VIOLATED: i32 = -4;
export const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_GOAL_TOLERANCE_VIOLATED: i32 = -5;
export const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_TRIGGERED: i32 = 0;
export const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_NOT_TRIGGERED: i32 = 1;

function officialRecordChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",ur_dashboard_msgs/msg/OperationalMode,ur_dashboard_msgs/msg/ProgramInformation,ur_dashboard_msgs/msg/ProgramState,ur_dashboard_msgs/msg/RobotMode,ur_dashboard_msgs/msg/SafetyMode,ur_dashboard_msgs/msg/SafetyStatus,ur_dashboard_msgs/msg/UserRole,ur_dashboard_msgs/msg/VersionInformation,ur_dashboard_msgs/srv/AddToLog_Request,ur_dashboard_msgs/srv/AddToLog_Response,ur_dashboard_msgs/srv/DownloadProgram_Request,ur_dashboard_msgs/srv/DownloadProgram_Response,ur_dashboard_msgs/srv/DownloadSupportFile_Request,ur_dashboard_msgs/srv/DownloadSupportFile_Response,ur_dashboard_msgs/srv/GenerateFlightReport_Request,ur_dashboard_msgs/srv/GenerateFlightReport_Response,ur_dashboard_msgs/srv/GenerateSupportFile_Request,ur_dashboard_msgs/srv/GenerateSupportFile_Response,ur_dashboard_msgs/srv/GetLoadedProgram_Request,ur_dashboard_msgs/srv/GetLoadedProgram_Response,ur_dashboard_msgs/srv/GetOperationalMode_Request,ur_dashboard_msgs/srv/GetOperationalMode_Response,ur_dashboard_msgs/srv/GetPolyScopeVersion_Request,ur_dashboard_msgs/srv/GetPolyScopeVersion_Response,ur_dashboard_msgs/srv/GetProgramState_Request,ur_dashboard_msgs/srv/GetProgramState_Response,ur_dashboard_msgs/srv/GetPrograms_Request,ur_dashboard_msgs/srv/GetPrograms_Response,ur_dashboard_msgs/srv/GetRobotMode_Request,ur_dashboard_msgs/srv/GetRobotMode_Response,ur_dashboard_msgs/srv/GetRobotModel_Request,ur_dashboard_msgs/srv/GetRobotModel_Response,ur_dashboard_msgs/srv/GetSafetyMode_Request,ur_dashboard_msgs/srv/GetSafetyMode_Response,ur_dashboard_msgs/srv/GetSafetyStatus_Request,ur_dashboard_msgs/srv/GetSafetyStatus_Response,ur_dashboard_msgs/srv/GetSerialNumber_Request,ur_dashboard_msgs/srv/GetSerialNumber_Response,ur_dashboard_msgs/srv/GetUserRole_Request,ur_dashboard_msgs/srv/GetUserRole_Response,";
        case 1: return ",ur_dashboard_msgs/srv/IsInRemoteControl_Request,ur_dashboard_msgs/srv/IsInRemoteControl_Response,ur_dashboard_msgs/srv/IsProgramRunning_Request,ur_dashboard_msgs/srv/IsProgramRunning_Response,ur_dashboard_msgs/srv/IsProgramSaved_Request,ur_dashboard_msgs/srv/IsProgramSaved_Response,ur_dashboard_msgs/srv/Load_Request,ur_dashboard_msgs/srv/Load_Response,ur_dashboard_msgs/srv/Popup_Request,ur_dashboard_msgs/srv/Popup_Response,ur_dashboard_msgs/srv/RawRequest_Request,ur_dashboard_msgs/srv/RawRequest_Response,ur_dashboard_msgs/srv/SetOperationalMode_Request,ur_dashboard_msgs/srv/SetOperationalMode_Response,ur_dashboard_msgs/srv/SetUserRole_Request,ur_dashboard_msgs/srv/SetUserRole_Response,ur_dashboard_msgs/srv/UploadProgram_Request,ur_dashboard_msgs/srv/UploadProgram_Response,ur_dashboard_msgs/action/SetMode_Goal,ur_dashboard_msgs/action/SetMode_Result,ur_dashboard_msgs/action/SetMode_Feedback,ur_msgs/msg/Analog,ur_msgs/msg/Digital,ur_msgs/msg/FrictionModelParameters,ur_msgs/msg/IOStates,ur_msgs/msg/MasterboardDataMsg,ur_msgs/msg/RobotModeDataMsg,ur_msgs/msg/RobotStateRTMsg,ur_msgs/msg/ToolDataMsg,ur_msgs/msg/ToolDataT1Msg,ur_msgs/msg/ToolDataT2Msg,ur_msgs/srv/GetRobotSoftwareVersion_Request,ur_msgs/srv/GetRobotSoftwareVersion_Response,ur_msgs/srv/SetAnalogOutput_Request,ur_msgs/srv/SetAnalogOutput_Response,ur_msgs/srv/SetForceMode_Request,ur_msgs/srv/SetForceMode_Response,ur_msgs/srv/SetFrictionModelParameters_Request,ur_msgs/srv/SetFrictionModelParameters_Response,ur_msgs/srv/SetGravity_Request,ur_msgs/srv/SetGravity_Response,ur_msgs/srv/SetIO_Request,ur_msgs/srv/SetIO_Response,ur_msgs/srv/SetPayload_Request,ur_msgs/srv/SetPayload_Response,ur_msgs/srv/SetSpeedSliderFraction_Request,ur_msgs/srv/SetSpeedSliderFraction_Response,";
        case 2: return ",ur_msgs/action/FollowJointTrajectoryUntil_Goal,ur_msgs/action/FollowJointTrajectoryUntil_Result,ur_msgs/action/FollowJointTrajectoryUntil_Feedback,ur_msgs/action/SendScript_Goal,ur_msgs/action/SendScript_Result,ur_msgs/action/SendScript_Feedback,ur_msgs/action/ToolContact_Goal,ur_msgs/action/ToolContact_Result,ur_msgs/action/ToolContact_Feedback,";
        default: return "";
    }
}
function routeChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/universal_robots/read,/universal_robots/call,/universal_robots/publish,";
        default: return "";
    }
}
function feedbackRouteChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/universal_robots/read,";
        default: return "";
    }
}
function commandRouteChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/universal_robots/call,/universal_robots/publish,";
        default: return "";
    }
}
export function hasOfficialRecord(name: string): bool {
    if (name.length == 0 || name.includes(",")) return false;
    const needle = "," + name + ",";
    for (let i: i32 = 0; i < 3; ++i) if (officialRecordChunk(i).includes(needle)) return true;
    return false;
}
export function hasRoute(endpoint: string): bool {
    if (endpoint.length == 0 || endpoint.includes(",")) return false;
    const needle = "," + endpoint + ",";
    for (let i: i32 = 0; i < 1; ++i) if (routeChunk(i).includes(needle)) return true;
    return false;
}
export function routeRole(endpoint: string): string {
    if (endpoint.length == 0 || endpoint.includes(",")) return "";
    const needle = "," + endpoint + ",";
    for (let i: i32 = 0; i < 1; ++i) if (feedbackRouteChunk(i).includes(needle)) return "feedback";
    for (let i: i32 = 0; i < 1; ++i) if (commandRouteChunk(i).includes(needle)) return "command";
    return "";
}
export function agpPageCount(totalLen: u64, pageCap: u32): u64 {
    if (totalLen == 0 || pageCap == 0) return 0;
    const c: u64 = <u64>pageCap;
    return (totalLen - 1) / c + 1;
}
export function rtOpName(typeId: u32): string {
    return "";
}

export class AgpPage {
    flags: u32 = 0;
    totalLen: u64 = 0;
    pageOffset: u32 = 0;
    pageLen: u32 = 0;
    payload: Uint8Array = new Uint8Array(0);

    static encode(flags: u32, totalLen: u64, pageOffset: u32, payload: Uint8Array, out: Uint8Array): i32 {
        const plen = payload.length;
        if ((<u64>pageOffset) + (<u64>plen) > totalLen) return -1;
        const need = 24 + plen;
        if (out.length < need) return -1;
        out[0] = 0x41; out[1] = 0x47; out[2] = 0x50; out[3] = 0x01;
        for (let i = 0; i < 4; ++i) out[4 + i] = <u8>((flags >> (<u32>(i * 8))) & 0xff);
        for (let i = 0; i < 8; ++i) out[8 + i] = <u8>((totalLen >> (<u64>(i * 8))) & 0xff);
        for (let i = 0; i < 4; ++i) out[16 + i] = <u8>((pageOffset >> (<u32>(i * 8))) & 0xff);
        for (let i = 0; i < 4; ++i) out[20 + i] = <u8>(((<u32>plen) >> (<u32>(i * 8))) & 0xff);
        for (let i = 0; i < plen; ++i) out[24 + i] = payload[i];
        return need;
    }

    static decode(frame: Uint8Array): AgpPage | null {
        if (frame.length < 24 || frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01) return null;
        let fl: u32 = 0; let tl: u64 = 0; let off: u32 = 0; let pl: u32 = 0;
        for (let i = 0; i < 4; ++i) fl |= (<u32>frame[4 + i]) << (<u32>(i * 8));
        for (let i = 0; i < 8; ++i) tl |= (<u64>frame[8 + i]) << (<u64>(i * 8));
        for (let i = 0; i < 4; ++i) off |= (<u32>frame[16 + i]) << (<u32>(i * 8));
        for (let i = 0; i < 4; ++i) pl |= (<u32>frame[20 + i]) << (<u32>(i * 8));
        if (<u64>24 + <u64>pl != <u64>frame.length || <u64>off + <u64>pl > tl) return null;
        const res = new AgpPage();
        res.flags = fl; res.totalLen = tl; res.pageOffset = off; res.pageLen = pl;
        const pay = new Uint8Array(frame.length - 24);
        for (let i = 0; i < pay.length; ++i) pay[i] = frame[24 + i];
        res.payload = pay;
        return res;
    }
}

@external("uwvm_ros_v2.platform_extension.universal_robots.v1", "version")
export declare function rawVersion(): u32;
@external("uwvm_ros_v2.platform_extension.universal_robots.v1", "profile")
export declare function rawProfile(): u32;
@external("uwvm_ros_v2.platform_extension.universal_robots.v1", "wire.decode")
export declare function rawDecode(typeId: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.universal_robots.v1", "wire.encode")
export declare function rawEncode(sel: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.universal_robots.v1", "feedback.submit")
export declare function rawFeedbackSubmit(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.universal_robots.v1", "feedback.take")
export declare function rawFeedbackTake(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.universal_robots.v1", "command.submit")
export declare function rawCommandSubmit(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.universal_robots.v1", "command.result")
export declare function rawCommandResult(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;

const LAYOUT_W: StaticArray<i32> = [1];
const LAYOUT_R: StaticArray<i32> = [1];
const LAYOUT_K: StaticArray<i32> = [0];
const SAMPLE_STATIC: StaticArray<u8> = [0x00, 0x01, 0x00, 0x00, 0x03];
let lastProjectedBits: u64 = 0;
const _dummyBuf = new Uint8Array(1);
const _wBuf8 = new Uint8Array(8);

export function sampleFrame(): Uint8Array {
    const out = new Uint8Array(SAMPLE_STATIC.length);
    for (let i = 0; i < SAMPLE_STATIC.length; ++i) out[i] = unchecked(SAMPLE_STATIC[i]);
    return out;
}

function readWord(data: Uint8Array, off: i32, w: i32, big: bool): u64 {
    let res: u64 = 0;
    for (let i = 0; i < w; ++i) {
        const idx = big ? (off + w - 1 - i) : (off + i);
        res |= (<u64>data[idx]) << (<u64>(8 * i));
    }
    return res;
}

function obsValidUtf8(data: Uint8Array, start: i32, slen: i32, forbidNul: bool): bool {
    let i: i32 = 0;
    while (i < slen) {
        const b = data[start + i];
        if (b < 0x80) {
            if (forbidNul && b == 0) return false;
            i += 1;
        } else if (b >= 0xc2 && b <= 0xdf) {
            if (i + 2 > slen || (data[start + i + 1] & 0xc0) != 0x80) return false;
            i += 2;
        } else if (b >= 0xe0 && b <= 0xef) {
            if (i + 3 > slen) return false;
            const b1 = data[start + i + 1];
            if ((b1 & 0xc0) != 0x80 || (data[start + i + 2] & 0xc0) != 0x80) return false;
            if ((b == 0xe0 && b1 < 0xa0) || (b == 0xed && b1 >= 0xa0)) return false;
            i += 3;
        } else if (b >= 0xf0 && b <= 0xf4) {
            if (i + 4 > slen) return false;
            const b1 = data[start + i + 1];
            if ((b1 & 0xc0) != 0x80 || (data[start + i + 2] & 0xc0) != 0x80 || (data[start + i + 3] & 0xc0) != 0x80) return false;
            if ((b == 0xf0 && b1 < 0x90) || (b == 0xf4 && b1 > 0x8f)) return false;
            i += 4;
        } else return false;
    }
    return true;
}

let lastPosition: i32 = 0;
export function projectBits(data: Uint8Array, fmt: i32, wanted: i32, index: i32): bool {
    const len = data.length;
    if (index < 0) return false;
    const cdr = (fmt == 1) || (fmt == 3 && len != 32);
    let big = (fmt == 2);
    let prefix = 0;
    let tail = 0;
    if (cdr) {
        if (len < 4 || data[0] != 0 || data[1] > 1 || data[2] != 0 || data[3] > 3) return false;
        big = (data[1] == 0); prefix = 4; tail = <i32>data[3];
    } else if (fmt == 2) {
        if (len < 8 || readWord(data, 0, 8, true) != 0x4abec52f17edd11f) return false;
        prefix = 8;
    }
    const bodyLen = len - prefix;
    let off = 0;
    let saved = 0;
    let val: u64 = 0;
    let found = false;
    for (let j = 0; j < LAYOUT_W.length; ++j) {
        const fw = unchecked(LAYOUT_W[j]);
        const fr = unchecked(LAYOUT_R[j]);
        const fk = unchecked(LAYOUT_K[j]);
        if (fw != 0 && fw != 1 && fw != 2 && fw != 4 && fw != 8) return false;
        let count = 0;
        if (fr > 0) count = fr;
        else if (fr == 0) {
            const pad = cdr ? ((4 - (off & 3)) & 3) : 0;
            if (pad > bodyLen - off) return false; off += pad;
            if (4 > bodyLen - off) return false;
            const c = readWord(data, prefix + off, 4, big); off += 4;
            if (c > 0x7fffffff) return false;
            count = <i32>c;
        } else if (fr == -1) count = saved;
        else {
            if (fw == 0 || fr < -32767) return false;
            const stride = (-1 - fr) * fw;
            if (stride <= 0 || (bodyLen - off) % stride != 0) return false;
            count = (bodyLen - off) / fw;
        }
        if (fw == 0) {
            for (let s = 0; s < count; ++s) {
                const pad = cdr ? ((4 - (off & 3)) & 3) : 0;
                if (pad > bodyLen - off) return false; off += pad;
                if (4 > bodyLen - off) return false;
                const sl = readWord(data, prefix + off, 4, big); off += 4;
                if (sl > <u64>(bodyLen - off)) return false;
                const slen = <i32>sl;
                if (cdr) {
                    if (slen == 0 || data[prefix + off + slen - 1] != 0) return false;
                    if (!obsValidUtf8(data, prefix + off, slen - 1, true)) return false;
                } else if (!obsValidUtf8(data, prefix + off, slen, false)) return false;
                off += slen;
            }
            continue;
        }
        if (count == 0) continue;
        const pad2 = cdr ? ((fw - (off & (fw - 1))) & (fw - 1)) : 0;
        if (pad2 > bodyLen - off) return false; off += pad2;
        if (count > (bodyLen - off) / fw) return false;
        const baseOff = prefix + off; off += count * fw;
        if (fk == 2) {
            if (fw != 4) return false;
            const sc = readWord(data, baseOff, 4, big);
            if (sc > 0x7fffffff) return false;
            saved = <i32>sc;
        } else if (fk == 1) {
            for (let k = 0; k < count * fw; ++k) if (data[baseOff + k] > 1) return false;
        }
        if (j == wanted && index < count) {
            val = readWord(data, baseOff + index * fw, fw, big);
            lastPosition = baseOff + index * fw;
            found = true;
        }
    }
    const left = bodyLen - off;
    const expTail = (4 - (off & 3)) & 3;
    if (!found || left != tail || (tail != 0 && tail != expTail)) return false;
    lastProjectedBits = val;
    return true;
}

export class ObservationRecord {
    private wire: Uint8Array | null = null;
    encodedSize(): i32 { const w = this.wire; return w ? w.length : SAMPLE_STATIC.length; }
    private positions: StaticArray<i32> = new StaticArray<i32>(1);
    status: i8 = <i8>0;

    static sample(): ObservationRecord {
        const rec = new ObservationRecord();
        rec.status = <i8>(3);
        return rec;
    }

    static decode(data: Uint8Array): ObservationRecord | null {
        const rec = new ObservationRecord();
        data = data.slice();
        rec.wire = data;
        if (!projectBits(data, 1, 0, 0)) return null;
        rec.positions[0] = lastPosition;
        rec.status = <i8>lastProjectedBits;
        return rec;
    }

    encode(out: Uint8Array): i32 {
        const frame = this.wire;
        const size = this.encodedSize();
        if (out.length < size) return -1;
        if (frame) out.set(frame!);
        else for (let i = 0; i < size; ++i) out[i] = unchecked(SAMPLE_STATIC[i]);
        const at0 = frame ? this.positions[0] : 4;
        out[at0] = <u8>this.status;
        return size;
    }
}

export class DriverEnvelope {
    static encodeCommand(seq: u64, payload: Uint8Array, out: Uint8Array): i32 {
        const need = 8 + payload.length;
        if (out.length < need) return -1;
        for (let i = 0; i < 8; ++i) out[i] = <u8>((seq >> (<u64>(i * 8))) & 0xff);
        for (let i = 0; i < payload.length; ++i) out[8 + i] = payload[i];
        return need;
    }

    static decodeFeedbackSeq(frame: Uint8Array): u64 {
        if (frame.length < 8) return 0;
        let seq: u64 = 0;
        for (let i = 0; i < 8; ++i) seq |= (<u64>frame[i]) << (<u64>(i * 8));
        return seq;
    }

    static decodeFeedbackPayload(frame: Uint8Array): Uint8Array | null {
        if (frame.length < 8) return null;
        const out = new Uint8Array(frame.length - 8);
        for (let i = 0; i < out.length; ++i) out[i] = frame[8 + i];
        return out;
    }
}

export class IoResult {
    status: u32;
    written: i32;
    constructor(status: u32, written: i32) { this.status = status; this.written = written; }
}

export class RobotClient {
    memoryIndex: u32;
    capability: u64;
    lastStatus: u32 = 0;
    lastWritten: i32 = 0;

    constructor(memoryIndex: u32 = 0, capability: u64 = 0) {
        this.memoryIndex = memoryIndex;
        this.capability = capability;
    }

    version(): u32 { return rawVersion(); }
    profile(): u32 { return rawProfile(); }

    private readWritten(wBuf: Uint8Array): i32 {
        let w: u64 = 0;
        for (let i = 0; i < 8; ++i) w |= (<u64>wBuf[i]) << (<u64>(i * 8));
        return <i32>w;
    }

    encodeWire(typeId: u32, bigEndian: bool, src: Uint8Array, dst: Uint8Array): i32 {
        const s = src.length > 0 ? src : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        const sel: u64 = (<u64>typeId) | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0);
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }
        const st = rawEncode(sel, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>src.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return st == 0 ? this.lastWritten : -(<i32>st);
    }

    decodeWire(typeId: u32, rmwBuffer: bool, src: Uint8Array, dst: Uint8Array): i32 {
        const s = src.length > 0 ? src : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        const sel: u64 = (<u64>typeId) | (rmwBuffer ? RMW_BUFFER_FLAG : 0);
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }
        const st = rawDecode(sel, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>src.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return st == 0 ? this.lastWritten : -(<i32>st);
    }

    feedbackSubmitIo(req: Uint8Array, dst: Uint8Array): IoResult {
        const s = req.length > 0 ? req : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        const st = rawFeedbackSubmit(this.capability, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>req.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return new IoResult(st, this.lastWritten);
    }

    feedbackSubmit(req: Uint8Array, dst: Uint8Array): i32 {
        const r = this.feedbackSubmitIo(req, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }

    feedbackTakeIo(req: Uint8Array, dst: Uint8Array): IoResult {
        const s = req.length > 0 ? req : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        const st = rawFeedbackTake(this.capability, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>req.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return new IoResult(st, this.lastWritten);
    }

    feedbackTake(req: Uint8Array, dst: Uint8Array): i32 {
        const r = this.feedbackTakeIo(req, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }

    commandSubmitIo(req: Uint8Array, dst: Uint8Array): IoResult {
        const s = req.length > 0 ? req : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        const st = rawCommandSubmit(this.capability, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>req.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return new IoResult(st, this.lastWritten);
    }

    commandSubmit(req: Uint8Array, dst: Uint8Array): i32 {
        const r = this.commandSubmitIo(req, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }

    commandResultIo(req: Uint8Array, dst: Uint8Array): IoResult {
        const s = req.length > 0 ? req : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        const st = rawCommandResult(this.capability, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>req.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return new IoResult(st, this.lastWritten);
    }

    commandResult(req: Uint8Array, dst: Uint8Array): i32 {
        const r = this.commandResultIo(req, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }

    decodeObservation(data: Uint8Array): ObservationRecord | null { return ObservationRecord.decode(data); }
    encodeObservation(rec: ObservationRecord, out: Uint8Array): i32 { return rec.encode(out); }
    submitCommandSeqIo(seq: u64, payload: Uint8Array, dst: Uint8Array): IoResult {
        const env = new Uint8Array(8 + payload.length);
        const n = DriverEnvelope.encodeCommand(seq, payload, env);
        if (n <= 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        return this.commandSubmitIo(env, dst);
    }
    submitFeedbackSeqIo(seq: u64, payload: Uint8Array, dst: Uint8Array): IoResult {
        const env = new Uint8Array(8 + payload.length);
        const n = DriverEnvelope.encodeCommand(seq, payload, env);
        if (n <= 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        return this.feedbackSubmitIo(env, dst);
    }
    submitCommandSeq(seq: u64, payload: Uint8Array, dst: Uint8Array): i32 {
        const r = this.submitCommandSeqIo(seq, payload, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
    submitFeedbackSeq(seq: u64, payload: Uint8Array, dst: Uint8Array): i32 {
        const r = this.submitFeedbackSeqIo(seq, payload, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
    encodeObservationWire(rec: ObservationRecord, typeId: u32, bigEndian: bool, dst: Uint8Array): i32 {
        const raw = new Uint8Array(rec.encodedSize());
        const n = rec.encode(raw);
        if (n <= 0) { this.lastStatus = 22; return -22; }
        return this.encodeWire(typeId, bigEndian, raw, dst);
    }
}

export const DOMAIN_DOF: i32 = 6;
export const DOMAIN_CONTROL_HZ: i32 = 500;
export const UR_MODE_POWER_OFF: i32 = 3;
export const UR_MODE_IDLE: i32 = 5;
export const UR_MODE_RUNNING: i32 = 7;
export const UR_SAFETY_NORMAL: i32 = 1;
export const UR_SAFETY_PROTECTIVE_STOP: i32 = 3;
export const UR_PROG_STOPPED: i32 = 0;
export const UR_PROG_PLAYING: i32 = 1;
export const UR_TOOL_VOLTAGE_24V: i32 = 24;

function readI32Le(b: Uint8Array, off: i32): i32 {
    const u: u32 = (<u32>b[off]) | ((<u32>b[off + 1]) << 8) | ((<u32>b[off + 2]) << 16) | ((<u32>b[off + 3]) << 24);
    return <i32>u;
}
function writeI32Le(b: Uint8Array, off: i32, v: i32): void {
    const u: u32 = <u32>v;
    b[off] = <u8>(u & 0xff); b[off + 1] = <u8>((u >> 8) & 0xff);
    b[off + 2] = <u8>((u >> 16) & 0xff); b[off + 3] = <u8>((u >> 24) & 0xff);
}

export class UrDashboardModeCmd {
    static readonly MAGIC: i32 = 1465000449;
    dashboardOpCode: i32 = 1;
    robotModeTarget: i32 = 7;
    safetyResetBit: i32 = 1;
    programSlotId: i32 = 12;
    speedSliderPct: i32 = 80;
    static sample(): UrDashboardModeCmd { return new UrDashboardModeCmd(); }
    validate(): bool {
        if (this.dashboardOpCode < 0 || this.dashboardOpCode > 8) return false;
        if (this.robotModeTarget < 0 || this.robotModeTarget > 8) return false;
        if (this.safetyResetBit < 0 || this.safetyResetBit > 1) return false;
        if (this.programSlotId < 0 || this.programSlotId > 1024) return false;
        if (this.speedSliderPct < 1 || this.speedSliderPct > 100) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, UrDashboardModeCmd.MAGIC);
        writeI32Le(out, 4, this.dashboardOpCode);
        writeI32Le(out, 8, this.robotModeTarget);
        writeI32Le(out, 12, this.safetyResetBit);
        writeI32Le(out, 16, this.programSlotId);
        writeI32Le(out, 20, this.speedSliderPct);
        return 24;
    }
    static decode(data: Uint8Array): UrDashboardModeCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != UrDashboardModeCmd.MAGIC) return null;
        const r = new UrDashboardModeCmd();
        r.dashboardOpCode = readI32Le(data, 4);
        r.robotModeTarget = readI32Le(data, 8);
        r.safetyResetBit = readI32Le(data, 12);
        r.programSlotId = readI32Le(data, 16);
        r.speedSliderPct = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class UrRtdeServoJCmd {
    static readonly MAGIC: i32 = 1465000450;
    axisIndex: i32 = 2;
    qDesMrad: i32 = 1570;
    dqDesMradS: i32 = 900;
    lookaheadMs: i32 = 100;
    gainP: i32 = 300;
    static sample(): UrRtdeServoJCmd { return new UrRtdeServoJCmd(); }
    validate(): bool {
        if (this.axisIndex < 0 || this.axisIndex > 5) return false;
        if (this.qDesMrad < -6283 || this.qDesMrad > 6283) return false;
        if (this.dqDesMradS < -3300 || this.dqDesMradS > 3300) return false;
        if (this.lookaheadMs < 30 || this.lookaheadMs > 200) return false;
        if (this.gainP < 100 || this.gainP > 2000) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, UrRtdeServoJCmd.MAGIC);
        writeI32Le(out, 4, this.axisIndex);
        writeI32Le(out, 8, this.qDesMrad);
        writeI32Le(out, 12, this.dqDesMradS);
        writeI32Le(out, 16, this.lookaheadMs);
        writeI32Le(out, 20, this.gainP);
        return 24;
    }
    static decode(data: Uint8Array): UrRtdeServoJCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != UrRtdeServoJCmd.MAGIC) return null;
        const r = new UrRtdeServoJCmd();
        r.axisIndex = readI32Le(data, 4);
        r.qDesMrad = readI32Le(data, 8);
        r.dqDesMradS = readI32Le(data, 12);
        r.lookaheadMs = readI32Le(data, 16);
        r.gainP = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class UrToolIoPayloadCmd {
    static readonly MAGIC: i32 = 1465000451;
    toolVoltageV: i32 = 24;
    doutPinIdx: i32 = 2;
    doutLevelBit: i32 = 1;
    payloadMassG: i32 = 1250;
    aoutPermille: i32 = 500;
    static sample(): UrToolIoPayloadCmd { return new UrToolIoPayloadCmd(); }
    validate(): bool {
        if (this.toolVoltageV < 0 || this.toolVoltageV > 24) return false;
        if (this.doutPinIdx < 0 || this.doutPinIdx > 17) return false;
        if (this.doutLevelBit < 0 || this.doutLevelBit > 1) return false;
        if (this.payloadMassG < 0 || this.payloadMassG > 20000) return false;
        if (this.aoutPermille < 0 || this.aoutPermille > 1000) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, UrToolIoPayloadCmd.MAGIC);
        writeI32Le(out, 4, this.toolVoltageV);
        writeI32Le(out, 8, this.doutPinIdx);
        writeI32Le(out, 12, this.doutLevelBit);
        writeI32Le(out, 16, this.payloadMassG);
        writeI32Le(out, 20, this.aoutPermille);
        return 24;
    }
    static decode(data: Uint8Array): UrToolIoPayloadCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != UrToolIoPayloadCmd.MAGIC) return null;
        const r = new UrToolIoPayloadCmd();
        r.toolVoltageV = readI32Le(data, 4);
        r.doutPinIdx = readI32Le(data, 8);
        r.doutLevelBit = readI32Le(data, 12);
        r.payloadMassG = readI32Le(data, 16);
        r.aoutPermille = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class UrRtdeReceiveTelemetry {
    static readonly MAGIC: i32 = 1465000452;
    robotModeCode: i32 = 7;
    safetyModeCode: i32 = 1;
    programRunning: i32 = 1;
    actualQMrad: i32 = 1569;
    speedScalingPct: i32 = 80;
    static sample(): UrRtdeReceiveTelemetry { return new UrRtdeReceiveTelemetry(); }
    validate(): bool {
        if (this.robotModeCode < 0 || this.robotModeCode > 8) return false;
        if (this.safetyModeCode < 1 || this.safetyModeCode > 11) return false;
        if (this.programRunning < 0 || this.programRunning > 1) return false;
        if (this.actualQMrad < -6283 || this.actualQMrad > 6283) return false;
        if (this.speedScalingPct < 0 || this.speedScalingPct > 100) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, UrRtdeReceiveTelemetry.MAGIC);
        writeI32Le(out, 4, this.robotModeCode);
        writeI32Le(out, 8, this.safetyModeCode);
        writeI32Le(out, 12, this.programRunning);
        writeI32Le(out, 16, this.actualQMrad);
        writeI32Le(out, 20, this.speedScalingPct);
        return 24;
    }
    static decode(data: Uint8Array): UrRtdeReceiveTelemetry | null {
        if (data.length != 24 || readI32Le(data, 0) != UrRtdeReceiveTelemetry.MAGIC) return null;
        const r = new UrRtdeReceiveTelemetry();
        r.robotModeCode = readI32Le(data, 4);
        r.safetyModeCode = readI32Le(data, 8);
        r.programRunning = readI32Le(data, 12);
        r.actualQMrad = readI32Le(data, 16);
        r.speedScalingPct = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class UrDashboardClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    powerOnAndReleaseBrakesIo(cmd: UrDashboardModeCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    powerOnAndReleaseBrakes(cmd: UrDashboardModeCmd, dst: Uint8Array): i32 {
        const r = this.powerOnAndReleaseBrakesIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class UrRtdeControlClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    sendRtdeServoJIo(cmd: UrRtdeServoJCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    sendRtdeServoJ(cmd: UrRtdeServoJCmd, dst: Uint8Array): i32 {
        const r = this.sendRtdeServoJIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class UrToolIoClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    setToolVoltageAndPayloadIo(cmd: UrToolIoPayloadCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    setToolVoltageAndPayload(cmd: UrToolIoPayloadCmd, dst: Uint8Array): i32 {
        const r = this.setToolVoltageAndPayloadIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class UrRtdeReceiveClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    readRtdeAndSafetyStatusIo(cmd: UrRtdeReceiveTelemetry, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitFeedbackSeqIo(seq, wire, dst);
    }
    readRtdeAndSafetyStatus(cmd: UrRtdeReceiveTelemetry, dst: Uint8Array): i32 {
        const r = this.readRtdeAndSafetyStatusIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export const MUJOCO_SUBMIT_BYTES: i32 = 288;
export const MUJOCO_RESULT_BYTES: i32 = 40;
export const MUJOCO_STATUS_OUT_OF_RANGE: u64 = 13;
export const MUJOCO_NQ: i32 = 6;
export const MUJOCO_NV: i32 = 6;
export const MUJOCO_NU: i32 = 6;
export const MUJOCO_DIRECT_STEPS: i32 = 128;
function nativeMethodChunk(idx: i32): string {
    if (idx == 0) return ",RTDEControlInterface::moveJ,RTDEControlInterface::moveL,RTDEControlInterface::servoJ,RTDEControlInterface::speedJ,RTDEControlInterface::stopJ,RTDEControlInterface::setPayload,RTDEControlInterface::zeroFtSensor,RTDEReceiveInterface::getActualQ,RTDEReceiveInterface::getRobotMode,RTDEReceiveInterface::getSafetyMode,DashboardClient::powerOn,DashboardClient::brakeRelease,DashboardClient::play,DashboardClient::stop,DashboardClient::unlockProtectiveStop,RTDEIOInterface::setStandardDigitalOut,";
    return "";
}
function nativeGroupChunk(idx: i32): string {
    if (idx == 0) return ",ur_dashboard_msgs,ur_msgs,";
    return "";
}
export function hasNativeMethod(name: string): bool {
    if (name.length == 0 || name.indexOf(",") >= 0) return false;
    const needle = "," + name + ",";
    for (let i: i32 = 0; i < 1; i++) { if (nativeMethodChunk(i).indexOf(needle) >= 0) return true; }
    return false;
}
export function hasNativeGroup(name: string): bool {
    if (name.length == 0 || name.indexOf(",") >= 0) return false;
    const needle = "," + name + ",";
    for (let i: i32 = 0; i < 1; i++) { if (nativeGroupChunk(i).indexOf(needle) >= 0) return true; }
    return false;
}
const MUJOCO_SUBMIT_TEMPLATE_288: StaticArray<u8> = [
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
function writeU64Le(b: Uint8Array, off: i32, v: u64): void {
    for (let i: i32 = 0; i < 8; i++) b[off + i] = <u8>((v >> (<u64>(i * 8))) & 0xff);
}
function readU64Le(b: Uint8Array, off: i32): u64 {
    let r: u64 = 0;
    for (let i: i32 = 0; i < 8; i++) r |= (<u64>b[off + i]) << (<u64>(i * 8));
    return r;
}
export class MujocoDriverResult {
    remoteStatus: u64;
    bodyLen: u64;
    echoedSeq: u64;
    constructor(remoteStatus: u64, bodyLen: u64, echoedSeq: u64) {
        this.remoteStatus = remoteStatus; this.bodyLen = bodyLen; this.echoedSeq = echoedSeq;
    }
}
export function mujocoAdmitTargetMrad(angleMrad: i32): bool {
    return angleMrad >= -1000 && angleMrad <= 1000;
}
export function mujocoComputePdMilli(targetMrad: i32, qposMrad: i32, qvelMradS: i32): i32 {
    const diff: i64 = <i64>targetMrad - <i64>qposMrad;
    const num: i64 = (<i64>2000) * diff - (<i64>100) * <i64>qvelMradS;
    const q: i64 = num / (<i64>1000);
    if (q > 1000) return 1000;
    if (q < -1000) return -1000;
    return <i32>q;
}
export function mujocoEncodeDriverSubmit(seq: u64, deadlineNs: u64, angleMrad: i32, out: Uint8Array): i32 {
    if (out.length < 288 || !mujocoAdmitTargetMrad(angleMrad)) return -1;
    for (let i: i32 = 0; i < 288; i++) out[i] = unchecked(MUJOCO_SUBMIT_TEMPLATE_288[i]);
    writeU64Le(out, 0, seq);
    writeU64Le(out, 8, deadlineNs);
    writeU64Le(out, 32, seq);
    const bits: u64 = reinterpret<u64>((<f64>angleMrad) / 1000.0);
    writeU64Le(out, 256, bits);
    writeU64Le(out, 280, deadlineNs);
    return 288;
}
export function mujocoDecodeDriverResult(frame: Uint8Array): MujocoDriverResult | null {
    if (frame.length < 24) return null;
    return new MujocoDriverResult(readU64Le(frame, 0), readU64Le(frame, 8), readU64Le(frame, 16));
}
