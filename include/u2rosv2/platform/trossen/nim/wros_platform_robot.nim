# Complete trossen Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.
import wros_platform_obs

const ExtensionModule* = "uwvm_ros_v2.platform_extension.trossen.v1"
const DefaultVersion* = 65536'u32
const DefaultProfileId* = 2513120984'u32
const HasProfile* = true
const HasRt* = false
const BigEndianCdrFlag* = 1'u64 shl 32
const RmwBufferFlag* = 1'u64 shl 33
const WireTypeCount* = 1
const ProfileCount* = 2
const OfficialRecordCount* = 19
const OfficialConstantCount* = 13
const RouteCount* = 6
const RouteSampleCount* = 6
const FeedbackRouteCount* = 2
const CommandRouteCount* = 4
const RtOpCount* = 0
const NativeMethodCount* = 16

const PROFILE_INTERBOTIX_ROS2_2_0_0* = 3548952230'u32
const PROFILE_INTERBOTIX_1_0_0* = 2513120984'u32
const WIRE_TYPE_INTERBOTIX_XS_MSGS_JOINTTEMPS* = 1'u32
const CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_POSITION* = 0'i32
const CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_EXT_POSITION* = 1'i32
const CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_VELOCITY* = 2'i32
const CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_PWM* = 3'i32
const CONST_INTERBOTIX_XS_MSGS_SRV_TORQUEENABLE_CMD_TYPE_GROUP* = 0'i32
const CONST_INTERBOTIX_XS_MSGS_SRV_TORQUEENABLE_CMD_TYPE_SINGLE* = 1'i32
const CONST_INTERBOTIX_XS_MSGS_MSG_JOINTTEMPS_SHUTDOWN_TEMP_C* = 80'i32
const CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_DEFAULT_PWM* = 250'i32
const CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_CURRENT* = 4'i32
const CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_CURRENT_POS* = 5'i32
const CONST_INTERBOTIX_XS_MSGS_MSG_JOINTTEMPS_WARN_TEMP_C* = 70'i32
const CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_MIN_PWM* = 150'i32
const CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_MAX_PWM* = 350'i32

const OfficialRecordChunks = [
  ",interbotix_xs_msgs/JointTemps,interbotix_xs_msgs/msg/JointTemps,interbotix_xs_msgs/msg/JointGroupCommand,interbotix_xs_msgs/msg/JointSingleCommand,interbotix_xs_msgs/msg/JointTrajectoryCommand,interbotix_xs_msgs/msg/ArmJoy,interbotix_xs_msgs/srv/OperatingModes_Request,interbotix_xs_msgs/srv/OperatingModes_Response,interbotix_xs_msgs/srv/TorqueEnable_Request,interbotix_xs_msgs/srv/TorqueEnable_Response,interbotix_xs_msgs/srv/RegisterValues_Request,interbotix_xs_msgs/srv/RegisterValues_Response,interbotix_xs_msgs/srv/RobotInfo_Request,interbotix_xs_msgs/srv/RobotInfo_Response,interbotix_xs_msgs/msg/TurretJoy,interbotix_xs_msgs/msg/LocobotJoy,interbotix_xs_msgs/msg/HexJoy,interbotix_xs_msgs/srv/Reboot_Request,interbotix_xs_msgs/srv/Reboot_Response,",
]
const RouteChunks = [
  ",/trossen/read,/trossen/read,/trossen/publish,/trossen/call,/trossen/call,/trossen/publish,",
]
const FeedbackRouteChunks = [
  ",/trossen/read,",
]
const CommandRouteChunks = [
  ",/trossen/publish,/trossen/call,",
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
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.trossen.v1"), import_name("version"))) extern uint32_t uwrosv2_nim_plat_trossen_version(void);""".}
proc rawVersionImpl(): uint32 {.importc: "uwrosv2_nim_plat_trossen_version", cdecl.}
proc rawVersion*(): uint32 {.cdecl.} = rawVersionImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.trossen.v1"), import_name("profile"))) extern uint32_t uwrosv2_nim_plat_trossen_profile(void);""".}
proc rawProfileImpl(): uint32 {.importc: "uwrosv2_nim_plat_trossen_profile", cdecl.}
proc rawProfile*(): uint32 {.cdecl.} = rawProfileImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.trossen.v1"), import_name("wire.encode"))) extern uint32_t uwrosv2_nim_plat_trossen_wire_encode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawEncodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_trossen_wire_encode", cdecl.}
proc rawEncode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawEncodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.trossen.v1"), import_name("wire.decode"))) extern uint32_t uwrosv2_nim_plat_trossen_wire_decode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawDecodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_trossen_wire_decode", cdecl.}
proc rawDecode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawDecodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.trossen.v1"), import_name("feedback.submit"))) extern uint32_t uwrosv2_nim_plat_trossen_feedback_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_trossen_feedback_submit", cdecl.}
proc rawFeedbackSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.trossen.v1"), import_name("feedback.take"))) extern uint32_t uwrosv2_nim_plat_trossen_feedback_take(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackTakeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_trossen_feedback_take", cdecl.}
proc rawFeedbackTake*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackTakeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.trossen.v1"), import_name("command.submit"))) extern uint32_t uwrosv2_nim_plat_trossen_command_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_trossen_command_submit", cdecl.}
proc rawCommandSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.trossen.v1"), import_name("command.result"))) extern uint32_t uwrosv2_nim_plat_trossen_command_result(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandResultImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_trossen_command_result", cdecl.}
proc rawCommandResult*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandResultImpl(a0, a1, a2, a3, a4, a5, a6)

type
  ObservationRecord* = object
    wire: array[2048, byte]
    positions: array[1, int]
    wireSize: int
    temps*: int32
  RobotClient* = object
    memoryIndex*: uint32
    capability*: uint64

proc sampleObservation*(): ObservationRecord =
  result.temps = int32(41)

proc decodeObservation*(data: openArray[byte], recOut: var ObservationRecord): bool =
  if data.len > recOut.wire.len: return false
  recOut.wireSize = data.len
  for i in 0 ..< data.len: recOut.wire[i] = data[i]
  var v_temps: int32
  if not read_temps(data, 1, v_temps, addr recOut.positions[0]): return false
  recOut.temps = v_temps
  return true

proc encodeObservation*(rec: ObservationRecord, outBuf: var openArray[byte]): int =
  let size = if rec.wireSize == 0: sampleFrame.len else: rec.wireSize
  if outBuf.len < size: return 0
  for i in 0 ..< size: outBuf[i] = if rec.wireSize == 0: sampleFrame[i] else: rec.wire[i]
  let at0 = if rec.wireSize == 0: 32 else: rec.positions[0]
  let u_temps = uint64(cast[uint32](rec.temps))
  outBuf[at0 + 0] = uint8((u_temps shr 0) and 0xff'u64)
  outBuf[at0 + 1] = uint8((u_temps shr 8) and 0xff'u64)
  outBuf[at0 + 2] = uint8((u_temps shr 16) and 0xff'u64)
  outBuf[at0 + 3] = uint8((u_temps shr 24) and 0xff'u64)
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

const DomainDof* = 6
const DomainControlHz* = 200'u32
const INTERBOTIX_OP_POSITION* = 0'i32
const INTERBOTIX_OP_EXT_POSITION* = 1'i32
const INTERBOTIX_OP_VELOCITY* = 2'i32
const INTERBOTIX_OP_PWM* = 3'i32
const INTERBOTIX_TORQUE_ON* = 1'i32
const INTERBOTIX_TORQUE_OFF* = 0'i32
const INTERBOTIX_GRIPPER_RELEASE* = 0'i32
const INTERBOTIX_GRIPPER_GRASP* = 1'i32

proc wrosReadI32Le(b: openArray[byte], off: int): int32 =
  let u = uint32(b[off]) or (uint32(b[off + 1]) shl 8) or (uint32(b[off + 2]) shl 16) or (uint32(b[off + 3]) shl 24)
  cast[int32](u)

proc wrosWriteI32Le(b: var openArray[byte], off: int, v: int32) =
  let u = cast[uint32](v)
  b[off] = uint8(u and 0xff'u32); b[off + 1] = uint8((u shr 8) and 0xff'u32)
  b[off + 2] = uint8((u shr 16) and 0xff'u32); b[off + 3] = uint8((u shr 24) and 0xff'u32)

type
  InterbotixOperatingModeCmd* = object
    cmdTargetType*: int32
    operatingMode*: int32
    torqueEnableBit*: int32
    profileVelMs*: int32
    profileAccMs*: int32
  InterbotixJointGroupCmd* = object
    groupIdx*: int32
    jointIdx*: int32
    angleMrad*: int32
    movingTimeMs*: int32
    accelTimeMs*: int32
  InterbotixGripperPwmCmd* = object
    gripperModeCode*: int32
    pwmCmdTicks*: int32
    delayMs*: int32
    pressurePermille*: int32
    sleepPoseBit*: int32
  InterbotixArmTelemetry* = object
    jointCount*: int32
    waistTempC*: int32
    shoulderTempC*: int32
    measQMrad*: int32
    torqueEnabledBit*: int32
  InterbotixModeConfigClient* = object
    client*: RobotClient
    nextSeq*: uint64
  InterbotixJointGroupClient* = object
    client*: RobotClient
    nextSeq*: uint64
  InterbotixGripperPwmClient* = object
    client*: RobotClient
    nextSeq*: uint64
  InterbotixArmTelemetryClient* = object
    client*: RobotClient
    nextSeq*: uint64
  MujocoDriverResult* = object
    remoteStatus*: uint64
    bodyLen*: uint64
    echoedSeq*: uint64

proc sampleInterbotixOperatingModeCmd*(): InterbotixOperatingModeCmd =
  result.cmdTargetType = 0'i32
  result.operatingMode = 0'i32
  result.torqueEnableBit = 1'i32
  result.profileVelMs = 1200'i32
  result.profileAccMs = 300'i32

proc validate*(r: InterbotixOperatingModeCmd): bool =
  if r.cmdTargetType < 0'i32 or r.cmdTargetType > 2'i32: return false
  if r.operatingMode < 0'i32 or r.operatingMode > 5'i32: return false
  if r.torqueEnableBit < 0'i32 or r.torqueEnableBit > 1'i32: return false
  if r.profileVelMs < 0'i32 or r.profileVelMs > 10000'i32: return false
  if r.profileAccMs < 0'i32 or r.profileAccMs > 5000'i32: return false
  true

proc encode*(r: InterbotixOperatingModeCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464999425'i32)
  wrosWriteI32Le(outBuf, 4, r.cmdTargetType)
  wrosWriteI32Le(outBuf, 8, r.operatingMode)
  wrosWriteI32Le(outBuf, 12, r.torqueEnableBit)
  wrosWriteI32Le(outBuf, 16, r.profileVelMs)
  wrosWriteI32Le(outBuf, 20, r.profileAccMs)
  24

proc decodeInterbotixOperatingModeCmd*(data: openArray[byte], recOut: var InterbotixOperatingModeCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464999425'i32: return false
  recOut.cmdTargetType = wrosReadI32Le(data, 4)
  recOut.operatingMode = wrosReadI32Le(data, 8)
  recOut.torqueEnableBit = wrosReadI32Le(data, 12)
  recOut.profileVelMs = wrosReadI32Le(data, 16)
  recOut.profileAccMs = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleInterbotixJointGroupCmd*(): InterbotixJointGroupCmd =
  result.groupIdx = 0'i32
  result.jointIdx = 1'i32
  result.angleMrad = 520'i32
  result.movingTimeMs = 1500'i32
  result.accelTimeMs = 300'i32

proc validate*(r: InterbotixJointGroupCmd): bool =
  if r.groupIdx < 0'i32 or r.groupIdx > 4'i32: return false
  if r.jointIdx < 0'i32 or r.jointIdx > 5'i32: return false
  if r.angleMrad < -3142'i32 or r.angleMrad > 3142'i32: return false
  if r.movingTimeMs < 10'i32 or r.movingTimeMs > 30000'i32: return false
  if r.accelTimeMs < 0'i32 or r.accelTimeMs > 10000'i32: return false
  true

proc encode*(r: InterbotixJointGroupCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464999426'i32)
  wrosWriteI32Le(outBuf, 4, r.groupIdx)
  wrosWriteI32Le(outBuf, 8, r.jointIdx)
  wrosWriteI32Le(outBuf, 12, r.angleMrad)
  wrosWriteI32Le(outBuf, 16, r.movingTimeMs)
  wrosWriteI32Le(outBuf, 20, r.accelTimeMs)
  24

proc decodeInterbotixJointGroupCmd*(data: openArray[byte], recOut: var InterbotixJointGroupCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464999426'i32: return false
  recOut.groupIdx = wrosReadI32Le(data, 4)
  recOut.jointIdx = wrosReadI32Le(data, 8)
  recOut.angleMrad = wrosReadI32Le(data, 12)
  recOut.movingTimeMs = wrosReadI32Le(data, 16)
  recOut.accelTimeMs = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleInterbotixGripperPwmCmd*(): InterbotixGripperPwmCmd =
  result.gripperModeCode = 1'i32
  result.pwmCmdTicks = 250'i32
  result.delayMs = 400'i32
  result.pressurePermille = 550'i32
  result.sleepPoseBit = 0'i32

proc validate*(r: InterbotixGripperPwmCmd): bool =
  if r.gripperModeCode < 0'i32 or r.gripperModeCode > 2'i32: return false
  if r.pwmCmdTicks < -500'i32 or r.pwmCmdTicks > 500'i32: return false
  if r.delayMs < 0'i32 or r.delayMs > 5000'i32: return false
  if r.pressurePermille < 100'i32 or r.pressurePermille > 1000'i32: return false
  if r.sleepPoseBit < 0'i32 or r.sleepPoseBit > 1'i32: return false
  true

proc encode*(r: InterbotixGripperPwmCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464999427'i32)
  wrosWriteI32Le(outBuf, 4, r.gripperModeCode)
  wrosWriteI32Le(outBuf, 8, r.pwmCmdTicks)
  wrosWriteI32Le(outBuf, 12, r.delayMs)
  wrosWriteI32Le(outBuf, 16, r.pressurePermille)
  wrosWriteI32Le(outBuf, 20, r.sleepPoseBit)
  24

proc decodeInterbotixGripperPwmCmd*(data: openArray[byte], recOut: var InterbotixGripperPwmCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464999427'i32: return false
  recOut.gripperModeCode = wrosReadI32Le(data, 4)
  recOut.pwmCmdTicks = wrosReadI32Le(data, 8)
  recOut.delayMs = wrosReadI32Le(data, 12)
  recOut.pressurePermille = wrosReadI32Le(data, 16)
  recOut.sleepPoseBit = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleInterbotixArmTelemetry*(): InterbotixArmTelemetry =
  result.jointCount = 6'i32
  result.waistTempC = 41'i32
  result.shoulderTempC = 43'i32
  result.measQMrad = 518'i32
  result.torqueEnabledBit = 1'i32

proc validate*(r: InterbotixArmTelemetry): bool =
  if r.jointCount < 1'i32 or r.jointCount > 8'i32: return false
  if r.waistTempC < 0'i32 or r.waistTempC > 85'i32: return false
  if r.shoulderTempC < 0'i32 or r.shoulderTempC > 85'i32: return false
  if r.measQMrad < -3142'i32 or r.measQMrad > 3142'i32: return false
  if r.torqueEnabledBit < 0'i32 or r.torqueEnabledBit > 1'i32: return false
  true

proc encode*(r: InterbotixArmTelemetry, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464999428'i32)
  wrosWriteI32Le(outBuf, 4, r.jointCount)
  wrosWriteI32Le(outBuf, 8, r.waistTempC)
  wrosWriteI32Le(outBuf, 12, r.shoulderTempC)
  wrosWriteI32Le(outBuf, 16, r.measQMrad)
  wrosWriteI32Le(outBuf, 20, r.torqueEnabledBit)
  24

proc decodeInterbotixArmTelemetry*(data: openArray[byte], recOut: var InterbotixArmTelemetry): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464999428'i32: return false
  recOut.jointCount = wrosReadI32Le(data, 4)
  recOut.waistTempC = wrosReadI32Le(data, 8)
  recOut.shoulderTempC = wrosReadI32Le(data, 12)
  recOut.measQMrad = wrosReadI32Le(data, 16)
  recOut.torqueEnabledBit = wrosReadI32Le(data, 20)
  recOut.validate()

proc initInterbotixModeConfigClient*(client: RobotClient): InterbotixModeConfigClient =
  InterbotixModeConfigClient(client: client, nextSeq: 1'u64)

proc setOperatingModeAndTorque*(s: var InterbotixModeConfigClient, cmd: InterbotixOperatingModeCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initInterbotixJointGroupClient*(client: RobotClient): InterbotixJointGroupClient =
  InterbotixJointGroupClient(client: client, nextSeq: 1'u64)

proc publishJointGroupCommand*(s: var InterbotixJointGroupClient, cmd: InterbotixJointGroupCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initInterbotixGripperPwmClient*(client: RobotClient): InterbotixGripperPwmClient =
  InterbotixGripperPwmClient(client: client, nextSeq: 1'u64)

proc actuateGripperPwm*(s: var InterbotixGripperPwmClient, cmd: InterbotixGripperPwmCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initInterbotixArmTelemetryClient*(client: RobotClient): InterbotixArmTelemetryClient =
  InterbotixArmTelemetryClient(client: client, nextSeq: 1'u64)

proc readJointTempsAndLoads*(s: var InterbotixArmTelemetryClient, cmd: InterbotixArmTelemetry, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitFeedbackSeq(seq, wire, dst, writtenOut)

const NativeMethodChunks = [
  ",InterbotixManipulatorXS::start_robot,InterbotixArmXSInterface::set_ee_pose_components,InterbotixArmXSInterface::set_joint_positions,InterbotixArmXSInterface::go_to_home_pose,InterbotixArmXSInterface::go_to_sleep_pose,InterbotixGripperXSInterface::grasp,InterbotixGripperXSInterface::release,InterbotixRobotXSCore::robot_set_operating_modes,InterbotixRobotXSCore::robot_torque_enable,InterbotixRobotXSCore::robot_set_motor_registers,InterbotixRobotXSCore::robot_get_motor_registers,InterbotixRobotXSCore::robot_write_commands,InterbotixManipulatorXS::stop_robot,InterbotixArmXSInterface::set_joint_velocities,InterbotixRobotXSCore::robot_reboot_motors,InterbotixGripperXSInterface::set_pressure,",
]
const NativeGroupChunks = [
  ",interbotix_xs_msgs,interbotix_xs_modules,",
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
