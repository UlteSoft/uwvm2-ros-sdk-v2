# Complete universal_robots Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.
import wros_platform_obs

const ExtensionModule* = "uwvm_ros_v2.platform_extension.universal_robots.v1"
const DefaultVersion* = 459520'u32
const DefaultProfileId* = 3501097133'u32
const HasProfile* = true
const HasRt* = false
const BigEndianCdrFlag* = 1'u64 shl 32
const RmwBufferFlag* = 1'u64 shl 33
const WireTypeCount* = 3
const ProfileCount* = 1
const OfficialRecordCount* = 96
const OfficialConstantCount* = 114
const RouteCount* = 3
const RouteSampleCount* = 3
const FeedbackRouteCount* = 1
const CommandRouteCount* = 2
const RtOpCount* = 0
const NativeMethodCount* = 16

const PROFILE_UR_ROS2_7_3_0* = 3501097133'u32
const WIRE_TYPE_UR_DASHBOARD_MSGS_SAFETYSTATUS* = 1'u32
const WIRE_TYPE_UR_DASHBOARD_MSGS_ROBOTMODE* = 2'u32
const WIRE_TYPE_UR_DASHBOARD_MSGS_PROGRAMSTATE* = 3'u32
const CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_MANUAL* = "MANUAL"
const CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_AUTOMATIC* = "AUTOMATIC"
const CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_DRAFT* = "DRAFT"
const CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_FINAL* = "FINAL"
const CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_STOPPED* = "STOPPED"
const CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PLAYING* = "PLAYING"
const CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PAUSED* = "PAUSED"
const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_NO_CONTROLLER* = -1'i32
const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_DISCONNECTED* = 0'i32
const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_CONFIRM_SAFETY* = 1'i32
const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BOOTING* = 2'i32
const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_OFF* = 3'i32
const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_ON* = 4'i32
const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_IDLE* = 5'i32
const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BACKDRIVE* = 6'i32
const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_RUNNING* = 7'i32
const CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_UPDATING_FIRMWARE* = 8'i32
const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_NORMAL* = 1'i32
const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_REDUCED* = 2'i32
const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_PROTECTIVE_STOP* = 3'i32
const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_RECOVERY* = 4'i32
const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SAFEGUARD_STOP* = 5'i32
const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_EMERGENCY_STOP* = 6'i32
const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_ROBOT_EMERGENCY_STOP* = 7'i32
const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VIOLATION* = 8'i32
const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_FAULT* = 9'i32
const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VALIDATE_JOINT_ID* = 10'i32
const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_UNDEFINED_SAFETY_MODE* = 11'i32
const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_AUTOMATIC_MODE_SAFEGUARD_STOP* = 12'i32
const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_THREE_POSITION_ENABLING_STOP* = 13'i32
const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_NORMAL* = 1'i32
const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_REDUCED* = 2'i32
const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROTECTIVE_STOP* = 3'i32
const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_RECOVERY* = 4'i32
const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFEGUARD_STOP* = 5'i32
const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_EMERGENCY_STOP* = 6'i32
const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_ROBOT_EMERGENCY_STOP* = 7'i32
const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VIOLATION* = 8'i32
const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_FAULT* = 9'i32
const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VALIDATE_JOINT_ID* = 10'i32
const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_UNDEFINED_SAFETY_MODE* = 11'i32
const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_AUTOMATIC_MODE_SAFEGUARD_STOP* = 12'i32
const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_THREE_POSITION_ENABLING_STOP* = 13'i32
const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_TP_THREE_POSITION_ENABLING_STOP* = 14'i32
const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_EMERGENCY_STOP* = 15'i32
const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_SAFEGUARD_STOP* = 16'i32
const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_WAITING_FOR_PARAMETERS* = 17'i32
const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_AUTOMATIC_MODE_SAFEGUARD_STOP* = 18'i32
const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_SAFEGUARD_STOP* = 19'i32
const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_EMERGENCY_STOP* = 20'i32
const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFETY_API_SAFEGUARD_STOP* = 22'i32
const CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IO_PLANE_STOP* = 23'i32
const CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_PROGRAMMER* = "PROGRAMMER"
const CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_OPERATOR* = "OPERATOR"
const CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_NONE* = "NONE"
const CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_LOCKED* = "LOCKED"
const CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_RESTRICTED* = "RESTRICTED"
const CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_CONTROLLER* = "controller"
const CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SOFTWARE* = "software"
const CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SYSTEM* = "system"
const CONST_UR_MSGS_MSG_ANALOG_CURRENT* = 0'i32
const CONST_UR_MSGS_MSG_ANALOG_VOLTAGE* = 1'i32
const CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_CURRENT* = 0'i32
const CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_VOLTAGE* = 1'i32
const CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_BOOTLOADER_MODE* = 249'i32
const CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_RUNNING_MODE* = 253'i32
const CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_IDLE_MODE* = 255'i32
const CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_TO_ORIGIN* = 1'i32
const CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_NO_TRANSFORM* = 2'i32
const CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_VELOCITY_TO_X_Y* = 3'i32
const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT0* = 0'i32
const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT1* = 1'i32
const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT0* = 0'i32
const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT1* = 1'i32
const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT2* = 2'i32
const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT3* = 3'i32
const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT4* = 4'i32
const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT5* = 5'i32
const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT6* = 6'i32
const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT7* = 7'i32
const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT0* = 8'i32
const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT1* = 9'i32
const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT2* = 10'i32
const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT3* = 11'i32
const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT4* = 12'i32
const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT5* = 13'i32
const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT6* = 14'i32
const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT7* = 15'i32
const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT0* = 16'i32
const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT1* = 17'i32
const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT0* = 18'i32
const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT1* = 19'i32
const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT2* = 20'i32
const CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT3* = 21'i32
const CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_DIGITAL_OUT* = 1'i32
const CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_FLAG* = 2'i32
const CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_ANALOG_OUT* = 3'i32
const CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE* = 4'i32
const CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE_T2* = 5'i32
const CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_OFF* = 0'i32
const CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_ON* = 1'i32
const CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_0V* = 0'i32
const CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_12V* = 12'i32
const CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_24V* = 24'i32
const CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_48V* = 48'i32
const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_GOAL_TOOL_CONTACT* = 0'i32
const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_SUCCESSFUL* = 0'i32
const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_GOAL* = -1'i32
const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_JOINTS* = -2'i32
const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_OLD_HEADER_TIMESTAMP* = -3'i32
const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_PATH_TOLERANCE_VIOLATED* = -4'i32
const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_GOAL_TOLERANCE_VIOLATED* = -5'i32
const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_TRIGGERED* = 0'i32
const CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_NOT_TRIGGERED* = 1'i32

const OfficialRecordChunks = [
  ",ur_dashboard_msgs/msg/OperationalMode,ur_dashboard_msgs/msg/ProgramInformation,ur_dashboard_msgs/msg/ProgramState,ur_dashboard_msgs/msg/RobotMode,ur_dashboard_msgs/msg/SafetyMode,ur_dashboard_msgs/msg/SafetyStatus,ur_dashboard_msgs/msg/UserRole,ur_dashboard_msgs/msg/VersionInformation,ur_dashboard_msgs/srv/AddToLog_Request,ur_dashboard_msgs/srv/AddToLog_Response,ur_dashboard_msgs/srv/DownloadProgram_Request,ur_dashboard_msgs/srv/DownloadProgram_Response,ur_dashboard_msgs/srv/DownloadSupportFile_Request,ur_dashboard_msgs/srv/DownloadSupportFile_Response,ur_dashboard_msgs/srv/GenerateFlightReport_Request,ur_dashboard_msgs/srv/GenerateFlightReport_Response,ur_dashboard_msgs/srv/GenerateSupportFile_Request,ur_dashboard_msgs/srv/GenerateSupportFile_Response,ur_dashboard_msgs/srv/GetLoadedProgram_Request,ur_dashboard_msgs/srv/GetLoadedProgram_Response,ur_dashboard_msgs/srv/GetOperationalMode_Request,ur_dashboard_msgs/srv/GetOperationalMode_Response,ur_dashboard_msgs/srv/GetPolyScopeVersion_Request,ur_dashboard_msgs/srv/GetPolyScopeVersion_Response,ur_dashboard_msgs/srv/GetProgramState_Request,ur_dashboard_msgs/srv/GetProgramState_Response,ur_dashboard_msgs/srv/GetPrograms_Request,ur_dashboard_msgs/srv/GetPrograms_Response,ur_dashboard_msgs/srv/GetRobotMode_Request,ur_dashboard_msgs/srv/GetRobotMode_Response,ur_dashboard_msgs/srv/GetRobotModel_Request,ur_dashboard_msgs/srv/GetRobotModel_Response,ur_dashboard_msgs/srv/GetSafetyMode_Request,ur_dashboard_msgs/srv/GetSafetyMode_Response,ur_dashboard_msgs/srv/GetSafetyStatus_Request,ur_dashboard_msgs/srv/GetSafetyStatus_Response,ur_dashboard_msgs/srv/GetSerialNumber_Request,ur_dashboard_msgs/srv/GetSerialNumber_Response,ur_dashboard_msgs/srv/GetUserRole_Request,ur_dashboard_msgs/srv/GetUserRole_Response,",
  ",ur_dashboard_msgs/srv/IsInRemoteControl_Request,ur_dashboard_msgs/srv/IsInRemoteControl_Response,ur_dashboard_msgs/srv/IsProgramRunning_Request,ur_dashboard_msgs/srv/IsProgramRunning_Response,ur_dashboard_msgs/srv/IsProgramSaved_Request,ur_dashboard_msgs/srv/IsProgramSaved_Response,ur_dashboard_msgs/srv/Load_Request,ur_dashboard_msgs/srv/Load_Response,ur_dashboard_msgs/srv/Popup_Request,ur_dashboard_msgs/srv/Popup_Response,ur_dashboard_msgs/srv/RawRequest_Request,ur_dashboard_msgs/srv/RawRequest_Response,ur_dashboard_msgs/srv/SetOperationalMode_Request,ur_dashboard_msgs/srv/SetOperationalMode_Response,ur_dashboard_msgs/srv/SetUserRole_Request,ur_dashboard_msgs/srv/SetUserRole_Response,ur_dashboard_msgs/srv/UploadProgram_Request,ur_dashboard_msgs/srv/UploadProgram_Response,ur_dashboard_msgs/action/SetMode_Goal,ur_dashboard_msgs/action/SetMode_Result,ur_dashboard_msgs/action/SetMode_Feedback,ur_msgs/msg/Analog,ur_msgs/msg/Digital,ur_msgs/msg/FrictionModelParameters,ur_msgs/msg/IOStates,ur_msgs/msg/MasterboardDataMsg,ur_msgs/msg/RobotModeDataMsg,ur_msgs/msg/RobotStateRTMsg,ur_msgs/msg/ToolDataMsg,ur_msgs/msg/ToolDataT1Msg,ur_msgs/msg/ToolDataT2Msg,ur_msgs/srv/GetRobotSoftwareVersion_Request,ur_msgs/srv/GetRobotSoftwareVersion_Response,ur_msgs/srv/SetAnalogOutput_Request,ur_msgs/srv/SetAnalogOutput_Response,ur_msgs/srv/SetForceMode_Request,ur_msgs/srv/SetForceMode_Response,ur_msgs/srv/SetFrictionModelParameters_Request,ur_msgs/srv/SetFrictionModelParameters_Response,ur_msgs/srv/SetGravity_Request,ur_msgs/srv/SetGravity_Response,ur_msgs/srv/SetIO_Request,ur_msgs/srv/SetIO_Response,ur_msgs/srv/SetPayload_Request,ur_msgs/srv/SetPayload_Response,ur_msgs/srv/SetSpeedSliderFraction_Request,ur_msgs/srv/SetSpeedSliderFraction_Response,",
  ",ur_msgs/action/FollowJointTrajectoryUntil_Goal,ur_msgs/action/FollowJointTrajectoryUntil_Result,ur_msgs/action/FollowJointTrajectoryUntil_Feedback,ur_msgs/action/SendScript_Goal,ur_msgs/action/SendScript_Result,ur_msgs/action/SendScript_Feedback,ur_msgs/action/ToolContact_Goal,ur_msgs/action/ToolContact_Result,ur_msgs/action/ToolContact_Feedback,",
]
const RouteChunks = [
  ",/universal_robots/read,/universal_robots/call,/universal_robots/publish,",
]
const FeedbackRouteChunks = [
  ",/universal_robots/read,",
]
const CommandRouteChunks = [
  ",/universal_robots/call,/universal_robots/publish,",
]

proc wrosChunkContains(chunks: openArray[string], name: string): bool =
  if name.len == 0: return false
  for k in 0 ..< name.len:
    if name[k] == ',': return false
  for ch in chunks:
    if ch.len < name.len + 2: continue
    for pos in 0 ..< ch.len - name.len - 1:
      if ch[pos] == ',' and ch[pos + 1 + name.len] == ',':
        var ok = true
        for k in 0 ..< name.len:
          if ch[pos + 1 + k] != name[k]:
            ok = false
            break
        if ok: return true
  false

proc hasOfficialRecord*(name: string): bool = wrosChunkContains(OfficialRecordChunks, name)
proc hasRoute*(endpoint: string): bool = wrosChunkContains(RouteChunks, endpoint)
proc routeRole*(endpoint: string): string =
  if wrosChunkContains(FeedbackRouteChunks, endpoint): return "feedback"
  if wrosChunkContains(CommandRouteChunks, endpoint): return "command"
  ""
proc agpPageCount*(totalLen: uint64, pageCap: uint32): uint64 =
  if totalLen == 0'u64 or pageCap == 0'u32: return 0'u64
  let c = uint64(pageCap)
  (totalLen - 1'u64) div c + 1'u64

proc rtOpName*(typeId: uint32): string =
  ""

type AgpPage* = object
  flags*: uint32
  totalLen*: uint64
  pageOffset*: uint32
  pageLen*: uint32
  payload*: seq[byte]

proc agpEncodePage*(flags: uint32, totalLen: uint64, pageOffset: uint32, payload: openArray[byte], outBuf: var openArray[byte]): int =
  if uint64(payload.len) > 0xffffffff'u64: return 0
  if uint64(pageOffset) + uint64(payload.len) > totalLen: return 0
  if uint64(outBuf.len) < 24'u64 + uint64(payload.len): return 0
  outBuf[0] = 0x41'u8; outBuf[1] = 0x47'u8; outBuf[2] = 0x50'u8; outBuf[3] = 0x01'u8
  for i in 0 ..< 4: outBuf[4 + i] = uint8((flags shr (8 * i)) and 0xff'u32)
  for i in 0 ..< 8: outBuf[8 + i] = uint8((totalLen shr (8 * i)) and 0xff'u64)
  for i in 0 ..< 4: outBuf[16 + i] = uint8((pageOffset shr (8 * i)) and 0xff'u32)
  let plen = uint32(payload.len)
  for i in 0 ..< 4: outBuf[20 + i] = uint8((plen shr (8 * i)) and 0xff'u32)
  for i in 0 ..< payload.len: outBuf[24 + i] = payload[i]
  24 + payload.len

proc agpDecodePage*(frame: openArray[byte], pageOut: var AgpPage): bool =
  if frame.len < 24 or frame[0] != 0x41'u8 or frame[1] != 0x47'u8 or frame[2] != 0x50'u8 or frame[3] != 0x01'u8: return false
  var fl = 0'u32; var tl = 0'u64; var off = 0'u32; var pl = 0'u32
  for i in 0 ..< 4: fl = fl or (uint32(frame[4 + i]) shl (8 * i))
  for i in 0 ..< 8: tl = tl or (uint64(frame[8 + i]) shl (8 * i))
  for i in 0 ..< 4: off = off or (uint32(frame[16 + i]) shl (8 * i))
  for i in 0 ..< 4: pl = pl or (uint32(frame[20 + i]) shl (8 * i))
  if 24'u64 + uint64(pl) != uint64(frame.len): return false
  if uint64(off) + uint64(pl) > tl: return false
  var pay: seq[byte] = @[]
  for i in 24 ..< frame.len: pay.add(frame[i])
  pageOut = AgpPage(flags: fl, totalLen: tl, pageOffset: off, pageLen: pl, payload: pay)
  true

{.emit: "#include <stdint.h>".}
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.universal_robots.v1"), import_name("version"))) extern uint32_t uwrosv2_nim_plat_universal_robots_version(void);""".}
proc rawVersionImpl(): uint32 {.importc: "uwrosv2_nim_plat_universal_robots_version", cdecl.}
proc rawVersion*(): uint32 {.cdecl.} = rawVersionImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.universal_robots.v1"), import_name("profile"))) extern uint32_t uwrosv2_nim_plat_universal_robots_profile(void);""".}
proc rawProfileImpl(): uint32 {.importc: "uwrosv2_nim_plat_universal_robots_profile", cdecl.}
proc rawProfile*(): uint32 {.cdecl.} = rawProfileImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.universal_robots.v1"), import_name("wire.encode"))) extern uint32_t uwrosv2_nim_plat_universal_robots_wire_encode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawEncodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_universal_robots_wire_encode", cdecl.}
proc rawEncode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawEncodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.universal_robots.v1"), import_name("wire.decode"))) extern uint32_t uwrosv2_nim_plat_universal_robots_wire_decode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawDecodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_universal_robots_wire_decode", cdecl.}
proc rawDecode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawDecodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.universal_robots.v1"), import_name("feedback.submit"))) extern uint32_t uwrosv2_nim_plat_universal_robots_feedback_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_universal_robots_feedback_submit", cdecl.}
proc rawFeedbackSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.universal_robots.v1"), import_name("feedback.take"))) extern uint32_t uwrosv2_nim_plat_universal_robots_feedback_take(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackTakeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_universal_robots_feedback_take", cdecl.}
proc rawFeedbackTake*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackTakeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.universal_robots.v1"), import_name("command.submit"))) extern uint32_t uwrosv2_nim_plat_universal_robots_command_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_universal_robots_command_submit", cdecl.}
proc rawCommandSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.universal_robots.v1"), import_name("command.result"))) extern uint32_t uwrosv2_nim_plat_universal_robots_command_result(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandResultImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_universal_robots_command_result", cdecl.}
proc rawCommandResult*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandResultImpl(a0, a1, a2, a3, a4, a5, a6)

type
  ObservationRecord* = object
    wire: array[8, byte]
    positions: array[1, int]
    wireSize: int
    status*: int8
  RobotClient* = object
    memoryIndex*: uint32
    capability*: uint64

proc sampleObservation*(): ObservationRecord =
  result.status = int8(3)

proc decodeObservation*(data: openArray[byte], recOut: var ObservationRecord): bool =
  if data.len > recOut.wire.len: return false
  recOut.wireSize = data.len
  for i in 0 ..< data.len: recOut.wire[i] = data[i]
  var v_status: int8
  if not read_status(data, v_status, addr recOut.positions[0]): return false
  recOut.status = v_status
  return true

proc encodeObservation*(rec: ObservationRecord, outBuf: var openArray[byte]): int =
  let size = if rec.wireSize == 0: sampleFrame.len else: rec.wireSize
  if outBuf.len < size: return 0
  for i in 0 ..< size: outBuf[i] = if rec.wireSize == 0: sampleFrame[i] else: rec.wire[i]
  let at0 = if rec.wireSize == 0: 4 else: rec.positions[0]
  outBuf[at0] = cast[uint8](rec.status)
  return size

proc driverEncodeCommand*(sequence: uint64, payload: openArray[byte], outBuf: var openArray[byte]): int =
  if outBuf.len < 8 or payload.len > outBuf.len - 8: return 0
  for i in 0 ..< 8: outBuf[i] = uint8((sequence shr (8 * i)) and 0xff'u64)
  for i in 0 ..< payload.len: outBuf[8 + i] = payload[i]
  return 8 + payload.len

proc driverDecodeFeedback*(frame: openArray[byte], seqOut: var uint64, payloadOut: var seq[byte]): bool =
  if frame.len < 8: return false
  var sq = 0'u64
  for i in 0 ..< 8: sq = sq or (uint64(frame[i]) shl (8 * i))
  seqOut = sq
  payloadOut = @[]
  for i in 8 ..< frame.len: payloadOut.add(frame[i])
  return true

proc initRobotClient*(memoryIndex: uint32 = 0'u32, capability: uint64 = 0'u64): RobotClient =
  RobotClient(memoryIndex: memoryIndex, capability: capability)

proc version*(c: RobotClient): uint32 = rawVersion()
proc profile*(c: RobotClient): uint32 = rawProfile()

proc encodeWire*(c: RobotClient, typeId: uint32, bigEndian: bool, src: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if src.len > 0: cast[uint64](unsafeAddr src[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  let sel = uint64(typeId) or (if bigEndian: BigEndianCdrFlag else: 0'u64)
  if c.memoryIndex != 0: return 22
  rawEncode(sel, c.memoryIndex, sp, uint64(src.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc decodeWire*(c: RobotClient, typeId: uint32, rmwBuffer: bool, src: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if src.len > 0: cast[uint64](unsafeAddr src[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  let sel = uint64(typeId) or (if rmwBuffer: RmwBufferFlag else: 0'u64)
  if c.memoryIndex != 0: return 22
  rawDecode(sel, c.memoryIndex, sp, uint64(src.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc feedbackSubmit*(c: RobotClient, req: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if req.len > 0: cast[uint64](unsafeAddr req[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  if c.memoryIndex != 0: return 22
  rawFeedbackSubmit(c.capability, c.memoryIndex, sp, uint64(req.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc feedbackTake*(c: RobotClient, req: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if req.len > 0: cast[uint64](unsafeAddr req[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  if c.memoryIndex != 0: return 22
  rawFeedbackTake(c.capability, c.memoryIndex, sp, uint64(req.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc commandSubmit*(c: RobotClient, req: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if req.len > 0: cast[uint64](unsafeAddr req[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  if c.memoryIndex != 0: return 22
  rawCommandSubmit(c.capability, c.memoryIndex, sp, uint64(req.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc commandResult*(c: RobotClient, req: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if req.len > 0: cast[uint64](unsafeAddr req[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  if c.memoryIndex != 0: return 22
  rawCommandResult(c.capability, c.memoryIndex, sp, uint64(req.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc submitCommandSeq*(c: RobotClient, seq: uint64, payload: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  if payload.len > 512: return 22'u32
  var env: array[520, byte]
  let n = driverEncodeCommand(seq, payload, env)
  if n <= 0: return 22'u32
  c.commandSubmit(env[0 ..< n], dst, writtenOut)

proc submitFeedbackSeq*(c: RobotClient, seq: uint64, payload: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  if payload.len > 512: return 22'u32
  var env: array[520, byte]
  let n = driverEncodeCommand(seq, payload, env)
  if n <= 0: return 22'u32
  c.feedbackSubmit(env[0 ..< n], dst, writtenOut)

proc encodeObservationWire*(c: RobotClient, rec: ObservationRecord, typeId: uint32, bigEndian: bool, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var raw: array[8, byte]
  let n = encodeObservation(rec, raw)
  if n <= 0: return 22'u32
  c.encodeWire(typeId, bigEndian, raw[0 ..< n], dst, writtenOut)

const DomainDof* = 6
const DomainControlHz* = 500'u32
const UR_MODE_POWER_OFF* = 3'i32
const UR_MODE_IDLE* = 5'i32
const UR_MODE_RUNNING* = 7'i32
const UR_SAFETY_NORMAL* = 1'i32
const UR_SAFETY_PROTECTIVE_STOP* = 3'i32
const UR_PROG_STOPPED* = 0'i32
const UR_PROG_PLAYING* = 1'i32
const UR_TOOL_VOLTAGE_24V* = 24'i32

proc wrosReadI32Le(b: openArray[byte], off: int): int32 =
  let u = uint32(b[off]) or (uint32(b[off + 1]) shl 8) or (uint32(b[off + 2]) shl 16) or (uint32(b[off + 3]) shl 24)
  cast[int32](u)

proc wrosWriteI32Le(b: var openArray[byte], off: int, v: int32) =
  let u = cast[uint32](v)
  b[off] = uint8(u and 0xff'u32); b[off + 1] = uint8((u shr 8) and 0xff'u32)
  b[off + 2] = uint8((u shr 16) and 0xff'u32); b[off + 3] = uint8((u shr 24) and 0xff'u32)

type
  UrDashboardModeCmd* = object
    dashboardOpCode*: int32
    robotModeTarget*: int32
    safetyResetBit*: int32
    programSlotId*: int32
    speedSliderPct*: int32
  UrRtdeServoJCmd* = object
    axisIndex*: int32
    qDesMrad*: int32
    dqDesMradS*: int32
    lookaheadMs*: int32
    gainP*: int32
  UrToolIoPayloadCmd* = object
    toolVoltageV*: int32
    doutPinIdx*: int32
    doutLevelBit*: int32
    payloadMassG*: int32
    aoutPermille*: int32
  UrRtdeReceiveTelemetry* = object
    robotModeCode*: int32
    safetyModeCode*: int32
    programRunning*: int32
    actualQMrad*: int32
    speedScalingPct*: int32
  UrDashboardClient* = object
    client*: RobotClient
    nextSeq*: uint64
  UrRtdeControlClient* = object
    client*: RobotClient
    nextSeq*: uint64
  UrToolIoClient* = object
    client*: RobotClient
    nextSeq*: uint64
  UrRtdeReceiveClient* = object
    client*: RobotClient
    nextSeq*: uint64
  MujocoDriverResult* = object
    remoteStatus*: uint64
    bodyLen*: uint64
    echoedSeq*: uint64

proc sampleUrDashboardModeCmd*(): UrDashboardModeCmd =
  result.dashboardOpCode = 1'i32
  result.robotModeTarget = 7'i32
  result.safetyResetBit = 1'i32
  result.programSlotId = 12'i32
  result.speedSliderPct = 80'i32

proc validate*(r: UrDashboardModeCmd): bool =
  if r.dashboardOpCode < 0'i32 or r.dashboardOpCode > 8'i32: return false
  if r.robotModeTarget < 0'i32 or r.robotModeTarget > 8'i32: return false
  if r.safetyResetBit < 0'i32 or r.safetyResetBit > 1'i32: return false
  if r.programSlotId < 0'i32 or r.programSlotId > 1024'i32: return false
  if r.speedSliderPct < 1'i32 or r.speedSliderPct > 100'i32: return false
  true

proc encode*(r: UrDashboardModeCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1465000449'i32)
  wrosWriteI32Le(outBuf, 4, r.dashboardOpCode)
  wrosWriteI32Le(outBuf, 8, r.robotModeTarget)
  wrosWriteI32Le(outBuf, 12, r.safetyResetBit)
  wrosWriteI32Le(outBuf, 16, r.programSlotId)
  wrosWriteI32Le(outBuf, 20, r.speedSliderPct)
  24

proc decodeUrDashboardModeCmd*(data: openArray[byte], recOut: var UrDashboardModeCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1465000449'i32: return false
  recOut.dashboardOpCode = wrosReadI32Le(data, 4)
  recOut.robotModeTarget = wrosReadI32Le(data, 8)
  recOut.safetyResetBit = wrosReadI32Le(data, 12)
  recOut.programSlotId = wrosReadI32Le(data, 16)
  recOut.speedSliderPct = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleUrRtdeServoJCmd*(): UrRtdeServoJCmd =
  result.axisIndex = 2'i32
  result.qDesMrad = 1570'i32
  result.dqDesMradS = 900'i32
  result.lookaheadMs = 100'i32
  result.gainP = 300'i32

proc validate*(r: UrRtdeServoJCmd): bool =
  if r.axisIndex < 0'i32 or r.axisIndex > 5'i32: return false
  if r.qDesMrad < -6283'i32 or r.qDesMrad > 6283'i32: return false
  if r.dqDesMradS < -3300'i32 or r.dqDesMradS > 3300'i32: return false
  if r.lookaheadMs < 30'i32 or r.lookaheadMs > 200'i32: return false
  if r.gainP < 100'i32 or r.gainP > 2000'i32: return false
  true

proc encode*(r: UrRtdeServoJCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1465000450'i32)
  wrosWriteI32Le(outBuf, 4, r.axisIndex)
  wrosWriteI32Le(outBuf, 8, r.qDesMrad)
  wrosWriteI32Le(outBuf, 12, r.dqDesMradS)
  wrosWriteI32Le(outBuf, 16, r.lookaheadMs)
  wrosWriteI32Le(outBuf, 20, r.gainP)
  24

proc decodeUrRtdeServoJCmd*(data: openArray[byte], recOut: var UrRtdeServoJCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1465000450'i32: return false
  recOut.axisIndex = wrosReadI32Le(data, 4)
  recOut.qDesMrad = wrosReadI32Le(data, 8)
  recOut.dqDesMradS = wrosReadI32Le(data, 12)
  recOut.lookaheadMs = wrosReadI32Le(data, 16)
  recOut.gainP = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleUrToolIoPayloadCmd*(): UrToolIoPayloadCmd =
  result.toolVoltageV = 24'i32
  result.doutPinIdx = 2'i32
  result.doutLevelBit = 1'i32
  result.payloadMassG = 1250'i32
  result.aoutPermille = 500'i32

proc validate*(r: UrToolIoPayloadCmd): bool =
  if r.toolVoltageV < 0'i32 or r.toolVoltageV > 24'i32: return false
  if r.doutPinIdx < 0'i32 or r.doutPinIdx > 17'i32: return false
  if r.doutLevelBit < 0'i32 or r.doutLevelBit > 1'i32: return false
  if r.payloadMassG < 0'i32 or r.payloadMassG > 20000'i32: return false
  if r.aoutPermille < 0'i32 or r.aoutPermille > 1000'i32: return false
  true

proc encode*(r: UrToolIoPayloadCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1465000451'i32)
  wrosWriteI32Le(outBuf, 4, r.toolVoltageV)
  wrosWriteI32Le(outBuf, 8, r.doutPinIdx)
  wrosWriteI32Le(outBuf, 12, r.doutLevelBit)
  wrosWriteI32Le(outBuf, 16, r.payloadMassG)
  wrosWriteI32Le(outBuf, 20, r.aoutPermille)
  24

proc decodeUrToolIoPayloadCmd*(data: openArray[byte], recOut: var UrToolIoPayloadCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1465000451'i32: return false
  recOut.toolVoltageV = wrosReadI32Le(data, 4)
  recOut.doutPinIdx = wrosReadI32Le(data, 8)
  recOut.doutLevelBit = wrosReadI32Le(data, 12)
  recOut.payloadMassG = wrosReadI32Le(data, 16)
  recOut.aoutPermille = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleUrRtdeReceiveTelemetry*(): UrRtdeReceiveTelemetry =
  result.robotModeCode = 7'i32
  result.safetyModeCode = 1'i32
  result.programRunning = 1'i32
  result.actualQMrad = 1569'i32
  result.speedScalingPct = 80'i32

proc validate*(r: UrRtdeReceiveTelemetry): bool =
  if r.robotModeCode < 0'i32 or r.robotModeCode > 8'i32: return false
  if r.safetyModeCode < 1'i32 or r.safetyModeCode > 11'i32: return false
  if r.programRunning < 0'i32 or r.programRunning > 1'i32: return false
  if r.actualQMrad < -6283'i32 or r.actualQMrad > 6283'i32: return false
  if r.speedScalingPct < 0'i32 or r.speedScalingPct > 100'i32: return false
  true

proc encode*(r: UrRtdeReceiveTelemetry, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1465000452'i32)
  wrosWriteI32Le(outBuf, 4, r.robotModeCode)
  wrosWriteI32Le(outBuf, 8, r.safetyModeCode)
  wrosWriteI32Le(outBuf, 12, r.programRunning)
  wrosWriteI32Le(outBuf, 16, r.actualQMrad)
  wrosWriteI32Le(outBuf, 20, r.speedScalingPct)
  24

proc decodeUrRtdeReceiveTelemetry*(data: openArray[byte], recOut: var UrRtdeReceiveTelemetry): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1465000452'i32: return false
  recOut.robotModeCode = wrosReadI32Le(data, 4)
  recOut.safetyModeCode = wrosReadI32Le(data, 8)
  recOut.programRunning = wrosReadI32Le(data, 12)
  recOut.actualQMrad = wrosReadI32Le(data, 16)
  recOut.speedScalingPct = wrosReadI32Le(data, 20)
  recOut.validate()

proc initUrDashboardClient*(client: RobotClient): UrDashboardClient =
  UrDashboardClient(client: client, nextSeq: 1'u64)

proc powerOnAndReleaseBrakes*(s: var UrDashboardClient, cmd: UrDashboardModeCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initUrRtdeControlClient*(client: RobotClient): UrRtdeControlClient =
  UrRtdeControlClient(client: client, nextSeq: 1'u64)

proc sendRtdeServoJ*(s: var UrRtdeControlClient, cmd: UrRtdeServoJCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initUrToolIoClient*(client: RobotClient): UrToolIoClient =
  UrToolIoClient(client: client, nextSeq: 1'u64)

proc setToolVoltageAndPayload*(s: var UrToolIoClient, cmd: UrToolIoPayloadCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initUrRtdeReceiveClient*(client: RobotClient): UrRtdeReceiveClient =
  UrRtdeReceiveClient(client: client, nextSeq: 1'u64)

proc readRtdeAndSafetyStatus*(s: var UrRtdeReceiveClient, cmd: UrRtdeReceiveTelemetry, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitFeedbackSeq(seq, wire, dst, writtenOut)

const NativeMethodChunks = [
  ",RTDEControlInterface::moveJ,RTDEControlInterface::moveL,RTDEControlInterface::servoJ,RTDEControlInterface::speedJ,RTDEControlInterface::stopJ,RTDEControlInterface::setPayload,RTDEControlInterface::zeroFtSensor,RTDEReceiveInterface::getActualQ,RTDEReceiveInterface::getRobotMode,RTDEReceiveInterface::getSafetyMode,DashboardClient::powerOn,DashboardClient::brakeRelease,DashboardClient::play,DashboardClient::stop,DashboardClient::unlockProtectiveStop,RTDEIOInterface::setStandardDigitalOut,",
]
const NativeGroupChunks = [
  ",ur_dashboard_msgs,ur_msgs,",
]
proc hasNativeMethod*(name: string): bool = wrosChunkContains(NativeMethodChunks, name)
proc hasNativeGroup*(name: string): bool = wrosChunkContains(NativeGroupChunks, name)
const MujocoSubmitBytes* = 288
const MujocoResultBytes* = 40
const MujocoStatusOutOfRange* = 13'u64
const MujocoNq* = 6
const MujocoNv* = 6
const MujocoNu* = 6
const MujocoDirectSteps* = 128
const MujocoSubmitTemplate288: array[288, byte] = [
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x08'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x13'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x73'u8, 0x69'u8, 0x6d'u8, 0x75'u8,
  0x6c'u8, 0x61'u8, 0x74'u8, 0x69'u8, 0x6f'u8, 0x6e'u8, 0x2e'u8, 0x70'u8, 0x6f'u8, 0x73'u8, 0x69'u8, 0x74'u8,
  0x69'u8, 0x6f'u8, 0x6e'u8, 0x20'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x24'u8,
  0xae'u8, 0x95'u8, 0x88'u8, 0x42'u8, 0x51'u8, 0x20'u8, 0xe8'u8, 0xf9'u8, 0x80'u8, 0x6a'u8, 0x7c'u8, 0xb1'u8,
  0x67'u8, 0x77'u8, 0x99'u8, 0xb1'u8, 0x4c'u8, 0xe7'u8, 0xd9'u8, 0x15'u8, 0xe8'u8, 0x2f'u8, 0xc3'u8, 0x3b'u8,
  0x7e'u8, 0xf6'u8, 0xb1'u8, 0x69'u8, 0x7e'u8, 0xbc'u8, 0xc4'u8, 0x19'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x73'u8, 0x69'u8, 0x6d'u8, 0x75'u8, 0x6c'u8, 0x61'u8, 0x74'u8, 0x69'u8, 0x6f'u8,
  0x6e'u8, 0x2e'u8, 0x72'u8, 0x61'u8, 0x64'u8, 0x69'u8, 0x61'u8, 0x6e'u8, 0x2e'u8, 0x6c'u8, 0x6f'u8, 0x67'u8,
  0x69'u8, 0x63'u8, 0x61'u8, 0x6c'u8, 0x20'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0xdd'u8, 0x64'u8, 0x8e'u8, 0xc1'u8, 0xe0'u8, 0x0b'u8, 0xb0'u8, 0xac'u8, 0x63'u8, 0x44'u8, 0x0e'u8, 0x21'u8,
  0x22'u8, 0xc9'u8, 0xe3'u8, 0xdc'u8, 0x9b'u8, 0xe9'u8, 0xe6'u8, 0x35'u8, 0xff'u8, 0x3b'u8, 0xb2'u8, 0xf7'u8,
  0x7c'u8, 0x8a'u8, 0x45'u8, 0x3a'u8, 0x20'u8, 0x04'u8, 0xaa'u8, 0x24'u8, 0x10'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x73'u8, 0x69'u8, 0x6d'u8, 0x75'u8, 0x6c'u8, 0x61'u8, 0x74'u8, 0x69'u8,
  0x6f'u8, 0x6e'u8, 0x2e'u8, 0x6a'u8, 0x6f'u8, 0x69'u8, 0x6e'u8, 0x74'u8, 0x04'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x6c'u8, 0x65'u8, 0x36'u8, 0x34'u8, 0x08'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8
]

proc wrosWriteU64Le(b: var openArray[byte], off: int, v: uint64) =
  for i in 0 ..< 8:
    b[off + i] = uint8((v shr (8 * i)) and 0xff'u64)

proc wrosReadU64Le(b: openArray[byte], off: int): uint64 =
  result = 0'u64
  for i in 0 ..< 8:
    result = result or (uint64(b[off + i]) shl (8 * i))

proc mujocoAdmitTargetMrad*(angleMrad: int32): bool =
  angleMrad >= -1000'i32 and angleMrad <= 1000'i32

proc mujocoComputePdMilli*(targetMrad, qposMrad, qvelMradS: int32): int32 =
  let diff = int64(targetMrad) - int64(qposMrad)
  let num = 2000'i64 * diff - 100'i64 * int64(qvelMradS)
  var q = num div 1000'i64
  if q > 1000'i64: q = 1000'i64
  if q < -1000'i64: q = -1000'i64
  int32(q)

proc mujocoEncodeDriverSubmit*(seq, deadlineNs: uint64, angleMrad: int32, outBuf: var openArray[byte]): int =
  if outBuf.len < 288 or not mujocoAdmitTargetMrad(angleMrad): return 0
  for i in 0 ..< 288: outBuf[i] = MujocoSubmitTemplate288[i]
  wrosWriteU64Le(outBuf, 0, seq)
  wrosWriteU64Le(outBuf, 8, deadlineNs)
  wrosWriteU64Le(outBuf, 32, seq)
  let ang = float64(angleMrad) / 1000.0
  let abits = cast[uint64](ang)
  wrosWriteU64Le(outBuf, 256, abits)
  wrosWriteU64Le(outBuf, 280, deadlineNs)
  288

proc mujocoDecodeDriverResult*(data: openArray[byte], resOut: var MujocoDriverResult): bool =
  if data.len < 24: return false
  resOut.remoteStatus = wrosReadU64Le(data, 0)
  resOut.bodyLen = wrosReadU64Le(data, 8)
  resOut.echoedSeq = wrosReadU64Le(data, 16)
  true
