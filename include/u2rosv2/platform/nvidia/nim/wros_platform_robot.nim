# Complete nvidia Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.
import wros_platform_obs

const ExtensionModule* = "uwvm_ros_v2.platform_extension.nvidia.v1"
const DefaultVersion* = 196864'u32
const DefaultProfileId* = 4155559655'u32
const HasProfile* = true
const HasRt* = false
const BigEndianCdrFlag* = 1'u64 shl 32
const RmwBufferFlag* = 1'u64 shl 33
const WireTypeCount* = 1
const ProfileCount* = 1
const OfficialRecordCount* = 19
const OfficialConstantCount* = 13
const RouteCount* = 3
const RouteSampleCount* = 3
const FeedbackRouteCount* = 1
const CommandRouteCount* = 2
const RtOpCount* = 0
const NativeMethodCount* = 16

const PROFILE_ISAAC_NOVA_3_1_0* = 4155559655'u32
const WIRE_TYPE_ISAAC_ROS_NOVA_INTERFACES_ENCODERTICKS* = 1'u32
const CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_CORRELATEDTIMESTAMP_SYNC_PTP_LOCKED* = 1'i32
const CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_CORRELATEDTIMESTAMP_SYNC_PHC_READY* = 2'i32
const CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_ENCODERTICKS_WHEEL_LEFT* = 0'i32
const CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_ENCODERTICKS_WHEEL_RIGHT* = 1'i32
const CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_NOVADIAGNOSTICS_ORIN_NOMINAL* = 0'i32
const CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_NOVADIAGNOSTICS_ORIN_THERMAL_WARN* = 1'i32
const CONST_NAV2_CONTROLLER_NAV_CMD_AUTONOMOUS* = 2'i32
const CONST_ISAAC_ROS_SEGWAY_RMP_RMP_ENABLE_MOTORS* = 1'i32
const CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_NOVADIAGNOSTICS_ORIN_THERMAL_CRIT* = 2'i32
const CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_CORRELATEDTIMESTAMP_SYNC_HOLDOVER* = 3'i32
const CONST_ISAAC_ROS_SEGWAY_RMP_RMP_DISABLE_MOTORS* = 0'i32
const CONST_NAV2_CONTROLLER_NAV_CMD_TELEOP* = 1'i32
const CONST_ISAAC_ROS_NOVA_NOVA_CARTER_DOF* = 2'i32

const OfficialRecordChunks = [
  ",isaac_ros_nova_interfaces/EncoderTicks,isaac_ros_nova_interfaces/msg/EncoderTicks,isaac_ros_nova_interfaces/msg/CorrelatedTimestamp,isaac_ros_nova_interfaces/msg/NovaDiagnostics,sensor_msgs/msg/JointState,sensor_msgs/msg/Imu,sensor_msgs/msg/BatteryState,nav_msgs/msg/Odometry,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistStamped,diagnostic_msgs/msg/DiagnosticArray,std_srvs/srv/SetBool_Request,std_srvs/srv/SetBool_Response,isaac_ros_nova_interfaces/msg/NovaStatus,isaac_ros_segway_rmp/msg/SegwayStatus,isaac_ros_segway_rmp/srv/ResetIntegrator_Request,isaac_ros_segway_rmp/srv/ResetIntegrator_Response,sensor_msgs/msg/LaserScan,nav_msgs/msg/Path,",
]
const RouteChunks = [
  ",/nvidia/read,/nvidia/call,/nvidia/publish,",
]
const FeedbackRouteChunks = [
  ",/nvidia/read,",
]
const CommandRouteChunks = [
  ",/nvidia/call,/nvidia/publish,",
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
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.nvidia.v1"), import_name("version"))) extern uint32_t uwrosv2_nim_plat_nvidia_version(void);""".}
proc rawVersionImpl(): uint32 {.importc: "uwrosv2_nim_plat_nvidia_version", cdecl.}
proc rawVersion*(): uint32 {.cdecl.} = rawVersionImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.nvidia.v1"), import_name("profile"))) extern uint32_t uwrosv2_nim_plat_nvidia_profile(void);""".}
proc rawProfileImpl(): uint32 {.importc: "uwrosv2_nim_plat_nvidia_profile", cdecl.}
proc rawProfile*(): uint32 {.cdecl.} = rawProfileImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.nvidia.v1"), import_name("wire.encode"))) extern uint32_t uwrosv2_nim_plat_nvidia_wire_encode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawEncodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_nvidia_wire_encode", cdecl.}
proc rawEncode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawEncodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.nvidia.v1"), import_name("wire.decode"))) extern uint32_t uwrosv2_nim_plat_nvidia_wire_decode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawDecodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_nvidia_wire_decode", cdecl.}
proc rawDecode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawDecodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.nvidia.v1"), import_name("feedback.submit"))) extern uint32_t uwrosv2_nim_plat_nvidia_feedback_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_nvidia_feedback_submit", cdecl.}
proc rawFeedbackSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.nvidia.v1"), import_name("feedback.take"))) extern uint32_t uwrosv2_nim_plat_nvidia_feedback_take(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackTakeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_nvidia_feedback_take", cdecl.}
proc rawFeedbackTake*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackTakeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.nvidia.v1"), import_name("command.submit"))) extern uint32_t uwrosv2_nim_plat_nvidia_command_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_nvidia_command_submit", cdecl.}
proc rawCommandSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.nvidia.v1"), import_name("command.result"))) extern uint32_t uwrosv2_nim_plat_nvidia_command_result(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandResultImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_nvidia_command_result", cdecl.}
proc rawCommandResult*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandResultImpl(a0, a1, a2, a3, a4, a5, a6)

type
  ObservationRecord* = object
    wire: array[2048, byte]
    positions: array[3, int]
    wireSize: int
    left_ticks*: uint32
    right_ticks*: uint32
    encoder_timestamp*: uint64
  RobotClient* = object
    memoryIndex*: uint32
    capability*: uint64

proc sampleObservation*(): ObservationRecord =
  result.left_ticks = uint32(305419896)
  result.right_ticks = uint32(7654321)
  result.encoder_timestamp = uint64(4294967301)

proc decodeObservation*(data: openArray[byte], recOut: var ObservationRecord): bool =
  if data.len > recOut.wire.len: return false
  recOut.wireSize = data.len
  for i in 0 ..< data.len: recOut.wire[i] = data[i]
  var v_left_ticks: uint32
  if not read_left_ticks(data, v_left_ticks, addr recOut.positions[0]): return false
  recOut.left_ticks = v_left_ticks
  var v_right_ticks: uint32
  if not read_right_ticks(data, v_right_ticks, addr recOut.positions[1]): return false
  recOut.right_ticks = v_right_ticks
  var v_encoder_timestamp: uint64
  if not read_encoder_timestamp(data, v_encoder_timestamp, addr recOut.positions[2]): return false
  recOut.encoder_timestamp = v_encoder_timestamp
  return true

proc encodeObservation*(rec: ObservationRecord, outBuf: var openArray[byte]): int =
  let size = if rec.wireSize == 0: sampleFrame.len else: rec.wireSize
  if outBuf.len < size: return 0
  for i in 0 ..< size: outBuf[i] = if rec.wireSize == 0: sampleFrame[i] else: rec.wire[i]
  let at0 = if rec.wireSize == 0: 24 else: rec.positions[0]
  let u_left_ticks = uint64(rec.left_ticks)
  outBuf[at0 + 0] = uint8((u_left_ticks shr 0) and 0xff'u64)
  outBuf[at0 + 1] = uint8((u_left_ticks shr 8) and 0xff'u64)
  outBuf[at0 + 2] = uint8((u_left_ticks shr 16) and 0xff'u64)
  outBuf[at0 + 3] = uint8((u_left_ticks shr 24) and 0xff'u64)
  if outBuf[1] == 0:
    for k in 0 ..< 2: swap(outBuf[at0+k], outBuf[at0+3-k])
  let at1 = if rec.wireSize == 0: 28 else: rec.positions[1]
  let u_right_ticks = uint64(rec.right_ticks)
  outBuf[at1 + 0] = uint8((u_right_ticks shr 0) and 0xff'u64)
  outBuf[at1 + 1] = uint8((u_right_ticks shr 8) and 0xff'u64)
  outBuf[at1 + 2] = uint8((u_right_ticks shr 16) and 0xff'u64)
  outBuf[at1 + 3] = uint8((u_right_ticks shr 24) and 0xff'u64)
  if outBuf[1] == 0:
    for k in 0 ..< 2: swap(outBuf[at1+k], outBuf[at1+3-k])
  let at2 = if rec.wireSize == 0: 36 else: rec.positions[2]
  let u_encoder_timestamp = uint64(rec.encoder_timestamp)
  outBuf[at2 + 0] = uint8((u_encoder_timestamp shr 0) and 0xff'u64)
  outBuf[at2 + 1] = uint8((u_encoder_timestamp shr 8) and 0xff'u64)
  outBuf[at2 + 2] = uint8((u_encoder_timestamp shr 16) and 0xff'u64)
  outBuf[at2 + 3] = uint8((u_encoder_timestamp shr 24) and 0xff'u64)
  outBuf[at2 + 4] = uint8((u_encoder_timestamp shr 32) and 0xff'u64)
  outBuf[at2 + 5] = uint8((u_encoder_timestamp shr 40) and 0xff'u64)
  outBuf[at2 + 6] = uint8((u_encoder_timestamp shr 48) and 0xff'u64)
  outBuf[at2 + 7] = uint8((u_encoder_timestamp shr 56) and 0xff'u64)
  if outBuf[1] == 0:
    for k in 0 ..< 4: swap(outBuf[at2+k], outBuf[at2+7-k])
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
  var raw: array[2048, byte]
  let n = encodeObservation(rec, raw)
  if n <= 0: return 22'u32
  c.encodeWire(typeId, bigEndian, raw[0 ..< n], dst, writtenOut)

const DomainDof* = 4
const DomainControlHz* = 100'u32
const NOVA_STATE_UNCONFIGURED* = 1'i32
const NOVA_STATE_ACTIVE* = 3'i32
const NOVA_NAV_TELEOP* = 1'i32
const NOVA_NAV_AUTONOMOUS* = 2'i32
const NOVA_HAWK_SYNC_ON* = 1'i32
const NOVA_LIDAR_XT32* = 2'i32
const NOVA_CORRELATE_OK* = 0'i32
const NOVA_FAULT_NONE* = 0'i32

proc wrosReadI32Le(b: openArray[byte], off: int): int32 =
  let u = uint32(b[off]) or (uint32(b[off + 1]) shl 8) or (uint32(b[off + 2]) shl 16) or (uint32(b[off + 3]) shl 24)
  cast[int32](u)

proc wrosWriteI32Le(b: var openArray[byte], off: int, v: int32) =
  let u = cast[uint32](v)
  b[off] = uint8(u and 0xff'u32); b[off + 1] = uint8((u shr 8) and 0xff'u32)
  b[off + 2] = uint8((u shr 16) and 0xff'u32); b[off + 3] = uint8((u shr 24) and 0xff'u32)

type
  NovaLifecycleModeCmd* = object
    lifecycleReqCode*: int32
    navModeCode*: int32
    rmpDriveEnable*: int32
    sensorRigMask*: int32
    watchdogMs*: int32
  NovaChassisNavCmd* = object
    cmdPriorityCode*: int32
    vxMmS*: int32
    vyMmS*: int32
    wzMradS*: int32
    wheelLimitRpm*: int32
  NovaSensorSyncCmd* = object
    syncEnableBit*: int32
    hawkFpsHz*: int32
    lidarHz*: int32
    ptpOffsetUs*: int32
    exposureUs*: int32
  NovaHealthTelemetry* = object
    platformStateCode*: int32
    leftTicksDelta*: int32
    rightTicksDelta*: int32
    correlateErrUs*: int32
    orinTempMc*: int32
  NovaSystemLifecycleClient* = object
    client*: RobotClient
    nextSeq*: uint64
  NovaOdometryNavClient* = object
    client*: RobotClient
    nextSeq*: uint64
  NovaHawkSensorSyncClient* = object
    client*: RobotClient
    nextSeq*: uint64
  NovaHealthTelemetryClient* = object
    client*: RobotClient
    nextSeq*: uint64
  MujocoDriverResult* = object
    remoteStatus*: uint64
    bodyLen*: uint64
    echoedSeq*: uint64

proc sampleNovaLifecycleModeCmd*(): NovaLifecycleModeCmd =
  result.lifecycleReqCode = 3'i32
  result.navModeCode = 2'i32
  result.rmpDriveEnable = 1'i32
  result.sensorRigMask = 15'i32
  result.watchdogMs = 200'i32

proc validate*(r: NovaLifecycleModeCmd): bool =
  if r.lifecycleReqCode < 1'i32 or r.lifecycleReqCode > 4'i32: return false
  if r.navModeCode < 0'i32 or r.navModeCode > 3'i32: return false
  if r.rmpDriveEnable < 0'i32 or r.rmpDriveEnable > 1'i32: return false
  if r.sensorRigMask < 0'i32 or r.sensorRigMask > 63'i32: return false
  if r.watchdogMs < 20'i32 or r.watchdogMs > 5000'i32: return false
  true

proc encode*(r: NovaLifecycleModeCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464996865'i32)
  wrosWriteI32Le(outBuf, 4, r.lifecycleReqCode)
  wrosWriteI32Le(outBuf, 8, r.navModeCode)
  wrosWriteI32Le(outBuf, 12, r.rmpDriveEnable)
  wrosWriteI32Le(outBuf, 16, r.sensorRigMask)
  wrosWriteI32Le(outBuf, 20, r.watchdogMs)
  24

proc decodeNovaLifecycleModeCmd*(data: openArray[byte], recOut: var NovaLifecycleModeCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464996865'i32: return false
  recOut.lifecycleReqCode = wrosReadI32Le(data, 4)
  recOut.navModeCode = wrosReadI32Le(data, 8)
  recOut.rmpDriveEnable = wrosReadI32Le(data, 12)
  recOut.sensorRigMask = wrosReadI32Le(data, 16)
  recOut.watchdogMs = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleNovaChassisNavCmd*(): NovaChassisNavCmd =
  result.cmdPriorityCode = 2'i32
  result.vxMmS = 1100'i32
  result.vyMmS = 0'i32
  result.wzMradS = 350'i32
  result.wheelLimitRpm = 180'i32

proc validate*(r: NovaChassisNavCmd): bool =
  if r.cmdPriorityCode < 0'i32 or r.cmdPriorityCode > 4'i32: return false
  if r.vxMmS < -2000'i32 or r.vxMmS > 2000'i32: return false
  if r.vyMmS < -500'i32 or r.vyMmS > 500'i32: return false
  if r.wzMradS < -2500'i32 or r.wzMradS > 2500'i32: return false
  if r.wheelLimitRpm < 10'i32 or r.wheelLimitRpm > 400'i32: return false
  true

proc encode*(r: NovaChassisNavCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464996866'i32)
  wrosWriteI32Le(outBuf, 4, r.cmdPriorityCode)
  wrosWriteI32Le(outBuf, 8, r.vxMmS)
  wrosWriteI32Le(outBuf, 12, r.vyMmS)
  wrosWriteI32Le(outBuf, 16, r.wzMradS)
  wrosWriteI32Le(outBuf, 20, r.wheelLimitRpm)
  24

proc decodeNovaChassisNavCmd*(data: openArray[byte], recOut: var NovaChassisNavCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464996866'i32: return false
  recOut.cmdPriorityCode = wrosReadI32Le(data, 4)
  recOut.vxMmS = wrosReadI32Le(data, 8)
  recOut.vyMmS = wrosReadI32Le(data, 12)
  recOut.wzMradS = wrosReadI32Le(data, 16)
  recOut.wheelLimitRpm = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleNovaSensorSyncCmd*(): NovaSensorSyncCmd =
  result.syncEnableBit = 1'i32
  result.hawkFpsHz = 30'i32
  result.lidarHz = 10'i32
  result.ptpOffsetUs = 12'i32
  result.exposureUs = 8500'i32

proc validate*(r: NovaSensorSyncCmd): bool =
  if r.syncEnableBit < 0'i32 or r.syncEnableBit > 1'i32: return false
  if r.hawkFpsHz < 10'i32 or r.hawkFpsHz > 60'i32: return false
  if r.lidarHz < 5'i32 or r.lidarHz > 20'i32: return false
  if r.ptpOffsetUs < -1000'i32 or r.ptpOffsetUs > 1000'i32: return false
  if r.exposureUs < 100'i32 or r.exposureUs > 30000'i32: return false
  true

proc encode*(r: NovaSensorSyncCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464996867'i32)
  wrosWriteI32Le(outBuf, 4, r.syncEnableBit)
  wrosWriteI32Le(outBuf, 8, r.hawkFpsHz)
  wrosWriteI32Le(outBuf, 12, r.lidarHz)
  wrosWriteI32Le(outBuf, 16, r.ptpOffsetUs)
  wrosWriteI32Le(outBuf, 20, r.exposureUs)
  24

proc decodeNovaSensorSyncCmd*(data: openArray[byte], recOut: var NovaSensorSyncCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464996867'i32: return false
  recOut.syncEnableBit = wrosReadI32Le(data, 4)
  recOut.hawkFpsHz = wrosReadI32Le(data, 8)
  recOut.lidarHz = wrosReadI32Le(data, 12)
  recOut.ptpOffsetUs = wrosReadI32Le(data, 16)
  recOut.exposureUs = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleNovaHealthTelemetry*(): NovaHealthTelemetry =
  result.platformStateCode = 3'i32
  result.leftTicksDelta = 2048'i32
  result.rightTicksDelta = 2052'i32
  result.correlateErrUs = 45'i32
  result.orinTempMc = 54200'i32

proc validate*(r: NovaHealthTelemetry): bool =
  if r.platformStateCode < 1'i32 or r.platformStateCode > 4'i32: return false
  if r.leftTicksDelta < -100000'i32 or r.leftTicksDelta > 100000'i32: return false
  if r.rightTicksDelta < -100000'i32 or r.rightTicksDelta > 100000'i32: return false
  if r.correlateErrUs < 0'i32 or r.correlateErrUs > 5000'i32: return false
  if r.orinTempMc < 0'i32 or r.orinTempMc > 95000'i32: return false
  true

proc encode*(r: NovaHealthTelemetry, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464996868'i32)
  wrosWriteI32Le(outBuf, 4, r.platformStateCode)
  wrosWriteI32Le(outBuf, 8, r.leftTicksDelta)
  wrosWriteI32Le(outBuf, 12, r.rightTicksDelta)
  wrosWriteI32Le(outBuf, 16, r.correlateErrUs)
  wrosWriteI32Le(outBuf, 20, r.orinTempMc)
  24

proc decodeNovaHealthTelemetry*(data: openArray[byte], recOut: var NovaHealthTelemetry): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464996868'i32: return false
  recOut.platformStateCode = wrosReadI32Le(data, 4)
  recOut.leftTicksDelta = wrosReadI32Le(data, 8)
  recOut.rightTicksDelta = wrosReadI32Le(data, 12)
  recOut.correlateErrUs = wrosReadI32Le(data, 16)
  recOut.orinTempMc = wrosReadI32Le(data, 20)
  recOut.validate()

proc initNovaSystemLifecycleClient*(client: RobotClient): NovaSystemLifecycleClient =
  NovaSystemLifecycleClient(client: client, nextSeq: 1'u64)

proc activateNovaManager*(s: var NovaSystemLifecycleClient, cmd: NovaLifecycleModeCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initNovaOdometryNavClient*(client: RobotClient): NovaOdometryNavClient =
  NovaOdometryNavClient(client: client, nextSeq: 1'u64)

proc sendCarterTwistCommand*(s: var NovaOdometryNavClient, cmd: NovaChassisNavCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initNovaHawkSensorSyncClient*(client: RobotClient): NovaHawkSensorSyncClient =
  NovaHawkSensorSyncClient(client: client, nextSeq: 1'u64)

proc configureHawkPtpSync*(s: var NovaHawkSensorSyncClient, cmd: NovaSensorSyncCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initNovaHealthTelemetryClient*(client: RobotClient): NovaHealthTelemetryClient =
  NovaHealthTelemetryClient(client: client, nextSeq: 1'u64)

proc decodeEncoderTicks*(s: var NovaHealthTelemetryClient, cmd: NovaHealthTelemetry, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitFeedbackSeq(seq, wire, dst, writtenOut)

const NativeMethodChunks = [
  ",NovaNode::OnConfigure,NovaNode::OnActivate,CorrelatedTimestampDriver::Publish,EncoderTicksNode::PublishTicks,HawkDriverNode::StartStream,LidarDriverNode::StartScan,SegwayRmpNode::SendCmdVel,SegwayRmpNode::GetOdometry,SegwayRmpNode::GetBatteryState,NovaPreflightChecker::RunAll,NovaDiagAggregator::Collect,PtpClockSync::CheckOffset,NovaNode::OnDeactivate,SegwayRmpNode::ResetOdometry,CorrelatedTimestampDriver::Sync,PtpClockSync::GetClockState,",
]
const NativeGroupChunks = [
  ",isaac_ros_nova_interfaces,isaac_ros_nova,isaac_ros_segway_rmp,",
]
proc hasNativeMethod*(name: string): bool = wrosChunkContains(NativeMethodChunks, name)
proc hasNativeGroup*(name: string): bool = wrosChunkContains(NativeGroupChunks, name)
const MujocoSubmitBytes* = 288
const MujocoResultBytes* = 40
const MujocoStatusOutOfRange* = 13'u64
const MujocoNq* = 15
const MujocoNv* = 14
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
