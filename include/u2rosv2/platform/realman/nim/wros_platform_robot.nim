# Complete realman Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.
import wros_platform_obs

const ExtensionModule* = "uwvm_ros_v2.platform_extension.realman.v1"
const DefaultVersion* = 131584'u32
const DefaultProfileId* = 1788676199'u32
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

const PROFILE_RM_ROS2_2_2_0* = 1788676199'u32
const WIRE_TYPE_RM_ROS_INTERFACES_JOINTERRORCODE* = 1'u32
const CONST_RM_ROS_INTERFACES_MSG_JOINTERRORCODE_DOF_RM65* = 6'i32
const CONST_RM_ROS_INTERFACES_MSG_JOINTERRORCODE_DOF_RM75* = 7'i32
const CONST_RM_ROS_INTERFACES_MSG_MOVEJ_MAX_SPEED_PCT* = 100'i32
const CONST_RM_ROS_INTERFACES_MSG_GRIPPERPICK_GRIPPER_PICK_FORCE* = 350'i32
const CONST_RM_ROS_INTERFACES_MSG_HANDPOSTURE_POSTURE_OPEN* = 1'i32
const CONST_RM_ROS_INTERFACES_MSG_HANDPOSTURE_POSTURE_GRASP* = 2'i32
const CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_2* = 2'i32
const CONST_RM_ROS_INTERFACES_MSG_STOP_EMERGENCY_HALT* = 1'i32
const CONST_RM_ROS_INTERFACES_MSG_MOVEJ_DEFAULT_SPEED_PCT* = 20'i32
const CONST_RM_ROS_INTERFACES_MSG_GRIPPERPICK_GRIPPER_DEFAULT_SPEED* = 500'i32
const CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_5* = 5'i32
const CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_10* = 10'i32
const CONST_RM_ROS_INTERFACES_MSG_STOP_SOFT_STOP* = 0'i32

const OfficialRecordChunks = [
  ",rm_ros_interfaces/Jointerrorcode,rm_ros_interfaces/msg/Jointerrorcode,rm_ros_interfaces/msg/Movej,rm_ros_interfaces/msg/Movel,rm_ros_interfaces/msg/Movec,rm_ros_interfaces/msg/Jointpos,rm_ros_interfaces/msg/Gripperpick,rm_ros_interfaces/msg/Gripperset,rm_ros_interfaces/msg/Handposture,rm_ros_interfaces/msg/Sixforce,rm_ros_interfaces/msg/Armcurrentstate,rm_ros_interfaces/msg/Setrealtimepush,rm_ros_interfaces/msg/Stop,rm_ros_interfaces/msg/Jointspeed,rm_ros_interfaces/msg/Cartepos,rm_ros_interfaces/msg/Liftstate,rm_ros_interfaces/srv/Getarmstate_Request,rm_ros_interfaces/srv/Getarmstate_Response,",
]
const RouteChunks = [
  ",/realman/read,/realman/call,/realman/publish,",
]
const FeedbackRouteChunks = [
  ",/realman/read,",
]
const CommandRouteChunks = [
  ",/realman/call,/realman/publish,",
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
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.realman.v1"), import_name("version"))) extern uint32_t uwrosv2_nim_plat_realman_version(void);""".}
proc rawVersionImpl(): uint32 {.importc: "uwrosv2_nim_plat_realman_version", cdecl.}
proc rawVersion*(): uint32 {.cdecl.} = rawVersionImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.realman.v1"), import_name("profile"))) extern uint32_t uwrosv2_nim_plat_realman_profile(void);""".}
proc rawProfileImpl(): uint32 {.importc: "uwrosv2_nim_plat_realman_profile", cdecl.}
proc rawProfile*(): uint32 {.cdecl.} = rawProfileImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.realman.v1"), import_name("wire.encode"))) extern uint32_t uwrosv2_nim_plat_realman_wire_encode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawEncodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_realman_wire_encode", cdecl.}
proc rawEncode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawEncodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.realman.v1"), import_name("wire.decode"))) extern uint32_t uwrosv2_nim_plat_realman_wire_decode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawDecodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_realman_wire_decode", cdecl.}
proc rawDecode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawDecodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.realman.v1"), import_name("feedback.submit"))) extern uint32_t uwrosv2_nim_plat_realman_feedback_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_realman_feedback_submit", cdecl.}
proc rawFeedbackSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.realman.v1"), import_name("feedback.take"))) extern uint32_t uwrosv2_nim_plat_realman_feedback_take(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackTakeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_realman_feedback_take", cdecl.}
proc rawFeedbackTake*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackTakeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.realman.v1"), import_name("command.submit"))) extern uint32_t uwrosv2_nim_plat_realman_command_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_realman_command_submit", cdecl.}
proc rawCommandSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.realman.v1"), import_name("command.result"))) extern uint32_t uwrosv2_nim_plat_realman_command_result(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandResultImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_realman_command_result", cdecl.}
proc rawCommandResult*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandResultImpl(a0, a1, a2, a3, a4, a5, a6)

type
  ObservationRecord* = object
    wire: array[2048, byte]
    positions: array[2, int]
    wireSize: int
    joint_error*: uint16
    dof*: uint8
  RobotClient* = object
    memoryIndex*: uint32
    capability*: uint64

proc sampleObservation*(): ObservationRecord =
  result.joint_error = uint16(258)
  result.dof = uint8(2)

proc decodeObservation*(data: openArray[byte], recOut: var ObservationRecord): bool =
  if data.len > recOut.wire.len: return false
  recOut.wireSize = data.len
  for i in 0 ..< data.len: recOut.wire[i] = data[i]
  var v_joint_error: uint16
  if not read_joint_error(data, 1, v_joint_error, addr recOut.positions[0]): return false
  recOut.joint_error = v_joint_error
  var v_dof: uint8
  if not read_dof(data, v_dof, addr recOut.positions[1]): return false
  recOut.dof = v_dof
  return true

proc encodeObservation*(rec: ObservationRecord, outBuf: var openArray[byte]): int =
  let size = if rec.wireSize == 0: sampleFrame.len else: rec.wireSize
  if outBuf.len < size: return 0
  for i in 0 ..< size: outBuf[i] = if rec.wireSize == 0: sampleFrame[i] else: rec.wire[i]
  let at0 = if rec.wireSize == 0: 10 else: rec.positions[0]
  let u_joint_error = uint64(rec.joint_error)
  outBuf[at0 + 0] = uint8((u_joint_error shr 0) and 0xff'u64)
  outBuf[at0 + 1] = uint8((u_joint_error shr 8) and 0xff'u64)
  if outBuf[1] == 0:
    for k in 0 ..< 1: swap(outBuf[at0+k], outBuf[at0+1-k])
  let at1 = if rec.wireSize == 0: 12 else: rec.positions[1]
  outBuf[at1] = cast[uint8](rec.dof)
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

const DomainDof* = 7
const DomainControlHz* = 500'u32
const REALMAN_ARM_DISABLED* = 0'i32
const REALMAN_ARM_ENABLED* = 1'i32
const REALMAN_MOVE_JOINT* = 1'i32
const REALMAN_MOVE_CANFD* = 2'i32
const REALMAN_GRIPPER_RELEASE* = 0'i32
const REALMAN_GRIPPER_PICK* = 1'i32
const REALMAN_COLLISION_STAGE_2* = 2'i32
const REALMAN_ERR_NONE* = 0'i32

proc wrosReadI32Le(b: openArray[byte], off: int): int32 =
  let u = uint32(b[off]) or (uint32(b[off + 1]) shl 8) or (uint32(b[off + 2]) shl 16) or (uint32(b[off + 3]) shl 24)
  cast[int32](u)

proc wrosWriteI32Le(b: var openArray[byte], off: int, v: int32) =
  let u = cast[uint32](v)
  b[off] = uint8(u and 0xff'u32); b[off + 1] = uint8((u shr 8) and 0xff'u32)
  b[off + 2] = uint8((u shr 16) and 0xff'u32); b[off + 3] = uint8((u shr 24) and 0xff'u32)

type
  RealmanArmEnableCmd* = object
    armEnableBit*: int32
    clearErrBit*: int32
    collisionStage*: int32
    workFrameIdx*: int32
    toolFrameIdx*: int32
  RealmanMoveJServoCmd* = object
    cmdKindCode*: int32
    jointIdx*: int32
    angleMdeg*: int32
    speedPct*: int32
    followFlagBit*: int32
  RealmanForceGripperCmd* = object
    effectorOpCode*: int32
    gripperSpeedU16*: int32
    gripperForceU16*: int32
    forceZeroBit*: int32
    handPostureIdx*: int32
  RealmanArmTelemetry* = object
    armErrCode*: int32
    jointErrMask*: int32
    measAngleMdeg*: int32
    jointCurrentMa*: int32
    forceFzMn*: int32
  RealmanArmStateClient* = object
    client*: RobotClient
    nextSeq*: uint64
  RealmanCanfdMoveClient* = object
    client*: RobotClient
    nextSeq*: uint64
  RealmanForceGripperClient* = object
    client*: RobotClient
    nextSeq*: uint64
  RealmanRealtimeTelemetryClient* = object
    client*: RobotClient
    nextSeq*: uint64
  MujocoDriverResult* = object
    remoteStatus*: uint64
    bodyLen*: uint64
    echoedSeq*: uint64

proc sampleRealmanArmEnableCmd*(): RealmanArmEnableCmd =
  result.armEnableBit = 1'i32
  result.clearErrBit = 1'i32
  result.collisionStage = 3'i32
  result.workFrameIdx = 0'i32
  result.toolFrameIdx = 1'i32

proc validate*(r: RealmanArmEnableCmd): bool =
  if r.armEnableBit < 0'i32 or r.armEnableBit > 1'i32: return false
  if r.clearErrBit < 0'i32 or r.clearErrBit > 1'i32: return false
  if r.collisionStage < 0'i32 or r.collisionStage > 8'i32: return false
  if r.workFrameIdx < 0'i32 or r.workFrameIdx > 10'i32: return false
  if r.toolFrameIdx < 0'i32 or r.toolFrameIdx > 10'i32: return false
  true

proc encode*(r: RealmanArmEnableCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464998145'i32)
  wrosWriteI32Le(outBuf, 4, r.armEnableBit)
  wrosWriteI32Le(outBuf, 8, r.clearErrBit)
  wrosWriteI32Le(outBuf, 12, r.collisionStage)
  wrosWriteI32Le(outBuf, 16, r.workFrameIdx)
  wrosWriteI32Le(outBuf, 20, r.toolFrameIdx)
  24

proc decodeRealmanArmEnableCmd*(data: openArray[byte], recOut: var RealmanArmEnableCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464998145'i32: return false
  recOut.armEnableBit = wrosReadI32Le(data, 4)
  recOut.clearErrBit = wrosReadI32Le(data, 8)
  recOut.collisionStage = wrosReadI32Le(data, 12)
  recOut.workFrameIdx = wrosReadI32Le(data, 16)
  recOut.toolFrameIdx = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleRealmanMoveJServoCmd*(): RealmanMoveJServoCmd =
  result.cmdKindCode = 2'i32
  result.jointIdx = 2'i32
  result.angleMdeg = 45000'i32
  result.speedPct = 40'i32
  result.followFlagBit = 1'i32

proc validate*(r: RealmanMoveJServoCmd): bool =
  if r.cmdKindCode < 1'i32 or r.cmdKindCode > 3'i32: return false
  if r.jointIdx < 0'i32 or r.jointIdx > 6'i32: return false
  if r.angleMdeg < -360000'i32 or r.angleMdeg > 360000'i32: return false
  if r.speedPct < 1'i32 or r.speedPct > 100'i32: return false
  if r.followFlagBit < 0'i32 or r.followFlagBit > 1'i32: return false
  true

proc encode*(r: RealmanMoveJServoCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464998146'i32)
  wrosWriteI32Le(outBuf, 4, r.cmdKindCode)
  wrosWriteI32Le(outBuf, 8, r.jointIdx)
  wrosWriteI32Le(outBuf, 12, r.angleMdeg)
  wrosWriteI32Le(outBuf, 16, r.speedPct)
  wrosWriteI32Le(outBuf, 20, r.followFlagBit)
  24

proc decodeRealmanMoveJServoCmd*(data: openArray[byte], recOut: var RealmanMoveJServoCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464998146'i32: return false
  recOut.cmdKindCode = wrosReadI32Le(data, 4)
  recOut.jointIdx = wrosReadI32Le(data, 8)
  recOut.angleMdeg = wrosReadI32Le(data, 12)
  recOut.speedPct = wrosReadI32Le(data, 16)
  recOut.followFlagBit = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleRealmanForceGripperCmd*(): RealmanForceGripperCmd =
  result.effectorOpCode = 1'i32
  result.gripperSpeedU16 = 500'i32
  result.gripperForceU16 = 350'i32
  result.forceZeroBit = 1'i32
  result.handPostureIdx = 2'i32

proc validate*(r: RealmanForceGripperCmd): bool =
  if r.effectorOpCode < 0'i32 or r.effectorOpCode > 3'i32: return false
  if r.gripperSpeedU16 < 1'i32 or r.gripperSpeedU16 > 1000'i32: return false
  if r.gripperForceU16 < 50'i32 or r.gripperForceU16 > 1000'i32: return false
  if r.forceZeroBit < 0'i32 or r.forceZeroBit > 1'i32: return false
  if r.handPostureIdx < 0'i32 or r.handPostureIdx > 40'i32: return false
  true

proc encode*(r: RealmanForceGripperCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464998147'i32)
  wrosWriteI32Le(outBuf, 4, r.effectorOpCode)
  wrosWriteI32Le(outBuf, 8, r.gripperSpeedU16)
  wrosWriteI32Le(outBuf, 12, r.gripperForceU16)
  wrosWriteI32Le(outBuf, 16, r.forceZeroBit)
  wrosWriteI32Le(outBuf, 20, r.handPostureIdx)
  24

proc decodeRealmanForceGripperCmd*(data: openArray[byte], recOut: var RealmanForceGripperCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464998147'i32: return false
  recOut.effectorOpCode = wrosReadI32Le(data, 4)
  recOut.gripperSpeedU16 = wrosReadI32Le(data, 8)
  recOut.gripperForceU16 = wrosReadI32Le(data, 12)
  recOut.forceZeroBit = wrosReadI32Le(data, 16)
  recOut.handPostureIdx = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleRealmanArmTelemetry*(): RealmanArmTelemetry =
  result.armErrCode = 0'i32
  result.jointErrMask = 0'i32
  result.measAngleMdeg = 44990'i32
  result.jointCurrentMa = 1600'i32
  result.forceFzMn = 2400'i32

proc validate*(r: RealmanArmTelemetry): bool =
  if r.armErrCode < 0'i32 or r.armErrCode > 65535'i32: return false
  if r.jointErrMask < 0'i32 or r.jointErrMask > 255'i32: return false
  if r.measAngleMdeg < -360000'i32 or r.measAngleMdeg > 360000'i32: return false
  if r.jointCurrentMa < -20000'i32 or r.jointCurrentMa > 20000'i32: return false
  if r.forceFzMn < -200000'i32 or r.forceFzMn > 200000'i32: return false
  true

proc encode*(r: RealmanArmTelemetry, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464998148'i32)
  wrosWriteI32Le(outBuf, 4, r.armErrCode)
  wrosWriteI32Le(outBuf, 8, r.jointErrMask)
  wrosWriteI32Le(outBuf, 12, r.measAngleMdeg)
  wrosWriteI32Le(outBuf, 16, r.jointCurrentMa)
  wrosWriteI32Le(outBuf, 20, r.forceFzMn)
  24

proc decodeRealmanArmTelemetry*(data: openArray[byte], recOut: var RealmanArmTelemetry): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464998148'i32: return false
  recOut.armErrCode = wrosReadI32Le(data, 4)
  recOut.jointErrMask = wrosReadI32Le(data, 8)
  recOut.measAngleMdeg = wrosReadI32Le(data, 12)
  recOut.jointCurrentMa = wrosReadI32Le(data, 16)
  recOut.forceFzMn = wrosReadI32Le(data, 20)
  recOut.validate()

proc initRealmanArmStateClient*(client: RobotClient): RealmanArmStateClient =
  RealmanArmStateClient(client: client, nextSeq: 1'u64)

proc setArmPowerAndCollision*(s: var RealmanArmStateClient, cmd: RealmanArmEnableCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initRealmanCanfdMoveClient*(client: RobotClient): RealmanCanfdMoveClient =
  RealmanCanfdMoveClient(client: client, nextSeq: 1'u64)

proc sendMovejCanfd*(s: var RealmanCanfdMoveClient, cmd: RealmanMoveJServoCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initRealmanForceGripperClient*(client: RobotClient): RealmanForceGripperClient =
  RealmanForceGripperClient(client: client, nextSeq: 1'u64)

proc pickGripperAndZeroForce*(s: var RealmanForceGripperClient, cmd: RealmanForceGripperCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initRealmanRealtimeTelemetryClient*(client: RobotClient): RealmanRealtimeTelemetryClient =
  RealmanRealtimeTelemetryClient(client: client, nextSeq: 1'u64)

proc decodeJointErrorAndState*(s: var RealmanRealtimeTelemetryClient, cmd: RealmanArmTelemetry, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitFeedbackSeq(seq, wire, dst, writtenOut)

const NativeMethodChunks = [
  ",RM_Arm::rm_create_robot_arm,RM_Arm::rm_get_arm_software_info,RM_Arm::rm_movej,RM_Arm::rm_movel,RM_Arm::rm_movec,RM_Arm::rm_movej_canfd,RM_Arm::rm_movep_canfd,RM_Arm::rm_set_arm_stop,RM_Arm::rm_clear_system_err,RM_Arm::rm_set_gripper_pick,RM_Arm::rm_set_gripper_position,RM_Arm::rm_set_hand_posture,RM_Arm::rm_get_joint_err_flag,RM_Arm::rm_get_force_data,RM_Arm::rm_zero_force_data,RM_Arm::rm_set_collision_stage,",
]
const NativeGroupChunks = [
  ",rm_ros_interfaces,rm_driver,rm_control,",
]
proc hasNativeMethod*(name: string): bool = wrosChunkContains(NativeMethodChunks, name)
proc hasNativeGroup*(name: string): bool = wrosChunkContains(NativeGroupChunks, name)
const MujocoSubmitBytes* = 288
const MujocoResultBytes* = 40
const MujocoStatusOutOfRange* = 13'u64
const MujocoNq* = 6
const MujocoNv* = 6
const MujocoNu* = 0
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
