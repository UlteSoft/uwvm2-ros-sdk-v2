# Complete yaskawa Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.
import wros_platform_obs

const ExtensionModule* = "uwvm_ros_v2.platform_extension.yaskawa.v1"
const DefaultVersion* = 512'u32
const DefaultProfileId* = 2733954916'u32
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

const PROFILE_MOTOROS2_0_2_0* = 2733954916'u32
const WIRE_TYPE_MOTOROS2_INTERFACES_ERRORINFO* = 1'u32
const CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_READY* = 0'i32
const CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_UNSPECIFIED* = 1'i32
const CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_ALARM* = 2'i32
const CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_HOLD* = 4'i32
const CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_SUCCESS* = 0'i32
const CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_BUSY* = 1'i32
const CONST_MOTOROS2_INTERFACES_MSG_ERRORINFO_ERR_NOT_IN_REMOTE* = 1027'i32
const CONST_MOTOROS2_INTERFACES_SRV_STARTTRAJMODE_RESULT_OK* = 0'i32
const CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_ESTOP* = 8'i32
const CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_SERVO_OFF* = 16'i32
const CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_INVALID_DATA* = 2'i32
const CONST_MOTOROS2_INTERFACES_MSG_ERRORINFO_ERR_INVALID_FRAME* = 1028'i32
const CONST_MOTOROS2_INTERFACES_SRV_STARTTRAJMODE_RESULT_NOT_READY* = 1'i32

const OfficialRecordChunks = [
  ",motoros2_interfaces/ErrorInfo,motoros2_interfaces/msg/ErrorInfo,motoros2_interfaces/msg/MotionReady,motoros2_interfaces/msg/QueueResultEnum,motoros2_interfaces/srv/StartTrajMode_Request,motoros2_interfaces/srv/StartTrajMode_Response,motoros2_interfaces/srv/StopTrajMode_Request,motoros2_interfaces/srv/StopTrajMode_Response,motoros2_interfaces/srv/ReadSingleIO_Request,motoros2_interfaces/srv/ReadSingleIO_Response,motoros2_interfaces/srv/WriteSingleIO_Request,motoros2_interfaces/srv/WriteSingleIO_Response,motoros2_interfaces/srv/ResetError_Request,motoros2_interfaces/srv/ResetError_Response,motoros2_interfaces/msg/LogItem,motoros2_interfaces/srv/StartPointQueueMode_Request,motoros2_interfaces/srv/StartPointQueueMode_Response,motoros2_interfaces/srv/SelectTool_Request,motoros2_interfaces/srv/SelectTool_Response,",
]
const RouteChunks = [
  ",/yaskawa/read,/yaskawa/publish,/yaskawa/call,",
]
const FeedbackRouteChunks = [
  ",/yaskawa/read,",
]
const CommandRouteChunks = [
  ",/yaskawa/publish,/yaskawa/call,",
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
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.yaskawa.v1"), import_name("version"))) extern uint32_t uwrosv2_nim_plat_yaskawa_version(void);""".}
proc rawVersionImpl(): uint32 {.importc: "uwrosv2_nim_plat_yaskawa_version", cdecl.}
proc rawVersion*(): uint32 {.cdecl.} = rawVersionImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.yaskawa.v1"), import_name("profile"))) extern uint32_t uwrosv2_nim_plat_yaskawa_profile(void);""".}
proc rawProfileImpl(): uint32 {.importc: "uwrosv2_nim_plat_yaskawa_profile", cdecl.}
proc rawProfile*(): uint32 {.cdecl.} = rawProfileImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.yaskawa.v1"), import_name("wire.encode"))) extern uint32_t uwrosv2_nim_plat_yaskawa_wire_encode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawEncodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_yaskawa_wire_encode", cdecl.}
proc rawEncode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawEncodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.yaskawa.v1"), import_name("wire.decode"))) extern uint32_t uwrosv2_nim_plat_yaskawa_wire_decode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawDecodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_yaskawa_wire_decode", cdecl.}
proc rawDecode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawDecodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.yaskawa.v1"), import_name("feedback.submit"))) extern uint32_t uwrosv2_nim_plat_yaskawa_feedback_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_yaskawa_feedback_submit", cdecl.}
proc rawFeedbackSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.yaskawa.v1"), import_name("feedback.take"))) extern uint32_t uwrosv2_nim_plat_yaskawa_feedback_take(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackTakeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_yaskawa_feedback_take", cdecl.}
proc rawFeedbackTake*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackTakeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.yaskawa.v1"), import_name("command.submit"))) extern uint32_t uwrosv2_nim_plat_yaskawa_command_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_yaskawa_command_submit", cdecl.}
proc rawCommandSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.yaskawa.v1"), import_name("command.result"))) extern uint32_t uwrosv2_nim_plat_yaskawa_command_result(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandResultImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_yaskawa_command_result", cdecl.}
proc rawCommandResult*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandResultImpl(a0, a1, a2, a3, a4, a5, a6)

type
  ObservationRecord* = object
    wire: array[2048, byte]
    positions: array[4, int]
    wireSize: int
    number*: uint32
    sub_code*: int32
    datetime_sec*: int32
    datetime_nanosec*: uint32
  RobotClient* = object
    memoryIndex*: uint32
    capability*: uint64

proc sampleObservation*(): ObservationRecord =
  result.number = uint32(1027)
  result.sub_code = int32(-2)
  result.datetime_sec = int32(-1)
  result.datetime_nanosec = uint32(1000)

proc decodeObservation*(data: openArray[byte], recOut: var ObservationRecord): bool =
  if data.len > recOut.wire.len: return false
  recOut.wireSize = data.len
  for i in 0 ..< data.len: recOut.wire[i] = data[i]
  var v_number: uint32
  if not read_number(data, v_number, addr recOut.positions[0]): return false
  recOut.number = v_number
  var v_sub_code: int32
  if not read_sub_code(data, v_sub_code, addr recOut.positions[1]): return false
  recOut.sub_code = v_sub_code
  var v_datetime_sec: int32
  if not read_datetime_sec(data, v_datetime_sec, addr recOut.positions[2]): return false
  recOut.datetime_sec = v_datetime_sec
  var v_datetime_nanosec: uint32
  if not read_datetime_nanosec(data, v_datetime_nanosec, addr recOut.positions[3]): return false
  recOut.datetime_nanosec = v_datetime_nanosec
  return true

proc encodeObservation*(rec: ObservationRecord, outBuf: var openArray[byte]): int =
  let size = if rec.wireSize == 0: sampleFrame.len else: rec.wireSize
  if outBuf.len < size: return 0
  for i in 0 ..< size: outBuf[i] = if rec.wireSize == 0: sampleFrame[i] else: rec.wire[i]
  let at0 = if rec.wireSize == 0: 4 else: rec.positions[0]
  let u_number = uint64(rec.number)
  outBuf[at0 + 0] = uint8((u_number shr 0) and 0xff'u64)
  outBuf[at0 + 1] = uint8((u_number shr 8) and 0xff'u64)
  outBuf[at0 + 2] = uint8((u_number shr 16) and 0xff'u64)
  outBuf[at0 + 3] = uint8((u_number shr 24) and 0xff'u64)
  if outBuf[1] == 0:
    for k in 0 ..< 2: swap(outBuf[at0+k], outBuf[at0+3-k])
  let at1 = if rec.wireSize == 0: 20 else: rec.positions[1]
  let u_sub_code = uint64(cast[uint32](rec.sub_code))
  outBuf[at1 + 0] = uint8((u_sub_code shr 0) and 0xff'u64)
  outBuf[at1 + 1] = uint8((u_sub_code shr 8) and 0xff'u64)
  outBuf[at1 + 2] = uint8((u_sub_code shr 16) and 0xff'u64)
  outBuf[at1 + 3] = uint8((u_sub_code shr 24) and 0xff'u64)
  if outBuf[1] == 0:
    for k in 0 ..< 2: swap(outBuf[at1+k], outBuf[at1+3-k])
  let at2 = if rec.wireSize == 0: 24 else: rec.positions[2]
  let u_datetime_sec = uint64(cast[uint32](rec.datetime_sec))
  outBuf[at2 + 0] = uint8((u_datetime_sec shr 0) and 0xff'u64)
  outBuf[at2 + 1] = uint8((u_datetime_sec shr 8) and 0xff'u64)
  outBuf[at2 + 2] = uint8((u_datetime_sec shr 16) and 0xff'u64)
  outBuf[at2 + 3] = uint8((u_datetime_sec shr 24) and 0xff'u64)
  if outBuf[1] == 0:
    for k in 0 ..< 2: swap(outBuf[at2+k], outBuf[at2+3-k])
  let at3 = if rec.wireSize == 0: 28 else: rec.positions[3]
  let u_datetime_nanosec = uint64(rec.datetime_nanosec)
  outBuf[at3 + 0] = uint8((u_datetime_nanosec shr 0) and 0xff'u64)
  outBuf[at3 + 1] = uint8((u_datetime_nanosec shr 8) and 0xff'u64)
  outBuf[at3 + 2] = uint8((u_datetime_nanosec shr 16) and 0xff'u64)
  outBuf[at3 + 3] = uint8((u_datetime_nanosec shr 24) and 0xff'u64)
  if outBuf[1] == 0:
    for k in 0 ..< 2: swap(outBuf[at3+k], outBuf[at3+3-k])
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
const DomainControlHz* = 250'u32
const MOTOROS2_READY_CODE* = 0'i32
const MOTOROS2_SERVOS_ON* = 1'i32
const MOTOROS2_TRAJ_ACTIVE* = 1'i32
const MOTOROS2_TRAJ_ABORT* = 2'i32
const MOTOROS2_ERR_NOT_READY* = 1027'i32
const MOTOROS2_IO_INPUT* = 0'i32
const MOTOROS2_IO_OUTPUT* = 1'i32
const MOTOROS2_GROUP_R1* = 0'i32

proc wrosReadI32Le(b: openArray[byte], off: int): int32 =
  let u = uint32(b[off]) or (uint32(b[off + 1]) shl 8) or (uint32(b[off + 2]) shl 16) or (uint32(b[off + 3]) shl 24)
  cast[int32](u)

proc wrosWriteI32Le(b: var openArray[byte], off: int, v: int32) =
  let u = cast[uint32](v)
  b[off] = uint8(u and 0xff'u32); b[off + 1] = uint8((u shr 8) and 0xff'u32)
  b[off + 2] = uint8((u shr 16) and 0xff'u32); b[off + 3] = uint8((u shr 24) and 0xff'u32)

type
  MotoRos2TrajModeCmd* = object
    trajModeOp*: int32
    servoEnableBit*: int32
    motionGroupIdx*: int32
    clearAlarmBit*: int32
    watchdogMs*: int32
  MotoRos2JointTrajPtCmd* = object
    groupIdx*: int32
    jointIdx*: int32
    posMrad*: int32
    velMradS*: int32
    timeFromStartMs*: int32
  MotoRos2SingleIoCmd* = object
    ioWriteBit*: int32
    ioAddress*: int32
    ioByteVal*: int32
    groupIoWidth*: int32
    registerVal*: int32
  MotoRos2ControllerTelemetry* = object
    motionReadyBit*: int32
    errorCode*: int32
    servosOnBit*: int32
    measQMrad*: int32
    teachPendantMode*: int32
  MotoRos2ServoModeClient* = object
    client*: RobotClient
    nextSeq*: uint64
  MotoRos2TrajQueueClient* = object
    client*: RobotClient
    nextSeq*: uint64
  MotoRos2IoRegisterClient* = object
    client*: RobotClient
    nextSeq*: uint64
  MotoRos2StatusTelemetryClient* = object
    client*: RobotClient
    nextSeq*: uint64
  MujocoDriverResult* = object
    remoteStatus*: uint64
    bodyLen*: uint64
    echoedSeq*: uint64

proc sampleMotoRos2TrajModeCmd*(): MotoRos2TrajModeCmd =
  result.trajModeOp = 1'i32
  result.servoEnableBit = 1'i32
  result.motionGroupIdx = 0'i32
  result.clearAlarmBit = 1'i32
  result.watchdogMs = 100'i32

proc validate*(r: MotoRos2TrajModeCmd): bool =
  if r.trajModeOp < 0'i32 or r.trajModeOp > 3'i32: return false
  if r.servoEnableBit < 0'i32 or r.servoEnableBit > 1'i32: return false
  if r.motionGroupIdx < 0'i32 or r.motionGroupIdx > 3'i32: return false
  if r.clearAlarmBit < 0'i32 or r.clearAlarmBit > 1'i32: return false
  if r.watchdogMs < 10'i32 or r.watchdogMs > 5000'i32: return false
  true

proc encode*(r: MotoRos2TrajModeCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1465000961'i32)
  wrosWriteI32Le(outBuf, 4, r.trajModeOp)
  wrosWriteI32Le(outBuf, 8, r.servoEnableBit)
  wrosWriteI32Le(outBuf, 12, r.motionGroupIdx)
  wrosWriteI32Le(outBuf, 16, r.clearAlarmBit)
  wrosWriteI32Le(outBuf, 20, r.watchdogMs)
  24

proc decodeMotoRos2TrajModeCmd*(data: openArray[byte], recOut: var MotoRos2TrajModeCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1465000961'i32: return false
  recOut.trajModeOp = wrosReadI32Le(data, 4)
  recOut.servoEnableBit = wrosReadI32Le(data, 8)
  recOut.motionGroupIdx = wrosReadI32Le(data, 12)
  recOut.clearAlarmBit = wrosReadI32Le(data, 16)
  recOut.watchdogMs = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleMotoRos2JointTrajPtCmd*(): MotoRos2JointTrajPtCmd =
  result.groupIdx = 0'i32
  result.jointIdx = 2'i32
  result.posMrad = 523'i32
  result.velMradS = 800'i32
  result.timeFromStartMs = 40'i32

proc validate*(r: MotoRos2JointTrajPtCmd): bool =
  if r.groupIdx < 0'i32 or r.groupIdx > 3'i32: return false
  if r.jointIdx < 0'i32 or r.jointIdx > 5'i32: return false
  if r.posMrad < -3142'i32 or r.posMrad > 3142'i32: return false
  if r.velMradS < -4000'i32 or r.velMradS > 4000'i32: return false
  if r.timeFromStartMs < 4'i32 or r.timeFromStartMs > 30000'i32: return false
  true

proc encode*(r: MotoRos2JointTrajPtCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1465000962'i32)
  wrosWriteI32Le(outBuf, 4, r.groupIdx)
  wrosWriteI32Le(outBuf, 8, r.jointIdx)
  wrosWriteI32Le(outBuf, 12, r.posMrad)
  wrosWriteI32Le(outBuf, 16, r.velMradS)
  wrosWriteI32Le(outBuf, 20, r.timeFromStartMs)
  24

proc decodeMotoRos2JointTrajPtCmd*(data: openArray[byte], recOut: var MotoRos2JointTrajPtCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1465000962'i32: return false
  recOut.groupIdx = wrosReadI32Le(data, 4)
  recOut.jointIdx = wrosReadI32Le(data, 8)
  recOut.posMrad = wrosReadI32Le(data, 12)
  recOut.velMradS = wrosReadI32Le(data, 16)
  recOut.timeFromStartMs = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleMotoRos2SingleIoCmd*(): MotoRos2SingleIoCmd =
  result.ioWriteBit = 1'i32
  result.ioAddress = 1001'i32
  result.ioByteVal = 1'i32
  result.groupIoWidth = 8'i32
  result.registerVal = 42'i32

proc validate*(r: MotoRos2SingleIoCmd): bool =
  if r.ioWriteBit < 0'i32 or r.ioWriteBit > 1'i32: return false
  if r.ioAddress < 1'i32 or r.ioAddress > 4096'i32: return false
  if r.ioByteVal < 0'i32 or r.ioByteVal > 255'i32: return false
  if r.groupIoWidth < 1'i32 or r.groupIoWidth > 16'i32: return false
  if r.registerVal < 0'i32 or r.registerVal > 65535'i32: return false
  true

proc encode*(r: MotoRos2SingleIoCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1465000963'i32)
  wrosWriteI32Le(outBuf, 4, r.ioWriteBit)
  wrosWriteI32Le(outBuf, 8, r.ioAddress)
  wrosWriteI32Le(outBuf, 12, r.ioByteVal)
  wrosWriteI32Le(outBuf, 16, r.groupIoWidth)
  wrosWriteI32Le(outBuf, 20, r.registerVal)
  24

proc decodeMotoRos2SingleIoCmd*(data: openArray[byte], recOut: var MotoRos2SingleIoCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1465000963'i32: return false
  recOut.ioWriteBit = wrosReadI32Le(data, 4)
  recOut.ioAddress = wrosReadI32Le(data, 8)
  recOut.ioByteVal = wrosReadI32Le(data, 12)
  recOut.groupIoWidth = wrosReadI32Le(data, 16)
  recOut.registerVal = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleMotoRos2ControllerTelemetry*(): MotoRos2ControllerTelemetry =
  result.motionReadyBit = 1'i32
  result.errorCode = 1027'i32
  result.servosOnBit = 1'i32
  result.measQMrad = 522'i32
  result.teachPendantMode = 2'i32

proc validate*(r: MotoRos2ControllerTelemetry): bool =
  if r.motionReadyBit < 0'i32 or r.motionReadyBit > 1'i32: return false
  if r.errorCode < 0'i32 or r.errorCode > 9999'i32: return false
  if r.servosOnBit < 0'i32 or r.servosOnBit > 1'i32: return false
  if r.measQMrad < -3142'i32 or r.measQMrad > 3142'i32: return false
  if r.teachPendantMode < 0'i32 or r.teachPendantMode > 2'i32: return false
  true

proc encode*(r: MotoRos2ControllerTelemetry, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1465000964'i32)
  wrosWriteI32Le(outBuf, 4, r.motionReadyBit)
  wrosWriteI32Le(outBuf, 8, r.errorCode)
  wrosWriteI32Le(outBuf, 12, r.servosOnBit)
  wrosWriteI32Le(outBuf, 16, r.measQMrad)
  wrosWriteI32Le(outBuf, 20, r.teachPendantMode)
  24

proc decodeMotoRos2ControllerTelemetry*(data: openArray[byte], recOut: var MotoRos2ControllerTelemetry): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1465000964'i32: return false
  recOut.motionReadyBit = wrosReadI32Le(data, 4)
  recOut.errorCode = wrosReadI32Le(data, 8)
  recOut.servosOnBit = wrosReadI32Le(data, 12)
  recOut.measQMrad = wrosReadI32Le(data, 16)
  recOut.teachPendantMode = wrosReadI32Le(data, 20)
  recOut.validate()

proc initMotoRos2ServoModeClient*(client: RobotClient): MotoRos2ServoModeClient =
  MotoRos2ServoModeClient(client: client, nextSeq: 1'u64)

proc startTrajectoryMode*(s: var MotoRos2ServoModeClient, cmd: MotoRos2TrajModeCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initMotoRos2TrajQueueClient*(client: RobotClient): MotoRos2TrajQueueClient =
  MotoRos2TrajQueueClient(client: client, nextSeq: 1'u64)

proc sendJointTrajectoryPoint*(s: var MotoRos2TrajQueueClient, cmd: MotoRos2JointTrajPtCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initMotoRos2IoRegisterClient*(client: RobotClient): MotoRos2IoRegisterClient =
  MotoRos2IoRegisterClient(client: client, nextSeq: 1'u64)

proc writeSingleIoAddress*(s: var MotoRos2IoRegisterClient, cmd: MotoRos2SingleIoCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initMotoRos2StatusTelemetryClient*(client: RobotClient): MotoRos2StatusTelemetryClient =
  MotoRos2StatusTelemetryClient(client: client, nextSeq: 1'u64)

proc decodeErrorInfoAndStatus*(s: var MotoRos2StatusTelemetryClient, cmd: MotoRos2ControllerTelemetry, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitFeedbackSeq(seq, wire, dst, writtenOut)

const NativeMethodChunks = [
  ",MotoRos2::Init,MotoRos2::StartTrajMode,MotoRos2::StopTrajMode,MotoRos2::ResetError,MotoRos2::StartPointQueueMode,MotoRos2::QueueTrajPoint,MotoRos2::ReadSingleIO,MotoRos2::WriteSingleIO,MotoRos2::ReadGroupIO,MotoRos2::WriteGroupIO,MotoRos2::ReadMRegister,MotoRos2::WriteMRegister,MotoRos2::GetMotionReady,MotoRos2::GetErrorInfo,MotoRos2::SelectTool,MotoRos2::StopPointQueueMode,",
]
const NativeGroupChunks = [
  ",motoros2_interfaces,motoros2_client_interface,",
]
proc hasNativeMethod*(name: string): bool = wrosChunkContains(NativeMethodChunks, name)
proc hasNativeGroup*(name: string): bool = wrosChunkContains(NativeGroupChunks, name)
const MujocoSubmitBytes* = 288
const MujocoResultBytes* = 40
const MujocoStatusOutOfRange* = 13'u64
const MujocoNq* = 7
const MujocoNv* = 7
const MujocoNu* = 0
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
