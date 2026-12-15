# Complete ufactory Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.
import wros_platform_obs

const ExtensionModule* = "uwvm_ros_v2.platform_extension.ufactory.v1"
const DefaultVersion* = 65536'u32
const DefaultProfileId* = 740312003'u32
const HasProfile* = true
const HasRt* = false
const BigEndianCdrFlag* = 1'u64 shl 32
const RmwBufferFlag* = 1'u64 shl 33
const WireTypeCount* = 1
const ProfileCount* = 2
const OfficialRecordCount* = 20
const OfficialConstantCount* = 13
const RouteCount* = 6
const RouteSampleCount* = 6
const FeedbackRouteCount* = 2
const CommandRouteCount* = 4
const RtOpCount* = 0
const NativeMethodCount* = 16

const PROFILE_XARM_ROS2_2_0_0* = 2924500240'u32
const PROFILE_XARM_ROS_1_0_0* = 740312003'u32
const WIRE_TYPE_XARM_MSGS_IOSTATE* = 1'u32
const CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_POS_TRAJ* = 0'i32
const CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_SERVO_J* = 1'i32
const CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_TEACH_J* = 2'i32
const CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_CART_VEL* = 5'i32
const CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_SPORT* = 1'i32
const CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_READY* = 2'i32
const CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_STOP* = 4'i32
const CONST_XARM_MSGS_MSG_IOSTATE_DIGITAL_PORT_COUNT* = 8'i32
const CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_PAUSE* = 3'i32
const CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_SYS_ERROR* = 5'i32
const CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_CART_LINEAR* = 4'i32
const CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_JOG* = 6'i32
const CONST_XARM_MSGS_MSG_IOSTATE_CGPIO_INPUT_COUNT* = 16'i32

const OfficialRecordChunks = [
  ",xarm_msgs/IOState,xarm_msgs/msg/IOState,xarm_msgs/msg/RobotMsg,xarm_msgs/msg/CIOState,xarm_msgs/msg/MoveVelocity,xarm_msgs/srv/MoveJoint_Request,xarm_msgs/srv/MoveJoint_Response,xarm_msgs/srv/MoveCartesian_Request,xarm_msgs/srv/MoveCartesian_Response,xarm_msgs/srv/SetInt16_Request,xarm_msgs/srv/SetInt16_Response,xarm_msgs/srv/GripperMove_Request,xarm_msgs/srv/GripperMove_Response,xarm_msgs/srv/SetDigitalIO_Request,xarm_msgs/srv/SetDigitalIO_Response,xarm_msgs/msg/FtcSnapshot,xarm_msgs/srv/SetFloat32_Request,xarm_msgs/srv/SetFloat32_Response,xarm_msgs/srv/Call_Request,xarm_msgs/srv/Call_Response,",
]
const RouteChunks = [
  ",/ufactory/read,/ufactory/read,/ufactory/call,/ufactory/publish,/ufactory/call,/ufactory/publish,",
]
const FeedbackRouteChunks = [
  ",/ufactory/read,",
]
const CommandRouteChunks = [
  ",/ufactory/call,/ufactory/publish,",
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
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ufactory.v1"), import_name("version"))) extern uint32_t uwrosv2_nim_plat_ufactory_version(void);""".}
proc rawVersionImpl(): uint32 {.importc: "uwrosv2_nim_plat_ufactory_version", cdecl.}
proc rawVersion*(): uint32 {.cdecl.} = rawVersionImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ufactory.v1"), import_name("profile"))) extern uint32_t uwrosv2_nim_plat_ufactory_profile(void);""".}
proc rawProfileImpl(): uint32 {.importc: "uwrosv2_nim_plat_ufactory_profile", cdecl.}
proc rawProfile*(): uint32 {.cdecl.} = rawProfileImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ufactory.v1"), import_name("wire.encode"))) extern uint32_t uwrosv2_nim_plat_ufactory_wire_encode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawEncodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_ufactory_wire_encode", cdecl.}
proc rawEncode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawEncodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ufactory.v1"), import_name("wire.decode"))) extern uint32_t uwrosv2_nim_plat_ufactory_wire_decode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawDecodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_ufactory_wire_decode", cdecl.}
proc rawDecode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawDecodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ufactory.v1"), import_name("feedback.submit"))) extern uint32_t uwrosv2_nim_plat_ufactory_feedback_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_ufactory_feedback_submit", cdecl.}
proc rawFeedbackSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ufactory.v1"), import_name("feedback.take"))) extern uint32_t uwrosv2_nim_plat_ufactory_feedback_take(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackTakeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_ufactory_feedback_take", cdecl.}
proc rawFeedbackTake*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackTakeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ufactory.v1"), import_name("command.submit"))) extern uint32_t uwrosv2_nim_plat_ufactory_command_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_ufactory_command_submit", cdecl.}
proc rawCommandSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.ufactory.v1"), import_name("command.result"))) extern uint32_t uwrosv2_nim_plat_ufactory_command_result(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandResultImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_ufactory_command_result", cdecl.}
proc rawCommandResult*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandResultImpl(a0, a1, a2, a3, a4, a5, a6)

type
  ObservationRecord* = object
    wire: array[16, byte]
    positions: array[4, int]
    wireSize: int
    digital_1*: int32
    digital_2*: int32
    analog_1*: float32
    analog_2*: float32
  RobotClient* = object
    memoryIndex*: uint32
    capability*: uint64

proc sampleObservation*(): ObservationRecord =
  result.digital_1 = int32(1)
  result.digital_2 = int32(0)
  result.analog_1 = 1.25'f32
  result.analog_2 = 3.5'f32

proc decodeObservation*(data: openArray[byte], recOut: var ObservationRecord): bool =
  if data.len > recOut.wire.len: return false
  recOut.wireSize = data.len
  for i in 0 ..< data.len: recOut.wire[i] = data[i]
  var v_digital_1: int32
  if not read_digital_1(data, v_digital_1, addr recOut.positions[0]): return false
  recOut.digital_1 = v_digital_1
  var v_digital_2: int32
  if not read_digital_2(data, v_digital_2, addr recOut.positions[1]): return false
  recOut.digital_2 = v_digital_2
  var v_analog_1: float32
  if not read_analog_1(data, v_analog_1, addr recOut.positions[2]): return false
  recOut.analog_1 = v_analog_1
  var v_analog_2: float32
  if not read_analog_2(data, v_analog_2, addr recOut.positions[3]): return false
  recOut.analog_2 = v_analog_2
  return true

proc encodeObservation*(rec: ObservationRecord, outBuf: var openArray[byte]): int =
  let size = if rec.wireSize == 0: sampleFrame.len else: rec.wireSize
  if outBuf.len < size: return 0
  for i in 0 ..< size: outBuf[i] = if rec.wireSize == 0: sampleFrame[i] else: rec.wire[i]
  let at0 = if rec.wireSize == 0: 0 else: rec.positions[0]
  let u_digital_1 = uint64(cast[uint32](rec.digital_1))
  outBuf[at0 + 0] = uint8((u_digital_1 shr 0) and 0xff'u64)
  outBuf[at0 + 1] = uint8((u_digital_1 shr 8) and 0xff'u64)
  outBuf[at0 + 2] = uint8((u_digital_1 shr 16) and 0xff'u64)
  outBuf[at0 + 3] = uint8((u_digital_1 shr 24) and 0xff'u64)
  let at1 = if rec.wireSize == 0: 4 else: rec.positions[1]
  let u_digital_2 = uint64(cast[uint32](rec.digital_2))
  outBuf[at1 + 0] = uint8((u_digital_2 shr 0) and 0xff'u64)
  outBuf[at1 + 1] = uint8((u_digital_2 shr 8) and 0xff'u64)
  outBuf[at1 + 2] = uint8((u_digital_2 shr 16) and 0xff'u64)
  outBuf[at1 + 3] = uint8((u_digital_2 shr 24) and 0xff'u64)
  let at2 = if rec.wireSize == 0: 8 else: rec.positions[2]
  let u_analog_1 = uint64(cast[uint32](rec.analog_1))
  outBuf[at2 + 0] = uint8((u_analog_1 shr 0) and 0xff'u64)
  outBuf[at2 + 1] = uint8((u_analog_1 shr 8) and 0xff'u64)
  outBuf[at2 + 2] = uint8((u_analog_1 shr 16) and 0xff'u64)
  outBuf[at2 + 3] = uint8((u_analog_1 shr 24) and 0xff'u64)
  let at3 = if rec.wireSize == 0: 12 else: rec.positions[3]
  let u_analog_2 = uint64(cast[uint32](rec.analog_2))
  outBuf[at3 + 0] = uint8((u_analog_2 shr 0) and 0xff'u64)
  outBuf[at3 + 1] = uint8((u_analog_2 shr 8) and 0xff'u64)
  outBuf[at3 + 2] = uint8((u_analog_2 shr 16) and 0xff'u64)
  outBuf[at3 + 3] = uint8((u_analog_2 shr 24) and 0xff'u64)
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
  var raw: array[16, byte]
  let n = encodeObservation(rec, raw)
  if n <= 0: return 22'u32
  c.encodeWire(typeId, bigEndian, raw[0 ..< n], dst, writtenOut)

const DomainDof* = 7
const DomainControlHz* = 250'u32
const XARM_MODE_POS_TRAJ* = 0'i32
const XARM_MODE_SERVO_J* = 1'i32
const XARM_MODE_JOINT_TEACH* = 2'i32
const XARM_MODE_CART_VEL* = 5'i32
const XARM_STATE_SPORT* = 1'i32
const XARM_STATE_READY* = 2'i32
const XARM_STATE_STOP* = 4'i32
const XARM_ERR_NONE* = 0'i32

proc wrosReadI32Le(b: openArray[byte], off: int): int32 =
  let u = uint32(b[off]) or (uint32(b[off + 1]) shl 8) or (uint32(b[off + 2]) shl 16) or (uint32(b[off + 3]) shl 24)
  cast[int32](u)

proc wrosWriteI32Le(b: var openArray[byte], off: int, v: int32) =
  let u = cast[uint32](v)
  b[off] = uint8(u and 0xff'u32); b[off + 1] = uint8((u shr 8) and 0xff'u32)
  b[off + 2] = uint8((u shr 16) and 0xff'u32); b[off + 3] = uint8((u shr 24) and 0xff'u32)

type
  XArmAxisStateModeCmd* = object
    motionEnableBit*: int32
    ctrlModeCode*: int32
    robotStateReq*: int32
    cleanErrorBit*: int32
    axisDofCnt*: int32
  XArmServoJointCmd* = object
    servoStreamBit*: int32
    axisIndex*: int32
    angleMdeg*: int32
    speedMdegS*: int32
    accMdegS2*: int32
  XArmGripperIoCmd* = object
    gripperEnableBit*: int32
    gripperPosTicks*: int32
    gripperSpeedTicks*: int32
    tgpioDoMask*: int32
    cgpioDoMask*: int32
  XArmRealtimeTelemetry* = object
    errCode*: int32
    warnCode*: int32
    digitalIoWord*: int32
    measQMdeg*: int32
    collisionSens*: int32
  XArmMotionStateClient* = object
    client*: RobotClient
    nextSeq*: uint64
  XArmServoMotionClient* = object
    client*: RobotClient
    nextSeq*: uint64
  XArmGripperCioClient* = object
    client*: RobotClient
    nextSeq*: uint64
  XArmRealtimeTelemetryClient* = object
    client*: RobotClient
    nextSeq*: uint64
  MujocoDriverResult* = object
    remoteStatus*: uint64
    bodyLen*: uint64
    echoedSeq*: uint64

proc sampleXArmAxisStateModeCmd*(): XArmAxisStateModeCmd =
  result.motionEnableBit = 1'i32
  result.ctrlModeCode = 1'i32
  result.robotStateReq = 0'i32
  result.cleanErrorBit = 1'i32
  result.axisDofCnt = 7'i32

proc validate*(r: XArmAxisStateModeCmd): bool =
  if r.motionEnableBit < 0'i32 or r.motionEnableBit > 1'i32: return false
  if r.ctrlModeCode < 0'i32 or r.ctrlModeCode > 7'i32: return false
  if r.robotStateReq < 0'i32 or r.robotStateReq > 5'i32: return false
  if r.cleanErrorBit < 0'i32 or r.cleanErrorBit > 1'i32: return false
  if r.axisDofCnt < 5'i32 or r.axisDofCnt > 7'i32: return false
  true

proc encode*(r: XArmAxisStateModeCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464999937'i32)
  wrosWriteI32Le(outBuf, 4, r.motionEnableBit)
  wrosWriteI32Le(outBuf, 8, r.ctrlModeCode)
  wrosWriteI32Le(outBuf, 12, r.robotStateReq)
  wrosWriteI32Le(outBuf, 16, r.cleanErrorBit)
  wrosWriteI32Le(outBuf, 20, r.axisDofCnt)
  24

proc decodeXArmAxisStateModeCmd*(data: openArray[byte], recOut: var XArmAxisStateModeCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464999937'i32: return false
  recOut.motionEnableBit = wrosReadI32Le(data, 4)
  recOut.ctrlModeCode = wrosReadI32Le(data, 8)
  recOut.robotStateReq = wrosReadI32Le(data, 12)
  recOut.cleanErrorBit = wrosReadI32Le(data, 16)
  recOut.axisDofCnt = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleXArmServoJointCmd*(): XArmServoJointCmd =
  result.servoStreamBit = 1'i32
  result.axisIndex = 2'i32
  result.angleMdeg = 45000'i32
  result.speedMdegS = 30000'i32
  result.accMdegS2 = 60000'i32

proc validate*(r: XArmServoJointCmd): bool =
  if r.servoStreamBit < 0'i32 or r.servoStreamBit > 1'i32: return false
  if r.axisIndex < 0'i32 or r.axisIndex > 6'i32: return false
  if r.angleMdeg < -360000'i32 or r.angleMdeg > 360000'i32: return false
  if r.speedMdegS < 100'i32 or r.speedMdegS > 180000'i32: return false
  if r.accMdegS2 < 100'i32 or r.accMdegS2 > 500000'i32: return false
  true

proc encode*(r: XArmServoJointCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464999938'i32)
  wrosWriteI32Le(outBuf, 4, r.servoStreamBit)
  wrosWriteI32Le(outBuf, 8, r.axisIndex)
  wrosWriteI32Le(outBuf, 12, r.angleMdeg)
  wrosWriteI32Le(outBuf, 16, r.speedMdegS)
  wrosWriteI32Le(outBuf, 20, r.accMdegS2)
  24

proc decodeXArmServoJointCmd*(data: openArray[byte], recOut: var XArmServoJointCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464999938'i32: return false
  recOut.servoStreamBit = wrosReadI32Le(data, 4)
  recOut.axisIndex = wrosReadI32Le(data, 8)
  recOut.angleMdeg = wrosReadI32Le(data, 12)
  recOut.speedMdegS = wrosReadI32Le(data, 16)
  recOut.accMdegS2 = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleXArmGripperIoCmd*(): XArmGripperIoCmd =
  result.gripperEnableBit = 1'i32
  result.gripperPosTicks = 450'i32
  result.gripperSpeedTicks = 1500'i32
  result.tgpioDoMask = 1'i32
  result.cgpioDoMask = 2'i32

proc validate*(r: XArmGripperIoCmd): bool =
  if r.gripperEnableBit < 0'i32 or r.gripperEnableBit > 1'i32: return false
  if r.gripperPosTicks < 0'i32 or r.gripperPosTicks > 850'i32: return false
  if r.gripperSpeedTicks < 100'i32 or r.gripperSpeedTicks > 5000'i32: return false
  if r.tgpioDoMask < 0'i32 or r.tgpioDoMask > 3'i32: return false
  if r.cgpioDoMask < 0'i32 or r.cgpioDoMask > 255'i32: return false
  true

proc encode*(r: XArmGripperIoCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464999939'i32)
  wrosWriteI32Le(outBuf, 4, r.gripperEnableBit)
  wrosWriteI32Le(outBuf, 8, r.gripperPosTicks)
  wrosWriteI32Le(outBuf, 12, r.gripperSpeedTicks)
  wrosWriteI32Le(outBuf, 16, r.tgpioDoMask)
  wrosWriteI32Le(outBuf, 20, r.cgpioDoMask)
  24

proc decodeXArmGripperIoCmd*(data: openArray[byte], recOut: var XArmGripperIoCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464999939'i32: return false
  recOut.gripperEnableBit = wrosReadI32Le(data, 4)
  recOut.gripperPosTicks = wrosReadI32Le(data, 8)
  recOut.gripperSpeedTicks = wrosReadI32Le(data, 12)
  recOut.tgpioDoMask = wrosReadI32Le(data, 16)
  recOut.cgpioDoMask = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleXArmRealtimeTelemetry*(): XArmRealtimeTelemetry =
  result.errCode = 0'i32
  result.warnCode = 0'i32
  result.digitalIoWord = 1'i32
  result.measQMdeg = 44990'i32
  result.collisionSens = 3'i32

proc validate*(r: XArmRealtimeTelemetry): bool =
  if r.errCode < 0'i32 or r.errCode > 255'i32: return false
  if r.warnCode < 0'i32 or r.warnCode > 255'i32: return false
  if r.digitalIoWord < 0'i32 or r.digitalIoWord > 65535'i32: return false
  if r.measQMdeg < -360000'i32 or r.measQMdeg > 360000'i32: return false
  if r.collisionSens < 0'i32 or r.collisionSens > 5'i32: return false
  true

proc encode*(r: XArmRealtimeTelemetry, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464999940'i32)
  wrosWriteI32Le(outBuf, 4, r.errCode)
  wrosWriteI32Le(outBuf, 8, r.warnCode)
  wrosWriteI32Le(outBuf, 12, r.digitalIoWord)
  wrosWriteI32Le(outBuf, 16, r.measQMdeg)
  wrosWriteI32Le(outBuf, 20, r.collisionSens)
  24

proc decodeXArmRealtimeTelemetry*(data: openArray[byte], recOut: var XArmRealtimeTelemetry): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464999940'i32: return false
  recOut.errCode = wrosReadI32Le(data, 4)
  recOut.warnCode = wrosReadI32Le(data, 8)
  recOut.digitalIoWord = wrosReadI32Le(data, 12)
  recOut.measQMdeg = wrosReadI32Le(data, 16)
  recOut.collisionSens = wrosReadI32Le(data, 20)
  recOut.validate()

proc initXArmMotionStateClient*(client: RobotClient): XArmMotionStateClient =
  XArmMotionStateClient(client: client, nextSeq: 1'u64)

proc enableAndConfigureMode*(s: var XArmMotionStateClient, cmd: XArmAxisStateModeCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initXArmServoMotionClient*(client: RobotClient): XArmServoMotionClient =
  XArmServoMotionClient(client: client, nextSeq: 1'u64)

proc sendServoJointSetpoint*(s: var XArmServoMotionClient, cmd: XArmServoJointCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initXArmGripperCioClient*(client: RobotClient): XArmGripperCioClient =
  XArmGripperCioClient(client: client, nextSeq: 1'u64)

proc controlGripperAndGpio*(s: var XArmGripperCioClient, cmd: XArmGripperIoCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initXArmRealtimeTelemetryClient*(client: RobotClient): XArmRealtimeTelemetryClient =
  XArmRealtimeTelemetryClient(client: client, nextSeq: 1'u64)

proc decodeIoAndErrorState*(s: var XArmRealtimeTelemetryClient, cmd: XArmRealtimeTelemetry, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitFeedbackSeq(seq, wire, dst, writtenOut)

const NativeMethodChunks = [
  ",XArmAPI::motion_enable,XArmAPI::set_mode,XArmAPI::set_state,XArmAPI::clean_error,XArmAPI::clean_warn,XArmAPI::set_servo_angle,XArmAPI::set_servo_angle_j,XArmAPI::set_position,XArmAPI::set_servo_cartesian,XArmAPI::set_gripper_enable,XArmAPI::set_gripper_position,XArmAPI::set_tgpio_digital,XArmAPI::set_cgpio_digital,XArmAPI::get_state,XArmAPI::get_err_warn_code,XArmAPI::emergency_stop,",
]
const NativeGroupChunks = [
  ",xarm_msgs,xarm_api,XArmAPI,",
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
