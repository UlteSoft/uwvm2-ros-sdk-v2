# Complete limx Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.
import wros_platform_obs

const ExtensionModule* = "uwvm_ros_v2.platform_extension.limx.v1"
const DefaultVersion* = 65536'u32
const DefaultProfileId* = 1313700722'u32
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

const PROFILE_LIMXSDK_ROS2_1_0_0* = 3293243281'u32
const PROFILE_LIMXSDK_1_0_0* = 1313700722'u32
const WIRE_TYPE_LIMXSDK_MSG_PERCEPTION_MSGS_HEIGHTESTIMATERESULT* = 1'u32
const CONST_LIMXSDK_MSG_ROBOTCMD_MODE_SET_ZERO* = 0'i32
const CONST_LIMXSDK_MSG_ROBOTCMD_MODE_STAND* = 1'i32
const CONST_LIMXSDK_MSG_ROBOTCMD_MODE_WALK* = 2'i32
const CONST_LIMXSDK_MSG_ROBOTCMD_MODE_DAMPING* = 3'i32
const CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_OK* = 0'i32
const CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_WARN* = 1'i32
const CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_ERROR* = 2'i32
const CONST_LIMXSDK_MSG_ROBOTSTATE_POINTFOOT_DOF* = 6'i32
const CONST_LIMXSDK_MSG_ROBOTCMD_MODE_CALIBRATION* = 4'i32
const CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_FATAL* = 3'i32
const CONST_LIMXSDK_MSG_ROBOTSTATE_HUMANOID_DOF* = 31'i32
const CONST_LIMXSDK_MSG_ROBOTSTATE_WHEELEDBIPED_DOF* = 8'i32
const CONST_LIMXSDK_MSG_SAFETYLIMIT_DEFAULT_CONTROL_HZ* = 500'i32

const OfficialRecordChunks = [
  ",limxsdk::msg::perception_msgs::HeightEstimateResult,limxsdk::msg::RobotCmd,limxsdk::msg::RobotState,limxsdk::msg::ImuData,limxsdk::msg::SensorJoy,limxsdk::msg::DiagnosticValue,limxsdk::msg::TwistCmd,limxsdk::msg::WheelState,limxsdk::msg::MotorControlParam,limxsdk::msg::SafetyLimit,limxsdk::msg::CalibrationRequest,limxsdk::msg::CalibrationResponse,limxsdk::srv::SetModeRequest,limxsdk::srv::SetModeResponse,limxsdk::srv::CalibrateImuRequest,limxsdk::srv::CalibrateImuResponse,limxsdk::msg::FootContactState,limxsdk::msg::PowerMetrics,",
]
const RouteChunks = [
  ",/limx/read,/limx/read,/limx/call,/limx/publish,/limx/publish,/limx/call,",
]
const FeedbackRouteChunks = [
  ",/limx/read,",
]
const CommandRouteChunks = [
  ",/limx/call,/limx/publish,",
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
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.limx.v1"), import_name("version"))) extern uint32_t uwrosv2_nim_plat_limx_version(void);""".}
proc rawVersionImpl(): uint32 {.importc: "uwrosv2_nim_plat_limx_version", cdecl.}
proc rawVersion*(): uint32 {.cdecl.} = rawVersionImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.limx.v1"), import_name("profile"))) extern uint32_t uwrosv2_nim_plat_limx_profile(void);""".}
proc rawProfileImpl(): uint32 {.importc: "uwrosv2_nim_plat_limx_profile", cdecl.}
proc rawProfile*(): uint32 {.cdecl.} = rawProfileImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.limx.v1"), import_name("wire.encode"))) extern uint32_t uwrosv2_nim_plat_limx_wire_encode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawEncodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_limx_wire_encode", cdecl.}
proc rawEncode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawEncodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.limx.v1"), import_name("wire.decode"))) extern uint32_t uwrosv2_nim_plat_limx_wire_decode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawDecodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_limx_wire_decode", cdecl.}
proc rawDecode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawDecodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.limx.v1"), import_name("feedback.submit"))) extern uint32_t uwrosv2_nim_plat_limx_feedback_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_limx_feedback_submit", cdecl.}
proc rawFeedbackSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.limx.v1"), import_name("feedback.take"))) extern uint32_t uwrosv2_nim_plat_limx_feedback_take(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackTakeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_limx_feedback_take", cdecl.}
proc rawFeedbackTake*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackTakeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.limx.v1"), import_name("command.submit"))) extern uint32_t uwrosv2_nim_plat_limx_command_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_limx_command_submit", cdecl.}
proc rawCommandSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.limx.v1"), import_name("command.result"))) extern uint32_t uwrosv2_nim_plat_limx_command_result(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandResultImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_limx_command_result", cdecl.}
proc rawCommandResult*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandResultImpl(a0, a1, a2, a3, a4, a5, a6)

type
  ObservationRecord* = object
    wire: array[2048, byte]
    positions: array[2, int]
    wireSize: int
    estimate_height*: float64
    header_seq*: uint32
  RobotClient* = object
    memoryIndex*: uint32
    capability*: uint64

proc sampleObservation*(): ObservationRecord =
  result.estimate_height = 0.625'f64
  result.header_seq = uint32(524)

proc decodeObservation*(data: openArray[byte], recOut: var ObservationRecord): bool =
  if data.len > recOut.wire.len: return false
  recOut.wireSize = data.len
  for i in 0 ..< data.len: recOut.wire[i] = data[i]
  var v_estimate_height: float64
  if not read_estimate_height(data, v_estimate_height, addr recOut.positions[0]): return false
  recOut.estimate_height = v_estimate_height
  var v_header_seq: uint32
  if not read_header_seq(data, v_header_seq, addr recOut.positions[1]): return false
  recOut.header_seq = v_header_seq
  return true

proc encodeObservation*(rec: ObservationRecord, outBuf: var openArray[byte]): int =
  let size = if rec.wireSize == 0: sampleFrame.len else: rec.wireSize
  if outBuf.len < size: return 0
  for i in 0 ..< size: outBuf[i] = if rec.wireSize == 0: sampleFrame[i] else: rec.wire[i]
  let at0 = if rec.wireSize == 0: 21 else: rec.positions[0]
  let u_estimate_height = cast[uint64](rec.estimate_height)
  outBuf[at0 + 0] = uint8((u_estimate_height shr 0) and 0xff'u64)
  outBuf[at0 + 1] = uint8((u_estimate_height shr 8) and 0xff'u64)
  outBuf[at0 + 2] = uint8((u_estimate_height shr 16) and 0xff'u64)
  outBuf[at0 + 3] = uint8((u_estimate_height shr 24) and 0xff'u64)
  outBuf[at0 + 4] = uint8((u_estimate_height shr 32) and 0xff'u64)
  outBuf[at0 + 5] = uint8((u_estimate_height shr 40) and 0xff'u64)
  outBuf[at0 + 6] = uint8((u_estimate_height shr 48) and 0xff'u64)
  outBuf[at0 + 7] = uint8((u_estimate_height shr 56) and 0xff'u64)
  let at1 = if rec.wireSize == 0: 0 else: rec.positions[1]
  let u_header_seq = uint64(rec.header_seq)
  outBuf[at1 + 0] = uint8((u_header_seq shr 0) and 0xff'u64)
  outBuf[at1 + 1] = uint8((u_header_seq shr 8) and 0xff'u64)
  outBuf[at1 + 2] = uint8((u_header_seq shr 16) and 0xff'u64)
  outBuf[at1 + 3] = uint8((u_header_seq shr 24) and 0xff'u64)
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

const DomainDof* = 12
const DomainControlHz* = 1000'u32
const LIMX_MODE_IDLE* = 0'i32
const LIMX_MODE_STAND* = 1'i32
const LIMX_MODE_WALK* = 2'i32
const LIMX_MODE_DAMPING* = 3'i32
const LIMX_MOTOR_KP_ACTIVE* = 1'i32
const LIMX_PERCEPT_FLAT* = 0'i32
const LIMX_PERCEPT_STAIRS* = 1'i32
const LIMX_IMU_CALIB_OK* = 1'i32

proc wrosReadI32Le(b: openArray[byte], off: int): int32 =
  let u = uint32(b[off]) or (uint32(b[off + 1]) shl 8) or (uint32(b[off + 2]) shl 16) or (uint32(b[off + 3]) shl 24)
  cast[int32](u)

proc wrosWriteI32Le(b: var openArray[byte], off: int, v: int32) =
  let u = cast[uint32](v)
  b[off] = uint8(u and 0xff'u32); b[off + 1] = uint8((u shr 8) and 0xff'u32)
  b[off + 2] = uint8((u shr 16) and 0xff'u32); b[off + 3] = uint8((u shr 24) and 0xff'u32)

type
  LimxLocomotionModeCmd* = object
    locoModeCode*: int32
    perceptModeCode*: int32
    motorEnableBit*: int32
    standHeightMm*: int32
    watchdogMs*: int32
  LimxPointFootMotorCmd* = object
    legSlotIdx*: int32
    motorIdx*: int32
    qDesMrad*: int32
    dqDesMradS*: int32
    tauFfMnm*: int32
  LimxSensorCalibCmd* = object
    calibActionCode*: int32
    heightGridHz*: int32
    imuRateHz*: int32
    frameWidthCells*: int32
    diagVerboseBit*: int32
  LimxDiagnosticTelemetry* = object
    locoModeCode*: int32
    estHeightMm*: int32
    imuPitchMrad*: int32
    battVoltageMv*: int32
    diagFaultMask*: int32
  LimxStandLifecycleClient* = object
    client*: RobotClient
    nextSeq*: uint64
  LimxLowLevelMotorClient* = object
    client*: RobotClient
    nextSeq*: uint64
  LimxImuCalibrationClient* = object
    client*: RobotClient
    nextSeq*: uint64
  LimxDiagnosticTelemetryClient* = object
    client*: RobotClient
    nextSeq*: uint64
  MujocoDriverResult* = object
    remoteStatus*: uint64
    bodyLen*: uint64
    echoedSeq*: uint64

proc sampleLimxLocomotionModeCmd*(): LimxLocomotionModeCmd =
  result.locoModeCode = 2'i32
  result.perceptModeCode = 1'i32
  result.motorEnableBit = 1'i32
  result.standHeightMm = 620'i32
  result.watchdogMs = 50'i32

proc validate*(r: LimxLocomotionModeCmd): bool =
  if r.locoModeCode < 0'i32 or r.locoModeCode > 5'i32: return false
  if r.perceptModeCode < 0'i32 or r.perceptModeCode > 3'i32: return false
  if r.motorEnableBit < 0'i32 or r.motorEnableBit > 1'i32: return false
  if r.standHeightMm < 350'i32 or r.standHeightMm > 850'i32: return false
  if r.watchdogMs < 5'i32 or r.watchdogMs > 2000'i32: return false
  true

proc encode*(r: LimxLocomotionModeCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464996609'i32)
  wrosWriteI32Le(outBuf, 4, r.locoModeCode)
  wrosWriteI32Le(outBuf, 8, r.perceptModeCode)
  wrosWriteI32Le(outBuf, 12, r.motorEnableBit)
  wrosWriteI32Le(outBuf, 16, r.standHeightMm)
  wrosWriteI32Le(outBuf, 20, r.watchdogMs)
  24

proc decodeLimxLocomotionModeCmd*(data: openArray[byte], recOut: var LimxLocomotionModeCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464996609'i32: return false
  recOut.locoModeCode = wrosReadI32Le(data, 4)
  recOut.perceptModeCode = wrosReadI32Le(data, 8)
  recOut.motorEnableBit = wrosReadI32Le(data, 12)
  recOut.standHeightMm = wrosReadI32Le(data, 16)
  recOut.watchdogMs = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleLimxPointFootMotorCmd*(): LimxPointFootMotorCmd =
  result.legSlotIdx = 0'i32
  result.motorIdx = 2'i32
  result.qDesMrad = -450'i32
  result.dqDesMradS = 800'i32
  result.tauFfMnm = 9500'i32

proc validate*(r: LimxPointFootMotorCmd): bool =
  if r.legSlotIdx < 0'i32 or r.legSlotIdx > 1'i32: return false
  if r.motorIdx < 0'i32 or r.motorIdx > 11'i32: return false
  if r.qDesMrad < -3142'i32 or r.qDesMrad > 3142'i32: return false
  if r.dqDesMradS < -12000'i32 or r.dqDesMradS > 12000'i32: return false
  if r.tauFfMnm < -80000'i32 or r.tauFfMnm > 80000'i32: return false
  true

proc encode*(r: LimxPointFootMotorCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464996610'i32)
  wrosWriteI32Le(outBuf, 4, r.legSlotIdx)
  wrosWriteI32Le(outBuf, 8, r.motorIdx)
  wrosWriteI32Le(outBuf, 12, r.qDesMrad)
  wrosWriteI32Le(outBuf, 16, r.dqDesMradS)
  wrosWriteI32Le(outBuf, 20, r.tauFfMnm)
  24

proc decodeLimxPointFootMotorCmd*(data: openArray[byte], recOut: var LimxPointFootMotorCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464996610'i32: return false
  recOut.legSlotIdx = wrosReadI32Le(data, 4)
  recOut.motorIdx = wrosReadI32Le(data, 8)
  recOut.qDesMrad = wrosReadI32Le(data, 12)
  recOut.dqDesMradS = wrosReadI32Le(data, 16)
  recOut.tauFfMnm = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleLimxSensorCalibCmd*(): LimxSensorCalibCmd =
  result.calibActionCode = 1'i32
  result.heightGridHz = 30'i32
  result.imuRateHz = 500'i32
  result.frameWidthCells = 64'i32
  result.diagVerboseBit = 1'i32

proc validate*(r: LimxSensorCalibCmd): bool =
  if r.calibActionCode < 0'i32 or r.calibActionCode > 3'i32: return false
  if r.heightGridHz < 5'i32 or r.heightGridHz > 100'i32: return false
  if r.imuRateHz < 100'i32 or r.imuRateHz > 1000'i32: return false
  if r.frameWidthCells < 8'i32 or r.frameWidthCells > 256'i32: return false
  if r.diagVerboseBit < 0'i32 or r.diagVerboseBit > 1'i32: return false
  true

proc encode*(r: LimxSensorCalibCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464996611'i32)
  wrosWriteI32Le(outBuf, 4, r.calibActionCode)
  wrosWriteI32Le(outBuf, 8, r.heightGridHz)
  wrosWriteI32Le(outBuf, 12, r.imuRateHz)
  wrosWriteI32Le(outBuf, 16, r.frameWidthCells)
  wrosWriteI32Le(outBuf, 20, r.diagVerboseBit)
  24

proc decodeLimxSensorCalibCmd*(data: openArray[byte], recOut: var LimxSensorCalibCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464996611'i32: return false
  recOut.calibActionCode = wrosReadI32Le(data, 4)
  recOut.heightGridHz = wrosReadI32Le(data, 8)
  recOut.imuRateHz = wrosReadI32Le(data, 12)
  recOut.frameWidthCells = wrosReadI32Le(data, 16)
  recOut.diagVerboseBit = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleLimxDiagnosticTelemetry*(): LimxDiagnosticTelemetry =
  result.locoModeCode = 2'i32
  result.estHeightMm = 615'i32
  result.imuPitchMrad = 10'i32
  result.battVoltageMv = 50400'i32
  result.diagFaultMask = 0'i32

proc validate*(r: LimxDiagnosticTelemetry): bool =
  if r.locoModeCode < 0'i32 or r.locoModeCode > 5'i32: return false
  if r.estHeightMm < 0'i32 or r.estHeightMm > 1200'i32: return false
  if r.imuPitchMrad < -1570'i32 or r.imuPitchMrad > 1570'i32: return false
  if r.battVoltageMv < 36000'i32 or r.battVoltageMv > 58800'i32: return false
  if r.diagFaultMask < 0'i32 or r.diagFaultMask > 255'i32: return false
  true

proc encode*(r: LimxDiagnosticTelemetry, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464996612'i32)
  wrosWriteI32Le(outBuf, 4, r.locoModeCode)
  wrosWriteI32Le(outBuf, 8, r.estHeightMm)
  wrosWriteI32Le(outBuf, 12, r.imuPitchMrad)
  wrosWriteI32Le(outBuf, 16, r.battVoltageMv)
  wrosWriteI32Le(outBuf, 20, r.diagFaultMask)
  24

proc decodeLimxDiagnosticTelemetry*(data: openArray[byte], recOut: var LimxDiagnosticTelemetry): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464996612'i32: return false
  recOut.locoModeCode = wrosReadI32Le(data, 4)
  recOut.estHeightMm = wrosReadI32Le(data, 8)
  recOut.imuPitchMrad = wrosReadI32Le(data, 12)
  recOut.battVoltageMv = wrosReadI32Le(data, 16)
  recOut.diagFaultMask = wrosReadI32Le(data, 20)
  recOut.validate()

proc initLimxStandLifecycleClient*(client: RobotClient): LimxStandLifecycleClient =
  LimxStandLifecycleClient(client: client, nextSeq: 1'u64)

proc switchLocomotionMode*(s: var LimxStandLifecycleClient, cmd: LimxLocomotionModeCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initLimxLowLevelMotorClient*(client: RobotClient): LimxLowLevelMotorClient =
  LimxLowLevelMotorClient(client: client, nextSeq: 1'u64)

proc publishRobotCmd*(s: var LimxLowLevelMotorClient, cmd: LimxPointFootMotorCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initLimxImuCalibrationClient*(client: RobotClient): LimxImuCalibrationClient =
  LimxImuCalibrationClient(client: client, nextSeq: 1'u64)

proc triggerPerceptionAndCalib*(s: var LimxImuCalibrationClient, cmd: LimxSensorCalibCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initLimxDiagnosticTelemetryClient*(client: RobotClient): LimxDiagnosticTelemetryClient =
  LimxDiagnosticTelemetryClient(client: client, nextSeq: 1'u64)

proc decodeHeightAndDiag*(s: var LimxDiagnosticTelemetryClient, cmd: LimxDiagnosticTelemetry, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitFeedbackSeq(seq, wire, dst, writtenOut)

const NativeMethodChunks = [
  ",PointFoot::getInstance,PointFoot::init,PointFoot::subscribeRobotState,PointFoot::publishRobotCmd,PointFoot::subscribeImuData,PointFoot::subscribeSensorJoy,PointFoot::subscribeDiagnosticValue,PointFoot::getMotorNumber,WheeledBiped::init,WheeledBiped::publishRobotCmd,WheeledBiped::subscribeRobotState,Humanoid::init,Humanoid::publishRobotCmd,Humanoid::subscribeRobotState,HeightEstimate::Subscribe,SafetyGuard::CheckLimits,",
]
const NativeGroupChunks = [
  ",limxsdk,limxsdk::msg::perception_msgs,",
]
proc hasNativeMethod*(name: string): bool = wrosChunkContains(NativeMethodChunks, name)
proc hasNativeGroup*(name: string): bool = wrosChunkContains(NativeGroupChunks, name)
const MujocoSubmitBytes* = 288
const MujocoResultBytes* = 40
const MujocoStatusOutOfRange* = 13'u64
const MujocoNq* = 13
const MujocoNv* = 12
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
