# Complete nvidia-isaac-sim Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.
import wros_platform_obs

const ExtensionModule* = "uwvm_ros_v2.platform_extension.nvidia-isaac-sim.v1"
const DefaultVersion* = 262656'u32
const DefaultProfileId* = 3884460128'u32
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

const PROFILE_ISAAC_SIM_4_2_0* = 3884460128'u32
const WIRE_TYPE_ROSGRAPH_MSGS_CLOCK* = 1'u32
const CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_STOPPED* = 0'i32
const CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_PLAYING* = 1'i32
const CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_PAUSED* = 2'i32
const CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_QUITTING* = 3'i32
const CONST_OMNI_ISAAC_ROS2_BRIDGE_PHYSX_GPU_PIPELINE* = 1'i32
const CONST_OMNI_ISAAC_ROS2_BRIDGE_DEFAULT_PHYSICS_HZ* = 240'i32
const CONST_OMNI_ISAAC_ROS2_BRIDGE_RTX_LIDAR_ENABLED* = 1'i32
const CONST_ROSGRAPH_MSGS_MSG_CLOCK_CLOCK_SEC_WIDTH* = 4'i32
const CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_STEPPING* = 4'i32
const CONST_OMNI_ISAAC_ROS2_BRIDGE_DEFAULT_RENDER_HZ* = 60'i32
const CONST_OMNI_ISAAC_ROS2_BRIDGE_RTX_CAMERA_ENABLED* = 1'i32
const CONST_OMNI_ISAAC_ROS2_BRIDGE_ISAAC_HUMANOID_DOF* = 21'i32
const CONST_ROSGRAPH_MSGS_MSG_CLOCK_CLOCK_NSEC_WIDTH* = 4'i32

const OfficialRecordChunks = [
  ",rosgraph_msgs/Clock,Isaac Sim ROS2 Publish Clock / rosgraph_msgs/Clock,rosgraph_msgs/msg/Clock,builtin_interfaces/msg/Time,simulation_interfaces/msg/SimulationState,simulation_interfaces/srv/SetSimulationState_Request,simulation_interfaces/srv/SetSimulationState_Response,simulation_interfaces/srv/StepSimulation_Request,simulation_interfaces/srv/StepSimulation_Response,simulation_interfaces/srv/GetEntityState_Request,simulation_interfaces/srv/GetEntityState_Response,sensor_msgs/msg/JointState,sensor_msgs/msg/Image,sensor_msgs/msg/PointCloud2,simulation_interfaces/srv/GetSimulationState_Request,simulation_interfaces/srv/GetSimulationState_Response,simulation_interfaces/srv/ResetSimulation_Request,simulation_interfaces/srv/ResetSimulation_Response,rosgraph_msgs/msg/TopicStatistics,",
]
const RouteChunks = [
  ",/nvidia_isaac_sim/read,/nvidia_isaac_sim/call,/nvidia_isaac_sim/publish,",
]
const FeedbackRouteChunks = [
  ",/nvidia_isaac_sim/read,",
]
const CommandRouteChunks = [
  ",/nvidia_isaac_sim/call,/nvidia_isaac_sim/publish,",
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
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.nvidia-isaac-sim.v1"), import_name("version"))) extern uint32_t uwrosv2_nim_plat_nvidia_isaac_sim_version(void);""".}
proc rawVersionImpl(): uint32 {.importc: "uwrosv2_nim_plat_nvidia_isaac_sim_version", cdecl.}
proc rawVersion*(): uint32 {.cdecl.} = rawVersionImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.nvidia-isaac-sim.v1"), import_name("profile"))) extern uint32_t uwrosv2_nim_plat_nvidia_isaac_sim_profile(void);""".}
proc rawProfileImpl(): uint32 {.importc: "uwrosv2_nim_plat_nvidia_isaac_sim_profile", cdecl.}
proc rawProfile*(): uint32 {.cdecl.} = rawProfileImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.nvidia-isaac-sim.v1"), import_name("wire.encode"))) extern uint32_t uwrosv2_nim_plat_nvidia_isaac_sim_wire_encode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawEncodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_nvidia_isaac_sim_wire_encode", cdecl.}
proc rawEncode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawEncodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.nvidia-isaac-sim.v1"), import_name("wire.decode"))) extern uint32_t uwrosv2_nim_plat_nvidia_isaac_sim_wire_decode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawDecodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_nvidia_isaac_sim_wire_decode", cdecl.}
proc rawDecode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawDecodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.nvidia-isaac-sim.v1"), import_name("feedback.submit"))) extern uint32_t uwrosv2_nim_plat_nvidia_isaac_sim_feedback_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_nvidia_isaac_sim_feedback_submit", cdecl.}
proc rawFeedbackSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.nvidia-isaac-sim.v1"), import_name("feedback.take"))) extern uint32_t uwrosv2_nim_plat_nvidia_isaac_sim_feedback_take(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackTakeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_nvidia_isaac_sim_feedback_take", cdecl.}
proc rawFeedbackTake*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackTakeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.nvidia-isaac-sim.v1"), import_name("command.submit"))) extern uint32_t uwrosv2_nim_plat_nvidia_isaac_sim_command_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_nvidia_isaac_sim_command_submit", cdecl.}
proc rawCommandSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.nvidia-isaac-sim.v1"), import_name("command.result"))) extern uint32_t uwrosv2_nim_plat_nvidia_isaac_sim_command_result(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandResultImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_nvidia_isaac_sim_command_result", cdecl.}
proc rawCommandResult*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandResultImpl(a0, a1, a2, a3, a4, a5, a6)

type
  ObservationRecord* = object
    wire: array[15, byte]
    positions: array[2, int]
    wireSize: int
    clock_sec*: int32
    clock_nanosec*: uint32
  RobotClient* = object
    memoryIndex*: uint32
    capability*: uint64

proc sampleObservation*(): ObservationRecord =
  result.clock_sec = int32(5)
  result.clock_nanosec = uint32(62500000)

proc decodeObservation*(data: openArray[byte], recOut: var ObservationRecord): bool =
  if data.len > recOut.wire.len: return false
  recOut.wireSize = data.len
  for i in 0 ..< data.len: recOut.wire[i] = data[i]
  var v_clock_sec: int32
  if not read_clock_sec(data, v_clock_sec, addr recOut.positions[0]): return false
  recOut.clock_sec = v_clock_sec
  var v_clock_nanosec: uint32
  if not read_clock_nanosec(data, v_clock_nanosec, addr recOut.positions[1]): return false
  recOut.clock_nanosec = v_clock_nanosec
  return true

proc encodeObservation*(rec: ObservationRecord, outBuf: var openArray[byte]): int =
  let size = if rec.wireSize == 0: sampleFrame.len else: rec.wireSize
  if outBuf.len < size: return 0
  for i in 0 ..< size: outBuf[i] = if rec.wireSize == 0: sampleFrame[i] else: rec.wire[i]
  let at0 = if rec.wireSize == 0: 4 else: rec.positions[0]
  let u_clock_sec = uint64(cast[uint32](rec.clock_sec))
  outBuf[at0 + 0] = uint8((u_clock_sec shr 0) and 0xff'u64)
  outBuf[at0 + 1] = uint8((u_clock_sec shr 8) and 0xff'u64)
  outBuf[at0 + 2] = uint8((u_clock_sec shr 16) and 0xff'u64)
  outBuf[at0 + 3] = uint8((u_clock_sec shr 24) and 0xff'u64)
  if outBuf[1] == 0:
    for k in 0 ..< 2: swap(outBuf[at0+k], outBuf[at0+3-k])
  let at1 = if rec.wireSize == 0: 8 else: rec.positions[1]
  let u_clock_nanosec = uint64(rec.clock_nanosec)
  outBuf[at1 + 0] = uint8((u_clock_nanosec shr 0) and 0xff'u64)
  outBuf[at1 + 1] = uint8((u_clock_nanosec shr 8) and 0xff'u64)
  outBuf[at1 + 2] = uint8((u_clock_nanosec shr 16) and 0xff'u64)
  outBuf[at1 + 3] = uint8((u_clock_nanosec shr 24) and 0xff'u64)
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
const DomainControlHz* = 240'u32
const ISAAC_SIM_TIMELINE_STOP* = 0'i32
const ISAAC_SIM_TIMELINE_PLAY* = 1'i32
const ISAAC_SIM_TIMELINE_PAUSE* = 2'i32
const ISAAC_SIM_CTRL_POSITION* = 1'i32
const ISAAC_SIM_CTRL_VELOCITY* = 2'i32
const ISAAC_SIM_SENSOR_RGBD* = 1'i32
const ISAAC_SIM_PHYSX_GPU* = 1'i32
const ISAAC_SIM_STEP_OK* = 0'i32

proc wrosReadI32Le(b: openArray[byte], off: int): int32 =
  let u = uint32(b[off]) or (uint32(b[off + 1]) shl 8) or (uint32(b[off + 2]) shl 16) or (uint32(b[off + 3]) shl 24)
  cast[int32](u)

proc wrosWriteI32Le(b: var openArray[byte], off: int, v: int32) =
  let u = cast[uint32](v)
  b[off] = uint8(u and 0xff'u32); b[off + 1] = uint8((u shr 8) and 0xff'u32)
  b[off + 2] = uint8((u shr 16) and 0xff'u32); b[off + 3] = uint8((u shr 24) and 0xff'u32)

type
  IsaacSimStepModeCmd* = object
    timelineStateCode*: int32
    physxGpuBit*: int32
    physicsDtUs*: int32
    substepsCnt*: int32
    stepFramesCnt*: int32
  IsaacSimArticulationCmd* = object
    driveModeCode*: int32
    jointIndex*: int32
    targetPosMrad*: int32
    targetVelMradS*: int32
    maxEffortMnm*: int32
  IsaacSimSensorRigCmd* = object
    rtxLidarEnable*: int32
    rgbdCameraEnable*: int32
    renderWidthPx*: int32
    renderHeightPx*: int32
    publishFpsHz*: int32
  IsaacSimPhysicsTelemetry* = object
    timelineStateCode*: int32
    simSec*: int32
    simSubsecUs*: int32
    physxStepUs*: int32
    activeContacts*: int32
  IsaacSimTimelineClient* = object
    client*: RobotClient
    nextSeq*: uint64
  IsaacSimArticulationClient* = object
    client*: RobotClient
    nextSeq*: uint64
  IsaacSimSensorCaptureClient* = object
    client*: RobotClient
    nextSeq*: uint64
  IsaacSimPhysicsTelemetryClient* = object
    client*: RobotClient
    nextSeq*: uint64
  MujocoDriverResult* = object
    remoteStatus*: uint64
    bodyLen*: uint64
    echoedSeq*: uint64

proc sampleIsaacSimStepModeCmd*(): IsaacSimStepModeCmd =
  result.timelineStateCode = 1'i32
  result.physxGpuBit = 1'i32
  result.physicsDtUs = 4166'i32
  result.substepsCnt = 2'i32
  result.stepFramesCnt = 1'i32

proc validate*(r: IsaacSimStepModeCmd): bool =
  if r.timelineStateCode < 0'i32 or r.timelineStateCode > 3'i32: return false
  if r.physxGpuBit < 0'i32 or r.physxGpuBit > 1'i32: return false
  if r.physicsDtUs < 1000'i32 or r.physicsDtUs > 50000'i32: return false
  if r.substepsCnt < 1'i32 or r.substepsCnt > 32'i32: return false
  if r.stepFramesCnt < 0'i32 or r.stepFramesCnt > 1000'i32: return false
  true

proc encode*(r: IsaacSimStepModeCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464997633'i32)
  wrosWriteI32Le(outBuf, 4, r.timelineStateCode)
  wrosWriteI32Le(outBuf, 8, r.physxGpuBit)
  wrosWriteI32Le(outBuf, 12, r.physicsDtUs)
  wrosWriteI32Le(outBuf, 16, r.substepsCnt)
  wrosWriteI32Le(outBuf, 20, r.stepFramesCnt)
  24

proc decodeIsaacSimStepModeCmd*(data: openArray[byte], recOut: var IsaacSimStepModeCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464997633'i32: return false
  recOut.timelineStateCode = wrosReadI32Le(data, 4)
  recOut.physxGpuBit = wrosReadI32Le(data, 8)
  recOut.physicsDtUs = wrosReadI32Le(data, 12)
  recOut.substepsCnt = wrosReadI32Le(data, 16)
  recOut.stepFramesCnt = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleIsaacSimArticulationCmd*(): IsaacSimArticulationCmd =
  result.driveModeCode = 1'i32
  result.jointIndex = 3'i32
  result.targetPosMrad = 785'i32
  result.targetVelMradS = 1200'i32
  result.maxEffortMnm = 25000'i32

proc validate*(r: IsaacSimArticulationCmd): bool =
  if r.driveModeCode < 1'i32 or r.driveModeCode > 3'i32: return false
  if r.jointIndex < 0'i32 or r.jointIndex > 31'i32: return false
  if r.targetPosMrad < -3142'i32 or r.targetPosMrad > 3142'i32: return false
  if r.targetVelMradS < -8000'i32 or r.targetVelMradS > 8000'i32: return false
  if r.maxEffortMnm < 0'i32 or r.maxEffortMnm > 200000'i32: return false
  true

proc encode*(r: IsaacSimArticulationCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464997634'i32)
  wrosWriteI32Le(outBuf, 4, r.driveModeCode)
  wrosWriteI32Le(outBuf, 8, r.jointIndex)
  wrosWriteI32Le(outBuf, 12, r.targetPosMrad)
  wrosWriteI32Le(outBuf, 16, r.targetVelMradS)
  wrosWriteI32Le(outBuf, 20, r.maxEffortMnm)
  24

proc decodeIsaacSimArticulationCmd*(data: openArray[byte], recOut: var IsaacSimArticulationCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464997634'i32: return false
  recOut.driveModeCode = wrosReadI32Le(data, 4)
  recOut.jointIndex = wrosReadI32Le(data, 8)
  recOut.targetPosMrad = wrosReadI32Le(data, 12)
  recOut.targetVelMradS = wrosReadI32Le(data, 16)
  recOut.maxEffortMnm = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleIsaacSimSensorRigCmd*(): IsaacSimSensorRigCmd =
  result.rtxLidarEnable = 1'i32
  result.rgbdCameraEnable = 1'i32
  result.renderWidthPx = 640'i32
  result.renderHeightPx = 480'i32
  result.publishFpsHz = 30'i32

proc validate*(r: IsaacSimSensorRigCmd): bool =
  if r.rtxLidarEnable < 0'i32 or r.rtxLidarEnable > 1'i32: return false
  if r.rgbdCameraEnable < 0'i32 or r.rgbdCameraEnable > 1'i32: return false
  if r.renderWidthPx < 64'i32 or r.renderWidthPx > 1920'i32: return false
  if r.renderHeightPx < 64'i32 or r.renderHeightPx > 1080'i32: return false
  if r.publishFpsHz < 5'i32 or r.publishFpsHz > 120'i32: return false
  true

proc encode*(r: IsaacSimSensorRigCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464997635'i32)
  wrosWriteI32Le(outBuf, 4, r.rtxLidarEnable)
  wrosWriteI32Le(outBuf, 8, r.rgbdCameraEnable)
  wrosWriteI32Le(outBuf, 12, r.renderWidthPx)
  wrosWriteI32Le(outBuf, 16, r.renderHeightPx)
  wrosWriteI32Le(outBuf, 20, r.publishFpsHz)
  24

proc decodeIsaacSimSensorRigCmd*(data: openArray[byte], recOut: var IsaacSimSensorRigCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464997635'i32: return false
  recOut.rtxLidarEnable = wrosReadI32Le(data, 4)
  recOut.rgbdCameraEnable = wrosReadI32Le(data, 8)
  recOut.renderWidthPx = wrosReadI32Le(data, 12)
  recOut.renderHeightPx = wrosReadI32Le(data, 16)
  recOut.publishFpsHz = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleIsaacSimPhysicsTelemetry*(): IsaacSimPhysicsTelemetry =
  result.timelineStateCode = 1'i32
  result.simSec = 42'i32
  result.simSubsecUs = 50000'i32
  result.physxStepUs = 1250'i32
  result.activeContacts = 4'i32

proc validate*(r: IsaacSimPhysicsTelemetry): bool =
  if r.timelineStateCode < 0'i32 or r.timelineStateCode > 3'i32: return false
  if r.simSec < 0'i32 or r.simSec > 8640000'i32: return false
  if r.simSubsecUs < 0'i32 or r.simSubsecUs > 999999'i32: return false
  if r.physxStepUs < 10'i32 or r.physxStepUs > 50000'i32: return false
  if r.activeContacts < 0'i32 or r.activeContacts > 10000'i32: return false
  true

proc encode*(r: IsaacSimPhysicsTelemetry, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464997636'i32)
  wrosWriteI32Le(outBuf, 4, r.timelineStateCode)
  wrosWriteI32Le(outBuf, 8, r.simSec)
  wrosWriteI32Le(outBuf, 12, r.simSubsecUs)
  wrosWriteI32Le(outBuf, 16, r.physxStepUs)
  wrosWriteI32Le(outBuf, 20, r.activeContacts)
  24

proc decodeIsaacSimPhysicsTelemetry*(data: openArray[byte], recOut: var IsaacSimPhysicsTelemetry): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464997636'i32: return false
  recOut.timelineStateCode = wrosReadI32Le(data, 4)
  recOut.simSec = wrosReadI32Le(data, 8)
  recOut.simSubsecUs = wrosReadI32Le(data, 12)
  recOut.physxStepUs = wrosReadI32Le(data, 16)
  recOut.activeContacts = wrosReadI32Le(data, 20)
  recOut.validate()

proc initIsaacSimTimelineClient*(client: RobotClient): IsaacSimTimelineClient =
  IsaacSimTimelineClient(client: client, nextSeq: 1'u64)

proc setSimulationTimeline*(s: var IsaacSimTimelineClient, cmd: IsaacSimStepModeCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initIsaacSimArticulationClient*(client: RobotClient): IsaacSimArticulationClient =
  IsaacSimArticulationClient(client: client, nextSeq: 1'u64)

proc commandArticulationJoints*(s: var IsaacSimArticulationClient, cmd: IsaacSimArticulationCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initIsaacSimSensorCaptureClient*(client: RobotClient): IsaacSimSensorCaptureClient =
  IsaacSimSensorCaptureClient(client: client, nextSeq: 1'u64)

proc configureRtxSensorRig*(s: var IsaacSimSensorCaptureClient, cmd: IsaacSimSensorRigCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initIsaacSimPhysicsTelemetryClient*(client: RobotClient): IsaacSimPhysicsTelemetryClient =
  IsaacSimPhysicsTelemetryClient(client: client, nextSeq: 1'u64)

proc decodeSimClockTelemetry*(s: var IsaacSimPhysicsTelemetryClient, cmd: IsaacSimPhysicsTelemetry, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitFeedbackSeq(seq, wire, dst, writtenOut)

const NativeMethodChunks = [
  ",SimulationContext::play,SimulationContext::pause,SimulationContext::step,SimulationContext::reset,Articulation::apply_action,Articulation::get_joint_positions,Articulation::get_joint_velocities,Articulation::set_joint_gains,RtxLidar::initialize,RtxLidar::attach_ros2_publisher,Camera::initialize,OmniGraphRos2Clock::publish_sim_time,SimulationContext::stop,Articulation::get_applied_actions,Articulation::set_joint_positions,OmniGraphRos2Clock::reset,",
]
const NativeGroupChunks = [
  ",simulation_interfaces,rosgraph_msgs,omni.isaac.ros2_bridge,",
]
proc hasNativeMethod*(name: string): bool = wrosChunkContains(NativeMethodChunks, name)
proc hasNativeGroup*(name: string): bool = wrosChunkContains(NativeGroupChunks, name)
const MujocoSubmitBytes* = 288
const MujocoResultBytes* = 40
const MujocoStatusOutOfRange* = 13'u64
const MujocoNq* = 28
const MujocoNv* = 27
const MujocoNu* = 21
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
