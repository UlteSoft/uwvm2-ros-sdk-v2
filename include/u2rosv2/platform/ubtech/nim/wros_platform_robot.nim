# Complete ubtech Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.
import wros_platform_obs

const ExtensionModule* = "uwvm_ros_v2.platform_extension.ubtech.v1"
const DefaultVersion* = 65536'u32
const DefaultProfileId* = 4288009472'u32
const HasProfile* = true
const HasRt* = false
const BigEndianCdrFlag* = 1'u64 shl 32
const RmwBufferFlag* = 1'u64 shl 33
const WireTypeCount* = 1
const ProfileCount* = 1
const OfficialRecordCount* = 18
const OfficialConstantCount* = 13
const RouteCount* = 3
const RouteSampleCount* = 3
const FeedbackRouteCount* = 1
const CommandRouteCount* = 2
const RtOpCount* = 0
const NativeMethodCount* = 16

const PROFILE_TK_SDK_1_0_0* = 4288009472'u32
const WIRE_TYPE_GRAB_DEMO_MSGS_GRASPCANDIDATE* = 1'u32
const CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_STAND* = 0'i32
const CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_WALK* = 1'i32
const CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_CROUCH* = 2'i32
const CONST_GRAB_DEMO_MSGS_MSG_GRASPCANDIDATE_HAND_LEFT* = 0'i32
const CONST_GRAB_DEMO_MSGS_MSG_GRASPCANDIDATE_HAND_RIGHT* = 1'i32
const CONST_WALKER_MSGS_MSG_JOINTCOMMAND_MODE_POSITION* = 1'i32
const CONST_WALKER_MSGS_MSG_POWERSTATE_SERVO_POWER_ON* = 1'i32
const CONST_WALKER_MSGS_MSG_HANDSTATUS_GRASP_CONFIRMED* = 1'i32
const CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_STOP* = 3'i32
const CONST_WALKER_MSGS_MSG_JOINTCOMMAND_MODE_VELOCITY* = 2'i32
const CONST_WALKER_MSGS_MSG_JOINTCOMMAND_MODE_TORQUE* = 3'i32
const CONST_WALKER_MSGS_MSG_POWERSTATE_SERVO_POWER_OFF* = 0'i32
const CONST_WALKER_MSGS_MSG_HANDSTATUS_GRASP_IDLE* = 0'i32

const OfficialRecordChunks = [
  ",grab_demo_msgs/GraspCandidate,grab_demo_msgs/msg/GraspCandidate,walker_msgs/msg/JointState,walker_msgs/msg/JointCommand,walker_msgs/msg/WalkCommand,walker_msgs/msg/HandStatus,walker_msgs/msg/PowerState,walker_msgs/srv/TaskCall_Request,walker_msgs/srv/TaskCall_Response,walker_msgs/srv/GetGaitState_Request,walker_msgs/srv/GetGaitState_Response,walker_msgs/msg/BimanualPose,walker_msgs/msg/ImuFeedback,walker_msgs/srv/SetControlMode_Request,walker_msgs/srv/SetControlMode_Response,walker_msgs/msg/WalkStatus,walker_msgs/msg/DualArmTrajectory,walker_msgs/msg/GripperStatus,",
]
const RouteChunks = [
  ",/ubtech/read,/ubtech/call,/ubtech/publish,",
]
const FeedbackRouteChunks = [
  ",/ubtech/read,",
]
const CommandRouteChunks = [
  ",/ubtech/call,/ubtech/publish,",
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
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ubtech.v1"), import_name("version"))) extern uint32_t uwrosv2_nim_plat_ubtech_version(void);""".}
proc rawVersionImpl(): uint32 {.importc: "uwrosv2_nim_plat_ubtech_version", cdecl.}
proc rawVersion*(): uint32 {.cdecl.} = rawVersionImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ubtech.v1"), import_name("profile"))) extern uint32_t uwrosv2_nim_plat_ubtech_profile(void);""".}
proc rawProfileImpl(): uint32 {.importc: "uwrosv2_nim_plat_ubtech_profile", cdecl.}
proc rawProfile*(): uint32 {.cdecl.} = rawProfileImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ubtech.v1"), import_name("wire.encode"))) extern uint32_t uwrosv2_nim_plat_ubtech_wire_encode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawEncodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_ubtech_wire_encode", cdecl.}
proc rawEncode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawEncodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ubtech.v1"), import_name("wire.decode"))) extern uint32_t uwrosv2_nim_plat_ubtech_wire_decode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawDecodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_ubtech_wire_decode", cdecl.}
proc rawDecode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawDecodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ubtech.v1"), import_name("feedback.submit"))) extern uint32_t uwrosv2_nim_plat_ubtech_feedback_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_ubtech_feedback_submit", cdecl.}
proc rawFeedbackSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ubtech.v1"), import_name("feedback.take"))) extern uint32_t uwrosv2_nim_plat_ubtech_feedback_take(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackTakeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_ubtech_feedback_take", cdecl.}
proc rawFeedbackTake*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackTakeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ubtech.v1"), import_name("command.submit"))) extern uint32_t uwrosv2_nim_plat_ubtech_command_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_ubtech_command_submit", cdecl.}
proc rawCommandSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ubtech.v1"), import_name("command.result"))) extern uint32_t uwrosv2_nim_plat_ubtech_command_result(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandResultImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_ubtech_command_result", cdecl.}
proc rawCommandResult*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandResultImpl(a0, a1, a2, a3, a4, a5, a6)

type
  ObservationRecord* = object
    wire: array[2048, byte]
    positions: array[2, int]
    wireSize: int
    confidence*: float32
    pose_pose_position_z*: float64
  RobotClient* = object
    memoryIndex*: uint32
    capability*: uint64

proc sampleObservation*(): ObservationRecord =
  result.confidence = 0.75'f32
  result.pose_pose_position_z = 0.125'f64

proc decodeObservation*(data: openArray[byte], recOut: var ObservationRecord): bool =
  if data.len > recOut.wire.len: return false
  recOut.wireSize = data.len
  for i in 0 ..< data.len: recOut.wire[i] = data[i]
  var v_confidence: float32
  if not read_confidence(data, v_confidence, addr recOut.positions[0]): return false
  recOut.confidence = v_confidence
  var v_pose_pose_position_z: float64
  if not read_pose_pose_position_z(data, v_pose_pose_position_z, addr recOut.positions[1]): return false
  recOut.pose_pose_position_z = v_pose_pose_position_z
  return true

proc encodeObservation*(rec: ObservationRecord, outBuf: var openArray[byte]): int =
  let size = if rec.wireSize == 0: sampleFrame.len else: rec.wireSize
  if outBuf.len < size: return 0
  for i in 0 ..< size: outBuf[i] = if rec.wireSize == 0: sampleFrame[i] else: rec.wire[i]
  let at0 = if rec.wireSize == 0: 112 else: rec.positions[0]
  let u_confidence = uint64(cast[uint32](rec.confidence))
  outBuf[at0 + 0] = uint8((u_confidence shr 0) and 0xff'u64)
  outBuf[at0 + 1] = uint8((u_confidence shr 8) and 0xff'u64)
  outBuf[at0 + 2] = uint8((u_confidence shr 16) and 0xff'u64)
  outBuf[at0 + 3] = uint8((u_confidence shr 24) and 0xff'u64)
  if outBuf[1] == 0:
    for k in 0 ..< 2: swap(outBuf[at0+k], outBuf[at0+3-k])
  let at1 = if rec.wireSize == 0: 60 else: rec.positions[1]
  let u_pose_pose_position_z = cast[uint64](rec.pose_pose_position_z)
  outBuf[at1 + 0] = uint8((u_pose_pose_position_z shr 0) and 0xff'u64)
  outBuf[at1 + 1] = uint8((u_pose_pose_position_z shr 8) and 0xff'u64)
  outBuf[at1 + 2] = uint8((u_pose_pose_position_z shr 16) and 0xff'u64)
  outBuf[at1 + 3] = uint8((u_pose_pose_position_z shr 24) and 0xff'u64)
  outBuf[at1 + 4] = uint8((u_pose_pose_position_z shr 32) and 0xff'u64)
  outBuf[at1 + 5] = uint8((u_pose_pose_position_z shr 40) and 0xff'u64)
  outBuf[at1 + 6] = uint8((u_pose_pose_position_z shr 48) and 0xff'u64)
  outBuf[at1 + 7] = uint8((u_pose_pose_position_z shr 56) and 0xff'u64)
  if outBuf[1] == 0:
    for k in 0 ..< 4: swap(outBuf[at1+k], outBuf[at1+7-k])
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

const DomainDof* = 32
const DomainControlHz* = 500'u32
const WALKER_GAIT_STAND* = 0'i32
const WALKER_GAIT_WALK* = 1'i32
const WALKER_GAIT_CROUCH* = 2'i32
const WALKER_LIMB_UPPER* = 1'i32
const WALKER_LIMB_LOWER* = 2'i32
const WALKER_HAND_LEFT* = 0'i32
const WALKER_HAND_RIGHT* = 1'i32
const WALKER_SERVO_ENABLED* = 1'i32

proc wrosReadI32Le(b: openArray[byte], off: int): int32 =
  let u = uint32(b[off]) or (uint32(b[off + 1]) shl 8) or (uint32(b[off + 2]) shl 16) or (uint32(b[off + 3]) shl 24)
  cast[int32](u)

proc wrosWriteI32Le(b: var openArray[byte], off: int, v: int32) =
  let u = cast[uint32](v)
  b[off] = uint8(u and 0xff'u32); b[off + 1] = uint8((u shr 8) and 0xff'u32)
  b[off + 2] = uint8((u shr 16) and 0xff'u32); b[off + 3] = uint8((u shr 24) and 0xff'u32)

type
  WalkerGaitModeCmd* = object
    gaitModeCode*: int32
    servoPowerBit*: int32
    walkStepHzX10*: int32
    stepLengthMm*: int32
    watchdogMs*: int32
  WalkerLimbJointCmd* = object
    limbGroupCode*: int32
    jointIndex*: int32
    posQMrad*: int32
    velDqMradS*: int32
    stiffnessPermille*: int32
  WalkerHandGraspCmd* = object
    handSideCode*: int32
    candidateScorePermille*: int32
    graspWidthUm*: int32
    graspForceMn*: int32
    objectClassId*: int32
  WalkerHumanoidTelemetry* = object
    gaitModeCode*: int32
    battSocPct*: int32
    jointQMrad*: int32
    servoTempMc*: int32
    graspContactBit*: int32
  WalkerGaitLifecycleClient* = object
    client*: RobotClient
    nextSeq*: uint64
  WalkerLimbMotionClient* = object
    client*: RobotClient
    nextSeq*: uint64
  WalkerHandGraspClient* = object
    client*: RobotClient
    nextSeq*: uint64
  WalkerHumanoidTelemetryClient* = object
    client*: RobotClient
    nextSeq*: uint64
  MujocoDriverResult* = object
    remoteStatus*: uint64
    bodyLen*: uint64
    echoedSeq*: uint64

proc sampleWalkerGaitModeCmd*(): WalkerGaitModeCmd =
  result.gaitModeCode = 1'i32
  result.servoPowerBit = 1'i32
  result.walkStepHzX10 = 15'i32
  result.stepLengthMm = 220'i32
  result.watchdogMs = 100'i32

proc validate*(r: WalkerGaitModeCmd): bool =
  if r.gaitModeCode < 0'i32 or r.gaitModeCode > 5'i32: return false
  if r.servoPowerBit < 0'i32 or r.servoPowerBit > 1'i32: return false
  if r.walkStepHzX10 < 5'i32 or r.walkStepHzX10 > 30'i32: return false
  if r.stepLengthMm < 0'i32 or r.stepLengthMm > 450'i32: return false
  if r.watchdogMs < 10'i32 or r.watchdogMs > 5000'i32: return false
  true

proc encode*(r: WalkerGaitModeCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464999681'i32)
  wrosWriteI32Le(outBuf, 4, r.gaitModeCode)
  wrosWriteI32Le(outBuf, 8, r.servoPowerBit)
  wrosWriteI32Le(outBuf, 12, r.walkStepHzX10)
  wrosWriteI32Le(outBuf, 16, r.stepLengthMm)
  wrosWriteI32Le(outBuf, 20, r.watchdogMs)
  24

proc decodeWalkerGaitModeCmd*(data: openArray[byte], recOut: var WalkerGaitModeCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464999681'i32: return false
  recOut.gaitModeCode = wrosReadI32Le(data, 4)
  recOut.servoPowerBit = wrosReadI32Le(data, 8)
  recOut.walkStepHzX10 = wrosReadI32Le(data, 12)
  recOut.stepLengthMm = wrosReadI32Le(data, 16)
  recOut.watchdogMs = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleWalkerLimbJointCmd*(): WalkerLimbJointCmd =
  result.limbGroupCode = 1'i32
  result.jointIndex = 6'i32
  result.posQMrad = 480'i32
  result.velDqMradS = 950'i32
  result.stiffnessPermille = 750'i32

proc validate*(r: WalkerLimbJointCmd): bool =
  if r.limbGroupCode < 1'i32 or r.limbGroupCode > 2'i32: return false
  if r.jointIndex < 0'i32 or r.jointIndex > 31'i32: return false
  if r.posQMrad < -3142'i32 or r.posQMrad > 3142'i32: return false
  if r.velDqMradS < -6000'i32 or r.velDqMradS > 6000'i32: return false
  if r.stiffnessPermille < 0'i32 or r.stiffnessPermille > 1000'i32: return false
  true

proc encode*(r: WalkerLimbJointCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464999682'i32)
  wrosWriteI32Le(outBuf, 4, r.limbGroupCode)
  wrosWriteI32Le(outBuf, 8, r.jointIndex)
  wrosWriteI32Le(outBuf, 12, r.posQMrad)
  wrosWriteI32Le(outBuf, 16, r.velDqMradS)
  wrosWriteI32Le(outBuf, 20, r.stiffnessPermille)
  24

proc decodeWalkerLimbJointCmd*(data: openArray[byte], recOut: var WalkerLimbJointCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464999682'i32: return false
  recOut.limbGroupCode = wrosReadI32Le(data, 4)
  recOut.jointIndex = wrosReadI32Le(data, 8)
  recOut.posQMrad = wrosReadI32Le(data, 12)
  recOut.velDqMradS = wrosReadI32Le(data, 16)
  recOut.stiffnessPermille = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleWalkerHandGraspCmd*(): WalkerHandGraspCmd =
  result.handSideCode = 1'i32
  result.candidateScorePermille = 880'i32
  result.graspWidthUm = 48000'i32
  result.graspForceMn = 12000'i32
  result.objectClassId = 12'i32

proc validate*(r: WalkerHandGraspCmd): bool =
  if r.handSideCode < 0'i32 or r.handSideCode > 1'i32: return false
  if r.candidateScorePermille < 0'i32 or r.candidateScorePermille > 1000'i32: return false
  if r.graspWidthUm < 0'i32 or r.graspWidthUm > 95000'i32: return false
  if r.graspForceMn < 500'i32 or r.graspForceMn > 30000'i32: return false
  if r.objectClassId < 0'i32 or r.objectClassId > 10000'i32: return false
  true

proc encode*(r: WalkerHandGraspCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464999683'i32)
  wrosWriteI32Le(outBuf, 4, r.handSideCode)
  wrosWriteI32Le(outBuf, 8, r.candidateScorePermille)
  wrosWriteI32Le(outBuf, 12, r.graspWidthUm)
  wrosWriteI32Le(outBuf, 16, r.graspForceMn)
  wrosWriteI32Le(outBuf, 20, r.objectClassId)
  24

proc decodeWalkerHandGraspCmd*(data: openArray[byte], recOut: var WalkerHandGraspCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464999683'i32: return false
  recOut.handSideCode = wrosReadI32Le(data, 4)
  recOut.candidateScorePermille = wrosReadI32Le(data, 8)
  recOut.graspWidthUm = wrosReadI32Le(data, 12)
  recOut.graspForceMn = wrosReadI32Le(data, 16)
  recOut.objectClassId = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleWalkerHumanoidTelemetry*(): WalkerHumanoidTelemetry =
  result.gaitModeCode = 1'i32
  result.battSocPct = 84'i32
  result.jointQMrad = 479'i32
  result.servoTempMc = 39500'i32
  result.graspContactBit = 1'i32

proc validate*(r: WalkerHumanoidTelemetry): bool =
  if r.gaitModeCode < 0'i32 or r.gaitModeCode > 5'i32: return false
  if r.battSocPct < 0'i32 or r.battSocPct > 100'i32: return false
  if r.jointQMrad < -3142'i32 or r.jointQMrad > 3142'i32: return false
  if r.servoTempMc < 0'i32 or r.servoTempMc > 90000'i32: return false
  if r.graspContactBit < 0'i32 or r.graspContactBit > 1'i32: return false
  true

proc encode*(r: WalkerHumanoidTelemetry, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464999684'i32)
  wrosWriteI32Le(outBuf, 4, r.gaitModeCode)
  wrosWriteI32Le(outBuf, 8, r.battSocPct)
  wrosWriteI32Le(outBuf, 12, r.jointQMrad)
  wrosWriteI32Le(outBuf, 16, r.servoTempMc)
  wrosWriteI32Le(outBuf, 20, r.graspContactBit)
  24

proc decodeWalkerHumanoidTelemetry*(data: openArray[byte], recOut: var WalkerHumanoidTelemetry): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464999684'i32: return false
  recOut.gaitModeCode = wrosReadI32Le(data, 4)
  recOut.battSocPct = wrosReadI32Le(data, 8)
  recOut.jointQMrad = wrosReadI32Le(data, 12)
  recOut.servoTempMc = wrosReadI32Le(data, 16)
  recOut.graspContactBit = wrosReadI32Le(data, 20)
  recOut.validate()

proc initWalkerGaitLifecycleClient*(client: RobotClient): WalkerGaitLifecycleClient =
  WalkerGaitLifecycleClient(client: client, nextSeq: 1'u64)

proc switchWalkerGaitMode*(s: var WalkerGaitLifecycleClient, cmd: WalkerGaitModeCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initWalkerLimbMotionClient*(client: RobotClient): WalkerLimbMotionClient =
  WalkerLimbMotionClient(client: client, nextSeq: 1'u64)

proc publishLimbJointTarget*(s: var WalkerLimbMotionClient, cmd: WalkerLimbJointCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initWalkerHandGraspClient*(client: RobotClient): WalkerHandGraspClient =
  WalkerHandGraspClient(client: client, nextSeq: 1'u64)

proc executeGraspCandidate*(s: var WalkerHandGraspClient, cmd: WalkerHandGraspCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initWalkerHumanoidTelemetryClient*(client: RobotClient): WalkerHumanoidTelemetryClient =
  WalkerHumanoidTelemetryClient(client: client, nextSeq: 1'u64)

proc decodeWalkerTelemetry*(s: var WalkerHumanoidTelemetryClient, cmd: WalkerHumanoidTelemetry, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitFeedbackSeq(seq, wire, dst, writtenOut)

const NativeMethodChunks = [
  ",WalkerSdk::Connect,WalkerSdk::EnableServos,WalkerSdk::SwitchGaitMode,WalkerSdk::SendWalkVelocity,WalkerSdk::SendUpperLimbCmd,WalkerSdk::SendLowerLimbCmd,WalkerSdk::ExecuteGraspCandidate,WalkerSdk::OpenHand,WalkerSdk::CloseHand,WalkerSdk::GetJointState,WalkerSdk::GetImuFeedback,WalkerSdk::GetPowerState,WalkerSdk::Disconnect,WalkerSdk::GetGaitState,WalkerSdk::StopWalk,WalkerSdk::ResetEmergency,",
]
const NativeGroupChunks = [
  ",grab_demo_msgs,walker_msgs,tk_sdk,",
]
proc hasNativeMethod*(name: string): bool = wrosChunkContains(NativeMethodChunks, name)
proc hasNativeGroup*(name: string): bool = wrosChunkContains(NativeGroupChunks, name)
const MujocoSubmitBytes* = 288
const MujocoResultBytes* = 40
const MujocoStatusOutOfRange* = 13'u64
const MujocoNq* = 27
const MujocoNv* = 26
const MujocoNu* = 20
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
