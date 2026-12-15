# Complete ros Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.
import wros_platform_obs

const ExtensionModule* = "uwvm_ros_v2.platform_extension.ros.v1"
const DefaultVersion* = 131072'u32
const DefaultProfileId* = 2483816442'u32
const HasProfile* = true
const HasRt* = false
const BigEndianCdrFlag* = 1'u64 shl 32
const RmwBufferFlag* = 1'u64 shl 33
const WireTypeCount* = 1
const ProfileCount* = 2
const OfficialRecordCount* = 16
const OfficialConstantCount* = 13
const RouteCount* = 6
const RouteSampleCount* = 6
const FeedbackRouteCount* = 2
const CommandRouteCount* = 4
const RtOpCount* = 0
const NativeMethodCount* = 16

const PROFILE_COMMON_2_0_0* = 2483816442'u32
const PROFILE_ROS1_1_15_0* = 3097326217'u32
const WIRE_TYPE_GEOMETRY_MSGS_QUATERNION* = 1'u32
const CONST_ROS1_BRIDGE_BRIDGE_ROS1_TO_ROS2* = 1'i32
const CONST_ROS1_BRIDGE_BRIDGE_ROS2_TO_ROS1* = 2'i32
const CONST_ROS1_BRIDGE_BRIDGE_BIDIRECTIONAL* = 3'i32
const CONST_GEOMETRY_MSGS_MSG_QUATERNION_QUATERNION_BYTES* = 32'i32
const CONST_TF2_ROS_TF_STATIC_TRUE* = 1'i32
const CONST_TF2_ROS_TF_STATIC_FALSE* = 0'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING* = 1'i32
const CONST_STD_SRVS_SRV_SETBOOL_SUCCESS_TRUE* = 1'i32
const CONST_GEOMETRY_MSGS_MSG_POSE_POSE_BYTES* = 56'i32
const CONST_GEOMETRY_MSGS_MSG_TRANSFORM_TRANSFORM_BYTES* = 56'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING* = 2'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL* = 4'i32
const CONST_STD_SRVS_SRV_SETBOOL_SUCCESS_FALSE* = 0'i32

const OfficialRecordChunks = [
  ",geometry_msgs/Quaternion,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Vector3,geometry_msgs/msg/Point,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/WrenchStamped,tf2_msgs/msg/TFMessage,tf2_msgs/srv/FrameGraph_Request,tf2_msgs/srv/FrameGraph_Response,sensor_msgs/msg/JointState,nav_msgs/msg/Odometry,std_msgs/msg/Header,",
]
const RouteChunks = [
  ",/ros/read,/ros/read,/ros/publish,/ros/call,/ros/publish,/ros/call,",
]
const FeedbackRouteChunks = [
  ",/ros/read,",
]
const CommandRouteChunks = [
  ",/ros/publish,/ros/call,",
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
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ros.v1"), import_name("version"))) extern uint32_t uwrosv2_nim_plat_ros_version(void);""".}
proc rawVersionImpl(): uint32 {.importc: "uwrosv2_nim_plat_ros_version", cdecl.}
proc rawVersion*(): uint32 {.cdecl.} = rawVersionImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ros.v1"), import_name("profile"))) extern uint32_t uwrosv2_nim_plat_ros_profile(void);""".}
proc rawProfileImpl(): uint32 {.importc: "uwrosv2_nim_plat_ros_profile", cdecl.}
proc rawProfile*(): uint32 {.cdecl.} = rawProfileImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ros.v1"), import_name("wire.encode"))) extern uint32_t uwrosv2_nim_plat_ros_wire_encode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawEncodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_ros_wire_encode", cdecl.}
proc rawEncode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawEncodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ros.v1"), import_name("wire.decode"))) extern uint32_t uwrosv2_nim_plat_ros_wire_decode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawDecodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_ros_wire_decode", cdecl.}
proc rawDecode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawDecodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ros.v1"), import_name("feedback.submit"))) extern uint32_t uwrosv2_nim_plat_ros_feedback_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_ros_feedback_submit", cdecl.}
proc rawFeedbackSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ros.v1"), import_name("feedback.take"))) extern uint32_t uwrosv2_nim_plat_ros_feedback_take(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackTakeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_ros_feedback_take", cdecl.}
proc rawFeedbackTake*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackTakeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ros.v1"), import_name("command.submit"))) extern uint32_t uwrosv2_nim_plat_ros_command_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_ros_command_submit", cdecl.}
proc rawCommandSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ros.v1"), import_name("command.result"))) extern uint32_t uwrosv2_nim_plat_ros_command_result(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandResultImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_ros_command_result", cdecl.}
proc rawCommandResult*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandResultImpl(a0, a1, a2, a3, a4, a5, a6)

type
  ObservationRecord* = object
    wire: array[39, byte]
    positions: array[4, int]
    wireSize: int
    x*: float64
    y*: float64
    z*: float64
    w*: float64
  RobotClient* = object
    memoryIndex*: uint32
    capability*: uint64

proc sampleObservation*(): ObservationRecord =
  result.x = 0.5'f64
  result.y = -0.5'f64
  result.z = 0.5'f64
  result.w = 0.5'f64

proc decodeObservation*(data: openArray[byte], recOut: var ObservationRecord): bool =
  if data.len > recOut.wire.len: return false
  recOut.wireSize = data.len
  for i in 0 ..< data.len: recOut.wire[i] = data[i]
  var v_x: float64
  if not read_x(data, v_x, addr recOut.positions[0]): return false
  recOut.x = v_x
  var v_y: float64
  if not read_y(data, v_y, addr recOut.positions[1]): return false
  recOut.y = v_y
  var v_z: float64
  if not read_z(data, v_z, addr recOut.positions[2]): return false
  recOut.z = v_z
  var v_w: float64
  if not read_w(data, v_w, addr recOut.positions[3]): return false
  recOut.w = v_w
  return true

proc encodeObservation*(rec: ObservationRecord, outBuf: var openArray[byte]): int =
  let size = if rec.wireSize == 0: sampleFrame.len else: rec.wireSize
  if outBuf.len < size: return 0
  for i in 0 ..< size: outBuf[i] = if rec.wireSize == 0: sampleFrame[i] else: rec.wire[i]
  let at0 = if rec.wireSize == 0: 4 else: rec.positions[0]
  let u_x = cast[uint64](rec.x)
  outBuf[at0 + 0] = uint8((u_x shr 0) and 0xff'u64)
  outBuf[at0 + 1] = uint8((u_x shr 8) and 0xff'u64)
  outBuf[at0 + 2] = uint8((u_x shr 16) and 0xff'u64)
  outBuf[at0 + 3] = uint8((u_x shr 24) and 0xff'u64)
  outBuf[at0 + 4] = uint8((u_x shr 32) and 0xff'u64)
  outBuf[at0 + 5] = uint8((u_x shr 40) and 0xff'u64)
  outBuf[at0 + 6] = uint8((u_x shr 48) and 0xff'u64)
  outBuf[at0 + 7] = uint8((u_x shr 56) and 0xff'u64)
  if size != 32 and outBuf[1] == 0:
    for k in 0 ..< 4: swap(outBuf[at0+k], outBuf[at0+7-k])
  let at1 = if rec.wireSize == 0: 12 else: rec.positions[1]
  let u_y = cast[uint64](rec.y)
  outBuf[at1 + 0] = uint8((u_y shr 0) and 0xff'u64)
  outBuf[at1 + 1] = uint8((u_y shr 8) and 0xff'u64)
  outBuf[at1 + 2] = uint8((u_y shr 16) and 0xff'u64)
  outBuf[at1 + 3] = uint8((u_y shr 24) and 0xff'u64)
  outBuf[at1 + 4] = uint8((u_y shr 32) and 0xff'u64)
  outBuf[at1 + 5] = uint8((u_y shr 40) and 0xff'u64)
  outBuf[at1 + 6] = uint8((u_y shr 48) and 0xff'u64)
  outBuf[at1 + 7] = uint8((u_y shr 56) and 0xff'u64)
  if size != 32 and outBuf[1] == 0:
    for k in 0 ..< 4: swap(outBuf[at1+k], outBuf[at1+7-k])
  let at2 = if rec.wireSize == 0: 20 else: rec.positions[2]
  let u_z = cast[uint64](rec.z)
  outBuf[at2 + 0] = uint8((u_z shr 0) and 0xff'u64)
  outBuf[at2 + 1] = uint8((u_z shr 8) and 0xff'u64)
  outBuf[at2 + 2] = uint8((u_z shr 16) and 0xff'u64)
  outBuf[at2 + 3] = uint8((u_z shr 24) and 0xff'u64)
  outBuf[at2 + 4] = uint8((u_z shr 32) and 0xff'u64)
  outBuf[at2 + 5] = uint8((u_z shr 40) and 0xff'u64)
  outBuf[at2 + 6] = uint8((u_z shr 48) and 0xff'u64)
  outBuf[at2 + 7] = uint8((u_z shr 56) and 0xff'u64)
  if size != 32 and outBuf[1] == 0:
    for k in 0 ..< 4: swap(outBuf[at2+k], outBuf[at2+7-k])
  let at3 = if rec.wireSize == 0: 28 else: rec.positions[3]
  let u_w = cast[uint64](rec.w)
  outBuf[at3 + 0] = uint8((u_w shr 0) and 0xff'u64)
  outBuf[at3 + 1] = uint8((u_w shr 8) and 0xff'u64)
  outBuf[at3 + 2] = uint8((u_w shr 16) and 0xff'u64)
  outBuf[at3 + 3] = uint8((u_w shr 24) and 0xff'u64)
  outBuf[at3 + 4] = uint8((u_w shr 32) and 0xff'u64)
  outBuf[at3 + 5] = uint8((u_w shr 40) and 0xff'u64)
  outBuf[at3 + 6] = uint8((u_w shr 48) and 0xff'u64)
  outBuf[at3 + 7] = uint8((u_w shr 56) and 0xff'u64)
  if size != 32 and outBuf[1] == 0:
    for k in 0 ..< 4: swap(outBuf[at3+k], outBuf[at3+7-k])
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
  var raw: array[39, byte]
  let n = encodeObservation(rec, raw)
  if n <= 0: return 22'u32
  c.encodeWire(typeId, bigEndian, raw[0 ..< n], dst, writtenOut)

const DomainDof* = 8
const DomainControlHz* = 200'u32
const ROS_BRIDGE_INACTIVE* = 0'i32
const ROS_BRIDGE_ROS1_TO_ROS2* = 1'i32
const ROS_BRIDGE_ROS2_TO_ROS1* = 2'i32
const ROS_BRIDGE_BIDIRECTIONAL* = 3'i32
const ROS_QOS_RELIABLE* = 1'i32
const ROS_QOS_BEST_EFFORT* = 2'i32
const ROS_TF_STATIC* = 1'i32
const ROS_TF_DYNAMIC* = 0'i32

proc wrosReadI32Le(b: openArray[byte], off: int): int32 =
  let u = uint32(b[off]) or (uint32(b[off + 1]) shl 8) or (uint32(b[off + 2]) shl 16) or (uint32(b[off + 3]) shl 24)
  cast[int32](u)

proc wrosWriteI32Le(b: var openArray[byte], off: int, v: int32) =
  let u = cast[uint32](v)
  b[off] = uint8(u and 0xff'u32); b[off + 1] = uint8((u shr 8) and 0xff'u32)
  b[off + 2] = uint8((u shr 16) and 0xff'u32); b[off + 3] = uint8((u shr 24) and 0xff'u32)

type
  RosBridgeRouteModeCmd* = object
    bridgeDirCode*: int32
    qosReliability*: int32
    latchDurability*: int32
    queueDepth*: int32
    bridgeChannelId*: int32
  RosTf2TransformFrameCmd* = object
    tfStaticBit*: int32
    quatXMilli*: int32
    quatYMilli*: int32
    quatZMilli*: int32
    quatWMilli*: int32
  RosRelayTopicCmd* = object
    topicHashMod*: int32
    payloadCapBytes*: int32
    bigEndianBit*: int32
    rmwWrapBit*: int32
    throttleHz*: int32
  RosBridgeTelemetry* = object
    bridgeDirCode*: int32
    txMsgCount*: int32
    dropCount*: int32
    transcodeLatUs*: int32
    clockSkewUs*: int32
  RosBridgeLifecycleClient* = object
    client*: RobotClient
    nextSeq*: uint64
  RosTf2TransformClient* = object
    client*: RobotClient
    nextSeq*: uint64
  RosRelayChannelClient* = object
    client*: RobotClient
    nextSeq*: uint64
  RosBridgeTelemetryClient* = object
    client*: RobotClient
    nextSeq*: uint64
  MujocoDriverResult* = object
    remoteStatus*: uint64
    bodyLen*: uint64
    echoedSeq*: uint64

proc sampleRosBridgeRouteModeCmd*(): RosBridgeRouteModeCmd =
  result.bridgeDirCode = 3'i32
  result.qosReliability = 1'i32
  result.latchDurability = 1'i32
  result.queueDepth = 16'i32
  result.bridgeChannelId = 1'i32

proc validate*(r: RosBridgeRouteModeCmd): bool =
  if r.bridgeDirCode < 0'i32 or r.bridgeDirCode > 3'i32: return false
  if r.qosReliability < 1'i32 or r.qosReliability > 2'i32: return false
  if r.latchDurability < 0'i32 or r.latchDurability > 2'i32: return false
  if r.queueDepth < 1'i32 or r.queueDepth > 1024'i32: return false
  if r.bridgeChannelId < 1'i32 or r.bridgeChannelId > 4096'i32: return false
  true

proc encode*(r: RosBridgeRouteModeCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464998657'i32)
  wrosWriteI32Le(outBuf, 4, r.bridgeDirCode)
  wrosWriteI32Le(outBuf, 8, r.qosReliability)
  wrosWriteI32Le(outBuf, 12, r.latchDurability)
  wrosWriteI32Le(outBuf, 16, r.queueDepth)
  wrosWriteI32Le(outBuf, 20, r.bridgeChannelId)
  24

proc decodeRosBridgeRouteModeCmd*(data: openArray[byte], recOut: var RosBridgeRouteModeCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464998657'i32: return false
  recOut.bridgeDirCode = wrosReadI32Le(data, 4)
  recOut.qosReliability = wrosReadI32Le(data, 8)
  recOut.latchDurability = wrosReadI32Le(data, 12)
  recOut.queueDepth = wrosReadI32Le(data, 16)
  recOut.bridgeChannelId = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleRosTf2TransformFrameCmd*(): RosTf2TransformFrameCmd =
  result.tfStaticBit = 0'i32
  result.quatXMilli = 0'i32
  result.quatYMilli = 0'i32
  result.quatZMilli = 707'i32
  result.quatWMilli = 707'i32

proc validate*(r: RosTf2TransformFrameCmd): bool =
  if r.tfStaticBit < 0'i32 or r.tfStaticBit > 1'i32: return false
  if r.quatXMilli < -1000'i32 or r.quatXMilli > 1000'i32: return false
  if r.quatYMilli < -1000'i32 or r.quatYMilli > 1000'i32: return false
  if r.quatZMilli < -1000'i32 or r.quatZMilli > 1000'i32: return false
  if r.quatWMilli < -1000'i32 or r.quatWMilli > 1000'i32: return false
  true

proc encode*(r: RosTf2TransformFrameCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464998658'i32)
  wrosWriteI32Le(outBuf, 4, r.tfStaticBit)
  wrosWriteI32Le(outBuf, 8, r.quatXMilli)
  wrosWriteI32Le(outBuf, 12, r.quatYMilli)
  wrosWriteI32Le(outBuf, 16, r.quatZMilli)
  wrosWriteI32Le(outBuf, 20, r.quatWMilli)
  24

proc decodeRosTf2TransformFrameCmd*(data: openArray[byte], recOut: var RosTf2TransformFrameCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464998658'i32: return false
  recOut.tfStaticBit = wrosReadI32Le(data, 4)
  recOut.quatXMilli = wrosReadI32Le(data, 8)
  recOut.quatYMilli = wrosReadI32Le(data, 12)
  recOut.quatZMilli = wrosReadI32Le(data, 16)
  recOut.quatWMilli = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleRosRelayTopicCmd*(): RosRelayTopicCmd =
  result.topicHashMod = 1042'i32
  result.payloadCapBytes = 512'i32
  result.bigEndianBit = 0'i32
  result.rmwWrapBit = 1'i32
  result.throttleHz = 50'i32

proc validate*(r: RosRelayTopicCmd): bool =
  if r.topicHashMod < 1'i32 or r.topicHashMod > 999999'i32: return false
  if r.payloadCapBytes < 8'i32 or r.payloadCapBytes > 65536'i32: return false
  if r.bigEndianBit < 0'i32 or r.bigEndianBit > 1'i32: return false
  if r.rmwWrapBit < 0'i32 or r.rmwWrapBit > 1'i32: return false
  if r.throttleHz < 1'i32 or r.throttleHz > 1000'i32: return false
  true

proc encode*(r: RosRelayTopicCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464998659'i32)
  wrosWriteI32Le(outBuf, 4, r.topicHashMod)
  wrosWriteI32Le(outBuf, 8, r.payloadCapBytes)
  wrosWriteI32Le(outBuf, 12, r.bigEndianBit)
  wrosWriteI32Le(outBuf, 16, r.rmwWrapBit)
  wrosWriteI32Le(outBuf, 20, r.throttleHz)
  24

proc decodeRosRelayTopicCmd*(data: openArray[byte], recOut: var RosRelayTopicCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464998659'i32: return false
  recOut.topicHashMod = wrosReadI32Le(data, 4)
  recOut.payloadCapBytes = wrosReadI32Le(data, 8)
  recOut.bigEndianBit = wrosReadI32Le(data, 12)
  recOut.rmwWrapBit = wrosReadI32Le(data, 16)
  recOut.throttleHz = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleRosBridgeTelemetry*(): RosBridgeTelemetry =
  result.bridgeDirCode = 3'i32
  result.txMsgCount = 1024'i32
  result.dropCount = 0'i32
  result.transcodeLatUs = 18'i32
  result.clockSkewUs = 4'i32

proc validate*(r: RosBridgeTelemetry): bool =
  if r.bridgeDirCode < 0'i32 or r.bridgeDirCode > 3'i32: return false
  if r.txMsgCount < 0'i32 or r.txMsgCount > 10000000'i32: return false
  if r.dropCount < 0'i32 or r.dropCount > 100000'i32: return false
  if r.transcodeLatUs < 1'i32 or r.transcodeLatUs > 50000'i32: return false
  if r.clockSkewUs < -100000'i32 or r.clockSkewUs > 100000'i32: return false
  true

proc encode*(r: RosBridgeTelemetry, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464998660'i32)
  wrosWriteI32Le(outBuf, 4, r.bridgeDirCode)
  wrosWriteI32Le(outBuf, 8, r.txMsgCount)
  wrosWriteI32Le(outBuf, 12, r.dropCount)
  wrosWriteI32Le(outBuf, 16, r.transcodeLatUs)
  wrosWriteI32Le(outBuf, 20, r.clockSkewUs)
  24

proc decodeRosBridgeTelemetry*(data: openArray[byte], recOut: var RosBridgeTelemetry): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464998660'i32: return false
  recOut.bridgeDirCode = wrosReadI32Le(data, 4)
  recOut.txMsgCount = wrosReadI32Le(data, 8)
  recOut.dropCount = wrosReadI32Le(data, 12)
  recOut.transcodeLatUs = wrosReadI32Le(data, 16)
  recOut.clockSkewUs = wrosReadI32Le(data, 20)
  recOut.validate()

proc initRosBridgeLifecycleClient*(client: RobotClient): RosBridgeLifecycleClient =
  RosBridgeLifecycleClient(client: client, nextSeq: 1'u64)

proc configureBridgeDirection*(s: var RosBridgeLifecycleClient, cmd: RosBridgeRouteModeCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initRosTf2TransformClient*(client: RobotClient): RosTf2TransformClient =
  RosTf2TransformClient(client: client, nextSeq: 1'u64)

proc broadcastTransformQuaternion*(s: var RosTf2TransformClient, cmd: RosTf2TransformFrameCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initRosRelayChannelClient*(client: RobotClient): RosRelayChannelClient =
  RosRelayChannelClient(client: client, nextSeq: 1'u64)

proc transcodeAndRelayTopic*(s: var RosRelayChannelClient, cmd: RosRelayTopicCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initRosBridgeTelemetryClient*(client: RobotClient): RosBridgeTelemetryClient =
  RosBridgeTelemetryClient(client: client, nextSeq: 1'u64)

proc decodeBridgeHealth*(s: var RosBridgeTelemetryClient, cmd: RosBridgeTelemetry, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitFeedbackSeq(seq, wire, dst, writtenOut)

const NativeMethodChunks = [
  ",BridgeFactory::create_bridge,BridgeFactory::convert_ros1_to_ros2,BridgeFactory::convert_ros2_to_ros1,TransformBroadcaster::sendTransform,StaticTransformBroadcaster::sendTransform,BufferCore::lookupTransform,Quaternion::normalize,Quaternion::toMatrix,Header::stampNow,Header::setFrameId,Odometry::getPose,BridgeStats::getDroppedCount,BufferCore::canTransform,TransformBroadcaster::sendTransforms,Quaternion::fromRPY,BridgeFactory::destroy_bridge,",
]
const NativeGroupChunks = [
  ",geometry_msgs,tf2_msgs,sensor_msgs,ros1_bridge,",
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
