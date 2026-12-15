# Complete ros1 Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.
import wros_platform_obs

const ExtensionModule* = "uwvm_ros_v2.platform_extension.ros1.v1"
const DefaultVersion* = 69376'u32
const DefaultProfileId* = 2787983830'u32
const HasProfile* = true
const HasRt* = false
const BigEndianCdrFlag* = 1'u64 shl 32
const RmwBufferFlag* = 1'u64 shl 33
const WireTypeCount* = 1
const ProfileCount* = 1
const OfficialRecordCount* = 20
const OfficialConstantCount* = 13
const RouteCount* = 3
const RouteSampleCount* = 3
const FeedbackRouteCount* = 1
const CommandRouteCount* = 2
const RtOpCount* = 0
const NativeMethodCount* = 16

const PROFILE_NOETIC_1_15_0* = 2787983830'u32
const WIRE_TYPE_STD_MSGS_TIME* = 1'u32
const CONST_ACTIONLIB_MSGS_GOALSTATUS_PENDING* = 0'i32
const CONST_ACTIONLIB_MSGS_GOALSTATUS_ACTIVE* = 1'i32
const CONST_ACTIONLIB_MSGS_GOALSTATUS_PREEMPTED* = 2'i32
const CONST_ACTIONLIB_MSGS_GOALSTATUS_SUCCEEDED* = 3'i32
const CONST_ACTIONLIB_MSGS_GOALSTATUS_ABORTED* = 4'i32
const CONST_ACTIONLIB_MSGS_GOALSTATUS_REJECTED* = 5'i32
const CONST_ROSCPP_TRANSPORTHINTS_TCP_NODELAY* = 1'i32
const CONST_STD_MSGS_TIME_TIME_WIRE_BYTES* = 8'i32
const CONST_ACTIONLIB_MSGS_GOALSTATUS_RECALLING* = 7'i32
const CONST_ACTIONLIB_MSGS_GOALSTATUS_RECALLED* = 8'i32
const CONST_ACTIONLIB_MSGS_GOALSTATUS_LOST* = 9'i32
const CONST_ROSCPP_TRANSPORTHINTS_UDP_UNRELIABLE* = 2'i32
const CONST_STD_MSGS_DURATION_DURATION_WIRE_BYTES* = 8'i32

const OfficialRecordChunks = [
  ",std_msgs/Time,std_msgs/Duration,std_msgs/Header,std_msgs/String,std_msgs/Bool,std_msgs/Float64MultiArray,std_srvs/EmptyRequest,std_srvs/EmptyResponse,std_srvs/SetBoolRequest,std_srvs/SetBoolResponse,std_srvs/TriggerRequest,std_srvs/TriggerResponse,actionlib_msgs/GoalID,actionlib_msgs/GoalStatus,actionlib_msgs/GoalStatusArray,std_srvs/SetBool,std_srvs/Trigger,actionlib_msgs/GoalIDArray,rosgraph_msgs/Log,geometry_msgs/Twist,",
]
const RouteChunks = [
  ",/ros1/read,/ros1/call,/ros1/publish,",
]
const FeedbackRouteChunks = [
  ",/ros1/read,",
]
const CommandRouteChunks = [
  ",/ros1/call,/ros1/publish,",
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
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ros1.v1"), import_name("version"))) extern uint32_t uwrosv2_nim_plat_ros1_version(void);""".}
proc rawVersionImpl(): uint32 {.importc: "uwrosv2_nim_plat_ros1_version", cdecl.}
proc rawVersion*(): uint32 {.cdecl.} = rawVersionImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ros1.v1"), import_name("profile"))) extern uint32_t uwrosv2_nim_plat_ros1_profile(void);""".}
proc rawProfileImpl(): uint32 {.importc: "uwrosv2_nim_plat_ros1_profile", cdecl.}
proc rawProfile*(): uint32 {.cdecl.} = rawProfileImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ros1.v1"), import_name("wire.encode"))) extern uint32_t uwrosv2_nim_plat_ros1_wire_encode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawEncodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_ros1_wire_encode", cdecl.}
proc rawEncode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawEncodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ros1.v1"), import_name("wire.decode"))) extern uint32_t uwrosv2_nim_plat_ros1_wire_decode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawDecodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_ros1_wire_decode", cdecl.}
proc rawDecode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawDecodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ros1.v1"), import_name("feedback.submit"))) extern uint32_t uwrosv2_nim_plat_ros1_feedback_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_ros1_feedback_submit", cdecl.}
proc rawFeedbackSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ros1.v1"), import_name("feedback.take"))) extern uint32_t uwrosv2_nim_plat_ros1_feedback_take(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackTakeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_ros1_feedback_take", cdecl.}
proc rawFeedbackTake*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackTakeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ros1.v1"), import_name("command.submit"))) extern uint32_t uwrosv2_nim_plat_ros1_command_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_ros1_command_submit", cdecl.}
proc rawCommandSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ros1.v1"), import_name("command.result"))) extern uint32_t uwrosv2_nim_plat_ros1_command_result(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandResultImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_ros1_command_result", cdecl.}
proc rawCommandResult*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandResultImpl(a0, a1, a2, a3, a4, a5, a6)

type
  ObservationRecord* = object
    wire: array[8, byte]
    positions: array[2, int]
    wireSize: int
    data_sec*: uint32
    data_nsec*: uint32
  RobotClient* = object
    memoryIndex*: uint32
    capability*: uint64

proc sampleObservation*(): ObservationRecord =
  result.data_sec = uint32(301)
  result.data_nsec = uint32(750000000)

proc decodeObservation*(data: openArray[byte], recOut: var ObservationRecord): bool =
  if data.len > recOut.wire.len: return false
  recOut.wireSize = data.len
  for i in 0 ..< data.len: recOut.wire[i] = data[i]
  var v_data_sec: uint32
  if not read_data_sec(data, v_data_sec, addr recOut.positions[0]): return false
  recOut.data_sec = v_data_sec
  var v_data_nsec: uint32
  if not read_data_nsec(data, v_data_nsec, addr recOut.positions[1]): return false
  recOut.data_nsec = v_data_nsec
  return true

proc encodeObservation*(rec: ObservationRecord, outBuf: var openArray[byte]): int =
  let size = if rec.wireSize == 0: sampleFrame.len else: rec.wireSize
  if outBuf.len < size: return 0
  for i in 0 ..< size: outBuf[i] = if rec.wireSize == 0: sampleFrame[i] else: rec.wire[i]
  let at0 = if rec.wireSize == 0: 0 else: rec.positions[0]
  let u_data_sec = uint64(rec.data_sec)
  outBuf[at0 + 0] = uint8((u_data_sec shr 0) and 0xff'u64)
  outBuf[at0 + 1] = uint8((u_data_sec shr 8) and 0xff'u64)
  outBuf[at0 + 2] = uint8((u_data_sec shr 16) and 0xff'u64)
  outBuf[at0 + 3] = uint8((u_data_sec shr 24) and 0xff'u64)
  let at1 = if rec.wireSize == 0: 4 else: rec.positions[1]
  let u_data_nsec = uint64(rec.data_nsec)
  outBuf[at1 + 0] = uint8((u_data_nsec shr 0) and 0xff'u64)
  outBuf[at1 + 1] = uint8((u_data_nsec shr 8) and 0xff'u64)
  outBuf[at1 + 2] = uint8((u_data_nsec shr 16) and 0xff'u64)
  outBuf[at1 + 3] = uint8((u_data_nsec shr 24) and 0xff'u64)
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
  var raw: array[8, byte]
  let n = encodeObservation(rec, raw)
  if n <= 0: return 22'u32
  c.encodeWire(typeId, bigEndian, raw[0 ..< n], dst, writtenOut)

const DomainDof* = 8
const DomainControlHz* = 200'u32
const ROS1_NODE_STOPPED* = 0'i32
const ROS1_NODE_SPINNING* = 1'i32
const ROS1_TCP_NODELAY* = 1'i32
const ROS1_LATCH_TRUE* = 1'i32
const ROS1_GOAL_PENDING* = 0'i32
const ROS1_GOAL_ACTIVE* = 1'i32
const ROS1_GOAL_SUCCEEDED* = 3'i32
const ROS1_PARAM_FOUND* = 1'i32

proc wrosReadI32Le(b: openArray[byte], off: int): int32 =
  let u = uint32(b[off]) or (uint32(b[off + 1]) shl 8) or (uint32(b[off + 2]) shl 16) or (uint32(b[off + 3]) shl 24)
  cast[int32](u)

proc wrosWriteI32Le(b: var openArray[byte], off: int, v: int32) =
  let u = cast[uint32](v)
  b[off] = uint8(u and 0xff'u32); b[off + 1] = uint8((u shr 8) and 0xff'u32)
  b[off + 2] = uint8((u shr 16) and 0xff'u32); b[off + 3] = uint8((u shr 24) and 0xff'u32)

type
  Ros1NodeLifecycleCmd* = object
    spinModeCode*: int32
    spinRateHz*: int32
    tcpNodelayBit*: int32
    paramCacheKb*: int32
    masterPollMs*: int32
  Ros1TopicPublishCmd* = object
    queueSizeMsgs*: int32
    latchFlagBit*: int32
    headerSeqNum*: int32
    stampSec*: int32
    stampSubsecUs*: int32
  Ros1ServiceGoalCmd* = object
    rpcKindCode*: int32
    goalIdNum*: int32
    waitTimeoutMs*: int32
    persistentBit*: int32
    preemptReqBit*: int32
  Ros1MasterGraphTelemetry* = object
    nodeStateCode*: int32
    timeSec*: int32
    timeSubsecUs*: int32
    subCount*: int32
    droppedMsgs*: int32
  Ros1NodeHandleClient* = object
    client*: RobotClient
    nextSeq*: uint64
  Ros1TopicPublisherClient* = object
    client*: RobotClient
    nextSeq*: uint64
  Ros1ServiceActionClient* = object
    client*: RobotClient
    nextSeq*: uint64
  Ros1GraphTelemetryClient* = object
    client*: RobotClient
    nextSeq*: uint64
  MujocoDriverResult* = object
    remoteStatus*: uint64
    bodyLen*: uint64
    echoedSeq*: uint64

proc sampleRos1NodeLifecycleCmd*(): Ros1NodeLifecycleCmd =
  result.spinModeCode = 1'i32
  result.spinRateHz = 100'i32
  result.tcpNodelayBit = 1'i32
  result.paramCacheKb = 64'i32
  result.masterPollMs = 500'i32

proc validate*(r: Ros1NodeLifecycleCmd): bool =
  if r.spinModeCode < 0'i32 or r.spinModeCode > 2'i32: return false
  if r.spinRateHz < 1'i32 or r.spinRateHz > 1000'i32: return false
  if r.tcpNodelayBit < 0'i32 or r.tcpNodelayBit > 1'i32: return false
  if r.paramCacheKb < 1'i32 or r.paramCacheKb > 4096'i32: return false
  if r.masterPollMs < 10'i32 or r.masterPollMs > 10000'i32: return false
  true

proc encode*(r: Ros1NodeLifecycleCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464998913'i32)
  wrosWriteI32Le(outBuf, 4, r.spinModeCode)
  wrosWriteI32Le(outBuf, 8, r.spinRateHz)
  wrosWriteI32Le(outBuf, 12, r.tcpNodelayBit)
  wrosWriteI32Le(outBuf, 16, r.paramCacheKb)
  wrosWriteI32Le(outBuf, 20, r.masterPollMs)
  24

proc decodeRos1NodeLifecycleCmd*(data: openArray[byte], recOut: var Ros1NodeLifecycleCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464998913'i32: return false
  recOut.spinModeCode = wrosReadI32Le(data, 4)
  recOut.spinRateHz = wrosReadI32Le(data, 8)
  recOut.tcpNodelayBit = wrosReadI32Le(data, 12)
  recOut.paramCacheKb = wrosReadI32Le(data, 16)
  recOut.masterPollMs = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleRos1TopicPublishCmd*(): Ros1TopicPublishCmd =
  result.queueSizeMsgs = 10'i32
  result.latchFlagBit = 0'i32
  result.headerSeqNum = 42'i32
  result.stampSec = 1700000'i32
  result.stampSubsecUs = 25000'i32

proc validate*(r: Ros1TopicPublishCmd): bool =
  if r.queueSizeMsgs < 1'i32 or r.queueSizeMsgs > 1024'i32: return false
  if r.latchFlagBit < 0'i32 or r.latchFlagBit > 1'i32: return false
  if r.headerSeqNum < 0'i32 or r.headerSeqNum > 10000000'i32: return false
  if r.stampSec < 0'i32 or r.stampSec > 10000000'i32: return false
  if r.stampSubsecUs < 0'i32 or r.stampSubsecUs > 999999'i32: return false
  true

proc encode*(r: Ros1TopicPublishCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464998914'i32)
  wrosWriteI32Le(outBuf, 4, r.queueSizeMsgs)
  wrosWriteI32Le(outBuf, 8, r.latchFlagBit)
  wrosWriteI32Le(outBuf, 12, r.headerSeqNum)
  wrosWriteI32Le(outBuf, 16, r.stampSec)
  wrosWriteI32Le(outBuf, 20, r.stampSubsecUs)
  24

proc decodeRos1TopicPublishCmd*(data: openArray[byte], recOut: var Ros1TopicPublishCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464998914'i32: return false
  recOut.queueSizeMsgs = wrosReadI32Le(data, 4)
  recOut.latchFlagBit = wrosReadI32Le(data, 8)
  recOut.headerSeqNum = wrosReadI32Le(data, 12)
  recOut.stampSec = wrosReadI32Le(data, 16)
  recOut.stampSubsecUs = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleRos1ServiceGoalCmd*(): Ros1ServiceGoalCmd =
  result.rpcKindCode = 1'i32
  result.goalIdNum = 77'i32
  result.waitTimeoutMs = 2000'i32
  result.persistentBit = 1'i32
  result.preemptReqBit = 0'i32

proc validate*(r: Ros1ServiceGoalCmd): bool =
  if r.rpcKindCode < 1'i32 or r.rpcKindCode > 2'i32: return false
  if r.goalIdNum < 1'i32 or r.goalIdNum > 999999'i32: return false
  if r.waitTimeoutMs < 10'i32 or r.waitTimeoutMs > 60000'i32: return false
  if r.persistentBit < 0'i32 or r.persistentBit > 1'i32: return false
  if r.preemptReqBit < 0'i32 or r.preemptReqBit > 1'i32: return false
  true

proc encode*(r: Ros1ServiceGoalCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464998915'i32)
  wrosWriteI32Le(outBuf, 4, r.rpcKindCode)
  wrosWriteI32Le(outBuf, 8, r.goalIdNum)
  wrosWriteI32Le(outBuf, 12, r.waitTimeoutMs)
  wrosWriteI32Le(outBuf, 16, r.persistentBit)
  wrosWriteI32Le(outBuf, 20, r.preemptReqBit)
  24

proc decodeRos1ServiceGoalCmd*(data: openArray[byte], recOut: var Ros1ServiceGoalCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464998915'i32: return false
  recOut.rpcKindCode = wrosReadI32Le(data, 4)
  recOut.goalIdNum = wrosReadI32Le(data, 8)
  recOut.waitTimeoutMs = wrosReadI32Le(data, 12)
  recOut.persistentBit = wrosReadI32Le(data, 16)
  recOut.preemptReqBit = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleRos1MasterGraphTelemetry*(): Ros1MasterGraphTelemetry =
  result.nodeStateCode = 1'i32
  result.timeSec = 1700000'i32
  result.timeSubsecUs = 50000'i32
  result.subCount = 4'i32
  result.droppedMsgs = 0'i32

proc validate*(r: Ros1MasterGraphTelemetry): bool =
  if r.nodeStateCode < 0'i32 or r.nodeStateCode > 2'i32: return false
  if r.timeSec < 0'i32 or r.timeSec > 10000000'i32: return false
  if r.timeSubsecUs < 0'i32 or r.timeSubsecUs > 999999'i32: return false
  if r.subCount < 0'i32 or r.subCount > 512'i32: return false
  if r.droppedMsgs < 0'i32 or r.droppedMsgs > 100000'i32: return false
  true

proc encode*(r: Ros1MasterGraphTelemetry, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464998916'i32)
  wrosWriteI32Le(outBuf, 4, r.nodeStateCode)
  wrosWriteI32Le(outBuf, 8, r.timeSec)
  wrosWriteI32Le(outBuf, 12, r.timeSubsecUs)
  wrosWriteI32Le(outBuf, 16, r.subCount)
  wrosWriteI32Le(outBuf, 20, r.droppedMsgs)
  24

proc decodeRos1MasterGraphTelemetry*(data: openArray[byte], recOut: var Ros1MasterGraphTelemetry): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464998916'i32: return false
  recOut.nodeStateCode = wrosReadI32Le(data, 4)
  recOut.timeSec = wrosReadI32Le(data, 8)
  recOut.timeSubsecUs = wrosReadI32Le(data, 12)
  recOut.subCount = wrosReadI32Le(data, 16)
  recOut.droppedMsgs = wrosReadI32Le(data, 20)
  recOut.validate()

proc initRos1NodeHandleClient*(client: RobotClient): Ros1NodeHandleClient =
  Ros1NodeHandleClient(client: client, nextSeq: 1'u64)

proc initNodeHandleAndRate*(s: var Ros1NodeHandleClient, cmd: Ros1NodeLifecycleCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initRos1TopicPublisherClient*(client: RobotClient): Ros1TopicPublisherClient =
  Ros1TopicPublisherClient(client: client, nextSeq: 1'u64)

proc publishRos1Message*(s: var Ros1TopicPublisherClient, cmd: Ros1TopicPublishCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initRos1ServiceActionClient*(client: RobotClient): Ros1ServiceActionClient =
  Ros1ServiceActionClient(client: client, nextSeq: 1'u64)

proc callServiceOrActionGoal*(s: var Ros1ServiceActionClient, cmd: Ros1ServiceGoalCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initRos1GraphTelemetryClient*(client: RobotClient): Ros1GraphTelemetryClient =
  Ros1GraphTelemetryClient(client: client, nextSeq: 1'u64)

proc decodeRos1TimeAndStats*(s: var Ros1GraphTelemetryClient, cmd: Ros1MasterGraphTelemetry, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitFeedbackSeq(seq, wire, dst, writtenOut)

const NativeMethodChunks = [
  ",ros::init,ros::NodeHandle::advertise,ros::NodeHandle::subscribe,ros::NodeHandle::serviceClient,ros::NodeHandle::advertiseService,ros::NodeHandle::getParam,ros::NodeHandle::setParam,ros::Publisher::publish,ros::ServiceClient::call,ros::Time::now,ros::Rate::sleep,ros::spinOnce,actionlib::SimpleActionClient::sendGoal,actionlib::SimpleActionClient::waitForResult,ros::shutdown,ros::Duration::sleep,",
]
const NativeGroupChunks = [
  ",roscpp,std_msgs,std_srvs,actionlib_msgs,",
]
proc hasNativeMethod*(name: string): bool = wrosChunkContains(NativeMethodChunks, name)
proc hasNativeGroup*(name: string): bool = wrosChunkContains(NativeGroupChunks, name)
const MujocoSubmitBytes* = 288
const MujocoResultBytes* = 40
const MujocoStatusOutOfRange* = 13'u64
const MujocoNq* = 6
const MujocoNv* = 6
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
