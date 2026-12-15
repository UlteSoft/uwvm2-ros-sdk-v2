# Complete unitree Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.
import wros_platform_obs

const ExtensionModule* = "uwvm_ros_v2.platform_extension.unitree.v1"
const DefaultVersion* = 131072'u32
const DefaultProfileId* = 3146355910'u32
const HasProfile* = true
const HasRt* = false
const BigEndianCdrFlag* = 1'u64 shl 32
const RmwBufferFlag* = 1'u64 shl 33
const WireTypeCount* = 3
const ProfileCount* = 1
const OfficialRecordCount* = 43
const OfficialConstantCount* = 12
const RouteCount* = 3
const RouteSampleCount* = 3
const FeedbackRouteCount* = 1
const CommandRouteCount* = 2
const RtOpCount* = 0
const NativeMethodCount* = 16

const PROFILE_UNITREE_ROS2_2_0_0* = 3146355910'u32
const WIRE_TYPE_UNITREE_GO_BMSSTATE* = 1'u32
const WIRE_TYPE_UNITREE_GO_IMUSTATE* = 2'u32
const WIRE_TYPE_UNITREE_GO_AUXFLOAT32* = 3'u32
const CONST_UNITREE_GO_MSG_LOWSTATE_LOW_STATE_CDR_BYTES* = 1054'i32
const CONST_UNITREE_GO_MSG_BMSSTATE_BMS_STATE_BODY_BYTES* = 44'i32
const CONST_UNITREE_GO_MSG_MOTORSTATE_MOTOR_COUNT* = 20'i32
const CONST_UNITREE_HG_MSG_LOWSTATE_HG_LOW_STATE_CDR_BYTES* = 1987'i32
const CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_DAMP* = 1001'i32
const CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_BALANCE_STAND* = 1002'i32
const CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_STAND_UP* = 1004'i32
const CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_STAND_DOWN* = 1005'i32
const CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_MOVE* = 1008'i32
const CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_SIT* = 1009'i32
const CONST_UNITREE_GO_MSG_LOWSTATE_GO2_MOTOR_COUNT* = 20'i32
const CONST_UNITREE_GO_MSG_BMSSTATE_BMS_CELL_COUNT* = 8'i32

const OfficialRecordChunks = [
  ",unitree_api/msg/Request,unitree_api/msg/RequestHeader,unitree_api/msg/RequestIdentity,unitree_api/msg/RequestLease,unitree_api/msg/RequestPolicy,unitree_api/msg/Response,unitree_api/msg/ResponseHeader,unitree_api/msg/ResponseStatus,unitree_go/msg/AudioData,unitree_go/msg/BmsCmd,unitree_go/msg/BmsState,unitree_go/msg/Error,unitree_go/msg/Go2FrontVideoData,unitree_go/msg/HeightMap,unitree_go/msg/IMUState,unitree_go/msg/InterfaceConfig,unitree_go/msg/LidarState,unitree_go/msg/LowCmd,unitree_go/msg/LowState,unitree_go/msg/MotorCmd,unitree_go/msg/MotorCmds,unitree_go/msg/MotorState,unitree_go/msg/MotorStates,unitree_go/msg/PathPoint,unitree_go/msg/Req,unitree_go/msg/Res,unitree_go/msg/SportModeCmd,unitree_go/msg/SportModeState,unitree_go/msg/TimeSpec,unitree_go/msg/UwbState,unitree_go/msg/UwbSwitch,unitree_go/msg/WirelessController,unitree_hg/msg/BmsCmd,unitree_hg/msg/BmsState,unitree_hg/msg/HandCmd,unitree_hg/msg/HandState,unitree_hg/msg/IMUState,unitree_hg/msg/LowCmd,unitree_hg/msg/LowState,unitree_hg/msg/MainBoardState,unitree_hg/msg/MotorCmd,unitree_hg/msg/MotorState,unitree_hg/msg/PressSensorState,",
]
const RouteChunks = [
  ",/unitree/read,/unitree/call,/unitree/publish,",
]
const FeedbackRouteChunks = [
  ",/unitree/read,",
]
const CommandRouteChunks = [
  ",/unitree/call,/unitree/publish,",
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
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.unitree.v1"), import_name("version"))) extern uint32_t uwrosv2_nim_plat_unitree_version(void);""".}
proc rawVersionImpl(): uint32 {.importc: "uwrosv2_nim_plat_unitree_version", cdecl.}
proc rawVersion*(): uint32 {.cdecl.} = rawVersionImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.unitree.v1"), import_name("profile"))) extern uint32_t uwrosv2_nim_plat_unitree_profile(void);""".}
proc rawProfileImpl(): uint32 {.importc: "uwrosv2_nim_plat_unitree_profile", cdecl.}
proc rawProfile*(): uint32 {.cdecl.} = rawProfileImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.unitree.v1"), import_name("wire.encode"))) extern uint32_t uwrosv2_nim_plat_unitree_wire_encode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawEncodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_unitree_wire_encode", cdecl.}
proc rawEncode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawEncodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.unitree.v1"), import_name("wire.decode"))) extern uint32_t uwrosv2_nim_plat_unitree_wire_decode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawDecodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_unitree_wire_decode", cdecl.}
proc rawDecode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawDecodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.unitree.v1"), import_name("feedback.submit"))) extern uint32_t uwrosv2_nim_plat_unitree_feedback_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_unitree_feedback_submit", cdecl.}
proc rawFeedbackSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.unitree.v1"), import_name("feedback.take"))) extern uint32_t uwrosv2_nim_plat_unitree_feedback_take(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackTakeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_unitree_feedback_take", cdecl.}
proc rawFeedbackTake*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackTakeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.unitree.v1"), import_name("command.submit"))) extern uint32_t uwrosv2_nim_plat_unitree_command_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_unitree_command_submit", cdecl.}
proc rawCommandSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.unitree.v1"), import_name("command.result"))) extern uint32_t uwrosv2_nim_plat_unitree_command_result(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandResultImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_unitree_command_result", cdecl.}
proc rawCommandResult*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandResultImpl(a0, a1, a2, a3, a4, a5, a6)

type
  ObservationRecord* = object
    wire: array[51, byte]
    positions: array[4, int]
    wireSize: int
    soc*: uint8
    current*: int32
    cycle*: uint16
    cell_vol*: uint16
  RobotClient* = object
    memoryIndex*: uint32
    capability*: uint64

proc sampleObservation*(): ObservationRecord =
  result.soc = uint8(85)
  result.current = int32(-1250)
  result.cycle = uint16(42)
  result.cell_vol = uint16(3980)

proc decodeObservation*(data: openArray[byte], recOut: var ObservationRecord): bool =
  if data.len > recOut.wire.len: return false
  recOut.wireSize = data.len
  for i in 0 ..< data.len: recOut.wire[i] = data[i]
  var v_soc: uint8
  if not read_soc(data, v_soc, addr recOut.positions[0]): return false
  recOut.soc = v_soc
  var v_current: int32
  if not read_current(data, v_current, addr recOut.positions[1]): return false
  recOut.current = v_current
  var v_cycle: uint16
  if not read_cycle(data, v_cycle, addr recOut.positions[2]): return false
  recOut.cycle = v_cycle
  var v_cell_vol: uint16
  if not read_cell_vol(data, 1, v_cell_vol, addr recOut.positions[3]): return false
  recOut.cell_vol = v_cell_vol
  return true

proc encodeObservation*(rec: ObservationRecord, outBuf: var openArray[byte]): int =
  let size = if rec.wireSize == 0: sampleFrame.len else: rec.wireSize
  if outBuf.len < size: return 0
  for i in 0 ..< size: outBuf[i] = if rec.wireSize == 0: sampleFrame[i] else: rec.wire[i]
  let at0 = if rec.wireSize == 0: 7 else: rec.positions[0]
  outBuf[at0] = cast[uint8](rec.soc)
  let at1 = if rec.wireSize == 0: 8 else: rec.positions[1]
  let u_current = uint64(cast[uint32](rec.current))
  outBuf[at1 + 0] = uint8((u_current shr 0) and 0xff'u64)
  outBuf[at1 + 1] = uint8((u_current shr 8) and 0xff'u64)
  outBuf[at1 + 2] = uint8((u_current shr 16) and 0xff'u64)
  outBuf[at1 + 3] = uint8((u_current shr 24) and 0xff'u64)
  if outBuf[1] == 0:
    for k in 0 ..< 2: swap(outBuf[at1+k], outBuf[at1+3-k])
  let at2 = if rec.wireSize == 0: 12 else: rec.positions[2]
  let u_cycle = uint64(rec.cycle)
  outBuf[at2 + 0] = uint8((u_cycle shr 0) and 0xff'u64)
  outBuf[at2 + 1] = uint8((u_cycle shr 8) and 0xff'u64)
  if outBuf[1] == 0:
    for k in 0 ..< 1: swap(outBuf[at2+k], outBuf[at2+1-k])
  let at3 = if rec.wireSize == 0: 20 else: rec.positions[3]
  let u_cell_vol = uint64(rec.cell_vol)
  outBuf[at3 + 0] = uint8((u_cell_vol shr 0) and 0xff'u64)
  outBuf[at3 + 1] = uint8((u_cell_vol shr 8) and 0xff'u64)
  if outBuf[1] == 0:
    for k in 0 ..< 1: swap(outBuf[at3+k], outBuf[at3+1-k])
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
  var raw: array[51, byte]
  let n = encodeObservation(rec, raw)
  if n <= 0: return 22'u32
  c.encodeWire(typeId, bigEndian, raw[0 ..< n], dst, writtenOut)

const DomainDof* = 20
const DomainControlHz* = 1000'u32
const UNITREE_SPORT_DAMP* = 1001'i32
const UNITREE_SPORT_BALANCE_STAND* = 1002'i32
const UNITREE_SPORT_STAND_UP* = 1004'i32
const UNITREE_SPORT_SIT* = 1009'i32
const UNITREE_SPORT_SPEED_LEVEL* = 1015'i32
const UNITREE_MOTOR_POS_STOP* = 21460000'i32
const UNITREE_VUI_GREEN* = 2'i32
const UNITREE_BMS_ACTIVE* = 1'i32

proc wrosReadI32Le(b: openArray[byte], off: int): int32 =
  let u = uint32(b[off]) or (uint32(b[off + 1]) shl 8) or (uint32(b[off + 2]) shl 16) or (uint32(b[off + 3]) shl 24)
  cast[int32](u)

proc wrosWriteI32Le(b: var openArray[byte], off: int, v: int32) =
  let u = cast[uint32](v)
  b[off] = uint8(u and 0xff'u32); b[off + 1] = uint8((u shr 8) and 0xff'u32)
  b[off + 2] = uint8((u shr 16) and 0xff'u32); b[off + 3] = uint8((u shr 24) and 0xff'u32)

type
  UnitreeSportModeCmd* = object
    sportApiId*: int32
    speedLevel*: int32
    vxMmS*: int32
    vyMmS*: int32
    vyawMradS*: int32
  UnitreeLowMotorCmd* = object
    motorIndex*: int32
    qMrad*: int32
    dqMradS*: int32
    tauMnm*: int32
    kpMilli*: int32
  UnitreeVuiAvoidCmd* = object
    vuiVolumeLvl*: int32
    ledBrightness*: int32
    ledColorCode*: int32
    avoidEnableBit*: int32
    radarFreqHz*: int32
  UnitreeBmsSportTelemetry* = object
    bmsSocPct*: int32
    bmsCurrentMa*: int32
    bmsCycleCnt*: int32
    cellTempC*: int32
    tickMs*: int32
  UnitreeSportClient* = object
    client*: RobotClient
    nextSeq*: uint64
  UnitreeLowLevelMotorClient* = object
    client*: RobotClient
    nextSeq*: uint64
  UnitreeVuiObstacleClient* = object
    client*: RobotClient
    nextSeq*: uint64
  UnitreeBmsTelemetryClient* = object
    client*: RobotClient
    nextSeq*: uint64
  MujocoDriverResult* = object
    remoteStatus*: uint64
    bodyLen*: uint64
    echoedSeq*: uint64

proc sampleUnitreeSportModeCmd*(): UnitreeSportModeCmd =
  result.sportApiId = 1004'i32
  result.speedLevel = 1'i32
  result.vxMmS = 800'i32
  result.vyMmS = 0'i32
  result.vyawMradS = 500'i32

proc validate*(r: UnitreeSportModeCmd): bool =
  if r.sportApiId < 1001'i32 or r.sportApiId > 1050'i32: return false
  if r.speedLevel < -1'i32 or r.speedLevel > 1'i32: return false
  if r.vxMmS < -2500'i32 or r.vxMmS > 3500'i32: return false
  if r.vyMmS < -1500'i32 or r.vyMmS > 1500'i32: return false
  if r.vyawMradS < -4000'i32 or r.vyawMradS > 4000'i32: return false
  true

proc encode*(r: UnitreeSportModeCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1465000193'i32)
  wrosWriteI32Le(outBuf, 4, r.sportApiId)
  wrosWriteI32Le(outBuf, 8, r.speedLevel)
  wrosWriteI32Le(outBuf, 12, r.vxMmS)
  wrosWriteI32Le(outBuf, 16, r.vyMmS)
  wrosWriteI32Le(outBuf, 20, r.vyawMradS)
  24

proc decodeUnitreeSportModeCmd*(data: openArray[byte], recOut: var UnitreeSportModeCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1465000193'i32: return false
  recOut.sportApiId = wrosReadI32Le(data, 4)
  recOut.speedLevel = wrosReadI32Le(data, 8)
  recOut.vxMmS = wrosReadI32Le(data, 12)
  recOut.vyMmS = wrosReadI32Le(data, 16)
  recOut.vyawMradS = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleUnitreeLowMotorCmd*(): UnitreeLowMotorCmd =
  result.motorIndex = 0'i32
  result.qMrad = 125'i32
  result.dqMradS = 600'i32
  result.tauMnm = 3200'i32
  result.kpMilli = 20000'i32

proc validate*(r: UnitreeLowMotorCmd): bool =
  if r.motorIndex < 0'i32 or r.motorIndex > 19'i32: return false
  if r.qMrad < -3142'i32 or r.qMrad > 3142'i32: return false
  if r.dqMradS < -12000'i32 or r.dqMradS > 12000'i32: return false
  if r.tauMnm < -45000'i32 or r.tauMnm > 45000'i32: return false
  if r.kpMilli < 0'i32 or r.kpMilli > 200000'i32: return false
  true

proc encode*(r: UnitreeLowMotorCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1465000194'i32)
  wrosWriteI32Le(outBuf, 4, r.motorIndex)
  wrosWriteI32Le(outBuf, 8, r.qMrad)
  wrosWriteI32Le(outBuf, 12, r.dqMradS)
  wrosWriteI32Le(outBuf, 16, r.tauMnm)
  wrosWriteI32Le(outBuf, 20, r.kpMilli)
  24

proc decodeUnitreeLowMotorCmd*(data: openArray[byte], recOut: var UnitreeLowMotorCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1465000194'i32: return false
  recOut.motorIndex = wrosReadI32Le(data, 4)
  recOut.qMrad = wrosReadI32Le(data, 8)
  recOut.dqMradS = wrosReadI32Le(data, 12)
  recOut.tauMnm = wrosReadI32Le(data, 16)
  recOut.kpMilli = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleUnitreeVuiAvoidCmd*(): UnitreeVuiAvoidCmd =
  result.vuiVolumeLvl = 6'i32
  result.ledBrightness = 8'i32
  result.ledColorCode = 2'i32
  result.avoidEnableBit = 1'i32
  result.radarFreqHz = 15'i32

proc validate*(r: UnitreeVuiAvoidCmd): bool =
  if r.vuiVolumeLvl < 0'i32 or r.vuiVolumeLvl > 10'i32: return false
  if r.ledBrightness < 0'i32 or r.ledBrightness > 10'i32: return false
  if r.ledColorCode < 0'i32 or r.ledColorCode > 6'i32: return false
  if r.avoidEnableBit < 0'i32 or r.avoidEnableBit > 1'i32: return false
  if r.radarFreqHz < 5'i32 or r.radarFreqHz > 30'i32: return false
  true

proc encode*(r: UnitreeVuiAvoidCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1465000195'i32)
  wrosWriteI32Le(outBuf, 4, r.vuiVolumeLvl)
  wrosWriteI32Le(outBuf, 8, r.ledBrightness)
  wrosWriteI32Le(outBuf, 12, r.ledColorCode)
  wrosWriteI32Le(outBuf, 16, r.avoidEnableBit)
  wrosWriteI32Le(outBuf, 20, r.radarFreqHz)
  24

proc decodeUnitreeVuiAvoidCmd*(data: openArray[byte], recOut: var UnitreeVuiAvoidCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1465000195'i32: return false
  recOut.vuiVolumeLvl = wrosReadI32Le(data, 4)
  recOut.ledBrightness = wrosReadI32Le(data, 8)
  recOut.ledColorCode = wrosReadI32Le(data, 12)
  recOut.avoidEnableBit = wrosReadI32Le(data, 16)
  recOut.radarFreqHz = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleUnitreeBmsSportTelemetry*(): UnitreeBmsSportTelemetry =
  result.bmsSocPct = 92'i32
  result.bmsCurrentMa = -4200'i32
  result.bmsCycleCnt = 38'i32
  result.cellTempC = 29'i32
  result.tickMs = 41347'i32

proc validate*(r: UnitreeBmsSportTelemetry): bool =
  if r.bmsSocPct < 0'i32 or r.bmsSocPct > 100'i32: return false
  if r.bmsCurrentMa < -60000'i32 or r.bmsCurrentMa > 60000'i32: return false
  if r.bmsCycleCnt < 0'i32 or r.bmsCycleCnt > 5000'i32: return false
  if r.cellTempC < -20'i32 or r.cellTempC > 80'i32: return false
  if r.tickMs < 0'i32 or r.tickMs > 10000000'i32: return false
  true

proc encode*(r: UnitreeBmsSportTelemetry, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1465000196'i32)
  wrosWriteI32Le(outBuf, 4, r.bmsSocPct)
  wrosWriteI32Le(outBuf, 8, r.bmsCurrentMa)
  wrosWriteI32Le(outBuf, 12, r.bmsCycleCnt)
  wrosWriteI32Le(outBuf, 16, r.cellTempC)
  wrosWriteI32Le(outBuf, 20, r.tickMs)
  24

proc decodeUnitreeBmsSportTelemetry*(data: openArray[byte], recOut: var UnitreeBmsSportTelemetry): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1465000196'i32: return false
  recOut.bmsSocPct = wrosReadI32Le(data, 4)
  recOut.bmsCurrentMa = wrosReadI32Le(data, 8)
  recOut.bmsCycleCnt = wrosReadI32Le(data, 12)
  recOut.cellTempC = wrosReadI32Le(data, 16)
  recOut.tickMs = wrosReadI32Le(data, 20)
  recOut.validate()

proc initUnitreeSportClient*(client: RobotClient): UnitreeSportClient =
  UnitreeSportClient(client: client, nextSeq: 1'u64)

proc callSportApiCommand*(s: var UnitreeSportClient, cmd: UnitreeSportModeCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initUnitreeLowLevelMotorClient*(client: RobotClient): UnitreeLowLevelMotorClient =
  UnitreeLowLevelMotorClient(client: client, nextSeq: 1'u64)

proc publishLowCmdMotor*(s: var UnitreeLowLevelMotorClient, cmd: UnitreeLowMotorCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initUnitreeVuiObstacleClient*(client: RobotClient): UnitreeVuiObstacleClient =
  UnitreeVuiObstacleClient(client: client, nextSeq: 1'u64)

proc configureVuiAndAvoidance*(s: var UnitreeVuiObstacleClient, cmd: UnitreeVuiAvoidCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initUnitreeBmsTelemetryClient*(client: RobotClient): UnitreeBmsTelemetryClient =
  UnitreeBmsTelemetryClient(client: client, nextSeq: 1'u64)

proc decodeBmsAndSportState*(s: var UnitreeBmsTelemetryClient, cmd: UnitreeBmsSportTelemetry, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitFeedbackSeq(seq, wire, dst, writtenOut)

const NativeMethodChunks = [
  ",SportClient::Init,SportClient::Damp,SportClient::BalanceStand,SportClient::StandUp,SportClient::StandDown,SportClient::Move,SportClient::Sit,SportClient::RecoveryStand,SportClient::SpeedLevel,VuiClient::SetBrightness,VuiClient::SetVolume,ObstaclesAvoidClient::SwitchSet,LowClient::PublishLowCmd,LowStateSubscriber::Read,BmsStateSubscriber::Read,ImuStateSubscriber::Read,",
]
const NativeGroupChunks = [
  ",unitree_api,unitree_go,unitree_hg,",
]
proc hasNativeMethod*(name: string): bool = wrosChunkContains(NativeMethodChunks, name)
proc hasNativeGroup*(name: string): bool = wrosChunkContains(NativeGroupChunks, name)
const MujocoSubmitBytes* = 288
const MujocoResultBytes* = 40
const MujocoStatusOutOfRange* = 13'u64
const MujocoNq* = 19
const MujocoNv* = 18
const MujocoNu* = 12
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
