# Complete wasi Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.
import wros_platform_obs

const ExtensionModule* = "uwvm_ros_v2.platform_extension.wasi.v1"
const DefaultVersion* = 256'u32
const DefaultProfileId* = 127807053'u32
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
const NativeMethodCount* = 18

const PROFILE_WASIP1_0_1_0* = 127807053'u32
const WIRE_TYPE_WASI_FDSTAT_T* = 1'u32
const CONST_WASI_FDSTAT_T_FILETYPE_UNKNOWN* = 0'i32
const CONST_WASI_FDSTAT_T_FILETYPE_BLOCK_DEVICE* = 1'i32
const CONST_WASI_FDSTAT_T_FILETYPE_CHARACTER_DEVICE* = 2'i32
const CONST_WASI_FDSTAT_T_FILETYPE_DIRECTORY* = 3'i32
const CONST_WASI_FDSTAT_T_FILETYPE_REGULAR_FILE* = 4'i32
const CONST_WASI_FDSTAT_T_FILETYPE_SOCKET_DGRAM* = 5'i32
const CONST_WASI_FDSTAT_T_FILETYPE_SOCKET_STREAM* = 6'i32
const CONST_WASI_FDSTAT_T_FILETYPE_SYMBOLIC_LINK* = 7'i32
const CONST_WASI_FDSTAT_T_FDFLAG_APPEND* = 1'i32
const CONST_WASI_FDSTAT_T_FDFLAG_DSYNC* = 2'i32
const CONST_WASI_FDSTAT_T_FDFLAG_NONBLOCK* = 4'i32
const CONST_WASI_FDSTAT_T_FDFLAG_RSYNC* = 8'i32
const CONST_WASI_FDSTAT_T_FDFLAG_SYNC* = 16'i32

const OfficialRecordChunks = [
  ",__wasi_fdstat_t,__wasi_filestat_t,__wasi_prestat_t,__wasi_iovec_t,__wasi_ciovec_t,__wasi_subscription_t,__wasi_event_t,__wasi_subscription_clock_t,__wasi_subscription_fd_readwrite_t,__wasi_dirent_t,__wasi_fdstat_set_flags_arg,__wasi_path_open_arg,__wasi_clockid_t,__wasi_errno_t,__wasi_rights_t,__wasi_whence_t,__wasi_prestat_dir_t,__wasi_exitcode_t,",
]
const RouteChunks = [
  ",/wasi/read,/wasi/publish,/wasi/call,",
]
const FeedbackRouteChunks = [
  ",/wasi/read,",
]
const CommandRouteChunks = [
  ",/wasi/publish,/wasi/call,",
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
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.wasi.v1"), import_name("version"))) extern uint32_t uwrosv2_nim_plat_wasi_version(void);""".}
proc rawVersionImpl(): uint32 {.importc: "uwrosv2_nim_plat_wasi_version", cdecl.}
proc rawVersion*(): uint32 {.cdecl.} = rawVersionImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.wasi.v1"), import_name("profile"))) extern uint32_t uwrosv2_nim_plat_wasi_profile(void);""".}
proc rawProfileImpl(): uint32 {.importc: "uwrosv2_nim_plat_wasi_profile", cdecl.}
proc rawProfile*(): uint32 {.cdecl.} = rawProfileImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.wasi.v1"), import_name("wire.encode"))) extern uint32_t uwrosv2_nim_plat_wasi_wire_encode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawEncodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_wasi_wire_encode", cdecl.}
proc rawEncode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawEncodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.wasi.v1"), import_name("wire.decode"))) extern uint32_t uwrosv2_nim_plat_wasi_wire_decode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawDecodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_wasi_wire_decode", cdecl.}
proc rawDecode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawDecodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.wasi.v1"), import_name("feedback.submit"))) extern uint32_t uwrosv2_nim_plat_wasi_feedback_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_wasi_feedback_submit", cdecl.}
proc rawFeedbackSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.wasi.v1"), import_name("feedback.take"))) extern uint32_t uwrosv2_nim_plat_wasi_feedback_take(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackTakeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_wasi_feedback_take", cdecl.}
proc rawFeedbackTake*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackTakeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.wasi.v1"), import_name("command.submit"))) extern uint32_t uwrosv2_nim_plat_wasi_command_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_wasi_command_submit", cdecl.}
proc rawCommandSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.wasi.v1"), import_name("command.result"))) extern uint32_t uwrosv2_nim_plat_wasi_command_result(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandResultImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_wasi_command_result", cdecl.}
proc rawCommandResult*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandResultImpl(a0, a1, a2, a3, a4, a5, a6)

type
  ObservationRecord* = object
    wire: array[24, byte]
    positions: array[4, int]
    wireSize: int
    fs_filetype*: uint8
    fs_flags*: uint16
    fs_rights_base*: uint64
    fs_rights_inheriting*: uint64
  RobotClient* = object
    memoryIndex*: uint32
    capability*: uint64

proc sampleObservation*(): ObservationRecord =
  result.fs_filetype = uint8(4)
  result.fs_flags = uint16(1)
  result.fs_rights_base = uint64(66)
  result.fs_rights_inheriting = uint64(4294967297)

proc decodeObservation*(data: openArray[byte], recOut: var ObservationRecord): bool =
  if data.len > recOut.wire.len: return false
  recOut.wireSize = data.len
  for i in 0 ..< data.len: recOut.wire[i] = data[i]
  var v_fs_filetype: uint8
  if not read_fs_filetype(data, v_fs_filetype, addr recOut.positions[0]): return false
  recOut.fs_filetype = v_fs_filetype
  var v_fs_flags: uint16
  if not read_fs_flags(data, v_fs_flags, addr recOut.positions[1]): return false
  recOut.fs_flags = v_fs_flags
  var v_fs_rights_base: uint64
  if not read_fs_rights_base(data, v_fs_rights_base, addr recOut.positions[2]): return false
  recOut.fs_rights_base = v_fs_rights_base
  var v_fs_rights_inheriting: uint64
  if not read_fs_rights_inheriting(data, v_fs_rights_inheriting, addr recOut.positions[3]): return false
  recOut.fs_rights_inheriting = v_fs_rights_inheriting
  return true

proc encodeObservation*(rec: ObservationRecord, outBuf: var openArray[byte]): int =
  let size = if rec.wireSize == 0: sampleFrame.len else: rec.wireSize
  if outBuf.len < size: return 0
  for i in 0 ..< size: outBuf[i] = if rec.wireSize == 0: sampleFrame[i] else: rec.wire[i]
  let at0 = if rec.wireSize == 0: 0 else: rec.positions[0]
  outBuf[at0] = cast[uint8](rec.fs_filetype)
  let at1 = if rec.wireSize == 0: 2 else: rec.positions[1]
  let u_fs_flags = uint64(rec.fs_flags)
  outBuf[at1 + 0] = uint8((u_fs_flags shr 0) and 0xff'u64)
  outBuf[at1 + 1] = uint8((u_fs_flags shr 8) and 0xff'u64)
  let at2 = if rec.wireSize == 0: 8 else: rec.positions[2]
  let u_fs_rights_base = uint64(rec.fs_rights_base)
  outBuf[at2 + 0] = uint8((u_fs_rights_base shr 0) and 0xff'u64)
  outBuf[at2 + 1] = uint8((u_fs_rights_base shr 8) and 0xff'u64)
  outBuf[at2 + 2] = uint8((u_fs_rights_base shr 16) and 0xff'u64)
  outBuf[at2 + 3] = uint8((u_fs_rights_base shr 24) and 0xff'u64)
  outBuf[at2 + 4] = uint8((u_fs_rights_base shr 32) and 0xff'u64)
  outBuf[at2 + 5] = uint8((u_fs_rights_base shr 40) and 0xff'u64)
  outBuf[at2 + 6] = uint8((u_fs_rights_base shr 48) and 0xff'u64)
  outBuf[at2 + 7] = uint8((u_fs_rights_base shr 56) and 0xff'u64)
  let at3 = if rec.wireSize == 0: 16 else: rec.positions[3]
  let u_fs_rights_inheriting = uint64(rec.fs_rights_inheriting)
  outBuf[at3 + 0] = uint8((u_fs_rights_inheriting shr 0) and 0xff'u64)
  outBuf[at3 + 1] = uint8((u_fs_rights_inheriting shr 8) and 0xff'u64)
  outBuf[at3 + 2] = uint8((u_fs_rights_inheriting shr 16) and 0xff'u64)
  outBuf[at3 + 3] = uint8((u_fs_rights_inheriting shr 24) and 0xff'u64)
  outBuf[at3 + 4] = uint8((u_fs_rights_inheriting shr 32) and 0xff'u64)
  outBuf[at3 + 5] = uint8((u_fs_rights_inheriting shr 40) and 0xff'u64)
  outBuf[at3 + 6] = uint8((u_fs_rights_inheriting shr 48) and 0xff'u64)
  outBuf[at3 + 7] = uint8((u_fs_rights_inheriting shr 56) and 0xff'u64)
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
  var raw: array[24, byte]
  let n = encodeObservation(rec, raw)
  if n <= 0: return 22'u32
  c.encodeWire(typeId, bigEndian, raw[0 ..< n], dst, writtenOut)

const DomainDof* = 8
const DomainControlHz* = 1000'u32
const WASI_RIGHT_FD_READ* = 2'i32
const WASI_RIGHT_FD_SEEK* = 4'i32
const WASI_RIGHT_FD_WRITE* = 64'i32
const WASI_RIGHT_PATH_OPEN* = 8192'i32
const WASI_CLOCK_REALTIME* = 0'i32
const WASI_CLOCK_MONOTONIC* = 1'i32
const WASI_EVENT_CLOCK* = 0'i32
const WASI_ERRNO_SUCCESS* = 0'i32

proc wrosReadI32Le(b: openArray[byte], off: int): int32 =
  let u = uint32(b[off]) or (uint32(b[off + 1]) shl 8) or (uint32(b[off + 2]) shl 16) or (uint32(b[off + 3]) shl 24)
  cast[int32](u)

proc wrosWriteI32Le(b: var openArray[byte], off: int, v: int32) =
  let u = cast[uint32](v)
  b[off] = uint8(u and 0xff'u32); b[off + 1] = uint8((u shr 8) and 0xff'u32)
  b[off + 2] = uint8((u shr 16) and 0xff'u32); b[off + 3] = uint8((u shr 24) and 0xff'u32)

type
  WasiRightsModeCmd* = object
    fdNum*: int32
    filetypeCode*: int32
    fdflagsMask*: int32
    rightsBaseMask*: int32
    noinheritEnvBit*: int32
  WasiFdReadWriteCmd* = object
    fdNum*: int32
    ioOpCode*: int32
    iovLenBytes*: int32
    seekWhenceCode*: int32
    seekOffset*: int32
  WasiClockPollSubCmd* = object
    clockId*: int32
    timeoutUs*: int32
    precisionUs*: int32
    absTimeBit*: int32
    subTagId*: int32
  WasiFdStatTelemetry* = object
    fsFiletypeCode*: int32
    fsFlagsMask*: int32
    bytesXferred*: int32
    errnoCode*: int32
    monotonicTicksUs*: int32
  WasiCapabilityGrantClient* = object
    client*: RobotClient
    nextSeq*: uint64
  WasiDescriptorIoClient* = object
    client*: RobotClient
    nextSeq*: uint64
  WasiClockPollClient* = object
    client*: RobotClient
    nextSeq*: uint64
  WasiFdStatTelemetryClient* = object
    client*: RobotClient
    nextSeq*: uint64
  MujocoDriverResult* = object
    remoteStatus*: uint64
    bodyLen*: uint64
    echoedSeq*: uint64

proc sampleWasiRightsModeCmd*(): WasiRightsModeCmd =
  result.fdNum = 3'i32
  result.filetypeCode = 3'i32
  result.fdflagsMask = 4'i32
  result.rightsBaseMask = 8198'i32
  result.noinheritEnvBit = 1'i32

proc validate*(r: WasiRightsModeCmd): bool =
  if r.fdNum < 0'i32 or r.fdNum > 1024'i32: return false
  if r.filetypeCode < 0'i32 or r.filetypeCode > 7'i32: return false
  if r.fdflagsMask < 0'i32 or r.fdflagsMask > 31'i32: return false
  if r.rightsBaseMask < 0'i32 or r.rightsBaseMask > 65535'i32: return false
  if r.noinheritEnvBit < 0'i32 or r.noinheritEnvBit > 1'i32: return false
  true

proc encode*(r: WasiRightsModeCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1465000705'i32)
  wrosWriteI32Le(outBuf, 4, r.fdNum)
  wrosWriteI32Le(outBuf, 8, r.filetypeCode)
  wrosWriteI32Le(outBuf, 12, r.fdflagsMask)
  wrosWriteI32Le(outBuf, 16, r.rightsBaseMask)
  wrosWriteI32Le(outBuf, 20, r.noinheritEnvBit)
  24

proc decodeWasiRightsModeCmd*(data: openArray[byte], recOut: var WasiRightsModeCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1465000705'i32: return false
  recOut.fdNum = wrosReadI32Le(data, 4)
  recOut.filetypeCode = wrosReadI32Le(data, 8)
  recOut.fdflagsMask = wrosReadI32Le(data, 12)
  recOut.rightsBaseMask = wrosReadI32Le(data, 16)
  recOut.noinheritEnvBit = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleWasiFdReadWriteCmd*(): WasiFdReadWriteCmd =
  result.fdNum = 1'i32
  result.ioOpCode = 1'i32
  result.iovLenBytes = 4096'i32
  result.seekWhenceCode = 0'i32
  result.seekOffset = 0'i32

proc validate*(r: WasiFdReadWriteCmd): bool =
  if r.fdNum < 0'i32 or r.fdNum > 1024'i32: return false
  if r.ioOpCode < 0'i32 or r.ioOpCode > 3'i32: return false
  if r.iovLenBytes < 0'i32 or r.iovLenBytes > 1048576'i32: return false
  if r.seekWhenceCode < 0'i32 or r.seekWhenceCode > 2'i32: return false
  if r.seekOffset < -1048576'i32 or r.seekOffset > 1048576'i32: return false
  true

proc encode*(r: WasiFdReadWriteCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1465000706'i32)
  wrosWriteI32Le(outBuf, 4, r.fdNum)
  wrosWriteI32Le(outBuf, 8, r.ioOpCode)
  wrosWriteI32Le(outBuf, 12, r.iovLenBytes)
  wrosWriteI32Le(outBuf, 16, r.seekWhenceCode)
  wrosWriteI32Le(outBuf, 20, r.seekOffset)
  24

proc decodeWasiFdReadWriteCmd*(data: openArray[byte], recOut: var WasiFdReadWriteCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1465000706'i32: return false
  recOut.fdNum = wrosReadI32Le(data, 4)
  recOut.ioOpCode = wrosReadI32Le(data, 8)
  recOut.iovLenBytes = wrosReadI32Le(data, 12)
  recOut.seekWhenceCode = wrosReadI32Le(data, 16)
  recOut.seekOffset = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleWasiClockPollSubCmd*(): WasiClockPollSubCmd =
  result.clockId = 1'i32
  result.timeoutUs = 10000'i32
  result.precisionUs = 100'i32
  result.absTimeBit = 0'i32
  result.subTagId = 42'i32

proc validate*(r: WasiClockPollSubCmd): bool =
  if r.clockId < 0'i32 or r.clockId > 3'i32: return false
  if r.timeoutUs < 1'i32 or r.timeoutUs > 10000000'i32: return false
  if r.precisionUs < 0'i32 or r.precisionUs > 100000'i32: return false
  if r.absTimeBit < 0'i32 or r.absTimeBit > 1'i32: return false
  if r.subTagId < 1'i32 or r.subTagId > 99999'i32: return false
  true

proc encode*(r: WasiClockPollSubCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1465000707'i32)
  wrosWriteI32Le(outBuf, 4, r.clockId)
  wrosWriteI32Le(outBuf, 8, r.timeoutUs)
  wrosWriteI32Le(outBuf, 12, r.precisionUs)
  wrosWriteI32Le(outBuf, 16, r.absTimeBit)
  wrosWriteI32Le(outBuf, 20, r.subTagId)
  24

proc decodeWasiClockPollSubCmd*(data: openArray[byte], recOut: var WasiClockPollSubCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1465000707'i32: return false
  recOut.clockId = wrosReadI32Le(data, 4)
  recOut.timeoutUs = wrosReadI32Le(data, 8)
  recOut.precisionUs = wrosReadI32Le(data, 12)
  recOut.absTimeBit = wrosReadI32Le(data, 16)
  recOut.subTagId = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleWasiFdStatTelemetry*(): WasiFdStatTelemetry =
  result.fsFiletypeCode = 4'i32
  result.fsFlagsMask = 4'i32
  result.bytesXferred = 4096'i32
  result.errnoCode = 0'i32
  result.monotonicTicksUs = 12500'i32

proc validate*(r: WasiFdStatTelemetry): bool =
  if r.fsFiletypeCode < 0'i32 or r.fsFiletypeCode > 7'i32: return false
  if r.fsFlagsMask < 0'i32 or r.fsFlagsMask > 31'i32: return false
  if r.bytesXferred < 0'i32 or r.bytesXferred > 10485760'i32: return false
  if r.errnoCode < 0'i32 or r.errnoCode > 76'i32: return false
  if r.monotonicTicksUs < 0'i32 or r.monotonicTicksUs > 10000000'i32: return false
  true

proc encode*(r: WasiFdStatTelemetry, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1465000708'i32)
  wrosWriteI32Le(outBuf, 4, r.fsFiletypeCode)
  wrosWriteI32Le(outBuf, 8, r.fsFlagsMask)
  wrosWriteI32Le(outBuf, 12, r.bytesXferred)
  wrosWriteI32Le(outBuf, 16, r.errnoCode)
  wrosWriteI32Le(outBuf, 20, r.monotonicTicksUs)
  24

proc decodeWasiFdStatTelemetry*(data: openArray[byte], recOut: var WasiFdStatTelemetry): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1465000708'i32: return false
  recOut.fsFiletypeCode = wrosReadI32Le(data, 4)
  recOut.fsFlagsMask = wrosReadI32Le(data, 8)
  recOut.bytesXferred = wrosReadI32Le(data, 12)
  recOut.errnoCode = wrosReadI32Le(data, 16)
  recOut.monotonicTicksUs = wrosReadI32Le(data, 20)
  recOut.validate()

proc initWasiCapabilityGrantClient*(client: RobotClient): WasiCapabilityGrantClient =
  WasiCapabilityGrantClient(client: client, nextSeq: 1'u64)

proc verifyPreopenFdStat*(s: var WasiCapabilityGrantClient, cmd: WasiRightsModeCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initWasiDescriptorIoClient*(client: RobotClient): WasiDescriptorIoClient =
  WasiDescriptorIoClient(client: client, nextSeq: 1'u64)

proc executeBoundedFdIo*(s: var WasiDescriptorIoClient, cmd: WasiFdReadWriteCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initWasiClockPollClient*(client: RobotClient): WasiClockPollClient =
  WasiClockPollClient(client: client, nextSeq: 1'u64)

proc sampleClockAndPoll*(s: var WasiClockPollClient, cmd: WasiClockPollSubCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initWasiFdStatTelemetryClient*(client: RobotClient): WasiFdStatTelemetryClient =
  WasiFdStatTelemetryClient(client: client, nextSeq: 1'u64)

proc decodeFdStatStruct*(s: var WasiFdStatTelemetryClient, cmd: WasiFdStatTelemetry, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitFeedbackSeq(seq, wire, dst, writtenOut)

const NativeMethodChunks = [
  ",wasi::args_get,wasi::args_sizes_get,wasi::environ_get,wasi::clock_time_get,wasi::clock_res_get,wasi::fd_close,wasi::fd_fdstat_get,wasi::fd_fdstat_set_flags,wasi::fd_prestat_get,wasi::fd_prestat_dir_name,wasi::fd_read,wasi::fd_readdir,wasi::fd_seek,wasi::fd_write,wasi::path_open,wasi::poll_oneoff,wasi::random_get,wasi::proc_exit,",
]
const NativeGroupChunks = [
  ",wasi_snapshot_preview1,",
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
