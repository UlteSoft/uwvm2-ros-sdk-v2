# Complete pal Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.
import wros_platform_obs

const ExtensionModule* = "uwvm_ros_v2.platform_extension.pal.v1"
const DefaultVersion* = 3840'u32
const DefaultProfileId* = 3372065317'u32
const HasProfile* = true
const HasRt* = false
const BigEndianCdrFlag* = 1'u64 shl 32
const RmwBufferFlag* = 1'u64 shl 33
const WireTypeCount* = 1
const ProfileCount* = 2
const OfficialRecordCount* = 18
const OfficialConstantCount* = 13
const RouteCount* = 6
const RouteSampleCount* = 6
const FeedbackRouteCount* = 2
const CommandRouteCount* = 4
const RtOpCount* = 0
const NativeMethodCount* = 16

const PROFILE_PAL_MSGS_0_15_0* = 3372065317'u32
const PROFILE_PAL_MSGS_ROS2_2_0_0* = 3179888030'u32
const WIRE_TYPE_PAL_DEVICE_MSGS_BATTERYSTATE* = 1'u32
const CONST_PAL_DEVICE_MSGS_BATTERYSTATE_FULL* = 5'i32
const CONST_PAL_DEVICE_MSGS_BATTERYSTATE_HIGH* = 4'i32
const CONST_PAL_DEVICE_MSGS_BATTERYSTATE_MEDIUM* = 3'i32
const CONST_PAL_DEVICE_MSGS_BATTERYSTATE_LOW* = 2'i32
const CONST_PAL_DEVICE_MSGS_BATTERYSTATE_CRITICAL_LOW* = 1'i32
const CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_SUCCEEDED* = 1'i32
const CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_MOTION_NOT_FOUND* = -1'i32
const CONST_PAL_INTERACTION_MSGS_ACTION_TTS_GOAL_MAX_RATE* = 100'i32
const CONST_PAL_DEVICE_MSGS_BATTERYSTATE_UNKNOWN* = 0'i32
const CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_TIMED_OUT* = -2'i32
const CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_IN_COLLISION* = -3'i32
const CONST_PAL_INTERACTION_MSGS_ACTION_TTS_GOAL_MIN_RATE* = 10'i32
const CONST_PAL_CONTROL_MSGS_MSG_ACTUATORCURRENTLIMIT_TIAGO_ARM_DOF* = 7'i32

const OfficialRecordChunks = [
  ",pal_device_msgs/BatteryState,pal_device_msgs/msg/BatteryState,pal_device_msgs/msg/LedBlinkParams,pal_device_msgs/msg/LedDataArrayParams,pal_device_msgs/srv/TimedColourEffect_Request,pal_device_msgs/srv/TimedColourEffect_Response,play_motion_msgs/action/PlayMotion_Goal,play_motion_msgs/action/PlayMotion_Result,play_motion_msgs/action/PlayMotion_Feedback,pal_interaction_msgs/msg/TtsMark,pal_interaction_msgs/action/Tts_Goal,pal_interaction_msgs/action/Tts_Result,pal_control_msgs/msg/ActuatorCurrentLimit,pal_device_msgs/msg/BumperState,pal_device_msgs/msg/ShutdownAndWakeUpParams,pal_control_msgs/msg/MotionCurrentLimit,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,",
]
const RouteChunks = [
  ",/pal/read,/pal/read,/pal/call,/pal/publish,/pal/call,/pal/publish,",
]
const FeedbackRouteChunks = [
  ",/pal/read,",
]
const CommandRouteChunks = [
  ",/pal/call,/pal/publish,",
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
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.pal.v1"), import_name("version"))) extern uint32_t uwrosv2_nim_plat_pal_version(void);""".}
proc rawVersionImpl(): uint32 {.importc: "uwrosv2_nim_plat_pal_version", cdecl.}
proc rawVersion*(): uint32 {.cdecl.} = rawVersionImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.pal.v1"), import_name("profile"))) extern uint32_t uwrosv2_nim_plat_pal_profile(void);""".}
proc rawProfileImpl(): uint32 {.importc: "uwrosv2_nim_plat_pal_profile", cdecl.}
proc rawProfile*(): uint32 {.cdecl.} = rawProfileImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.pal.v1"), import_name("wire.encode"))) extern uint32_t uwrosv2_nim_plat_pal_wire_encode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawEncodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_pal_wire_encode", cdecl.}
proc rawEncode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawEncodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.pal.v1"), import_name("wire.decode"))) extern uint32_t uwrosv2_nim_plat_pal_wire_decode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawDecodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_pal_wire_decode", cdecl.}
proc rawDecode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawDecodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.pal.v1"), import_name("feedback.submit"))) extern uint32_t uwrosv2_nim_plat_pal_feedback_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_pal_feedback_submit", cdecl.}
proc rawFeedbackSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.pal.v1"), import_name("feedback.take"))) extern uint32_t uwrosv2_nim_plat_pal_feedback_take(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackTakeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_pal_feedback_take", cdecl.}
proc rawFeedbackTake*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackTakeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.pal.v1"), import_name("command.submit"))) extern uint32_t uwrosv2_nim_plat_pal_command_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_pal_command_submit", cdecl.}
proc rawCommandSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.pal.v1"), import_name("command.result"))) extern uint32_t uwrosv2_nim_plat_pal_command_result(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandResultImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_pal_command_result", cdecl.}
proc rawCommandResult*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandResultImpl(a0, a1, a2, a3, a4, a5, a6)

type
  ObservationRecord* = object
    wire: array[5, byte]
    positions: array[2, int]
    wireSize: int
    charge_state*: int8
    battery_percentage*: float32
  RobotClient* = object
    memoryIndex*: uint32
    capability*: uint64

proc sampleObservation*(): ObservationRecord =
  result.charge_state = int8(3)
  result.battery_percentage = 67.5'f32

proc decodeObservation*(data: openArray[byte], recOut: var ObservationRecord): bool =
  if data.len > recOut.wire.len: return false
  recOut.wireSize = data.len
  for i in 0 ..< data.len: recOut.wire[i] = data[i]
  var v_charge_state: int8
  if not read_charge_state(data, v_charge_state, addr recOut.positions[0]): return false
  recOut.charge_state = v_charge_state
  var v_battery_percentage: float32
  if not read_battery_percentage(data, v_battery_percentage, addr recOut.positions[1]): return false
  recOut.battery_percentage = v_battery_percentage
  return true

proc encodeObservation*(rec: ObservationRecord, outBuf: var openArray[byte]): int =
  let size = if rec.wireSize == 0: sampleFrame.len else: rec.wireSize
  if outBuf.len < size: return 0
  for i in 0 ..< size: outBuf[i] = if rec.wireSize == 0: sampleFrame[i] else: rec.wire[i]
  let at0 = if rec.wireSize == 0: 0 else: rec.positions[0]
  outBuf[at0] = cast[uint8](rec.charge_state)
  let at1 = if rec.wireSize == 0: 1 else: rec.positions[1]
  let u_battery_percentage = uint64(cast[uint32](rec.battery_percentage))
  outBuf[at1 + 0] = uint8((u_battery_percentage shr 0) and 0xff'u64)
  outBuf[at1 + 1] = uint8((u_battery_percentage shr 8) and 0xff'u64)
  outBuf[at1 + 2] = uint8((u_battery_percentage shr 16) and 0xff'u64)
  outBuf[at1 + 3] = uint8((u_battery_percentage shr 24) and 0xff'u64)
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
  var raw: array[5, byte]
  let n = encodeObservation(rec, raw)
  if n <= 0: return 22'u32
  c.encodeWire(typeId, bigEndian, raw[0 ..< n], dst, writtenOut)

const DomainDof* = 14
const DomainControlHz* = 200'u32
const PAL_CHARGE_FULL* = 5'i32
const PAL_CHARGE_HIGH* = 4'i32
const PAL_CHARGE_MEDIUM* = 3'i32
const PAL_CHARGE_LOW* = 2'i32
const PAL_MOTION_STOPPED* = 0'i32
const PAL_MOTION_ACTIVE* = 2'i32
const PAL_GRIPPER_OPEN* = 1'i32
const PAL_TTS_EN* = 1'i32

proc wrosReadI32Le(b: openArray[byte], off: int): int32 =
  let u = uint32(b[off]) or (uint32(b[off + 1]) shl 8) or (uint32(b[off + 2]) shl 16) or (uint32(b[off + 3]) shl 24)
  cast[int32](u)

proc wrosWriteI32Le(b: var openArray[byte], off: int, v: int32) =
  let u = cast[uint32](v)
  b[off] = uint8(u and 0xff'u32); b[off + 1] = uint8((u shr 8) and 0xff'u32)
  b[off + 2] = uint8((u shr 16) and 0xff'u32); b[off + 3] = uint8((u shr 24) and 0xff'u32)

type
  PalPlayMotionModeCmd* = object
    motionPresetCode*: int32
    skipPlanningBit*: int32
    controllerSlotIdx*: int32
    activateCtrlBit*: int32
    watchdogMs*: int32
  PalWholeBodyJointCmd* = object
    groupIdx*: int32
    jointIdx*: int32
    torsoLiftMm*: int32
    armQMrad*: int32
    baseVxMmS*: int32
  PalGripperSpeechCmd* = object
    gripperOpCode*: int32
    fingerGapUm*: int32
    effortMn*: int32
    ttsPhraseId*: int32
    headTiltMrad*: int32
  PalControllerTelemetry* = object
    chargeLevelCode*: int32
    battVoltageMv*: int32
    torsoMeasMm*: int32
    armMeasMrad*: int32
    estopActiveBit*: int32
  PalMotionManagerClient* = object
    client*: RobotClient
    nextSeq*: uint64
  PalWholeBodyTrajClient* = object
    client*: RobotClient
    nextSeq*: uint64
  PalGripperTtsClient* = object
    client*: RobotClient
    nextSeq*: uint64
  PalDiagnosticsClient* = object
    client*: RobotClient
    nextSeq*: uint64
  MujocoDriverResult* = object
    remoteStatus*: uint64
    bodyLen*: uint64
    echoedSeq*: uint64

proc samplePalPlayMotionModeCmd*(): PalPlayMotionModeCmd =
  result.motionPresetCode = 2'i32
  result.skipPlanningBit = 0'i32
  result.controllerSlotIdx = 1'i32
  result.activateCtrlBit = 1'i32
  result.watchdogMs = 250'i32

proc validate*(r: PalPlayMotionModeCmd): bool =
  if r.motionPresetCode < 0'i32 or r.motionPresetCode > 12'i32: return false
  if r.skipPlanningBit < 0'i32 or r.skipPlanningBit > 1'i32: return false
  if r.controllerSlotIdx < 0'i32 or r.controllerSlotIdx > 7'i32: return false
  if r.activateCtrlBit < 0'i32 or r.activateCtrlBit > 1'i32: return false
  if r.watchdogMs < 20'i32 or r.watchdogMs > 5000'i32: return false
  true

proc encode*(r: PalPlayMotionModeCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464997889'i32)
  wrosWriteI32Le(outBuf, 4, r.motionPresetCode)
  wrosWriteI32Le(outBuf, 8, r.skipPlanningBit)
  wrosWriteI32Le(outBuf, 12, r.controllerSlotIdx)
  wrosWriteI32Le(outBuf, 16, r.activateCtrlBit)
  wrosWriteI32Le(outBuf, 20, r.watchdogMs)
  24

proc decodePalPlayMotionModeCmd*(data: openArray[byte], recOut: var PalPlayMotionModeCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464997889'i32: return false
  recOut.motionPresetCode = wrosReadI32Le(data, 4)
  recOut.skipPlanningBit = wrosReadI32Le(data, 8)
  recOut.controllerSlotIdx = wrosReadI32Le(data, 12)
  recOut.activateCtrlBit = wrosReadI32Le(data, 16)
  recOut.watchdogMs = wrosReadI32Le(data, 20)
  recOut.validate()

proc samplePalWholeBodyJointCmd*(): PalWholeBodyJointCmd =
  result.groupIdx = 1'i32
  result.jointIdx = 3'i32
  result.torsoLiftMm = 200'i32
  result.armQMrad = 650'i32
  result.baseVxMmS = 300'i32

proc validate*(r: PalWholeBodyJointCmd): bool =
  if r.groupIdx < 0'i32 or r.groupIdx > 3'i32: return false
  if r.jointIdx < 0'i32 or r.jointIdx > 13'i32: return false
  if r.torsoLiftMm < 0'i32 or r.torsoLiftMm > 350'i32: return false
  if r.armQMrad < -2749'i32 or r.armQMrad > 2749'i32: return false
  if r.baseVxMmS < -1000'i32 or r.baseVxMmS > 1000'i32: return false
  true

proc encode*(r: PalWholeBodyJointCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464997890'i32)
  wrosWriteI32Le(outBuf, 4, r.groupIdx)
  wrosWriteI32Le(outBuf, 8, r.jointIdx)
  wrosWriteI32Le(outBuf, 12, r.torsoLiftMm)
  wrosWriteI32Le(outBuf, 16, r.armQMrad)
  wrosWriteI32Le(outBuf, 20, r.baseVxMmS)
  24

proc decodePalWholeBodyJointCmd*(data: openArray[byte], recOut: var PalWholeBodyJointCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464997890'i32: return false
  recOut.groupIdx = wrosReadI32Le(data, 4)
  recOut.jointIdx = wrosReadI32Le(data, 8)
  recOut.torsoLiftMm = wrosReadI32Le(data, 12)
  recOut.armQMrad = wrosReadI32Le(data, 16)
  recOut.baseVxMmS = wrosReadI32Le(data, 20)
  recOut.validate()

proc samplePalGripperSpeechCmd*(): PalGripperSpeechCmd =
  result.gripperOpCode = 1'i32
  result.fingerGapUm = 45000'i32
  result.effortMn = 18000'i32
  result.ttsPhraseId = 12'i32
  result.headTiltMrad = -200'i32

proc validate*(r: PalGripperSpeechCmd): bool =
  if r.gripperOpCode < 0'i32 or r.gripperOpCode > 2'i32: return false
  if r.fingerGapUm < 0'i32 or r.fingerGapUm > 90000'i32: return false
  if r.effortMn < 500'i32 or r.effortMn > 45000'i32: return false
  if r.ttsPhraseId < 0'i32 or r.ttsPhraseId > 1024'i32: return false
  if r.headTiltMrad < -980'i32 or r.headTiltMrad > 790'i32: return false
  true

proc encode*(r: PalGripperSpeechCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464997891'i32)
  wrosWriteI32Le(outBuf, 4, r.gripperOpCode)
  wrosWriteI32Le(outBuf, 8, r.fingerGapUm)
  wrosWriteI32Le(outBuf, 12, r.effortMn)
  wrosWriteI32Le(outBuf, 16, r.ttsPhraseId)
  wrosWriteI32Le(outBuf, 20, r.headTiltMrad)
  24

proc decodePalGripperSpeechCmd*(data: openArray[byte], recOut: var PalGripperSpeechCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464997891'i32: return false
  recOut.gripperOpCode = wrosReadI32Le(data, 4)
  recOut.fingerGapUm = wrosReadI32Le(data, 8)
  recOut.effortMn = wrosReadI32Le(data, 12)
  recOut.ttsPhraseId = wrosReadI32Le(data, 16)
  recOut.headTiltMrad = wrosReadI32Le(data, 20)
  recOut.validate()

proc samplePalControllerTelemetry*(): PalControllerTelemetry =
  result.chargeLevelCode = 4'i32
  result.battVoltageMv = 25200'i32
  result.torsoMeasMm = 199'i32
  result.armMeasMrad = 648'i32
  result.estopActiveBit = 0'i32

proc validate*(r: PalControllerTelemetry): bool =
  if r.chargeLevelCode < 0'i32 or r.chargeLevelCode > 5'i32: return false
  if r.battVoltageMv < 21000'i32 or r.battVoltageMv > 29400'i32: return false
  if r.torsoMeasMm < 0'i32 or r.torsoMeasMm > 350'i32: return false
  if r.armMeasMrad < -2749'i32 or r.armMeasMrad > 2749'i32: return false
  if r.estopActiveBit < 0'i32 or r.estopActiveBit > 1'i32: return false
  true

proc encode*(r: PalControllerTelemetry, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464997892'i32)
  wrosWriteI32Le(outBuf, 4, r.chargeLevelCode)
  wrosWriteI32Le(outBuf, 8, r.battVoltageMv)
  wrosWriteI32Le(outBuf, 12, r.torsoMeasMm)
  wrosWriteI32Le(outBuf, 16, r.armMeasMrad)
  wrosWriteI32Le(outBuf, 20, r.estopActiveBit)
  24

proc decodePalControllerTelemetry*(data: openArray[byte], recOut: var PalControllerTelemetry): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464997892'i32: return false
  recOut.chargeLevelCode = wrosReadI32Le(data, 4)
  recOut.battVoltageMv = wrosReadI32Le(data, 8)
  recOut.torsoMeasMm = wrosReadI32Le(data, 12)
  recOut.armMeasMrad = wrosReadI32Le(data, 16)
  recOut.estopActiveBit = wrosReadI32Le(data, 20)
  recOut.validate()

proc initPalMotionManagerClient*(client: RobotClient): PalMotionManagerClient =
  PalMotionManagerClient(client: client, nextSeq: 1'u64)

proc executePlayMotionPreset*(s: var PalMotionManagerClient, cmd: PalPlayMotionModeCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initPalWholeBodyTrajClient*(client: RobotClient): PalWholeBodyTrajClient =
  PalWholeBodyTrajClient(client: client, nextSeq: 1'u64)

proc sendTorsoAndArmGoal*(s: var PalWholeBodyTrajClient, cmd: PalWholeBodyJointCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initPalGripperTtsClient*(client: RobotClient): PalGripperTtsClient =
  PalGripperTtsClient(client: client, nextSeq: 1'u64)

proc commandGripperAndTts*(s: var PalGripperTtsClient, cmd: PalGripperSpeechCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initPalDiagnosticsClient*(client: RobotClient): PalDiagnosticsClient =
  PalDiagnosticsClient(client: client, nextSeq: 1'u64)

proc readBatteryAndDiagnostics*(s: var PalDiagnosticsClient, cmd: PalControllerTelemetry, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitFeedbackSeq(seq, wire, dst, writtenOut)

const NativeMethodChunks = [
  ",PlayMotionClient::sendGoal,PlayMotionClient::cancelMotion,PlayMotionClient::isMotionAvailable,ControllerManager::switchControllers,TorsoController::sendPositionGoal,ArmController::followJointTrajectory,GripperController::setGapWidth,HeadController::pointHeadAt,TtsActionClient::speakText,BatteryMonitor::getBatteryLevel,LedManager::setColourEffect,SafetyMonitor::getEmergencyStop,PlayMotionClient::listMotions,HeadController::getHeadPosition,GripperController::getGapWidth,BatteryMonitor::getPowerSource,",
]
const NativeGroupChunks = [
  ",pal_device_msgs,play_motion_msgs,pal_interaction_msgs,",
]
proc hasNativeMethod*(name: string): bool = wrosChunkContains(NativeMethodChunks, name)
proc hasNativeGroup*(name: string): bool = wrosChunkContains(NativeGroupChunks, name)
const MujocoSubmitBytes* = 288
const MujocoResultBytes* = 40
const MujocoStatusOutOfRange* = 13'u64
const MujocoNq* = 29
const MujocoNv* = 28
const MujocoNu* = 14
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
