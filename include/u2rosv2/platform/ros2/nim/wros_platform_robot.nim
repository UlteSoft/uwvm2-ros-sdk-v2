# Complete ros2 Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.
import wros_platform_obs

const ExtensionModule* = "uwvm_ros_v2.platform_extension.ros2.v1"
const DefaultVersion* = 131072'u32
const DefaultProfileId* = 1436092777'u32
const HasProfile* = true
const HasRt* = false
const BigEndianCdrFlag* = 1'u64 shl 32
const RmwBufferFlag* = 1'u64 shl 33
const WireTypeCount* = 6
const ProfileCount* = 4
const OfficialRecordCount* = 21
const OfficialConstantCount* = 13
const RouteCount* = 17
const RouteSampleCount* = 12
const FeedbackRouteCount* = 13
const CommandRouteCount* = 4
const RtOpCount* = 0
const NativeMethodCount* = 16

const PROFILE_HUMBLE_2_0_0* = 3154917560'u32
const PROFILE_JAZZY_2_0_0* = 1436092777'u32
const PROFILE_KHI_ROS2_1_0_0* = 2383469745'u32
const PROFILE_MELFA_ROS2_1_0_0* = 1090713434'u32
const WIRE_TYPE_BUILTIN_INTERFACES_DURATION* = 1'u32
const WIRE_TYPE_KHI_MSGS_MSG_ACTUALCURRENT* = 391925530'u32
const WIRE_TYPE_KHI_MSGS_MSG_ERRORINFO* = 1673698667'u32
const WIRE_TYPE_MELFA_MSGS_MSG_CONTROLMODE* = 3875915072'u32
const WIRE_TYPE_MELFA_MSGS_MSG_CONTROLLERTYPE* = 3450438218'u32
const WIRE_TYPE_MELFA_MSGS_MSG_GPIOSTATE* = 1865653082'u32
const CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNCONFIGURED* = 1'i32
const CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_INACTIVE* = 2'i32
const CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_ACTIVE* = 3'i32
const CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_FINALIZED* = 4'i32
const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CONFIGURE* = 1'i32
const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVATE* = 3'i32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING* = 2'i32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED* = 4'i32
const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DEACTIVATE* = 4'i32
const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CLEANUP* = 2'i32
const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_UNCONFIGURED_SHUTDOWN* = 5'i32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN* = 0'i32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED* = 6'i32

const OfficialRecordChunks = [
  ",builtin_interfaces/Duration,khi_msgs/msg/ActualCurrent,khi_msgs/msg/ErrorInfo,melfa_msgs/msg/ControlMode,melfa_msgs/msg/ControllerType,melfa_msgs/msg/GpioState,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,rcl_interfaces/msg/Parameter,rcl_interfaces/msg/ParameterValue,rcl_interfaces/srv/SetParameters_Request,rcl_interfaces/srv/SetParameters_Response,lifecycle_msgs/msg/State,lifecycle_msgs/msg/Transition,lifecycle_msgs/srv/ChangeState_Request,lifecycle_msgs/srv/ChangeState_Response,action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,unique_identifier_msgs/msg/UUID,",
]
const RouteChunks = [
  ",/ros2/read,/ros2/read,/ros2/publish,/ros2/publish,/ros2/call,/ros2/call,/khi_controller0/khi_publisher/actual_current,/khi_controller0/khi_publisher/error_info,/gpio_controller/controller_type,/gpio_controller/hand_io_state,/gpio_controller/io_control_mode,/gpio_controller/io_unit_state,",
]
const FeedbackRouteChunks = [
  ",/ros2/read,/khi_controller0/khi_publisher/actual_current,/khi_controller0/khi_publisher/error_info,/gpio_controller/controller_type,/gpio_controller/hand_io_state,/gpio_controller/io_control_mode,/gpio_controller/io_unit_state,",
]
const CommandRouteChunks = [
  ",/ros2/publish,/ros2/call,",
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
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ros2.v1"), import_name("version"))) extern uint32_t uwrosv2_nim_plat_ros2_version(void);""".}
proc rawVersionImpl(): uint32 {.importc: "uwrosv2_nim_plat_ros2_version", cdecl.}
proc rawVersion*(): uint32 {.cdecl.} = rawVersionImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ros2.v1"), import_name("profile"))) extern uint32_t uwrosv2_nim_plat_ros2_profile(void);""".}
proc rawProfileImpl(): uint32 {.importc: "uwrosv2_nim_plat_ros2_profile", cdecl.}
proc rawProfile*(): uint32 {.cdecl.} = rawProfileImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ros2.v1"), import_name("wire.encode"))) extern uint32_t uwrosv2_nim_plat_ros2_wire_encode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawEncodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_ros2_wire_encode", cdecl.}
proc rawEncode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawEncodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ros2.v1"), import_name("wire.decode"))) extern uint32_t uwrosv2_nim_plat_ros2_wire_decode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawDecodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_ros2_wire_decode", cdecl.}
proc rawDecode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawDecodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ros2.v1"), import_name("feedback.submit"))) extern uint32_t uwrosv2_nim_plat_ros2_feedback_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_ros2_feedback_submit", cdecl.}
proc rawFeedbackSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ros2.v1"), import_name("feedback.take"))) extern uint32_t uwrosv2_nim_plat_ros2_feedback_take(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackTakeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_ros2_feedback_take", cdecl.}
proc rawFeedbackTake*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackTakeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ros2.v1"), import_name("command.submit"))) extern uint32_t uwrosv2_nim_plat_ros2_command_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_ros2_command_submit", cdecl.}
proc rawCommandSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ros2.v1"), import_name("command.result"))) extern uint32_t uwrosv2_nim_plat_ros2_command_result(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandResultImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_ros2_command_result", cdecl.}
proc rawCommandResult*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandResultImpl(a0, a1, a2, a3, a4, a5, a6)

type
  ObservationRecord* = object
    wire: array[15, byte]
    positions: array[2, int]
    wireSize: int
    sec*: int32
    nanosec*: uint32
  RobotClient* = object
    memoryIndex*: uint32
    capability*: uint64

proc sampleObservation*(): ObservationRecord =
  result.sec = int32(-2)
  result.nanosec = uint32(300000000)

proc decodeObservation*(data: openArray[byte], recOut: var ObservationRecord): bool =
  if data.len > recOut.wire.len: return false
  recOut.wireSize = data.len
  for i in 0 ..< data.len: recOut.wire[i] = data[i]
  var v_sec: int32
  if not read_sec(data, v_sec, addr recOut.positions[0]): return false
  recOut.sec = v_sec
  var v_nanosec: uint32
  if not read_nanosec(data, v_nanosec, addr recOut.positions[1]): return false
  recOut.nanosec = v_nanosec
  return true

proc encodeObservation*(rec: ObservationRecord, outBuf: var openArray[byte]): int =
  let size = if rec.wireSize == 0: sampleFrame.len else: rec.wireSize
  if outBuf.len < size: return 0
  for i in 0 ..< size: outBuf[i] = if rec.wireSize == 0: sampleFrame[i] else: rec.wire[i]
  let at0 = if rec.wireSize == 0: 4 else: rec.positions[0]
  let u_sec = uint64(cast[uint32](rec.sec))
  outBuf[at0 + 0] = uint8((u_sec shr 0) and 0xff'u64)
  outBuf[at0 + 1] = uint8((u_sec shr 8) and 0xff'u64)
  outBuf[at0 + 2] = uint8((u_sec shr 16) and 0xff'u64)
  outBuf[at0 + 3] = uint8((u_sec shr 24) and 0xff'u64)
  if outBuf[1] == 0:
    for k in 0 ..< 2: swap(outBuf[at0+k], outBuf[at0+3-k])
  let at1 = if rec.wireSize == 0: 8 else: rec.positions[1]
  let u_nanosec = uint64(rec.nanosec)
  outBuf[at1 + 0] = uint8((u_nanosec shr 0) and 0xff'u64)
  outBuf[at1 + 1] = uint8((u_nanosec shr 8) and 0xff'u64)
  outBuf[at1 + 2] = uint8((u_nanosec shr 16) and 0xff'u64)
  outBuf[at1 + 3] = uint8((u_nanosec shr 24) and 0xff'u64)
  if outBuf[1] == 0:
    for k in 0 ..< 2: swap(outBuf[at1+k], outBuf[at1+3-k])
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
  var raw: array[15, byte]
  let n = encodeObservation(rec, raw)
  if n <= 0: return 22'u32
  c.encodeWire(typeId, bigEndian, raw[0 ..< n], dst, writtenOut)

const DomainDof* = 8
const DomainControlHz* = 500'u32
const ROS2_LC_UNCONFIGURED* = 1'i32
const ROS2_LC_INACTIVE* = 2'i32
const ROS2_LC_ACTIVE* = 3'i32
const ROS2_LC_FINALIZED* = 4'i32
const ROS2_QOS_SYSTEM_DEFAULT* = 0'i32
const ROS2_QOS_SENSOR_DATA* = 1'i32
const ROS2_QOS_RELIABLE* = 1'i32
const ROS2_ACTION_EXECUTING* = 2'i32

proc wrosReadI32Le(b: openArray[byte], off: int): int32 =
  let u = uint32(b[off]) or (uint32(b[off + 1]) shl 8) or (uint32(b[off + 2]) shl 16) or (uint32(b[off + 3]) shl 24)
  cast[int32](u)

proc wrosWriteI32Le(b: var openArray[byte], off: int, v: int32) =
  let u = cast[uint32](v)
  b[off] = uint8(u and 0xff'u32); b[off + 1] = uint8((u shr 8) and 0xff'u32)
  b[off + 2] = uint8((u shr 16) and 0xff'u32); b[off + 3] = uint8((u shr 24) and 0xff'u32)

type
  Ros2LifecycleTransitionCmd* = object
    transitionId*: int32
    targetStateId*: int32
    intraProcessBit*: int32
    executorThreads*: int32
    livelinessMs*: int32
  Ros2QosPublishCmd* = object
    reliabilityCode*: int32
    durabilityCode*: int32
    historyDepth*: int32
    deadlineMs*: int32
    durationSec*: int32
  Ros2ActionGoalCmd* = object
    goalOpCode*: int32
    uuidTagHi*: int32
    feedbackRateHz*: int32
    timeoutMs*: int32
    cancelAllBit*: int32
  Ros2ExecutorTelemetry* = object
    lifecycleStateId*: int32
    durSec*: int32
    durSubsecUs*: int32
    qosDeadlineMissed*: int32
    executorJitterUs*: int32
  Ros2LifecycleNodeClient* = object
    client*: RobotClient
    nextSeq*: uint64
  Ros2QosPublisherClient* = object
    client*: RobotClient
    nextSeq*: uint64
  Ros2ActionServiceClient* = object
    client*: RobotClient
    nextSeq*: uint64
  Ros2ExecutorTelemetryClient* = object
    client*: RobotClient
    nextSeq*: uint64
  MujocoDriverResult* = object
    remoteStatus*: uint64
    bodyLen*: uint64
    echoedSeq*: uint64

proc sampleRos2LifecycleTransitionCmd*(): Ros2LifecycleTransitionCmd =
  result.transitionId = 3'i32
  result.targetStateId = 3'i32
  result.intraProcessBit = 1'i32
  result.executorThreads = 1'i32
  result.livelinessMs = 500'i32

proc validate*(r: Ros2LifecycleTransitionCmd): bool =
  if r.transitionId < 1'i32 or r.transitionId > 7'i32: return false
  if r.targetStateId < 1'i32 or r.targetStateId > 4'i32: return false
  if r.intraProcessBit < 0'i32 or r.intraProcessBit > 1'i32: return false
  if r.executorThreads < 1'i32 or r.executorThreads > 16'i32: return false
  if r.livelinessMs < 10'i32 or r.livelinessMs > 10000'i32: return false
  true

proc encode*(r: Ros2LifecycleTransitionCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464999169'i32)
  wrosWriteI32Le(outBuf, 4, r.transitionId)
  wrosWriteI32Le(outBuf, 8, r.targetStateId)
  wrosWriteI32Le(outBuf, 12, r.intraProcessBit)
  wrosWriteI32Le(outBuf, 16, r.executorThreads)
  wrosWriteI32Le(outBuf, 20, r.livelinessMs)
  24

proc decodeRos2LifecycleTransitionCmd*(data: openArray[byte], recOut: var Ros2LifecycleTransitionCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464999169'i32: return false
  recOut.transitionId = wrosReadI32Le(data, 4)
  recOut.targetStateId = wrosReadI32Le(data, 8)
  recOut.intraProcessBit = wrosReadI32Le(data, 12)
  recOut.executorThreads = wrosReadI32Le(data, 16)
  recOut.livelinessMs = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleRos2QosPublishCmd*(): Ros2QosPublishCmd =
  result.reliabilityCode = 1'i32
  result.durabilityCode = 1'i32
  result.historyDepth = 10'i32
  result.deadlineMs = 20'i32
  result.durationSec = 2'i32

proc validate*(r: Ros2QosPublishCmd): bool =
  if r.reliabilityCode < 0'i32 or r.reliabilityCode > 2'i32: return false
  if r.durabilityCode < 0'i32 or r.durabilityCode > 2'i32: return false
  if r.historyDepth < 1'i32 or r.historyDepth > 1024'i32: return false
  if r.deadlineMs < 1'i32 or r.deadlineMs > 10000'i32: return false
  if r.durationSec < 0'i32 or r.durationSec > 86400'i32: return false
  true

proc encode*(r: Ros2QosPublishCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464999170'i32)
  wrosWriteI32Le(outBuf, 4, r.reliabilityCode)
  wrosWriteI32Le(outBuf, 8, r.durabilityCode)
  wrosWriteI32Le(outBuf, 12, r.historyDepth)
  wrosWriteI32Le(outBuf, 16, r.deadlineMs)
  wrosWriteI32Le(outBuf, 20, r.durationSec)
  24

proc decodeRos2QosPublishCmd*(data: openArray[byte], recOut: var Ros2QosPublishCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464999170'i32: return false
  recOut.reliabilityCode = wrosReadI32Le(data, 4)
  recOut.durabilityCode = wrosReadI32Le(data, 8)
  recOut.historyDepth = wrosReadI32Le(data, 12)
  recOut.deadlineMs = wrosReadI32Le(data, 16)
  recOut.durationSec = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleRos2ActionGoalCmd*(): Ros2ActionGoalCmd =
  result.goalOpCode = 1'i32
  result.uuidTagHi = 2048'i32
  result.feedbackRateHz = 50'i32
  result.timeoutMs = 5000'i32
  result.cancelAllBit = 0'i32

proc validate*(r: Ros2ActionGoalCmd): bool =
  if r.goalOpCode < 1'i32 or r.goalOpCode > 4'i32: return false
  if r.uuidTagHi < 1'i32 or r.uuidTagHi > 999999'i32: return false
  if r.feedbackRateHz < 1'i32 or r.feedbackRateHz > 500'i32: return false
  if r.timeoutMs < 10'i32 or r.timeoutMs > 60000'i32: return false
  if r.cancelAllBit < 0'i32 or r.cancelAllBit > 1'i32: return false
  true

proc encode*(r: Ros2ActionGoalCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464999171'i32)
  wrosWriteI32Le(outBuf, 4, r.goalOpCode)
  wrosWriteI32Le(outBuf, 8, r.uuidTagHi)
  wrosWriteI32Le(outBuf, 12, r.feedbackRateHz)
  wrosWriteI32Le(outBuf, 16, r.timeoutMs)
  wrosWriteI32Le(outBuf, 20, r.cancelAllBit)
  24

proc decodeRos2ActionGoalCmd*(data: openArray[byte], recOut: var Ros2ActionGoalCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464999171'i32: return false
  recOut.goalOpCode = wrosReadI32Le(data, 4)
  recOut.uuidTagHi = wrosReadI32Le(data, 8)
  recOut.feedbackRateHz = wrosReadI32Le(data, 12)
  recOut.timeoutMs = wrosReadI32Le(data, 16)
  recOut.cancelAllBit = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleRos2ExecutorTelemetry*(): Ros2ExecutorTelemetry =
  result.lifecycleStateId = 3'i32
  result.durSec = 4'i32
  result.durSubsecUs = 50000'i32
  result.qosDeadlineMissed = 0'i32
  result.executorJitterUs = 42'i32

proc validate*(r: Ros2ExecutorTelemetry): bool =
  if r.lifecycleStateId < 1'i32 or r.lifecycleStateId > 4'i32: return false
  if r.durSec < -1000000'i32 or r.durSec > 1000000'i32: return false
  if r.durSubsecUs < 0'i32 or r.durSubsecUs > 999999'i32: return false
  if r.qosDeadlineMissed < 0'i32 or r.qosDeadlineMissed > 10000'i32: return false
  if r.executorJitterUs < 0'i32 or r.executorJitterUs > 50000'i32: return false
  true

proc encode*(r: Ros2ExecutorTelemetry, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464999172'i32)
  wrosWriteI32Le(outBuf, 4, r.lifecycleStateId)
  wrosWriteI32Le(outBuf, 8, r.durSec)
  wrosWriteI32Le(outBuf, 12, r.durSubsecUs)
  wrosWriteI32Le(outBuf, 16, r.qosDeadlineMissed)
  wrosWriteI32Le(outBuf, 20, r.executorJitterUs)
  24

proc decodeRos2ExecutorTelemetry*(data: openArray[byte], recOut: var Ros2ExecutorTelemetry): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464999172'i32: return false
  recOut.lifecycleStateId = wrosReadI32Le(data, 4)
  recOut.durSec = wrosReadI32Le(data, 8)
  recOut.durSubsecUs = wrosReadI32Le(data, 12)
  recOut.qosDeadlineMissed = wrosReadI32Le(data, 16)
  recOut.executorJitterUs = wrosReadI32Le(data, 20)
  recOut.validate()

proc initRos2LifecycleNodeClient*(client: RobotClient): Ros2LifecycleNodeClient =
  Ros2LifecycleNodeClient(client: client, nextSeq: 1'u64)

proc triggerLifecycleTransition*(s: var Ros2LifecycleNodeClient, cmd: Ros2LifecycleTransitionCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initRos2QosPublisherClient*(client: RobotClient): Ros2QosPublisherClient =
  Ros2QosPublisherClient(client: client, nextSeq: 1'u64)

proc publishWithQosProfile*(s: var Ros2QosPublisherClient, cmd: Ros2QosPublishCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initRos2ActionServiceClient*(client: RobotClient): Ros2ActionServiceClient =
  Ros2ActionServiceClient(client: client, nextSeq: 1'u64)

proc sendGoalOrCancelAction*(s: var Ros2ActionServiceClient, cmd: Ros2ActionGoalCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initRos2ExecutorTelemetryClient*(client: RobotClient): Ros2ExecutorTelemetryClient =
  Ros2ExecutorTelemetryClient(client: client, nextSeq: 1'u64)

proc readDurationAndQosMetrics*(s: var Ros2ExecutorTelemetryClient, cmd: Ros2ExecutorTelemetry, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitFeedbackSeq(seq, wire, dst, writtenOut)

const NativeMethodChunks = [
  ",rclcpp::Node::create_publisher,rclcpp::Node::create_subscription,rclcpp::Node::create_client,rclcpp::Node::create_service,rclcpp::Node::create_wall_timer,rclcpp::Node::declare_parameter,LifecycleNode::on_configure,LifecycleNode::on_activate,LifecycleNode::trigger_transition,rclcpp_action::Client::async_send_goal,rclcpp_action::Client::async_cancel_goal,SingleThreadedExecutor::spin,rclcpp::init,rclcpp::shutdown,LifecycleNode::on_deactivate,LifecycleNode::on_cleanup,",
]
const NativeGroupChunks = [
  ",rclcpp,rclcpp_lifecycle,rclcpp_action,builtin_interfaces,",
]
proc hasNativeMethod*(name: string): bool = wrosChunkContains(NativeMethodChunks, name)
proc hasNativeGroup*(name: string): bool = wrosChunkContains(NativeGroupChunks, name)
const MujocoSubmitBytes* = 288
const MujocoResultBytes* = 40
const MujocoStatusOutOfRange* = 13'u64
const MujocoNq* = 13
const MujocoNv* = 13
const MujocoNu* = 8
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
