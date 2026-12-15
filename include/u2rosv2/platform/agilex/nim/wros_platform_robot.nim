# Complete agilex Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.
import wros_platform_obs

const ExtensionModule* = "uwvm_ros_v2.platform_extension.agilex.v1"
const DefaultVersion* = 771'u32
const DefaultProfileId* = 3566125322'u32
const HasProfile* = true
const HasRt* = false
const BigEndianCdrFlag* = 1'u64 shl 32
const RmwBufferFlag* = 1'u64 shl 33
const WireTypeCount* = 20
const ProfileCount* = 14
const OfficialRecordCount* = 20
const OfficialConstantCount* = 14
const RouteCount* = 89
const RouteSampleCount* = 16
const FeedbackRouteCount* = 66
const CommandRouteCount* = 23
const RtOpCount* = 0
const NativeMethodCount* = 16

const PROFILE_BUNKER_ROS2_0_1_0* = 4088204024'u32
const PROFILE_BUNKER_ROS_0_3_3* = 1158266563'u32
const PROFILE_HUNTER_ROS2_0_0_0* = 602953770'u32
const PROFILE_HUNTER_ROS_0_0_0* = 2556491372'u32
const PROFILE_LIMO_ROS2_0_0_1* = 1803409470'u32
const PROFILE_LIMO_ROS_0_0_0* = 2011160489'u32
const PROFILE_RANGER_ROS2_0_0_1* = 3843848140'u32
const PROFILE_RANGER_ROS_0_1_0* = 1994716960'u32
const PROFILE_SCOUT_MINI_OMNI_ROS_0_3_3* = 3115481864'u32
const PROFILE_SCOUT_ROS2_0_1_0* = 2966649747'u32
const PROFILE_SCOUT_ROS_0_3_3* = 3566125322'u32
const PROFILE_TITAN_ROS_0_1_0* = 371417601'u32
const PROFILE_TRACER_ROS2_0_1_0* = 3984242740'u32
const PROFILE_TRACER_ROS_0_0_0* = 1704217659'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3* = 330273489'u32
const WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTBMSSTATUS* = 756478153'u32
const WIRE_TYPE_STD_MSGS_MSG_HEADER* = 1051438685'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE* = 1403995258'u32
const WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTSTATUS* = 1545351409'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT* = 1571244019'u32
const WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE* = 1872740098'u32
const WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTLIGHTSTATE* = 1904982770'u32
const WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY* = 1939916691'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE* = 2430634955'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST* = 2728878210'u32
const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME* = 2749373673'u32
const WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTMOTORSTATE* = 3246500489'u32
const WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTLIGHTCMD* = 3284720527'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION* = 3542516987'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE* = 3617021779'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM* = 3634546013'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED* = 3741478445'u32
const WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTDRIVERSTATE* = 3772078606'u32
const WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTRSSTATUS* = 4263365726'u32
const CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_BREATH* = 2'i32
const CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CONST_OFF* = 0'i32
const CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CONST_ON* = 1'i32
const CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CUSTOM* = 3'i32
const CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_LIGHT_ID_FRONT* = 0'i32
const CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_LIGHT_ID_REAR* = 1'i32
const CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_FRONT_LEFT* = 1'i32
const CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_FRONT_RIGHT* = 0'i32
const CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_REAR_LEFT* = 3'i32
const CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_REAR_RIGHT* = 2'i32
const CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_BASE_STATE_NORMAL* = 0'i32
const CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_BASE_STATE_ESTOP* = 1'i32
const CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_CONTROL_MODE_RC* = 0'i32
const CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_CONTROL_MODE_CAN* = 1'i32

const OfficialRecordChunks = [
  ",builtin_interfaces/msg/Time,geometry_msgs/msg/Point,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistWithCovariance,geometry_msgs/msg/Vector3,nav_msgs/msg/Odometry,scout_msgs/msg/ScoutBmsStatus,scout_msgs/msg/ScoutDriverState,scout_msgs/msg/ScoutLightCmd,scout_msgs/msg/ScoutLightState,scout_msgs/msg/ScoutMotorState,scout_msgs/msg/ScoutRsStatus,scout_msgs/msg/ScoutStatus,std_msgs/msg/Header,tf2_msgs/msg/TFMessage,",
]
const RouteChunks = [
  ",/bunker_rc_state,/bunker_status,/odom,/tf,/bms_status_msg,/bunker_status,/reset_odom_integrator,/ranger_light_control,/scout_light_control,/light_control,/scout_light_control,/cmd_vel,/cmd_vel,/cmd_vel,/cmd_vel,/cmd_vel,",
]
const FeedbackRouteChunks = [
  ",/bunker_rc_state,/bunker_status,/odom,/tf,/bms_status_msg,",
]
const CommandRouteChunks = [
  ",/reset_odom_integrator,/ranger_light_control,/scout_light_control,/light_control,/cmd_vel,",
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
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.agilex.v1"), import_name("version"))) extern uint32_t uwrosv2_nim_plat_agilex_version(void);""".}
proc rawVersionImpl(): uint32 {.importc: "uwrosv2_nim_plat_agilex_version", cdecl.}
proc rawVersion*(): uint32 {.cdecl.} = rawVersionImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.agilex.v1"), import_name("profile"))) extern uint32_t uwrosv2_nim_plat_agilex_profile(void);""".}
proc rawProfileImpl(): uint32 {.importc: "uwrosv2_nim_plat_agilex_profile", cdecl.}
proc rawProfile*(): uint32 {.cdecl.} = rawProfileImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.agilex.v1"), import_name("wire.encode"))) extern uint32_t uwrosv2_nim_plat_agilex_wire_encode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawEncodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_agilex_wire_encode", cdecl.}
proc rawEncode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawEncodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.agilex.v1"), import_name("wire.decode"))) extern uint32_t uwrosv2_nim_plat_agilex_wire_decode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawDecodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_agilex_wire_decode", cdecl.}
proc rawDecode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawDecodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.agilex.v1"), import_name("feedback.submit"))) extern uint32_t uwrosv2_nim_plat_agilex_feedback_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_agilex_feedback_submit", cdecl.}
proc rawFeedbackSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.agilex.v1"), import_name("feedback.take"))) extern uint32_t uwrosv2_nim_plat_agilex_feedback_take(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackTakeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_agilex_feedback_take", cdecl.}
proc rawFeedbackTake*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackTakeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.agilex.v1"), import_name("command.submit"))) extern uint32_t uwrosv2_nim_plat_agilex_command_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_agilex_command_submit", cdecl.}
proc rawCommandSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.agilex.v1"), import_name("command.result"))) extern uint32_t uwrosv2_nim_plat_agilex_command_result(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandResultImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_agilex_command_result", cdecl.}
proc rawCommandResult*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandResultImpl(a0, a1, a2, a3, a4, a5, a6)

type
  ObservationRecord* = object
    wire: array[44, byte]
    positions: array[4, int]
    wireSize: int
    soc*: float64
    battery_voltage*: float64
    battery_current*: float64
    alarm_status_1*: uint8
  RobotClient* = object
    memoryIndex*: uint32
    capability*: uint64

proc sampleObservation*(): ObservationRecord =
  result.soc = 73.5'f64
  result.battery_voltage = 48.25'f64
  result.battery_current = -1.5'f64
  result.alarm_status_1 = uint8(2)

proc decodeObservation*(data: openArray[byte], recOut: var ObservationRecord): bool =
  if data.len > recOut.wire.len: return false
  recOut.wireSize = data.len
  for i in 0 ..< data.len: recOut.wire[i] = data[i]
  var v_soc: float64
  if not read_soc(data, v_soc, addr recOut.positions[0]): return false
  recOut.soc = v_soc
  var v_battery_voltage: float64
  if not read_battery_voltage(data, v_battery_voltage, addr recOut.positions[1]): return false
  recOut.battery_voltage = v_battery_voltage
  var v_battery_current: float64
  if not read_battery_current(data, v_battery_current, addr recOut.positions[2]): return false
  recOut.battery_current = v_battery_current
  var v_alarm_status_1: uint8
  if not read_alarm_status_1(data, v_alarm_status_1, addr recOut.positions[3]): return false
  recOut.alarm_status_1 = v_alarm_status_1
  return true

proc encodeObservation*(rec: ObservationRecord, outBuf: var openArray[byte]): int =
  let size = if rec.wireSize == 0: sampleFrame.len else: rec.wireSize
  if outBuf.len < size: return 0
  for i in 0 ..< size: outBuf[i] = if rec.wireSize == 0: sampleFrame[i] else: rec.wire[i]
  let at0 = if rec.wireSize == 0: 0 else: rec.positions[0]
  let u_soc = cast[uint64](rec.soc)
  outBuf[at0 + 0] = uint8((u_soc shr 0) and 0xff'u64)
  outBuf[at0 + 1] = uint8((u_soc shr 8) and 0xff'u64)
  outBuf[at0 + 2] = uint8((u_soc shr 16) and 0xff'u64)
  outBuf[at0 + 3] = uint8((u_soc shr 24) and 0xff'u64)
  outBuf[at0 + 4] = uint8((u_soc shr 32) and 0xff'u64)
  outBuf[at0 + 5] = uint8((u_soc shr 40) and 0xff'u64)
  outBuf[at0 + 6] = uint8((u_soc shr 48) and 0xff'u64)
  outBuf[at0 + 7] = uint8((u_soc shr 56) and 0xff'u64)
  let at1 = if rec.wireSize == 0: 16 else: rec.positions[1]
  let u_battery_voltage = cast[uint64](rec.battery_voltage)
  outBuf[at1 + 0] = uint8((u_battery_voltage shr 0) and 0xff'u64)
  outBuf[at1 + 1] = uint8((u_battery_voltage shr 8) and 0xff'u64)
  outBuf[at1 + 2] = uint8((u_battery_voltage shr 16) and 0xff'u64)
  outBuf[at1 + 3] = uint8((u_battery_voltage shr 24) and 0xff'u64)
  outBuf[at1 + 4] = uint8((u_battery_voltage shr 32) and 0xff'u64)
  outBuf[at1 + 5] = uint8((u_battery_voltage shr 40) and 0xff'u64)
  outBuf[at1 + 6] = uint8((u_battery_voltage shr 48) and 0xff'u64)
  outBuf[at1 + 7] = uint8((u_battery_voltage shr 56) and 0xff'u64)
  let at2 = if rec.wireSize == 0: 24 else: rec.positions[2]
  let u_battery_current = cast[uint64](rec.battery_current)
  outBuf[at2 + 0] = uint8((u_battery_current shr 0) and 0xff'u64)
  outBuf[at2 + 1] = uint8((u_battery_current shr 8) and 0xff'u64)
  outBuf[at2 + 2] = uint8((u_battery_current shr 16) and 0xff'u64)
  outBuf[at2 + 3] = uint8((u_battery_current shr 24) and 0xff'u64)
  outBuf[at2 + 4] = uint8((u_battery_current shr 32) and 0xff'u64)
  outBuf[at2 + 5] = uint8((u_battery_current shr 40) and 0xff'u64)
  outBuf[at2 + 6] = uint8((u_battery_current shr 48) and 0xff'u64)
  outBuf[at2 + 7] = uint8((u_battery_current shr 56) and 0xff'u64)
  let at3 = if rec.wireSize == 0: 40 else: rec.positions[3]
  outBuf[at3] = cast[uint8](rec.alarm_status_1)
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
  var raw: array[44, byte]
  let n = encodeObservation(rec, raw)
  if n <= 0: return 22'u32
  c.encodeWire(typeId, bigEndian, raw[0 ..< n], dst, writtenOut)

const DomainDof* = 6
const DomainControlHz* = 200'u32
const AGILEX_CTRL_IDLE* = 0'i32
const AGILEX_CTRL_CAN* = 1'i32
const AGILEX_CTRL_RC* = 2'i32
const AGILEX_LIGHT_CONST_ON* = 1'i32
const AGILEX_LIGHT_BREATH* = 2'i32
const AGILEX_PARK_OFF* = 0'i32
const AGILEX_PARK_ON* = 1'i32
const AGILEX_GRIPPER_ENABLE* = 1'i32

proc wrosReadI32Le(b: openArray[byte], off: int): int32 =
  let u = uint32(b[off]) or (uint32(b[off + 1]) shl 8) or (uint32(b[off + 2]) shl 16) or (uint32(b[off + 3]) shl 24)
  cast[int32](u)

proc wrosWriteI32Le(b: var openArray[byte], off: int, v: int32) =
  let u = cast[uint32](v)
  b[off] = uint8(u and 0xff'u32); b[off + 1] = uint8((u shr 8) and 0xff'u32)
  b[off + 2] = uint8((u shr 16) and 0xff'u32); b[off + 3] = uint8((u shr 24) and 0xff'u32)

type
  AgilexChassisModeCmd* = object
    ctrlModeCode*: int32
    parkBrakeFlag*: int32
    canBusIdx*: int32
    baseStateReq*: int32
    watchdogMs*: int32
  AgilexTwistArmCmd* = object
    driveModeCode*: int32
    armJointIdx*: int32
    linearXMmS*: int32
    angularZMradS*: int32
    jointPosMrad*: int32
  AgilexPiperGripperCmd* = object
    gripperEnableFlag*: int32
    strokeUm*: int32
    effortMn*: int32
    lightModeCode*: int32
    lightPct*: int32
  AgilexPlatformTelemetry* = object
    ctrlModeCode*: int32
    bmsVoltageMv*: int32
    bmsCurrentMa*: int32
    measVelMmS*: int32
    faultCodeWord*: int32
  AgilexChassisModeClient* = object
    client*: RobotClient
    nextSeq*: uint64
  AgilexMobilityArmClient* = object
    client*: RobotClient
    nextSeq*: uint64
  AgilexPiperGripperClient* = object
    client*: RobotClient
    nextSeq*: uint64
  AgilexPlatformTelemetryClient* = object
    client*: RobotClient
    nextSeq*: uint64
  MujocoDriverResult* = object
    remoteStatus*: uint64
    bodyLen*: uint64
    echoedSeq*: uint64

proc sampleAgilexChassisModeCmd*(): AgilexChassisModeCmd =
  result.ctrlModeCode = 1'i32
  result.parkBrakeFlag = 0'i32
  result.canBusIdx = 0'i32
  result.baseStateReq = 1'i32
  result.watchdogMs = 100'i32

proc validate*(r: AgilexChassisModeCmd): bool =
  if r.ctrlModeCode < 0'i32 or r.ctrlModeCode > 3'i32: return false
  if r.parkBrakeFlag < 0'i32 or r.parkBrakeFlag > 1'i32: return false
  if r.canBusIdx < 0'i32 or r.canBusIdx > 3'i32: return false
  if r.baseStateReq < 0'i32 or r.baseStateReq > 4'i32: return false
  if r.watchdogMs < 20'i32 or r.watchdogMs > 2000'i32: return false
  true

proc encode*(r: AgilexChassisModeCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464992513'i32)
  wrosWriteI32Le(outBuf, 4, r.ctrlModeCode)
  wrosWriteI32Le(outBuf, 8, r.parkBrakeFlag)
  wrosWriteI32Le(outBuf, 12, r.canBusIdx)
  wrosWriteI32Le(outBuf, 16, r.baseStateReq)
  wrosWriteI32Le(outBuf, 20, r.watchdogMs)
  24

proc decodeAgilexChassisModeCmd*(data: openArray[byte], recOut: var AgilexChassisModeCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464992513'i32: return false
  recOut.ctrlModeCode = wrosReadI32Le(data, 4)
  recOut.parkBrakeFlag = wrosReadI32Le(data, 8)
  recOut.canBusIdx = wrosReadI32Le(data, 12)
  recOut.baseStateReq = wrosReadI32Le(data, 16)
  recOut.watchdogMs = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleAgilexTwistArmCmd*(): AgilexTwistArmCmd =
  result.driveModeCode = 1'i32
  result.armJointIdx = 0'i32
  result.linearXMmS = 600'i32
  result.angularZMradS = 300'i32
  result.jointPosMrad = 420'i32

proc validate*(r: AgilexTwistArmCmd): bool =
  if r.driveModeCode < 0'i32 or r.driveModeCode > 3'i32: return false
  if r.armJointIdx < 0'i32 or r.armJointIdx > 5'i32: return false
  if r.linearXMmS < -3000'i32 or r.linearXMmS > 3000'i32: return false
  if r.angularZMradS < -2500'i32 or r.angularZMradS > 2500'i32: return false
  if r.jointPosMrad < -3142'i32 or r.jointPosMrad > 3142'i32: return false
  true

proc encode*(r: AgilexTwistArmCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464992514'i32)
  wrosWriteI32Le(outBuf, 4, r.driveModeCode)
  wrosWriteI32Le(outBuf, 8, r.armJointIdx)
  wrosWriteI32Le(outBuf, 12, r.linearXMmS)
  wrosWriteI32Le(outBuf, 16, r.angularZMradS)
  wrosWriteI32Le(outBuf, 20, r.jointPosMrad)
  24

proc decodeAgilexTwistArmCmd*(data: openArray[byte], recOut: var AgilexTwistArmCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464992514'i32: return false
  recOut.driveModeCode = wrosReadI32Le(data, 4)
  recOut.armJointIdx = wrosReadI32Le(data, 8)
  recOut.linearXMmS = wrosReadI32Le(data, 12)
  recOut.angularZMradS = wrosReadI32Le(data, 16)
  recOut.jointPosMrad = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleAgilexPiperGripperCmd*(): AgilexPiperGripperCmd =
  result.gripperEnableFlag = 1'i32
  result.strokeUm = 35000'i32
  result.effortMn = 15000'i32
  result.lightModeCode = 1'i32
  result.lightPct = 80'i32

proc validate*(r: AgilexPiperGripperCmd): bool =
  if r.gripperEnableFlag < 0'i32 or r.gripperEnableFlag > 1'i32: return false
  if r.strokeUm < 0'i32 or r.strokeUm > 70000'i32: return false
  if r.effortMn < 500'i32 or r.effortMn > 50000'i32: return false
  if r.lightModeCode < 0'i32 or r.lightModeCode > 3'i32: return false
  if r.lightPct < 0'i32 or r.lightPct > 100'i32: return false
  true

proc encode*(r: AgilexPiperGripperCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464992515'i32)
  wrosWriteI32Le(outBuf, 4, r.gripperEnableFlag)
  wrosWriteI32Le(outBuf, 8, r.strokeUm)
  wrosWriteI32Le(outBuf, 12, r.effortMn)
  wrosWriteI32Le(outBuf, 16, r.lightModeCode)
  wrosWriteI32Le(outBuf, 20, r.lightPct)
  24

proc decodeAgilexPiperGripperCmd*(data: openArray[byte], recOut: var AgilexPiperGripperCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464992515'i32: return false
  recOut.gripperEnableFlag = wrosReadI32Le(data, 4)
  recOut.strokeUm = wrosReadI32Le(data, 8)
  recOut.effortMn = wrosReadI32Le(data, 12)
  recOut.lightModeCode = wrosReadI32Le(data, 16)
  recOut.lightPct = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleAgilexPlatformTelemetry*(): AgilexPlatformTelemetry =
  result.ctrlModeCode = 1'i32
  result.bmsVoltageMv = 26400'i32
  result.bmsCurrentMa = 3200'i32
  result.measVelMmS = 595'i32
  result.faultCodeWord = 0'i32

proc validate*(r: AgilexPlatformTelemetry): bool =
  if r.ctrlModeCode < 0'i32 or r.ctrlModeCode > 3'i32: return false
  if r.bmsVoltageMv < 20000'i32 or r.bmsVoltageMv > 30500'i32: return false
  if r.bmsCurrentMa < -50000'i32 or r.bmsCurrentMa > 50000'i32: return false
  if r.measVelMmS < -3000'i32 or r.measVelMmS > 3000'i32: return false
  if r.faultCodeWord < 0'i32 or r.faultCodeWord > 65535'i32: return false
  true

proc encode*(r: AgilexPlatformTelemetry, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464992516'i32)
  wrosWriteI32Le(outBuf, 4, r.ctrlModeCode)
  wrosWriteI32Le(outBuf, 8, r.bmsVoltageMv)
  wrosWriteI32Le(outBuf, 12, r.bmsCurrentMa)
  wrosWriteI32Le(outBuf, 16, r.measVelMmS)
  wrosWriteI32Le(outBuf, 20, r.faultCodeWord)
  24

proc decodeAgilexPlatformTelemetry*(data: openArray[byte], recOut: var AgilexPlatformTelemetry): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464992516'i32: return false
  recOut.ctrlModeCode = wrosReadI32Le(data, 4)
  recOut.bmsVoltageMv = wrosReadI32Le(data, 8)
  recOut.bmsCurrentMa = wrosReadI32Le(data, 12)
  recOut.measVelMmS = wrosReadI32Le(data, 16)
  recOut.faultCodeWord = wrosReadI32Le(data, 20)
  recOut.validate()

proc initAgilexChassisModeClient*(client: RobotClient): AgilexChassisModeClient =
  AgilexChassisModeClient(client: client, nextSeq: 1'u64)

proc enableCanControlMode*(s: var AgilexChassisModeClient, cmd: AgilexChassisModeCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initAgilexMobilityArmClient*(client: RobotClient): AgilexMobilityArmClient =
  AgilexMobilityArmClient(client: client, nextSeq: 1'u64)

proc sendMotionTwistOrJoint*(s: var AgilexMobilityArmClient, cmd: AgilexTwistArmCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initAgilexPiperGripperClient*(client: RobotClient): AgilexPiperGripperClient =
  AgilexPiperGripperClient(client: client, nextSeq: 1'u64)

proc setGripperAndLights*(s: var AgilexPiperGripperClient, cmd: AgilexPiperGripperCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initAgilexPlatformTelemetryClient*(client: RobotClient): AgilexPlatformTelemetryClient =
  AgilexPlatformTelemetryClient(client: client, nextSeq: 1'u64)

proc decodeBmsAndMotion*(s: var AgilexPlatformTelemetryClient, cmd: AgilexPlatformTelemetry, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitFeedbackSeq(seq, wire, dst, writtenOut)

const NativeMethodChunks = [
  ",ScoutBase::Connect,ScoutBase::EnableCommandedMode,ScoutBase::SetMotionCommand,ScoutBase::SetLightCommand,ScoutBase::GetRobotState,ScoutBase::GetActuatorState,ScoutBase::GetBmsStatus,ScoutBase::ResetErrorStatus,PiperInterface::EnableArm,PiperInterface::DisableArm,PiperInterface::JointCtrl,PiperInterface::EndPoseCtrl,PiperInterface::GripperCtrl,PiperInterface::EmergencyStop,PiperInterface::GetArmStatus,PiperInterface::GetJointFeedback,",
]
const NativeGroupChunks = [
  ",scout_msgs,piper_msgs,ugv_sdk,",
]
proc hasNativeMethod*(name: string): bool = wrosChunkContains(NativeMethodChunks, name)
proc hasNativeGroup*(name: string): bool = wrosChunkContains(NativeGroupChunks, name)
const MujocoSubmitBytes* = 288
const MujocoResultBytes* = 40
const MujocoStatusOutOfRange* = 13'u64
const MujocoNq* = 8
const MujocoNv* = 8
const MujocoNu* = 7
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
