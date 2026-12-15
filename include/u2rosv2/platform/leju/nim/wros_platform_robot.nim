# Complete leju Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.
import wros_platform_obs

const ExtensionModule* = "uwvm_ros_v2.platform_extension.leju.v1"
const DefaultVersion* = 65536'u32
const DefaultProfileId* = 1738202912'u32
const HasProfile* = true
const HasRt* = false
const BigEndianCdrFlag* = 1'u64 shl 32
const RmwBufferFlag* = 1'u64 shl 33
const WireTypeCount* = 1
const ProfileCount* = 2
const OfficialRecordCount* = 17
const OfficialConstantCount* = 13
const RouteCount* = 6
const RouteSampleCount* = 6
const FeedbackRouteCount* = 2
const CommandRouteCount* = 4
const RtOpCount* = 0
const NativeMethodCount* = 16

const PROFILE_KUAVO_ROS2_1_0_0* = 3019308907'u32
const PROFILE_KUAVO_1_0_0* = 1738202912'u32
const WIRE_TYPE_KUAVO_MSGS_BATTERYINFO* = 1'u32
const CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_KEEP* = 0'i32
const CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_AUTO* = 1'i32
const CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_EXTERN* = 2'i32
const CONST_KUAVO_MSGS_MSG_BATTERYINFO_BATT_STATUS_DISCHARGING* = 0'i32
const CONST_KUAVO_MSGS_MSG_BATTERYINFO_BATT_STATUS_CHARGING* = 1'i32
const CONST_KUAVO_MSGS_MSG_ROBOTHANDPOSITION_HAND_LEFT* = 0'i32
const CONST_KUAVO_MSGS_MSG_ROBOTHANDPOSITION_HAND_RIGHT* = 1'i32
const CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_TROT* = 2'i32
const CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_STANCE* = 0'i32
const CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_WALK* = 1'i32
const CONST_KUAVO_MSGS_MSG_SENSORSDATA_KUAVO_CONTROL_HZ* = 500'i32
const CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_RL* = 3'i32
const CONST_KUAVO_MSGS_SRV_CHANGEARMCTRLMODE_RESULT_OK* = 0'i32

const OfficialRecordChunks = [
  ",kuavo_msgs/BatteryInfo,kuavo_msgs/msg/BatteryInfo,kuavo_msgs/msg/sensorsData,kuavo_msgs/msg/jointCmd,kuavo_msgs/msg/jointData,kuavo_msgs/msg/imuData,kuavo_msgs/msg/endEffectorData,kuavo_msgs/msg/robotHandPosition,kuavo_msgs/msg/robotHeadMotionData,kuavo_msgs/msg/gaitTimeName,kuavo_msgs/msg/footPose,kuavo_msgs/srv/changeArmCtrlMode_Request,kuavo_msgs/srv/changeArmCtrlMode_Response,kuavo_msgs/srv/changeTorsoCtrlMode_Request,kuavo_msgs/srv/changeTorsoCtrlMode_Response,kuavo_msgs/srv/fkSrv_Request,kuavo_msgs/srv/fkSrv_Response,",
]
const RouteChunks = [
  ",/leju/read,/leju/read,/leju/publish,/leju/call,/leju/call,/leju/publish,",
]
const FeedbackRouteChunks = [
  ",/leju/read,",
]
const CommandRouteChunks = [
  ",/leju/publish,/leju/call,",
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
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.leju.v1"), import_name("version"))) extern uint32_t uwrosv2_nim_plat_leju_version(void);""".}
proc rawVersionImpl(): uint32 {.importc: "uwrosv2_nim_plat_leju_version", cdecl.}
proc rawVersion*(): uint32 {.cdecl.} = rawVersionImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.leju.v1"), import_name("profile"))) extern uint32_t uwrosv2_nim_plat_leju_profile(void);""".}
proc rawProfileImpl(): uint32 {.importc: "uwrosv2_nim_plat_leju_profile", cdecl.}
proc rawProfile*(): uint32 {.cdecl.} = rawProfileImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.leju.v1"), import_name("wire.encode"))) extern uint32_t uwrosv2_nim_plat_leju_wire_encode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawEncodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_leju_wire_encode", cdecl.}
proc rawEncode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawEncodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.leju.v1"), import_name("wire.decode"))) extern uint32_t uwrosv2_nim_plat_leju_wire_decode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawDecodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_leju_wire_decode", cdecl.}
proc rawDecode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawDecodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.leju.v1"), import_name("feedback.submit"))) extern uint32_t uwrosv2_nim_plat_leju_feedback_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_leju_feedback_submit", cdecl.}
proc rawFeedbackSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.leju.v1"), import_name("feedback.take"))) extern uint32_t uwrosv2_nim_plat_leju_feedback_take(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackTakeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_leju_feedback_take", cdecl.}
proc rawFeedbackTake*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackTakeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.leju.v1"), import_name("command.submit"))) extern uint32_t uwrosv2_nim_plat_leju_command_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_leju_command_submit", cdecl.}
proc rawCommandSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.leju.v1"), import_name("command.result"))) extern uint32_t uwrosv2_nim_plat_leju_command_result(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandResultImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_leju_command_result", cdecl.}
proc rawCommandResult*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandResultImpl(a0, a1, a2, a3, a4, a5, a6)

type
  ObservationRecord* = object
    wire: array[44, byte]
    positions: array[4, int]
    wireSize: int
    voltage*: uint32
    current*: int32
    percentage*: uint8
    temperatures*: int16
  RobotClient* = object
    memoryIndex*: uint32
    capability*: uint64

proc sampleObservation*(): ObservationRecord =
  result.voltage = uint32(48750)
  result.current = int32(-2100)
  result.percentage = uint8(65)
  result.temperatures = int16(-3)

proc decodeObservation*(data: openArray[byte], recOut: var ObservationRecord): bool =
  if data.len > recOut.wire.len: return false
  recOut.wireSize = data.len
  for i in 0 ..< data.len: recOut.wire[i] = data[i]
  var v_voltage: uint32
  if not read_voltage(data, v_voltage, addr recOut.positions[0]): return false
  recOut.voltage = v_voltage
  var v_current: int32
  if not read_current(data, v_current, addr recOut.positions[1]): return false
  recOut.current = v_current
  var v_percentage: uint8
  if not read_percentage(data, v_percentage, addr recOut.positions[2]): return false
  recOut.percentage = v_percentage
  var v_temperatures: int16
  if not read_temperatures(data, 1, v_temperatures, addr recOut.positions[3]): return false
  recOut.temperatures = v_temperatures
  return true

proc encodeObservation*(rec: ObservationRecord, outBuf: var openArray[byte]): int =
  let size = if rec.wireSize == 0: sampleFrame.len else: rec.wireSize
  if outBuf.len < size: return 0
  for i in 0 ..< size: outBuf[i] = if rec.wireSize == 0: sampleFrame[i] else: rec.wire[i]
  let at0 = if rec.wireSize == 0: 1 else: rec.positions[0]
  let u_voltage = uint64(rec.voltage)
  outBuf[at0 + 0] = uint8((u_voltage shr 0) and 0xff'u64)
  outBuf[at0 + 1] = uint8((u_voltage shr 8) and 0xff'u64)
  outBuf[at0 + 2] = uint8((u_voltage shr 16) and 0xff'u64)
  outBuf[at0 + 3] = uint8((u_voltage shr 24) and 0xff'u64)
  let at1 = if rec.wireSize == 0: 5 else: rec.positions[1]
  let u_current = uint64(cast[uint32](rec.current))
  outBuf[at1 + 0] = uint8((u_current shr 0) and 0xff'u64)
  outBuf[at1 + 1] = uint8((u_current shr 8) and 0xff'u64)
  outBuf[at1 + 2] = uint8((u_current shr 16) and 0xff'u64)
  outBuf[at1 + 3] = uint8((u_current shr 24) and 0xff'u64)
  let at2 = if rec.wireSize == 0: 17 else: rec.positions[2]
  outBuf[at2] = cast[uint8](rec.percentage)
  let at3 = if rec.wireSize == 0: 26 else: rec.positions[3]
  let u_temperatures = uint64(cast[uint16](rec.temperatures))
  outBuf[at3 + 0] = uint8((u_temperatures shr 0) and 0xff'u64)
  outBuf[at3 + 1] = uint8((u_temperatures shr 8) and 0xff'u64)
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

const DomainDof* = 28
const DomainControlHz* = 500'u32
const KUAVO_PHASE_PASSIVE* = 0'i32
const KUAVO_PHASE_STAND* = 1'i32
const KUAVO_PHASE_TROT_WALK* = 2'i32
const KUAVO_PHASE_ARM_TRAJ* = 3'i32
const KUAVO_ARM_MODE_AUTO* = 2'i32
const KUAVO_HAND_SIDE_LEFT* = 0'i32
const KUAVO_HAND_SIDE_RIGHT* = 1'i32
const KUAVO_BMS_NORMAL* = 1'i32

proc wrosReadI32Le(b: openArray[byte], off: int): int32 =
  let u = uint32(b[off]) or (uint32(b[off + 1]) shl 8) or (uint32(b[off + 2]) shl 16) or (uint32(b[off + 3]) shl 24)
  cast[int32](u)

proc wrosWriteI32Le(b: var openArray[byte], off: int, v: int32) =
  let u = cast[uint32](v)
  b[off] = uint8(u and 0xff'u32); b[off + 1] = uint8((u shr 8) and 0xff'u32)
  b[off + 2] = uint8((u shr 16) and 0xff'u32); b[off + 3] = uint8((u shr 24) and 0xff'u32)

type
  KuavoPhaseModeCmd* = object
    gaitPhaseCode*: int32
    armCtrlMode*: int32
    chassisEnableBit*: int32
    calibZeroBit*: int32
    watchdogMs*: int32
  KuavoWholeBodyJointCmd* = object
    jointSlotIdx*: int32
    qDesMrad*: int32
    dqDesMradS*: int32
    cmdVxMmS*: int32
    cmdWzMradS*: int32
  KuavoDexHandHeadCmd* = object
    handSideCode*: int32
    fingerMask*: int32
    graspPermille*: int32
    headYawMrad*: int32
    headPitchMrad*: int32
  KuavoHumanoidTelemetry* = object
    gaitPhaseCode*: int32
    packVoltageMv*: int32
    battSocPct*: int32
    jointQMrad*: int32
    tempMaxMc*: int32
  KuavoPhaseLifecycleClient* = object
    client*: RobotClient
    nextSeq*: uint64
  KuavoWholeBodyMotionClient* = object
    client*: RobotClient
    nextSeq*: uint64
  KuavoDexHandHeadClient* = object
    client*: RobotClient
    nextSeq*: uint64
  KuavoHumanoidTelemetryClient* = object
    client*: RobotClient
    nextSeq*: uint64
  MujocoDriverResult* = object
    remoteStatus*: uint64
    bodyLen*: uint64
    echoedSeq*: uint64

proc sampleKuavoPhaseModeCmd*(): KuavoPhaseModeCmd =
  result.gaitPhaseCode = 2'i32
  result.armCtrlMode = 2'i32
  result.chassisEnableBit = 1'i32
  result.calibZeroBit = 0'i32
  result.watchdogMs = 100'i32

proc validate*(r: KuavoPhaseModeCmd): bool =
  if r.gaitPhaseCode < 0'i32 or r.gaitPhaseCode > 6'i32: return false
  if r.armCtrlMode < 0'i32 or r.armCtrlMode > 3'i32: return false
  if r.chassisEnableBit < 0'i32 or r.chassisEnableBit > 1'i32: return false
  if r.calibZeroBit < 0'i32 or r.calibZeroBit > 1'i32: return false
  if r.watchdogMs < 10'i32 or r.watchdogMs > 5000'i32: return false
  true

proc encode*(r: KuavoPhaseModeCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464996353'i32)
  wrosWriteI32Le(outBuf, 4, r.gaitPhaseCode)
  wrosWriteI32Le(outBuf, 8, r.armCtrlMode)
  wrosWriteI32Le(outBuf, 12, r.chassisEnableBit)
  wrosWriteI32Le(outBuf, 16, r.calibZeroBit)
  wrosWriteI32Le(outBuf, 20, r.watchdogMs)
  24

proc decodeKuavoPhaseModeCmd*(data: openArray[byte], recOut: var KuavoPhaseModeCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464996353'i32: return false
  recOut.gaitPhaseCode = wrosReadI32Le(data, 4)
  recOut.armCtrlMode = wrosReadI32Le(data, 8)
  recOut.chassisEnableBit = wrosReadI32Le(data, 12)
  recOut.calibZeroBit = wrosReadI32Le(data, 16)
  recOut.watchdogMs = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleKuavoWholeBodyJointCmd*(): KuavoWholeBodyJointCmd =
  result.jointSlotIdx = 4'i32
  result.qDesMrad = 320'i32
  result.dqDesMradS = 600'i32
  result.cmdVxMmS = 450'i32
  result.cmdWzMradS = 0'i32

proc validate*(r: KuavoWholeBodyJointCmd): bool =
  if r.jointSlotIdx < 0'i32 or r.jointSlotIdx > 27'i32: return false
  if r.qDesMrad < -3142'i32 or r.qDesMrad > 3142'i32: return false
  if r.dqDesMradS < -8000'i32 or r.dqDesMradS > 8000'i32: return false
  if r.cmdVxMmS < -1200'i32 or r.cmdVxMmS > 1500'i32: return false
  if r.cmdWzMradS < -1200'i32 or r.cmdWzMradS > 1200'i32: return false
  true

proc encode*(r: KuavoWholeBodyJointCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464996354'i32)
  wrosWriteI32Le(outBuf, 4, r.jointSlotIdx)
  wrosWriteI32Le(outBuf, 8, r.qDesMrad)
  wrosWriteI32Le(outBuf, 12, r.dqDesMradS)
  wrosWriteI32Le(outBuf, 16, r.cmdVxMmS)
  wrosWriteI32Le(outBuf, 20, r.cmdWzMradS)
  24

proc decodeKuavoWholeBodyJointCmd*(data: openArray[byte], recOut: var KuavoWholeBodyJointCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464996354'i32: return false
  recOut.jointSlotIdx = wrosReadI32Le(data, 4)
  recOut.qDesMrad = wrosReadI32Le(data, 8)
  recOut.dqDesMradS = wrosReadI32Le(data, 12)
  recOut.cmdVxMmS = wrosReadI32Le(data, 16)
  recOut.cmdWzMradS = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleKuavoDexHandHeadCmd*(): KuavoDexHandHeadCmd =
  result.handSideCode = 1'i32
  result.fingerMask = 31'i32
  result.graspPermille = 700'i32
  result.headYawMrad = 100'i32
  result.headPitchMrad = -150'i32

proc validate*(r: KuavoDexHandHeadCmd): bool =
  if r.handSideCode < 0'i32 or r.handSideCode > 1'i32: return false
  if r.fingerMask < 0'i32 or r.fingerMask > 63'i32: return false
  if r.graspPermille < 0'i32 or r.graspPermille > 1000'i32: return false
  if r.headYawMrad < -1200'i32 or r.headYawMrad > 1200'i32: return false
  if r.headPitchMrad < -600'i32 or r.headPitchMrad > 600'i32: return false
  true

proc encode*(r: KuavoDexHandHeadCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464996355'i32)
  wrosWriteI32Le(outBuf, 4, r.handSideCode)
  wrosWriteI32Le(outBuf, 8, r.fingerMask)
  wrosWriteI32Le(outBuf, 12, r.graspPermille)
  wrosWriteI32Le(outBuf, 16, r.headYawMrad)
  wrosWriteI32Le(outBuf, 20, r.headPitchMrad)
  24

proc decodeKuavoDexHandHeadCmd*(data: openArray[byte], recOut: var KuavoDexHandHeadCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464996355'i32: return false
  recOut.handSideCode = wrosReadI32Le(data, 4)
  recOut.fingerMask = wrosReadI32Le(data, 8)
  recOut.graspPermille = wrosReadI32Le(data, 12)
  recOut.headYawMrad = wrosReadI32Le(data, 16)
  recOut.headPitchMrad = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleKuavoHumanoidTelemetry*(): KuavoHumanoidTelemetry =
  result.gaitPhaseCode = 2'i32
  result.packVoltageMv = 51200'i32
  result.battSocPct = 86'i32
  result.jointQMrad = 318'i32
  result.tempMaxMc = 38500'i32

proc validate*(r: KuavoHumanoidTelemetry): bool =
  if r.gaitPhaseCode < 0'i32 or r.gaitPhaseCode > 6'i32: return false
  if r.packVoltageMv < 38000'i32 or r.packVoltageMv > 58800'i32: return false
  if r.battSocPct < 0'i32 or r.battSocPct > 100'i32: return false
  if r.jointQMrad < -3142'i32 or r.jointQMrad > 3142'i32: return false
  if r.tempMaxMc < -10000'i32 or r.tempMaxMc > 90000'i32: return false
  true

proc encode*(r: KuavoHumanoidTelemetry, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464996356'i32)
  wrosWriteI32Le(outBuf, 4, r.gaitPhaseCode)
  wrosWriteI32Le(outBuf, 8, r.packVoltageMv)
  wrosWriteI32Le(outBuf, 12, r.battSocPct)
  wrosWriteI32Le(outBuf, 16, r.jointQMrad)
  wrosWriteI32Le(outBuf, 20, r.tempMaxMc)
  24

proc decodeKuavoHumanoidTelemetry*(data: openArray[byte], recOut: var KuavoHumanoidTelemetry): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464996356'i32: return false
  recOut.gaitPhaseCode = wrosReadI32Le(data, 4)
  recOut.packVoltageMv = wrosReadI32Le(data, 8)
  recOut.battSocPct = wrosReadI32Le(data, 12)
  recOut.jointQMrad = wrosReadI32Le(data, 16)
  recOut.tempMaxMc = wrosReadI32Le(data, 20)
  recOut.validate()

proc initKuavoPhaseLifecycleClient*(client: RobotClient): KuavoPhaseLifecycleClient =
  KuavoPhaseLifecycleClient(client: client, nextSeq: 1'u64)

proc changeGaitPhaseAndArmMode*(s: var KuavoPhaseLifecycleClient, cmd: KuavoPhaseModeCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initKuavoWholeBodyMotionClient*(client: RobotClient): KuavoWholeBodyMotionClient =
  KuavoWholeBodyMotionClient(client: client, nextSeq: 1'u64)

proc publishWholeBodyCmd*(s: var KuavoWholeBodyMotionClient, cmd: KuavoWholeBodyJointCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initKuavoDexHandHeadClient*(client: RobotClient): KuavoDexHandHeadClient =
  KuavoDexHandHeadClient(client: client, nextSeq: 1'u64)

proc controlDexHandAndHead*(s: var KuavoDexHandHeadClient, cmd: KuavoDexHandHeadCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initKuavoHumanoidTelemetryClient*(client: RobotClient): KuavoHumanoidTelemetryClient =
  KuavoHumanoidTelemetryClient(client: client, nextSeq: 1'u64)

proc readBatteryAndSensors*(s: var KuavoHumanoidTelemetryClient, cmd: KuavoHumanoidTelemetry, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitFeedbackSeq(seq, wire, dst, writtenOut)

const NativeMethodChunks = [
  ",KuavoRobot::init,KuavoRobot::controlArm,KuavoRobot::controlHand,KuavoRobot::controlHead,KuavoRobot::walk,KuavoRobot::stance,KuavoRobot::trot,KuavoRobot::changeArmCtrlMode,KuavoRobot::changeTorsoCtrlMode,KuavoRobot::getRobotState,KuavoRobot::getBatteryInfo,KuavoRobot::getImuData,KuavoRobot::solveFK,KuavoRobot::solveIK,KuavoRobot::emergencyStop,KuavoRobot::resetFault,",
]
const NativeGroupChunks = [
  ",kuavo_msgs,kuavo_sdk,",
]
proc hasNativeMethod*(name: string): bool = wrosChunkContains(NativeMethodChunks, name)
proc hasNativeGroup*(name: string): bool = wrosChunkContains(NativeGroupChunks, name)
const MujocoSubmitBytes* = 288
const MujocoResultBytes* = 40
const MujocoStatusOutOfRange* = 13'u64
const MujocoNq* = 15
const MujocoNv* = 13
const MujocoNu* = 3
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
