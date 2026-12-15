# Complete nvidia-isaac-ros Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.
import wros_platform_obs

const ExtensionModule* = "uwvm_ros_v2.platform_extension.nvidia-isaac-ros.v1"
const DefaultVersion* = 196864'u32
const DefaultProfileId* = 3259767355'u32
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

const PROFILE_ISAAC_ROS_3_1_0* = 3259767355'u32
const WIRE_TYPE_ISAAC_ROS_TENSOR_LIST_INTERFACES_TENSORSHAPE* = 1'u32
const CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_UNKNOWN* = 0'i32
const CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_SUCCESS* = 1'i32
const CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_FAILED* = 2'i32
const CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_FLOAT32* = 9'i32
const CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_UINT8* = 2'i32
const CONST_NVBLOX_MSGS_MSG_DISTANCEMAPSLICE_UNKNOWN_COST* = 1000'i32
const CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_RANK_DEFAULT* = 2'i32
const CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_ZERO_COPY_ENABLED* = 1'i32
const CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_TRACKING_LOST* = 3'i32
const CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_FLOAT64* = 10'i32
const CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_INT32* = 5'i32
const CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_ZERO_COPY_DISABLED* = 0'i32
const CONST_NVBLOX_MSGS_MSG_DISTANCEMAPSLICE_FREE_COST* = 0'i32

const OfficialRecordChunks = [
  ",isaac_ros_tensor_list_interfaces/TensorShape,isaac_ros_tensor_list_interfaces/msg/TensorShape,isaac_ros_tensor_list_interfaces/msg/Tensor,isaac_ros_tensor_list_interfaces/msg/TensorList,isaac_ros_visual_slam_interfaces/msg/VisualSlamStatus,isaac_ros_visual_slam_interfaces/srv/Reset_Request,isaac_ros_visual_slam_interfaces/srv/Reset_Response,isaac_ros_visual_slam_interfaces/srv/SetOdometryPose_Request,isaac_ros_visual_slam_interfaces/srv/SetOdometryPose_Response,isaac_ros_apriltag_interfaces/msg/AprilTagDetection,isaac_ros_apriltag_interfaces/msg/AprilTagDetectionArray,nvblox_msgs/msg/DistanceMapSlice,nvblox_msgs/msg/Mesh,isaac_ros_visual_slam_interfaces/srv/GetAllPoses_Request,isaac_ros_visual_slam_interfaces/srv/GetAllPoses_Response,nvblox_msgs/srv/FilePath_Request,nvblox_msgs/srv/FilePath_Response,isaac_ros_apriltag_interfaces/msg/AprilTagInfo,",
]
const RouteChunks = [
  ",/nvidia_isaac_ros/read,/nvidia_isaac_ros/call,/nvidia_isaac_ros/publish,",
]
const FeedbackRouteChunks = [
  ",/nvidia_isaac_ros/read,",
]
const CommandRouteChunks = [
  ",/nvidia_isaac_ros/call,/nvidia_isaac_ros/publish,",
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
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.nvidia-isaac-ros.v1"), import_name("version"))) extern uint32_t uwrosv2_nim_plat_nvidia_isaac_ros_version(void);""".}
proc rawVersionImpl(): uint32 {.importc: "uwrosv2_nim_plat_nvidia_isaac_ros_version", cdecl.}
proc rawVersion*(): uint32 {.cdecl.} = rawVersionImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.nvidia-isaac-ros.v1"), import_name("profile"))) extern uint32_t uwrosv2_nim_plat_nvidia_isaac_ros_profile(void);""".}
proc rawProfileImpl(): uint32 {.importc: "uwrosv2_nim_plat_nvidia_isaac_ros_profile", cdecl.}
proc rawProfile*(): uint32 {.cdecl.} = rawProfileImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.nvidia-isaac-ros.v1"), import_name("wire.encode"))) extern uint32_t uwrosv2_nim_plat_nvidia_isaac_ros_wire_encode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawEncodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_nvidia_isaac_ros_wire_encode", cdecl.}
proc rawEncode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawEncodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.nvidia-isaac-ros.v1"), import_name("wire.decode"))) extern uint32_t uwrosv2_nim_plat_nvidia_isaac_ros_wire_decode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawDecodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_nvidia_isaac_ros_wire_decode", cdecl.}
proc rawDecode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawDecodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.nvidia-isaac-ros.v1"), import_name("feedback.submit"))) extern uint32_t uwrosv2_nim_plat_nvidia_isaac_ros_feedback_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_nvidia_isaac_ros_feedback_submit", cdecl.}
proc rawFeedbackSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.nvidia-isaac-ros.v1"), import_name("feedback.take"))) extern uint32_t uwrosv2_nim_plat_nvidia_isaac_ros_feedback_take(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackTakeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_nvidia_isaac_ros_feedback_take", cdecl.}
proc rawFeedbackTake*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackTakeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.nvidia-isaac-ros.v1"), import_name("command.submit"))) extern uint32_t uwrosv2_nim_plat_nvidia_isaac_ros_command_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_nvidia_isaac_ros_command_submit", cdecl.}
proc rawCommandSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.nvidia-isaac-ros.v1"), import_name("command.result"))) extern uint32_t uwrosv2_nim_plat_nvidia_isaac_ros_command_result(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandResultImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_nvidia_isaac_ros_command_result", cdecl.}
proc rawCommandResult*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandResultImpl(a0, a1, a2, a3, a4, a5, a6)

type
  ObservationRecord* = object
    wire: array[2048, byte]
    positions: array[2, int]
    wireSize: int
    rank*: uint8
    dims*: uint32
  RobotClient* = object
    memoryIndex*: uint32
    capability*: uint64

proc sampleObservation*(): ObservationRecord =
  result.rank = uint8(2)
  result.dims = uint32(640)

proc decodeObservation*(data: openArray[byte], recOut: var ObservationRecord): bool =
  if data.len > recOut.wire.len: return false
  recOut.wireSize = data.len
  for i in 0 ..< data.len: recOut.wire[i] = data[i]
  var v_rank: uint8
  if not read_rank(data, v_rank, addr recOut.positions[0]): return false
  recOut.rank = v_rank
  var v_dims: uint32
  if not read_dims(data, 1, v_dims, addr recOut.positions[1]): return false
  recOut.dims = v_dims
  return true

proc encodeObservation*(rec: ObservationRecord, outBuf: var openArray[byte]): int =
  let size = if rec.wireSize == 0: sampleFrame.len else: rec.wireSize
  if outBuf.len < size: return 0
  for i in 0 ..< size: outBuf[i] = if rec.wireSize == 0: sampleFrame[i] else: rec.wire[i]
  let at0 = if rec.wireSize == 0: 4 else: rec.positions[0]
  outBuf[at0] = cast[uint8](rec.rank)
  let at1 = if rec.wireSize == 0: 16 else: rec.positions[1]
  let u_dims = uint64(rec.dims)
  outBuf[at1 + 0] = uint8((u_dims shr 0) and 0xff'u64)
  outBuf[at1 + 1] = uint8((u_dims shr 8) and 0xff'u64)
  outBuf[at1 + 2] = uint8((u_dims shr 16) and 0xff'u64)
  outBuf[at1 + 3] = uint8((u_dims shr 24) and 0xff'u64)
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
  var raw: array[2048, byte]
  let n = encodeObservation(rec, raw)
  if n <= 0: return 22'u32
  c.encodeWire(typeId, bigEndian, raw[0 ..< n], dst, writtenOut)

const DomainDof* = 8
const DomainControlHz* = 120'u32
const NITROS_GRAPH_UNCONFIGURED* = 1'i32
const NITROS_GRAPH_ACTIVE* = 3'i32
const NITROS_GPU_ZERO_COPY* = 1'i32
const VSLAM_TRACKING_OK* = 1'i32
const VSLAM_TRACKING_LOST* = 2'i32
const NVBLOX_ESDF_READY* = 1'i32
const APRILTAG_DETECTOR_ON* = 1'i32
const ISAAC_ROS_SUCCESS* = 0'i32

proc wrosReadI32Le(b: openArray[byte], off: int): int32 =
  let u = uint32(b[off]) or (uint32(b[off + 1]) shl 8) or (uint32(b[off + 2]) shl 16) or (uint32(b[off + 3]) shl 24)
  cast[int32](u)

proc wrosWriteI32Le(b: var openArray[byte], off: int, v: int32) =
  let u = cast[uint32](v)
  b[off] = uint8(u and 0xff'u32); b[off + 1] = uint8((u shr 8) and 0xff'u32)
  b[off + 2] = uint8((u shr 16) and 0xff'u32); b[off + 3] = uint8((u shr 24) and 0xff'u32)

type
  NitrosGraphConfigCmd* = object
    graphStateReq*: int32
    zeroCopyGpuBit*: int32
    poolSlotsCnt*: int32
    cudaDeviceIdx*: int32
    fpsTargetHz*: int32
  VisualSlamPoseQueryCmd* = object
    trackingOpCode*: int32
    imuFusionBit*: int32
    initXMm*: int32
    initYMm*: int32
    initYawMrad*: int32
  NvbloxMeshSliceCmd* = object
    esdfSliceEnable*: int32
    voxelSizeMm*: int32
    sliceHeightMm*: int32
    clearRadiusMm*: int32
    meshRateHz*: int32
  NitrosPerfTelemetry* = object
    vslamStateCode*: int32
    trackedFeatures*: int32
    tensorHeightPx*: int32
    tensorWidthPx*: int32
    pipelineLatUs*: int32
  NitrosGraphLifecycleClient* = object
    client*: RobotClient
    nextSeq*: uint64
  VisualSlamTrackingClient* = object
    client*: RobotClient
    nextSeq*: uint64
  NvbloxReconstructionClient* = object
    client*: RobotClient
    nextSeq*: uint64
  NitrosPerfTelemetryClient* = object
    client*: RobotClient
    nextSeq*: uint64
  MujocoDriverResult* = object
    remoteStatus*: uint64
    bodyLen*: uint64
    echoedSeq*: uint64

proc sampleNitrosGraphConfigCmd*(): NitrosGraphConfigCmd =
  result.graphStateReq = 3'i32
  result.zeroCopyGpuBit = 1'i32
  result.poolSlotsCnt = 32'i32
  result.cudaDeviceIdx = 0'i32
  result.fpsTargetHz = 60'i32

proc validate*(r: NitrosGraphConfigCmd): bool =
  if r.graphStateReq < 1'i32 or r.graphStateReq > 4'i32: return false
  if r.zeroCopyGpuBit < 0'i32 or r.zeroCopyGpuBit > 1'i32: return false
  if r.poolSlotsCnt < 4'i32 or r.poolSlotsCnt > 128'i32: return false
  if r.cudaDeviceIdx < 0'i32 or r.cudaDeviceIdx > 7'i32: return false
  if r.fpsTargetHz < 10'i32 or r.fpsTargetHz > 240'i32: return false
  true

proc encode*(r: NitrosGraphConfigCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464997377'i32)
  wrosWriteI32Le(outBuf, 4, r.graphStateReq)
  wrosWriteI32Le(outBuf, 8, r.zeroCopyGpuBit)
  wrosWriteI32Le(outBuf, 12, r.poolSlotsCnt)
  wrosWriteI32Le(outBuf, 16, r.cudaDeviceIdx)
  wrosWriteI32Le(outBuf, 20, r.fpsTargetHz)
  24

proc decodeNitrosGraphConfigCmd*(data: openArray[byte], recOut: var NitrosGraphConfigCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464997377'i32: return false
  recOut.graphStateReq = wrosReadI32Le(data, 4)
  recOut.zeroCopyGpuBit = wrosReadI32Le(data, 8)
  recOut.poolSlotsCnt = wrosReadI32Le(data, 12)
  recOut.cudaDeviceIdx = wrosReadI32Le(data, 16)
  recOut.fpsTargetHz = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleVisualSlamPoseQueryCmd*(): VisualSlamPoseQueryCmd =
  result.trackingOpCode = 1'i32
  result.imuFusionBit = 1'i32
  result.initXMm = 0'i32
  result.initYMm = 0'i32
  result.initYawMrad = 0'i32

proc validate*(r: VisualSlamPoseQueryCmd): bool =
  if r.trackingOpCode < 0'i32 or r.trackingOpCode > 4'i32: return false
  if r.imuFusionBit < 0'i32 or r.imuFusionBit > 1'i32: return false
  if r.initXMm < -100000'i32 or r.initXMm > 100000'i32: return false
  if r.initYMm < -100000'i32 or r.initYMm > 100000'i32: return false
  if r.initYawMrad < -3142'i32 or r.initYawMrad > 3142'i32: return false
  true

proc encode*(r: VisualSlamPoseQueryCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464997378'i32)
  wrosWriteI32Le(outBuf, 4, r.trackingOpCode)
  wrosWriteI32Le(outBuf, 8, r.imuFusionBit)
  wrosWriteI32Le(outBuf, 12, r.initXMm)
  wrosWriteI32Le(outBuf, 16, r.initYMm)
  wrosWriteI32Le(outBuf, 20, r.initYawMrad)
  24

proc decodeVisualSlamPoseQueryCmd*(data: openArray[byte], recOut: var VisualSlamPoseQueryCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464997378'i32: return false
  recOut.trackingOpCode = wrosReadI32Le(data, 4)
  recOut.imuFusionBit = wrosReadI32Le(data, 8)
  recOut.initXMm = wrosReadI32Le(data, 12)
  recOut.initYMm = wrosReadI32Le(data, 16)
  recOut.initYawMrad = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleNvbloxMeshSliceCmd*(): NvbloxMeshSliceCmd =
  result.esdfSliceEnable = 1'i32
  result.voxelSizeMm = 50'i32
  result.sliceHeightMm = 450'i32
  result.clearRadiusMm = 8000'i32
  result.meshRateHz = 10'i32

proc validate*(r: NvbloxMeshSliceCmd): bool =
  if r.esdfSliceEnable < 0'i32 or r.esdfSliceEnable > 1'i32: return false
  if r.voxelSizeMm < 10'i32 or r.voxelSizeMm > 500'i32: return false
  if r.sliceHeightMm < -500'i32 or r.sliceHeightMm > 3000'i32: return false
  if r.clearRadiusMm < 500'i32 or r.clearRadiusMm > 50000'i32: return false
  if r.meshRateHz < 1'i32 or r.meshRateHz > 60'i32: return false
  true

proc encode*(r: NvbloxMeshSliceCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464997379'i32)
  wrosWriteI32Le(outBuf, 4, r.esdfSliceEnable)
  wrosWriteI32Le(outBuf, 8, r.voxelSizeMm)
  wrosWriteI32Le(outBuf, 12, r.sliceHeightMm)
  wrosWriteI32Le(outBuf, 16, r.clearRadiusMm)
  wrosWriteI32Le(outBuf, 20, r.meshRateHz)
  24

proc decodeNvbloxMeshSliceCmd*(data: openArray[byte], recOut: var NvbloxMeshSliceCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464997379'i32: return false
  recOut.esdfSliceEnable = wrosReadI32Le(data, 4)
  recOut.voxelSizeMm = wrosReadI32Le(data, 8)
  recOut.sliceHeightMm = wrosReadI32Le(data, 12)
  recOut.clearRadiusMm = wrosReadI32Le(data, 16)
  recOut.meshRateHz = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleNitrosPerfTelemetry*(): NitrosPerfTelemetry =
  result.vslamStateCode = 1'i32
  result.trackedFeatures = 420'i32
  result.tensorHeightPx = 480'i32
  result.tensorWidthPx = 640'i32
  result.pipelineLatUs = 4800'i32

proc validate*(r: NitrosPerfTelemetry): bool =
  if r.vslamStateCode < 0'i32 or r.vslamStateCode > 4'i32: return false
  if r.trackedFeatures < 0'i32 or r.trackedFeatures > 8192'i32: return false
  if r.tensorHeightPx < 64'i32 or r.tensorHeightPx > 4096'i32: return false
  if r.tensorWidthPx < 64'i32 or r.tensorWidthPx > 4096'i32: return false
  if r.pipelineLatUs < 100'i32 or r.pipelineLatUs > 100000'i32: return false
  true

proc encode*(r: NitrosPerfTelemetry, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464997380'i32)
  wrosWriteI32Le(outBuf, 4, r.vslamStateCode)
  wrosWriteI32Le(outBuf, 8, r.trackedFeatures)
  wrosWriteI32Le(outBuf, 12, r.tensorHeightPx)
  wrosWriteI32Le(outBuf, 16, r.tensorWidthPx)
  wrosWriteI32Le(outBuf, 20, r.pipelineLatUs)
  24

proc decodeNitrosPerfTelemetry*(data: openArray[byte], recOut: var NitrosPerfTelemetry): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464997380'i32: return false
  recOut.vslamStateCode = wrosReadI32Le(data, 4)
  recOut.trackedFeatures = wrosReadI32Le(data, 8)
  recOut.tensorHeightPx = wrosReadI32Le(data, 12)
  recOut.tensorWidthPx = wrosReadI32Le(data, 16)
  recOut.pipelineLatUs = wrosReadI32Le(data, 20)
  recOut.validate()

proc initNitrosGraphLifecycleClient*(client: RobotClient): NitrosGraphLifecycleClient =
  NitrosGraphLifecycleClient(client: client, nextSeq: 1'u64)

proc activateNitrosPipeline*(s: var NitrosGraphLifecycleClient, cmd: NitrosGraphConfigCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initVisualSlamTrackingClient*(client: RobotClient): VisualSlamTrackingClient =
  VisualSlamTrackingClient(client: client, nextSeq: 1'u64)

proc runVisualSlamReset*(s: var VisualSlamTrackingClient, cmd: VisualSlamPoseQueryCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initNvbloxReconstructionClient*(client: RobotClient): NvbloxReconstructionClient =
  NvbloxReconstructionClient(client: client, nextSeq: 1'u64)

proc updateNvbloxEsdfSlice*(s: var NvbloxReconstructionClient, cmd: NvbloxMeshSliceCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initNitrosPerfTelemetryClient*(client: RobotClient): NitrosPerfTelemetryClient =
  NitrosPerfTelemetryClient(client: client, nextSeq: 1'u64)

proc decodeTensorAndSlamMetrics*(s: var NitrosPerfTelemetryClient, cmd: NitrosPerfTelemetry, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitFeedbackSeq(seq, wire, dst, writtenOut)

const NativeMethodChunks = [
  ",NitrosNode::onConfigure,NitrosNode::onActivate,NitrosNode::registerSupportedType,VisualSlamNode::RegisterImu,VisualSlamNode::SetOdometryPose,VisualSlamNode::CallbackStereoPair,VisualSlamNode::ResetTracker,NvbloxNode::ProcessDepthImage,NvbloxNode::PublishEsdfSlice,NvbloxNode::SavePlyMap,AprilTagNode::DetectTags,TensorRtNode::Infer,NitrosNode::onDeactivate,VisualSlamNode::GetAllPoses,NvbloxNode::ClearMap,AprilTagNode::GetDetections,",
]
const NativeGroupChunks = [
  ",isaac_ros_nitros,isaac_ros_visual_slam,nvblox_ros,isaac_ros_tensor_list_interfaces,",
]
proc hasNativeMethod*(name: string): bool = wrosChunkContains(NativeMethodChunks, name)
proc hasNativeGroup*(name: string): bool = wrosChunkContains(NativeGroupChunks, name)
const MujocoSubmitBytes* = 288
const MujocoResultBytes* = 40
const MujocoStatusOutOfRange* = 13'u64
const MujocoNq* = 7
const MujocoNv* = 7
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
