# Complete nvidia-groot Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.
import wros_platform_obs

const ExtensionModule* = "uwvm_ros_v2.platform_extension.nvidia-groot.v1"
const DefaultVersion* = 65536'u32
const DefaultProfileId* = 3366076661'u32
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

const PROFILE_GROOT_1_0_0* = 3366076661'u32
const WIRE_TYPE_DROID_OBSERVATION_STATE* = 1'u32
const CONST_GR00T_EMBODIMENTTAG_GR1* = 1'i32
const CONST_GR00T_EMBODIMENTTAG_OXE_DROID* = 2'i32
const CONST_GR00T_EMBODIMENTTAG_NEW_EMBODIMENT* = 31'i32
const CONST_GR00T_POLICYMETADATA_DEFAULT_HORIZON* = 16'i32
const CONST_GR00T_POLICYMETADATA_DENOISING_STEPS_FAST* = 4'i32
const CONST_GR00T_POLICYMETADATA_DROID_OBS_BYTES* = 68'i32
const CONST_GR00T_SAFETYACTIONCLAMP_CLAMP_ACTIVE* = 1'i32
const CONST_GR00T_ACTIONCHUNK_MAX_DOF* = 32'i32
const CONST_GR00T_EMBODIMENTTAG_B1K_HUMANOID* = 24'i32
const CONST_GR00T_EMBODIMENTTAG_UNITREE_G1* = 28'i32
const CONST_GR00T_ACTIONCHUNK_DEFAULT_CHUNK_STEPS* = 16'i32
const CONST_GR00T_POLICYMETADATA_INFERENCE_HZ* = 50'i32
const CONST_GR00T_SAFETYACTIONCLAMP_CLAMP_NONE* = 0'i32

const OfficialRecordChunks = [
  ",DROID observation.state,gr00t/ObservationBatch,gr00t/ActionChunk,gr00t/PolicyMetadata,gr00t/EmbodimentTag,gr00t/VideoFrameToken,gr00t/LanguageInstruction,gr00t/ProprioState32,gr00t/ActionHorizon16,gr00t/SafetyActionClamp,gr00t/GetActionRequest,gr00t/GetActionResponse,gr00t/EmbodimentStats,gr00t/ModalityConfig,gr00t/JointStateFrame,gr00t/DenoisingSchedule,gr00t/ResetPolicyRequest,gr00t/ResetPolicyResponse,",
]
const RouteChunks = [
  ",/nvidia_groot/read,/nvidia_groot/publish,/nvidia_groot/call,",
]
const FeedbackRouteChunks = [
  ",/nvidia_groot/read,",
]
const CommandRouteChunks = [
  ",/nvidia_groot/publish,/nvidia_groot/call,",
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
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.nvidia-groot.v1"), import_name("version"))) extern uint32_t uwrosv2_nim_plat_nvidia_groot_version(void);""".}
proc rawVersionImpl(): uint32 {.importc: "uwrosv2_nim_plat_nvidia_groot_version", cdecl.}
proc rawVersion*(): uint32 {.cdecl.} = rawVersionImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.nvidia-groot.v1"), import_name("profile"))) extern uint32_t uwrosv2_nim_plat_nvidia_groot_profile(void);""".}
proc rawProfileImpl(): uint32 {.importc: "uwrosv2_nim_plat_nvidia_groot_profile", cdecl.}
proc rawProfile*(): uint32 {.cdecl.} = rawProfileImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.nvidia-groot.v1"), import_name("wire.encode"))) extern uint32_t uwrosv2_nim_plat_nvidia_groot_wire_encode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawEncodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_nvidia_groot_wire_encode", cdecl.}
proc rawEncode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawEncodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.nvidia-groot.v1"), import_name("wire.decode"))) extern uint32_t uwrosv2_nim_plat_nvidia_groot_wire_decode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawDecodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_nvidia_groot_wire_decode", cdecl.}
proc rawDecode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawDecodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.nvidia-groot.v1"), import_name("feedback.submit"))) extern uint32_t uwrosv2_nim_plat_nvidia_groot_feedback_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_nvidia_groot_feedback_submit", cdecl.}
proc rawFeedbackSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.nvidia-groot.v1"), import_name("feedback.take"))) extern uint32_t uwrosv2_nim_plat_nvidia_groot_feedback_take(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackTakeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_nvidia_groot_feedback_take", cdecl.}
proc rawFeedbackTake*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackTakeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.nvidia-groot.v1"), import_name("command.submit"))) extern uint32_t uwrosv2_nim_plat_nvidia_groot_command_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_nvidia_groot_command_submit", cdecl.}
proc rawCommandSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.nvidia-groot.v1"), import_name("command.result"))) extern uint32_t uwrosv2_nim_plat_nvidia_groot_command_result(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandResultImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_nvidia_groot_command_result", cdecl.}
proc rawCommandResult*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandResultImpl(a0, a1, a2, a3, a4, a5, a6)

type
  ObservationRecord* = object
    wire: array[68, byte]
    positions: array[3, int]
    wireSize: int
    eef_9d*: float32
    gripper_position*: float32
    joint_position*: float32
  RobotClient* = object
    memoryIndex*: uint32
    capability*: uint64

proc sampleObservation*(): ObservationRecord =
  result.eef_9d = 0.125'f32
  result.gripper_position = 0.75'f32
  result.joint_position = -0.25'f32

proc decodeObservation*(data: openArray[byte], recOut: var ObservationRecord): bool =
  if data.len > recOut.wire.len: return false
  recOut.wireSize = data.len
  for i in 0 ..< data.len: recOut.wire[i] = data[i]
  var v_eef_9d: float32
  if not read_eef_9d(data, 1, v_eef_9d, addr recOut.positions[0]): return false
  recOut.eef_9d = v_eef_9d
  var v_gripper_position: float32
  if not read_gripper_position(data, v_gripper_position, addr recOut.positions[1]): return false
  recOut.gripper_position = v_gripper_position
  var v_joint_position: float32
  if not read_joint_position(data, 1, v_joint_position, addr recOut.positions[2]): return false
  recOut.joint_position = v_joint_position
  return true

proc encodeObservation*(rec: ObservationRecord, outBuf: var openArray[byte]): int =
  let size = if rec.wireSize == 0: sampleFrame.len else: rec.wireSize
  if outBuf.len < size: return 0
  for i in 0 ..< size: outBuf[i] = if rec.wireSize == 0: sampleFrame[i] else: rec.wire[i]
  let at0 = if rec.wireSize == 0: 4 else: rec.positions[0]
  let u_eef_9d = uint64(cast[uint32](rec.eef_9d))
  outBuf[at0 + 0] = uint8((u_eef_9d shr 0) and 0xff'u64)
  outBuf[at0 + 1] = uint8((u_eef_9d shr 8) and 0xff'u64)
  outBuf[at0 + 2] = uint8((u_eef_9d shr 16) and 0xff'u64)
  outBuf[at0 + 3] = uint8((u_eef_9d shr 24) and 0xff'u64)
  let at1 = if rec.wireSize == 0: 36 else: rec.positions[1]
  let u_gripper_position = uint64(cast[uint32](rec.gripper_position))
  outBuf[at1 + 0] = uint8((u_gripper_position shr 0) and 0xff'u64)
  outBuf[at1 + 1] = uint8((u_gripper_position shr 8) and 0xff'u64)
  outBuf[at1 + 2] = uint8((u_gripper_position shr 16) and 0xff'u64)
  outBuf[at1 + 3] = uint8((u_gripper_position shr 24) and 0xff'u64)
  let at2 = if rec.wireSize == 0: 44 else: rec.positions[2]
  let u_joint_position = uint64(cast[uint32](rec.joint_position))
  outBuf[at2 + 0] = uint8((u_joint_position shr 0) and 0xff'u64)
  outBuf[at2 + 1] = uint8((u_joint_position shr 8) and 0xff'u64)
  outBuf[at2 + 2] = uint8((u_joint_position shr 16) and 0xff'u64)
  outBuf[at2 + 3] = uint8((u_joint_position shr 24) and 0xff'u64)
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
  var raw: array[68, byte]
  let n = encodeObservation(rec, raw)
  if n <= 0: return 22'u32
  c.encodeWire(typeId, bigEndian, raw[0 ..< n], dst, writtenOut)

const DomainDof* = 16
const DomainControlHz* = 100'u32
const GROOT_POLICY_IDLE* = 0'i32
const GROOT_POLICY_WARMUP* = 1'i32
const GROOT_POLICY_INFER* = 2'i32
const GROOT_EMBODIMENT_GR1* = 1'i32
const GROOT_EMBODIMENT_FRANKA* = 2'i32
const GROOT_DIFFUSION_STEPS_4* = 4'i32
const GROOT_CHUNK_READY* = 1'i32
const GROOT_SAFETY_CLAMP_ON* = 1'i32

proc wrosReadI32Le(b: openArray[byte], off: int): int32 =
  let u = uint32(b[off]) or (uint32(b[off + 1]) shl 8) or (uint32(b[off + 2]) shl 16) or (uint32(b[off + 3]) shl 24)
  cast[int32](u)

proc wrosWriteI32Le(b: var openArray[byte], off: int, v: int32) =
  let u = cast[uint32](v)
  b[off] = uint8(u and 0xff'u32); b[off + 1] = uint8((u shr 8) and 0xff'u32)
  b[off + 2] = uint8((u shr 16) and 0xff'u32); b[off + 3] = uint8((u shr 24) and 0xff'u32)

type
  GrootPolicyConfigCmd* = object
    policyModeCode*: int32
    embodimentId*: int32
    denoisingSteps*: int32
    actionHorizon*: int32
    safetyClampBit*: int32
  GrootActionChunkCmd* = object
    horizonStepIdx*: int32
    dofChannelIdx*: int32
    deltaQMrad*: int32
    eefVelMmS*: int32
    confidencePermille*: int32
  GrootObservationTokenCmd* = object
    cameraRigMask*: int32
    imgWidthPx*: int32
    imgHeightPx*: int32
    proprioDim*: int32
    promptHashId*: int32
  GrootInferenceTelemetry* = object
    policyStateCode*: int32
    inferLatencyUs*: int32
    activeHorizonLen*: int32
    proprioQMrad*: int32
    clampTriggeredBit*: int32
  GrootPolicyLifecycleClient* = object
    client*: RobotClient
    nextSeq*: uint64
  GrootActionChunkClient* = object
    client*: RobotClient
    nextSeq*: uint64
  GrootObservationTokenClient* = object
    client*: RobotClient
    nextSeq*: uint64
  GrootInferenceTelemetryClient* = object
    client*: RobotClient
    nextSeq*: uint64
  MujocoDriverResult* = object
    remoteStatus*: uint64
    bodyLen*: uint64
    echoedSeq*: uint64

proc sampleGrootPolicyConfigCmd*(): GrootPolicyConfigCmd =
  result.policyModeCode = 2'i32
  result.embodimentId = 1'i32
  result.denoisingSteps = 4'i32
  result.actionHorizon = 16'i32
  result.safetyClampBit = 1'i32

proc validate*(r: GrootPolicyConfigCmd): bool =
  if r.policyModeCode < 0'i32 or r.policyModeCode > 3'i32: return false
  if r.embodimentId < 1'i32 or r.embodimentId > 16'i32: return false
  if r.denoisingSteps < 1'i32 or r.denoisingSteps > 16'i32: return false
  if r.actionHorizon < 1'i32 or r.actionHorizon > 32'i32: return false
  if r.safetyClampBit < 0'i32 or r.safetyClampBit > 1'i32: return false
  true

proc encode*(r: GrootPolicyConfigCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464997121'i32)
  wrosWriteI32Le(outBuf, 4, r.policyModeCode)
  wrosWriteI32Le(outBuf, 8, r.embodimentId)
  wrosWriteI32Le(outBuf, 12, r.denoisingSteps)
  wrosWriteI32Le(outBuf, 16, r.actionHorizon)
  wrosWriteI32Le(outBuf, 20, r.safetyClampBit)
  24

proc decodeGrootPolicyConfigCmd*(data: openArray[byte], recOut: var GrootPolicyConfigCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464997121'i32: return false
  recOut.policyModeCode = wrosReadI32Le(data, 4)
  recOut.embodimentId = wrosReadI32Le(data, 8)
  recOut.denoisingSteps = wrosReadI32Le(data, 12)
  recOut.actionHorizon = wrosReadI32Le(data, 16)
  recOut.safetyClampBit = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleGrootActionChunkCmd*(): GrootActionChunkCmd =
  result.horizonStepIdx = 0'i32
  result.dofChannelIdx = 2'i32
  result.deltaQMrad = 85'i32
  result.eefVelMmS = 220'i32
  result.confidencePermille = 940'i32

proc validate*(r: GrootActionChunkCmd): bool =
  if r.horizonStepIdx < 0'i32 or r.horizonStepIdx > 15'i32: return false
  if r.dofChannelIdx < 0'i32 or r.dofChannelIdx > 15'i32: return false
  if r.deltaQMrad < -500'i32 or r.deltaQMrad > 500'i32: return false
  if r.eefVelMmS < -800'i32 or r.eefVelMmS > 800'i32: return false
  if r.confidencePermille < 100'i32 or r.confidencePermille > 1000'i32: return false
  true

proc encode*(r: GrootActionChunkCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464997122'i32)
  wrosWriteI32Le(outBuf, 4, r.horizonStepIdx)
  wrosWriteI32Le(outBuf, 8, r.dofChannelIdx)
  wrosWriteI32Le(outBuf, 12, r.deltaQMrad)
  wrosWriteI32Le(outBuf, 16, r.eefVelMmS)
  wrosWriteI32Le(outBuf, 20, r.confidencePermille)
  24

proc decodeGrootActionChunkCmd*(data: openArray[byte], recOut: var GrootActionChunkCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464997122'i32: return false
  recOut.horizonStepIdx = wrosReadI32Le(data, 4)
  recOut.dofChannelIdx = wrosReadI32Le(data, 8)
  recOut.deltaQMrad = wrosReadI32Le(data, 12)
  recOut.eefVelMmS = wrosReadI32Le(data, 16)
  recOut.confidencePermille = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleGrootObservationTokenCmd*(): GrootObservationTokenCmd =
  result.cameraRigMask = 3'i32
  result.imgWidthPx = 224'i32
  result.imgHeightPx = 224'i32
  result.proprioDim = 17'i32
  result.promptHashId = 4201'i32

proc validate*(r: GrootObservationTokenCmd): bool =
  if r.cameraRigMask < 1'i32 or r.cameraRigMask > 15'i32: return false
  if r.imgWidthPx < 64'i32 or r.imgWidthPx > 1280'i32: return false
  if r.imgHeightPx < 64'i32 or r.imgHeightPx > 720'i32: return false
  if r.proprioDim < 7'i32 or r.proprioDim > 64'i32: return false
  if r.promptHashId < 1'i32 or r.promptHashId > 999999'i32: return false
  true

proc encode*(r: GrootObservationTokenCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464997123'i32)
  wrosWriteI32Le(outBuf, 4, r.cameraRigMask)
  wrosWriteI32Le(outBuf, 8, r.imgWidthPx)
  wrosWriteI32Le(outBuf, 12, r.imgHeightPx)
  wrosWriteI32Le(outBuf, 16, r.proprioDim)
  wrosWriteI32Le(outBuf, 20, r.promptHashId)
  24

proc decodeGrootObservationTokenCmd*(data: openArray[byte], recOut: var GrootObservationTokenCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464997123'i32: return false
  recOut.cameraRigMask = wrosReadI32Le(data, 4)
  recOut.imgWidthPx = wrosReadI32Le(data, 8)
  recOut.imgHeightPx = wrosReadI32Le(data, 12)
  recOut.proprioDim = wrosReadI32Le(data, 16)
  recOut.promptHashId = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleGrootInferenceTelemetry*(): GrootInferenceTelemetry =
  result.policyStateCode = 2'i32
  result.inferLatencyUs = 14500'i32
  result.activeHorizonLen = 16'i32
  result.proprioQMrad = 410'i32
  result.clampTriggeredBit = 0'i32

proc validate*(r: GrootInferenceTelemetry): bool =
  if r.policyStateCode < 0'i32 or r.policyStateCode > 3'i32: return false
  if r.inferLatencyUs < 100'i32 or r.inferLatencyUs > 100000'i32: return false
  if r.activeHorizonLen < 1'i32 or r.activeHorizonLen > 32'i32: return false
  if r.proprioQMrad < -3142'i32 or r.proprioQMrad > 3142'i32: return false
  if r.clampTriggeredBit < 0'i32 or r.clampTriggeredBit > 1'i32: return false
  true

proc encode*(r: GrootInferenceTelemetry, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464997124'i32)
  wrosWriteI32Le(outBuf, 4, r.policyStateCode)
  wrosWriteI32Le(outBuf, 8, r.inferLatencyUs)
  wrosWriteI32Le(outBuf, 12, r.activeHorizonLen)
  wrosWriteI32Le(outBuf, 16, r.proprioQMrad)
  wrosWriteI32Le(outBuf, 20, r.clampTriggeredBit)
  24

proc decodeGrootInferenceTelemetry*(data: openArray[byte], recOut: var GrootInferenceTelemetry): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464997124'i32: return false
  recOut.policyStateCode = wrosReadI32Le(data, 4)
  recOut.inferLatencyUs = wrosReadI32Le(data, 8)
  recOut.activeHorizonLen = wrosReadI32Le(data, 12)
  recOut.proprioQMrad = wrosReadI32Le(data, 16)
  recOut.clampTriggeredBit = wrosReadI32Le(data, 20)
  recOut.validate()

proc initGrootPolicyLifecycleClient*(client: RobotClient): GrootPolicyLifecycleClient =
  GrootPolicyLifecycleClient(client: client, nextSeq: 1'u64)

proc loadAndWarmupPolicy*(s: var GrootPolicyLifecycleClient, cmd: GrootPolicyConfigCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initGrootActionChunkClient*(client: RobotClient): GrootActionChunkClient =
  GrootActionChunkClient(client: client, nextSeq: 1'u64)

proc validateAndDispatchActionChunk*(s: var GrootActionChunkClient, cmd: GrootActionChunkCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initGrootObservationTokenClient*(client: RobotClient): GrootObservationTokenClient =
  GrootObservationTokenClient(client: client, nextSeq: 1'u64)

proc encodeMultiModalObservation*(s: var GrootObservationTokenClient, cmd: GrootObservationTokenCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initGrootInferenceTelemetryClient*(client: RobotClient): GrootInferenceTelemetryClient =
  GrootInferenceTelemetryClient(client: client, nextSeq: 1'u64)

proc monitorPolicyLatency*(s: var GrootInferenceTelemetryClient, cmd: GrootInferenceTelemetry, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitFeedbackSeq(seq, wire, dst, writtenOut)

const NativeMethodChunks = [
  ",Gr00tPolicy::load_from_pretrained,Gr00tPolicy::get_action,Gr00tPolicy::reset,Gr00tPolicy::get_modality_config,RobotInferenceServer::start,RobotInferenceClient::get_action,ObservationEncoder::encode_video,ObservationEncoder::encode_state,ObservationEncoder::encode_language,ActionHead::denoise_step,ActionHead::unnormalize_action,SafetyFilter::clamp_joint_deltas,Gr00tPolicy::eval_action,RobotInferenceClient::ping,RobotInferenceServer::stop,ActionHead::sample_action,",
]
const NativeGroupChunks = [
  ",gr00t.model.policy,gr00t.eval.service,DROID,",
]
proc hasNativeMethod*(name: string): bool = wrosChunkContains(NativeMethodChunks, name)
proc hasNativeGroup*(name: string): bool = wrosChunkContains(NativeGroupChunks, name)
const MujocoSubmitBytes* = 288
const MujocoResultBytes* = 40
const MujocoStatusOutOfRange* = 13'u64
const MujocoNq* = 36
const MujocoNv* = 35
const MujocoNu* = 29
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
