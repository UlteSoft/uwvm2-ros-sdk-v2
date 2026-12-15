//! Complete universal_robots Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.

pub const EXTENSION_MODULE: &str = "uwvm_ros_v2.platform_extension.universal_robots.v1";
pub const DEFAULT_VERSION: u32 = 459520u32;
pub const DEFAULT_PROFILE_ID: u32 = 3501097133u32;
pub const HAS_PROFILE: bool = true;
pub const HAS_RT: bool = false;
pub const BIG_ENDIAN_CDR_FLAG: u64 = 1u64 << 32;
pub const RMW_BUFFER_FLAG: u64 = 1u64 << 33;
pub const WIRE_TYPE_COUNT: usize = 3;
pub const PROFILE_COUNT: usize = 1;
pub const OFFICIAL_RECORD_COUNT: usize = 96;
pub const OFFICIAL_CONSTANT_COUNT: usize = 114;
pub const ROUTE_COUNT: usize = 3;
pub const ROUTE_SAMPLE_COUNT: usize = 3;
pub const FEEDBACK_ROUTE_COUNT: usize = 1;
pub const COMMAND_ROUTE_COUNT: usize = 2;
pub const RT_OP_COUNT: usize = 0;
pub const NATIVE_METHOD_COUNT: usize = 16;

pub mod profiles {
    //! Pinned driver profile identifiers for this platform.
    pub const PROFILE_UR_ROS2_7_3_0: u32 = 3501097133u32;
}

pub mod wire_types {
    //! Pinned ROS / vendor wire type identifiers for this platform.
    pub const WIRE_TYPE_UR_DASHBOARD_MSGS_SAFETYSTATUS: u32 = 1u32;
    pub const WIRE_TYPE_UR_DASHBOARD_MSGS_ROBOTMODE: u32 = 2u32;
    pub const WIRE_TYPE_UR_DASHBOARD_MSGS_PROGRAMSTATE: u32 = 3u32;
}

pub mod official_constants {
    //! All official IDL / SDK constants registered for this platform.
    pub const CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_MANUAL: &str = "MANUAL";
    pub const CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_AUTOMATIC: &str = "AUTOMATIC";
    pub const CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_DRAFT: &str = "DRAFT";
    pub const CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_FINAL: &str = "FINAL";
    pub const CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_STOPPED: &str = "STOPPED";
    pub const CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PLAYING: &str = "PLAYING";
    pub const CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PAUSED: &str = "PAUSED";
    pub const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_NO_CONTROLLER: i32 = -1i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_DISCONNECTED: i32 = 0i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_CONFIRM_SAFETY: i32 = 1i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BOOTING: i32 = 2i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_OFF: i32 = 3i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_ON: i32 = 4i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_IDLE: i32 = 5i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BACKDRIVE: i32 = 6i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_RUNNING: i32 = 7i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_UPDATING_FIRMWARE: i32 = 8i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_NORMAL: i32 = 1i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_REDUCED: i32 = 2i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_PROTECTIVE_STOP: i32 = 3i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_RECOVERY: i32 = 4i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SAFEGUARD_STOP: i32 = 5i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_EMERGENCY_STOP: i32 = 6i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_ROBOT_EMERGENCY_STOP: i32 = 7i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VIOLATION: i32 = 8i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_FAULT: i32 = 9i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VALIDATE_JOINT_ID: i32 = 10i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_UNDEFINED_SAFETY_MODE: i32 = 11i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_AUTOMATIC_MODE_SAFEGUARD_STOP: i32 = 12i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_THREE_POSITION_ENABLING_STOP: i32 = 13i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_NORMAL: i32 = 1i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_REDUCED: i32 = 2i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROTECTIVE_STOP: i32 = 3i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_RECOVERY: i32 = 4i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFEGUARD_STOP: i32 = 5i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_EMERGENCY_STOP: i32 = 6i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_ROBOT_EMERGENCY_STOP: i32 = 7i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VIOLATION: i32 = 8i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_FAULT: i32 = 9i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VALIDATE_JOINT_ID: i32 = 10i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_UNDEFINED_SAFETY_MODE: i32 = 11i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_AUTOMATIC_MODE_SAFEGUARD_STOP: i32 = 12i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_THREE_POSITION_ENABLING_STOP: i32 = 13i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_TP_THREE_POSITION_ENABLING_STOP: i32 = 14i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_EMERGENCY_STOP: i32 = 15i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_SAFEGUARD_STOP: i32 = 16i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_WAITING_FOR_PARAMETERS: i32 = 17i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_AUTOMATIC_MODE_SAFEGUARD_STOP: i32 = 18i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_SAFEGUARD_STOP: i32 = 19i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_EMERGENCY_STOP: i32 = 20i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFETY_API_SAFEGUARD_STOP: i32 = 22i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IO_PLANE_STOP: i32 = 23i32;
    pub const CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_PROGRAMMER: &str = "PROGRAMMER";
    pub const CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_OPERATOR: &str = "OPERATOR";
    pub const CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_NONE: &str = "NONE";
    pub const CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_LOCKED: &str = "LOCKED";
    pub const CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_RESTRICTED: &str = "RESTRICTED";
    pub const CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_CONTROLLER: &str = "controller";
    pub const CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SOFTWARE: &str = "software";
    pub const CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SYSTEM: &str = "system";
    pub const CONST_UR_MSGS_MSG_ANALOG_CURRENT: i32 = 0i32;
    pub const CONST_UR_MSGS_MSG_ANALOG_VOLTAGE: i32 = 1i32;
    pub const CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_CURRENT: i32 = 0i32;
    pub const CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_VOLTAGE: i32 = 1i32;
    pub const CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_BOOTLOADER_MODE: i32 = 249i32;
    pub const CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_RUNNING_MODE: i32 = 253i32;
    pub const CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_IDLE_MODE: i32 = 255i32;
    pub const CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_TO_ORIGIN: i32 = 1i32;
    pub const CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_NO_TRANSFORM: i32 = 2i32;
    pub const CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_VELOCITY_TO_X_Y: i32 = 3i32;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT0: i32 = 0i32;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT1: i32 = 1i32;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT0: i32 = 0i32;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT1: i32 = 1i32;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT2: i32 = 2i32;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT3: i32 = 3i32;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT4: i32 = 4i32;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT5: i32 = 5i32;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT6: i32 = 6i32;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT7: i32 = 7i32;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT0: i32 = 8i32;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT1: i32 = 9i32;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT2: i32 = 10i32;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT3: i32 = 11i32;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT4: i32 = 12i32;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT5: i32 = 13i32;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT6: i32 = 14i32;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT7: i32 = 15i32;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT0: i32 = 16i32;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT1: i32 = 17i32;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT0: i32 = 18i32;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT1: i32 = 19i32;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT2: i32 = 20i32;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT3: i32 = 21i32;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_DIGITAL_OUT: i32 = 1i32;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_FLAG: i32 = 2i32;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_ANALOG_OUT: i32 = 3i32;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE: i32 = 4i32;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE_T2: i32 = 5i32;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_OFF: i32 = 0i32;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_ON: i32 = 1i32;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_0V: i32 = 0i32;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_12V: i32 = 12i32;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_24V: i32 = 24i32;
    pub const CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_48V: i32 = 48i32;
    pub const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_GOAL_TOOL_CONTACT: i32 = 0i32;
    pub const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_SUCCESSFUL: i32 = 0i32;
    pub const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_GOAL: i32 = -1i32;
    pub const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_JOINTS: i32 = -2i32;
    pub const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_OLD_HEADER_TIMESTAMP: i32 = -3i32;
    pub const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_PATH_TOLERANCE_VIOLATED: i32 = -4i32;
    pub const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_GOAL_TOLERANCE_VIOLATED: i32 = -5i32;
    pub const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_TRIGGERED: i32 = 0i32;
    pub const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_NOT_TRIGGERED: i32 = 1i32;
}

const OFFICIAL_RECORD_CHUNKS: &[&str] = &[
    ",ur_dashboard_msgs/msg/OperationalMode,ur_dashboard_msgs/msg/ProgramInformation,ur_dashboard_msgs/msg/ProgramState,ur_dashboard_msgs/msg/RobotMode,ur_dashboard_msgs/msg/SafetyMode,ur_dashboard_msgs/msg/SafetyStatus,ur_dashboard_msgs/msg/UserRole,ur_dashboard_msgs/msg/VersionInformation,ur_dashboard_msgs/srv/AddToLog_Request,ur_dashboard_msgs/srv/AddToLog_Response,ur_dashboard_msgs/srv/DownloadProgram_Request,ur_dashboard_msgs/srv/DownloadProgram_Response,ur_dashboard_msgs/srv/DownloadSupportFile_Request,ur_dashboard_msgs/srv/DownloadSupportFile_Response,ur_dashboard_msgs/srv/GenerateFlightReport_Request,ur_dashboard_msgs/srv/GenerateFlightReport_Response,ur_dashboard_msgs/srv/GenerateSupportFile_Request,ur_dashboard_msgs/srv/GenerateSupportFile_Response,ur_dashboard_msgs/srv/GetLoadedProgram_Request,ur_dashboard_msgs/srv/GetLoadedProgram_Response,ur_dashboard_msgs/srv/GetOperationalMode_Request,ur_dashboard_msgs/srv/GetOperationalMode_Response,ur_dashboard_msgs/srv/GetPolyScopeVersion_Request,ur_dashboard_msgs/srv/GetPolyScopeVersion_Response,ur_dashboard_msgs/srv/GetProgramState_Request,ur_dashboard_msgs/srv/GetProgramState_Response,ur_dashboard_msgs/srv/GetPrograms_Request,ur_dashboard_msgs/srv/GetPrograms_Response,ur_dashboard_msgs/srv/GetRobotMode_Request,ur_dashboard_msgs/srv/GetRobotMode_Response,ur_dashboard_msgs/srv/GetRobotModel_Request,ur_dashboard_msgs/srv/GetRobotModel_Response,ur_dashboard_msgs/srv/GetSafetyMode_Request,ur_dashboard_msgs/srv/GetSafetyMode_Response,ur_dashboard_msgs/srv/GetSafetyStatus_Request,ur_dashboard_msgs/srv/GetSafetyStatus_Response,ur_dashboard_msgs/srv/GetSerialNumber_Request,ur_dashboard_msgs/srv/GetSerialNumber_Response,ur_dashboard_msgs/srv/GetUserRole_Request,ur_dashboard_msgs/srv/GetUserRole_Response,",
    ",ur_dashboard_msgs/srv/IsInRemoteControl_Request,ur_dashboard_msgs/srv/IsInRemoteControl_Response,ur_dashboard_msgs/srv/IsProgramRunning_Request,ur_dashboard_msgs/srv/IsProgramRunning_Response,ur_dashboard_msgs/srv/IsProgramSaved_Request,ur_dashboard_msgs/srv/IsProgramSaved_Response,ur_dashboard_msgs/srv/Load_Request,ur_dashboard_msgs/srv/Load_Response,ur_dashboard_msgs/srv/Popup_Request,ur_dashboard_msgs/srv/Popup_Response,ur_dashboard_msgs/srv/RawRequest_Request,ur_dashboard_msgs/srv/RawRequest_Response,ur_dashboard_msgs/srv/SetOperationalMode_Request,ur_dashboard_msgs/srv/SetOperationalMode_Response,ur_dashboard_msgs/srv/SetUserRole_Request,ur_dashboard_msgs/srv/SetUserRole_Response,ur_dashboard_msgs/srv/UploadProgram_Request,ur_dashboard_msgs/srv/UploadProgram_Response,ur_dashboard_msgs/action/SetMode_Goal,ur_dashboard_msgs/action/SetMode_Result,ur_dashboard_msgs/action/SetMode_Feedback,ur_msgs/msg/Analog,ur_msgs/msg/Digital,ur_msgs/msg/FrictionModelParameters,ur_msgs/msg/IOStates,ur_msgs/msg/MasterboardDataMsg,ur_msgs/msg/RobotModeDataMsg,ur_msgs/msg/RobotStateRTMsg,ur_msgs/msg/ToolDataMsg,ur_msgs/msg/ToolDataT1Msg,ur_msgs/msg/ToolDataT2Msg,ur_msgs/srv/GetRobotSoftwareVersion_Request,ur_msgs/srv/GetRobotSoftwareVersion_Response,ur_msgs/srv/SetAnalogOutput_Request,ur_msgs/srv/SetAnalogOutput_Response,ur_msgs/srv/SetForceMode_Request,ur_msgs/srv/SetForceMode_Response,ur_msgs/srv/SetFrictionModelParameters_Request,ur_msgs/srv/SetFrictionModelParameters_Response,ur_msgs/srv/SetGravity_Request,ur_msgs/srv/SetGravity_Response,ur_msgs/srv/SetIO_Request,ur_msgs/srv/SetIO_Response,ur_msgs/srv/SetPayload_Request,ur_msgs/srv/SetPayload_Response,ur_msgs/srv/SetSpeedSliderFraction_Request,ur_msgs/srv/SetSpeedSliderFraction_Response,",
    ",ur_msgs/action/FollowJointTrajectoryUntil_Goal,ur_msgs/action/FollowJointTrajectoryUntil_Result,ur_msgs/action/FollowJointTrajectoryUntil_Feedback,ur_msgs/action/SendScript_Goal,ur_msgs/action/SendScript_Result,ur_msgs/action/SendScript_Feedback,ur_msgs/action/ToolContact_Goal,ur_msgs/action/ToolContact_Result,ur_msgs/action/ToolContact_Feedback,",
];
const ROUTE_CHUNKS: &[&str] = &[
    ",/universal_robots/read,/universal_robots/call,/universal_robots/publish,",
];
const FEEDBACK_ROUTE_CHUNKS: &[&str] = &[
    ",/universal_robots/read,",
];
const COMMAND_ROUTE_CHUNKS: &[&str] = &[
    ",/universal_robots/call,/universal_robots/publish,",
];

fn chunk_contains(chunks: &[&str], name: &str) -> bool {
    let nb = name.as_bytes();
    if nb.is_empty() || nb.contains(&b',') { return false; }
    for &chunk in chunks {
        let cb = chunk.as_bytes();
        if cb.len() < nb.len() + 2 { continue; }
        let limit = cb.len() - nb.len() - 1;
        let mut pos = 0usize;
        while pos < limit {
            let Some(rel) = cb[pos..limit].iter().position(|&b| b == b',') else { break; };
            let idx = pos + rel;
            if &cb[idx + 1..idx + 1 + nb.len()] == nb && cb[idx + 1 + nb.len()] == b',' {
                return true;
            }
            pos = idx + 1;
        }
    }
    false
}

pub fn has_official_record(name: &str) -> bool { chunk_contains(OFFICIAL_RECORD_CHUNKS, name) }
pub fn has_route(endpoint: &str) -> bool { chunk_contains(ROUTE_CHUNKS, endpoint) }
pub fn route_role(endpoint: &str) -> Option<&'static str> {
    if chunk_contains(FEEDBACK_ROUTE_CHUNKS, endpoint) { return Some("feedback"); }
    if chunk_contains(COMMAND_ROUTE_CHUNKS, endpoint) { return Some("command"); }
    None
}
pub fn agp_page_count(total_len: u64, page_cap: u32) -> u64 {
    if total_len == 0 || page_cap == 0 { return 0; }
    let cap = page_cap as u64;
    (total_len - 1) / cap + 1
}

pub fn rt_op_name(type_id: u32) -> Option<&'static str> {
    let _ = type_id; None
}

/// AGP\1 24-byte attachment paging frame: [AGP\1 | flags_u32 | total_len_u64 | page_offset_u32 | page_len_u32 | payload].
#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct AgpPage<'a> {
    pub flags: u32,
    pub total_len: u64,
    pub page_offset: u32,
    pub page_len: u32,
    pub payload: &'a [u8],
}

impl<'a> AgpPage<'a> {
    pub const HEADER_LEN: usize = 24;
    pub const MAGIC: [u8; 4] = [0x41, 0x47, 0x50, 0x01];

    pub fn encode(flags: u32, total_len: u64, page_offset: u32, payload: &[u8], out: &mut [u8]) -> Option<usize> {
        let plen_u64 = payload.len() as u64;
        if plen_u64 > (u32::MAX as u64) { return None; }
        let end = (page_offset as u64).checked_add(plen_u64)?;
        if end > total_len { return None; }
        let need = 24usize.checked_add(payload.len())?;
        if out.len() < need { return None; }
        out[0..4].copy_from_slice(&Self::MAGIC);
        out[4..8].copy_from_slice(&flags.to_le_bytes());
        out[8..16].copy_from_slice(&total_len.to_le_bytes());
        out[16..20].copy_from_slice(&page_offset.to_le_bytes());
        out[20..24].copy_from_slice(&(payload.len() as u32).to_le_bytes());
        out[24..need].copy_from_slice(payload);
        Some(need)
    }

    pub fn decode(frame: &'a [u8]) -> Option<Self> {
        if frame.len() < 24 || frame[0..4] != Self::MAGIC { return None; }
        let flags = u32::from_le_bytes(frame[4..8].try_into().ok()?);
        let total_len = u64::from_le_bytes(frame[8..16].try_into().ok()?);
        let page_offset = u32::from_le_bytes(frame[16..20].try_into().ok()?);
        let page_len = u32::from_le_bytes(frame[20..24].try_into().ok()?);
        if 24u64.checked_add(page_len as u64)? != (frame.len() as u64) { return None; }
        if (page_offset as u64).checked_add(page_len as u64)? > total_len { return None; }
        Some(Self { flags, total_len, page_offset, page_len, payload: &frame[24..] })
    }
}

pub mod raw {
    //! Raw Wasm host imports for module `uwvm_ros_v2.platform_extension.universal_robots.v1`.
    #[link(wasm_import_module = "uwvm_ros_v2.platform_extension.universal_robots.v1")]
    extern "C" {
        pub fn version() -> u32;
        pub fn profile() -> u32;
        #[link_name = "wire.decode"]
        pub fn decode(type_id: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64) -> u32;
        #[link_name = "wire.encode"]
        pub fn encode(type_and_order: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64) -> u32;
        #[link_name = "feedback.submit"]
        pub fn feedback_submit(cap: u64, memory: u32, req: u64, size: u64, out: u64, cap_out: u64, written: u64) -> u32;
        #[link_name = "feedback.take"]
        pub fn feedback_take(cap: u64, memory: u32, req: u64, size: u64, out: u64, cap_out: u64, written: u64) -> u32;
        #[link_name = "command.submit"]
        pub fn command_submit(cap: u64, memory: u32, req: u64, size: u64, out: u64, cap_out: u64, written: u64) -> u32;
        #[link_name = "command.result"]
        pub fn command_result(cap: u64, memory: u32, req: u64, size: u64, out: u64, cap_out: u64, written: u64) -> u32;
    }
}

/// Canonical sample wire frame for offline verification.
pub const SAMPLE_FRAME: [u8; 5] = [
    0x00, 0x01, 0x00, 0x00, 0x03
];

#[derive(Debug, Copy, Clone, PartialEq)]
pub struct ObservationRecord {
    wire: [u8; 8],
    positions: [usize; 1],
    wire_len: usize,
    pub status: i8,
}

impl ObservationRecord {
    pub const SAMPLE_LEN: usize = 5;

    pub const fn sample() -> Self {
        Self {
            wire: [0; 8], wire_len: 0, positions: [0; 1],
            status: 3i8,
        }
    }

    pub fn decode(data: &[u8]) -> Option<Self> {
        const REQS: [(usize, usize); 1] = [
            (0, 0),
        ];
        let mut bits = [0u64; 1];
        let mut positions = [0usize; 1];
        let mut wire = [0u8; 8];
        wire.get_mut(..data.len())?.copy_from_slice(data);
        if !super::project_batch_obs(data, &REQS, &mut bits, &mut positions) { return None; }
        Some(Self {
            wire, positions, wire_len: data.len(),
            status: bits[0] as i8,
        })
    }

    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        let frame = if self.wire_len == 0 { &SAMPLE_FRAME[..] } else { &self.wire[..self.wire_len] };
        out.get_mut(..frame.len())?.copy_from_slice(frame);
        let at0 = if self.wire_len == 0 { 4 } else { self.positions[0] };
        out[at0..at0 + 1].copy_from_slice(&self.status.to_le_bytes());
        Some(frame.len())
    }
}

pub struct DriverEnvelope;

impl DriverEnvelope {
    pub fn encode_command(sequence: u64, payload: &[u8], out: &mut [u8]) -> Option<usize> {
        let need = 8usize.checked_add(payload.len())?;
        if out.len() < need { return None; }
        out[..8].copy_from_slice(&sequence.to_le_bytes());
        out[8..need].copy_from_slice(payload);
        Some(need)
    }

    pub fn decode_feedback(frame: &[u8]) -> Option<(u64, &[u8])> {
        if frame.len() < 8 { return None; }
        let seq = u64::from_le_bytes(frame[..8].try_into().ok()?);
        Some((seq, &frame[8..]))
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct IoResult {
    pub status: u32,
    pub written: usize,
}

#[derive(Debug, Copy, Clone)]
pub struct RobotClient {
    pub memory_index: u32,
    pub capability: u64,
}

impl RobotClient {
    pub const fn new(memory_index: u32, capability: u64) -> Self {
        Self { memory_index, capability }
    }

    pub fn version(&self) -> u32 {
        unsafe { raw::version() }
    }

    pub fn profile(&self) -> u32 {
        unsafe { raw::profile() }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn encode_wire_at(&self, selector: u64, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::encode(selector, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn decode_wire_at(&self, selector: u64, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::decode(selector, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn feedback_submit_at(&self, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::feedback_submit(self.capability, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn feedback_take_at(&self, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::feedback_take(self.capability, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn command_submit_at(&self, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::command_submit(self.capability, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn command_result_at(&self, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::command_result(self.capability, self.memory_index, src, size, dst, capacity, written) }
    }

    #[inline(always)]
    fn io_addrs(src: &[u8], dst: &mut [u8], dummy: &mut [u8; 1]) -> (u64, u64, u64, u64) {
        let s_ptr = if src.is_empty() { dummy.as_ptr() } else { src.as_ptr() };
        let d_ptr = if dst.is_empty() { dummy.as_mut_ptr() } else { dst.as_mut_ptr() };
        (s_ptr as usize as u64, src.len() as u64, d_ptr as usize as u64, dst.len() as u64)
    }

    pub fn encode_wire(&self, type_id: u32, big_endian: bool, src: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(src, dst, &mut dummy);
        let sel = (type_id as u64) | if big_endian { BIG_ENDIAN_CDR_FLAG } else { 0 };
        if self.memory_index != 0 { return Err(22); }
        let st = unsafe { raw::encode(sel, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        if st == 0 { Ok(written as usize) } else { Err(st) }
    }

    pub fn decode_wire(&self, type_id: u32, rmw_buffer: bool, src: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(src, dst, &mut dummy);
        let sel = (type_id as u64) | if rmw_buffer { RMW_BUFFER_FLAG } else { 0 };
        if self.memory_index != 0 { return Err(22); }
        let st = unsafe { raw::decode(sel, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        if st == 0 { Ok(written as usize) } else { Err(st) }
    }

    pub fn feedback_submit_io(&self, req: &[u8], dst: &mut [u8]) -> IoResult {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(req, dst, &mut dummy);
        if self.memory_index != 0 { return IoResult { status: 22, written: 0 }; }
        let st = unsafe { raw::feedback_submit(self.capability, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        IoResult { status: st, written: written as usize }
    }

    pub fn feedback_submit(&self, req: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.feedback_submit_io(req, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn feedback_take_io(&self, req: &[u8], dst: &mut [u8]) -> IoResult {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(req, dst, &mut dummy);
        if self.memory_index != 0 { return IoResult { status: 22, written: 0 }; }
        let st = unsafe { raw::feedback_take(self.capability, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        IoResult { status: st, written: written as usize }
    }

    pub fn feedback_take(&self, req: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.feedback_take_io(req, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn command_submit_io(&self, req: &[u8], dst: &mut [u8]) -> IoResult {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(req, dst, &mut dummy);
        if self.memory_index != 0 { return IoResult { status: 22, written: 0 }; }
        let st = unsafe { raw::command_submit(self.capability, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        IoResult { status: st, written: written as usize }
    }

    pub fn command_submit(&self, req: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.command_submit_io(req, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn command_result_io(&self, req: &[u8], dst: &mut [u8]) -> IoResult {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(req, dst, &mut dummy);
        if self.memory_index != 0 { return IoResult { status: 22, written: 0 }; }
        let st = unsafe { raw::command_result(self.capability, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        IoResult { status: st, written: written as usize }
    }

    pub fn command_result(&self, req: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.command_result_io(req, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn submit_command_seq_io(&self, seq: u64, payload: &[u8], dst: &mut [u8]) -> IoResult {
        let mut env = [0u8; 520];
        let Some(n) = DriverEnvelope::encode_command(seq, payload, &mut env) else { return IoResult { status: 22, written: 0 }; };
        self.command_submit_io(&env[..n], dst)
    }

    pub fn submit_feedback_seq_io(&self, seq: u64, payload: &[u8], dst: &mut [u8]) -> IoResult {
        let mut env = [0u8; 520];
        let Some(n) = DriverEnvelope::encode_command(seq, payload, &mut env) else { return IoResult { status: 22, written: 0 }; };
        self.feedback_submit_io(&env[..n], dst)
    }

    pub fn submit_command_seq(&self, seq: u64, payload: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.submit_command_seq_io(seq, payload, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn submit_feedback_seq(&self, seq: u64, payload: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.submit_feedback_seq_io(seq, payload, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn encode_observation_wire(&self, rec: &ObservationRecord, type_id: u32, big_endian: bool, dst: &mut [u8]) -> Result<usize, u32> {
        let mut raw = [0u8; 8];
        let n = rec.encode(&mut raw).ok_or(22u32)?;
        self.encode_wire(type_id, big_endian, &raw[..n], dst)
    }

    pub fn decode_observation(&self, data: &[u8]) -> Option<ObservationRecord> {
        ObservationRecord::decode(data)
    }

    pub fn encode_observation(&self, rec: &ObservationRecord, out: &mut [u8]) -> Option<usize> {
        rec.encode(out)
    }
}

pub const DOMAIN_DOF: usize = 6;
pub const DOMAIN_CONTROL_HZ: u32 = 500u32;
pub const UR_MODE_POWER_OFF: i32 = 3;
pub const UR_MODE_IDLE: i32 = 5;
pub const UR_MODE_RUNNING: i32 = 7;
pub const UR_SAFETY_NORMAL: i32 = 1;
pub const UR_SAFETY_PROTECTIVE_STOP: i32 = 3;
pub const UR_PROG_STOPPED: i32 = 0;
pub const UR_PROG_PLAYING: i32 = 1;
pub const UR_TOOL_VOLTAGE_24V: i32 = 24;

#[inline]
fn wros_read_i32_le(b: &[u8], off: usize) -> i32 {
    i32::from_le_bytes([b[off], b[off + 1], b[off + 2], b[off + 3]])
}
#[inline]
fn wros_write_i32_le(b: &mut [u8], off: usize, v: i32) {
    b[off..off + 4].copy_from_slice(&v.to_le_bytes());
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct UrDashboardModeCmd {
    pub dashboard_op_code: i32,
    pub robot_mode_target: i32,
    pub safety_reset_bit: i32,
    pub program_slot_id: i32,
    pub speed_slider_pct: i32,
}
impl UrDashboardModeCmd {
    pub const MAGIC: i32 = 1465000449;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            dashboard_op_code: 1,
            robot_mode_target: 7,
            safety_reset_bit: 1,
            program_slot_id: 12,
            speed_slider_pct: 80,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            dashboard_op_code: 77,
            robot_mode_target: 7,
            safety_reset_bit: 1,
            program_slot_id: 12,
            speed_slider_pct: 80,
        }
    }
    pub fn validate(&self) -> bool {
        if self.dashboard_op_code < 0 || self.dashboard_op_code > 8 { return false; }
        if self.robot_mode_target < 0 || self.robot_mode_target > 8 { return false; }
        if self.safety_reset_bit < 0 || self.safety_reset_bit > 1 { return false; }
        if self.program_slot_id < 0 || self.program_slot_id > 1024 { return false; }
        if self.speed_slider_pct < 1 || self.speed_slider_pct > 100 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.dashboard_op_code);
        wros_write_i32_le(out, 8, self.robot_mode_target);
        wros_write_i32_le(out, 12, self.safety_reset_bit);
        wros_write_i32_le(out, 16, self.program_slot_id);
        wros_write_i32_le(out, 20, self.speed_slider_pct);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            dashboard_op_code: wros_read_i32_le(data, 4),
            robot_mode_target: wros_read_i32_le(data, 8),
            safety_reset_bit: wros_read_i32_le(data, 12),
            program_slot_id: wros_read_i32_le(data, 16),
            speed_slider_pct: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct UrRtdeServoJCmd {
    pub axis_index: i32,
    pub q_des_mrad: i32,
    pub dq_des_mrad_s: i32,
    pub lookahead_ms: i32,
    pub gain_p: i32,
}
impl UrRtdeServoJCmd {
    pub const MAGIC: i32 = 1465000450;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            axis_index: 2,
            q_des_mrad: 1570,
            dq_des_mrad_s: 900,
            lookahead_ms: 100,
            gain_p: 300,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            axis_index: 12,
            q_des_mrad: 1570,
            dq_des_mrad_s: 900,
            lookahead_ms: 100,
            gain_p: 300,
        }
    }
    pub fn validate(&self) -> bool {
        if self.axis_index < 0 || self.axis_index > 5 { return false; }
        if self.q_des_mrad < -6283 || self.q_des_mrad > 6283 { return false; }
        if self.dq_des_mrad_s < -3300 || self.dq_des_mrad_s > 3300 { return false; }
        if self.lookahead_ms < 30 || self.lookahead_ms > 200 { return false; }
        if self.gain_p < 100 || self.gain_p > 2000 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.axis_index);
        wros_write_i32_le(out, 8, self.q_des_mrad);
        wros_write_i32_le(out, 12, self.dq_des_mrad_s);
        wros_write_i32_le(out, 16, self.lookahead_ms);
        wros_write_i32_le(out, 20, self.gain_p);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            axis_index: wros_read_i32_le(data, 4),
            q_des_mrad: wros_read_i32_le(data, 8),
            dq_des_mrad_s: wros_read_i32_le(data, 12),
            lookahead_ms: wros_read_i32_le(data, 16),
            gain_p: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct UrToolIoPayloadCmd {
    pub tool_voltage_v: i32,
    pub dout_pin_idx: i32,
    pub dout_level_bit: i32,
    pub payload_mass_g: i32,
    pub aout_permille: i32,
}
impl UrToolIoPayloadCmd {
    pub const MAGIC: i32 = 1465000451;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            tool_voltage_v: 24,
            dout_pin_idx: 2,
            dout_level_bit: 1,
            payload_mass_g: 1250,
            aout_permille: 500,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            tool_voltage_v: 60,
            dout_pin_idx: 2,
            dout_level_bit: 1,
            payload_mass_g: 1250,
            aout_permille: 500,
        }
    }
    pub fn validate(&self) -> bool {
        if self.tool_voltage_v < 0 || self.tool_voltage_v > 24 { return false; }
        if self.dout_pin_idx < 0 || self.dout_pin_idx > 17 { return false; }
        if self.dout_level_bit < 0 || self.dout_level_bit > 1 { return false; }
        if self.payload_mass_g < 0 || self.payload_mass_g > 20000 { return false; }
        if self.aout_permille < 0 || self.aout_permille > 1000 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.tool_voltage_v);
        wros_write_i32_le(out, 8, self.dout_pin_idx);
        wros_write_i32_le(out, 12, self.dout_level_bit);
        wros_write_i32_le(out, 16, self.payload_mass_g);
        wros_write_i32_le(out, 20, self.aout_permille);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            tool_voltage_v: wros_read_i32_le(data, 4),
            dout_pin_idx: wros_read_i32_le(data, 8),
            dout_level_bit: wros_read_i32_le(data, 12),
            payload_mass_g: wros_read_i32_le(data, 16),
            aout_permille: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct UrRtdeReceiveTelemetry {
    pub robot_mode_code: i32,
    pub safety_mode_code: i32,
    pub program_running: i32,
    pub actual_q_mrad: i32,
    pub speed_scaling_pct: i32,
}
impl UrRtdeReceiveTelemetry {
    pub const MAGIC: i32 = 1465000452;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            robot_mode_code: 7,
            safety_mode_code: 1,
            program_running: 1,
            actual_q_mrad: 1569,
            speed_scaling_pct: 80,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            robot_mode_code: 99,
            safety_mode_code: 1,
            program_running: 1,
            actual_q_mrad: 1569,
            speed_scaling_pct: 80,
        }
    }
    pub fn validate(&self) -> bool {
        if self.robot_mode_code < 0 || self.robot_mode_code > 8 { return false; }
        if self.safety_mode_code < 1 || self.safety_mode_code > 11 { return false; }
        if self.program_running < 0 || self.program_running > 1 { return false; }
        if self.actual_q_mrad < -6283 || self.actual_q_mrad > 6283 { return false; }
        if self.speed_scaling_pct < 0 || self.speed_scaling_pct > 100 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.robot_mode_code);
        wros_write_i32_le(out, 8, self.safety_mode_code);
        wros_write_i32_le(out, 12, self.program_running);
        wros_write_i32_le(out, 16, self.actual_q_mrad);
        wros_write_i32_le(out, 20, self.speed_scaling_pct);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            robot_mode_code: wros_read_i32_le(data, 4),
            safety_mode_code: wros_read_i32_le(data, 8),
            program_running: wros_read_i32_le(data, 12),
            actual_q_mrad: wros_read_i32_le(data, 16),
            speed_scaling_pct: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct UrDashboardClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl UrDashboardClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn power_on_and_release_brakes_io(&mut self, cmd: &UrDashboardModeCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn power_on_and_release_brakes(&mut self, cmd: &UrDashboardModeCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.power_on_and_release_brakes_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct UrRtdeControlClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl UrRtdeControlClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn send_rtde_servo_j_io(&mut self, cmd: &UrRtdeServoJCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn send_rtde_servo_j(&mut self, cmd: &UrRtdeServoJCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.send_rtde_servo_j_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct UrToolIoClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl UrToolIoClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn set_tool_voltage_and_payload_io(&mut self, cmd: &UrToolIoPayloadCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn set_tool_voltage_and_payload(&mut self, cmd: &UrToolIoPayloadCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.set_tool_voltage_and_payload_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct UrRtdeReceiveClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl UrRtdeReceiveClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn read_rtde_and_safety_status_io(&mut self, cmd: &UrRtdeReceiveTelemetry, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_feedback_seq_io(seq, &wire, dst)
    }
    pub fn read_rtde_and_safety_status(&mut self, cmd: &UrRtdeReceiveTelemetry, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.read_rtde_and_safety_status_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

const NATIVE_METHOD_CHUNKS: &[&str] = &[
    ",RTDEControlInterface::moveJ,RTDEControlInterface::moveL,RTDEControlInterface::servoJ,RTDEControlInterface::speedJ,RTDEControlInterface::stopJ,RTDEControlInterface::setPayload,RTDEControlInterface::zeroFtSensor,RTDEReceiveInterface::getActualQ,RTDEReceiveInterface::getRobotMode,RTDEReceiveInterface::getSafetyMode,DashboardClient::powerOn,DashboardClient::brakeRelease,DashboardClient::play,DashboardClient::stop,DashboardClient::unlockProtectiveStop,RTDEIOInterface::setStandardDigitalOut,",
];
const NATIVE_GROUP_CHUNKS: &[&str] = &[
    ",ur_dashboard_msgs,ur_msgs,",
];
pub fn has_native_method(name: &str) -> bool { chunk_contains(NATIVE_METHOD_CHUNKS, name) }
pub fn has_native_group(name: &str) -> bool { chunk_contains(NATIVE_GROUP_CHUNKS, name) }
pub const NATIVE_GROUP_COUNT: usize = 2;
pub const MUJOCO_SUBMIT_BYTES: usize = 288;
pub const MUJOCO_RESULT_BYTES: usize = 40;
pub const MUJOCO_STATUS_OUT_OF_RANGE: u64 = 13;
pub const MUJOCO_MODEL: &str = "scene.xml";
pub const MUJOCO_JOINT: &str = "shoulder_pan_joint";
pub const MUJOCO_ACTUATOR: &str = "shoulder_pan";
pub const MUJOCO_ACTUATION: &str = "actuator";
pub const MUJOCO_NQ: usize = 6;
pub const MUJOCO_NV: usize = 6;
pub const MUJOCO_NU: usize = 6;
pub const MUJOCO_DIRECT_STEPS: u32 = 128;
pub const MUJOCO_DIRECT_POS_URAD: i64 = 10815;

static MUJOCO_SUBMIT_TEMPLATE_288: [u8; 288] = [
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

#[inline]
pub const fn mujoco_admit_target_mrad(angle_mrad: i32) -> bool {
    angle_mrad >= -1000 && angle_mrad <= 1000
}

#[inline]
pub const fn mujoco_compute_pd_milli(target_mrad: i32, qpos_mrad: i32, qvel_mrad_s: i32) -> i32 {
    let diff = (target_mrad as i64) - (qpos_mrad as i64);
    let num = 2000i64 * diff - 100i64 * (qvel_mrad_s as i64);
    let q = num / 1000i64;
    if q > 1000i64 { 1000 } else if q < -1000i64 { -1000 } else { q as i32 }
}

pub fn mujoco_encode_driver_submit(seq: u64, deadline_ns: u64, angle_mrad: i32, out: &mut [u8]) -> Option<usize> {
    if out.len() < 288 || !mujoco_admit_target_mrad(angle_mrad) { return None; }
    out[..288].copy_from_slice(&MUJOCO_SUBMIT_TEMPLATE_288);
    out[0..8].copy_from_slice(&seq.to_le_bytes());
    out[8..16].copy_from_slice(&deadline_ns.to_le_bytes());
    out[32..40].copy_from_slice(&seq.to_le_bytes());
    let abits: u64 = ((angle_mrad as f64) / 1000.0f64).to_bits();
    out[256..264].copy_from_slice(&abits.to_le_bytes());
    out[280..288].copy_from_slice(&deadline_ns.to_le_bytes());
    Some(288)
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct MujocoDriverResult {
    pub remote_status: u64,
    pub body_len: u64,
    pub echoed_seq: u64,
}

pub fn mujoco_decode_driver_result(frame: &[u8]) -> Option<MujocoDriverResult> {
    if frame.len() < 24 { return None; }
    let remote_status = u64::from_le_bytes([frame[0], frame[1], frame[2], frame[3], frame[4], frame[5], frame[6], frame[7]]);
    let body_len = u64::from_le_bytes([frame[8], frame[9], frame[10], frame[11], frame[12], frame[13], frame[14], frame[15]]);
    let echoed_seq = u64::from_le_bytes([frame[16], frame[17], frame[18], frame[19], frame[20], frame[21], frame[22], frame[23]]);
    Some(MujocoDriverResult { remote_status, body_len, echoed_seq })
}
