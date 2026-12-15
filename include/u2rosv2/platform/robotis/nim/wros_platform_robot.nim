# Complete robotis Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.
import wros_platform_obs

const ExtensionModule* = "uwvm_ros_v2.platform_extension.robotis.v1"
const DefaultVersion* = 66054'u32
const DefaultProfileId* = 169880558'u32
const HasProfile* = true
const HasRt* = false
const BigEndianCdrFlag* = 1'u64 shl 32
const RmwBufferFlag* = 1'u64 shl 33
const WireTypeCount* = 1
const ProfileCount* = 2
const OfficialRecordCount* = 18
const OfficialConstantCount* = 16
const RouteCount* = 6
const RouteSampleCount* = 6
const FeedbackRouteCount* = 2
const CommandRouteCount* = 4
const RtOpCount* = 0
const NativeMethodCount* = 16

const PROFILE_TURTLEBOT3_ROS2_2_2_6* = 2017983292'u32
const PROFILE_TURTLEBOT3_1_2_6* = 169880558'u32
const WIRE_TYPE_TURTLEBOT3_MSGS_SENSORSTATE* = 1'u32
const CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUMPER_FORWARD* = 1'i32
const CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUMPER_BACKWARD* = 2'i32
const CONST_TURTLEBOT3_MSGS_SENSORSTATE_CLIFF* = 1'i32
const CONST_TURTLEBOT3_MSGS_SENSORSTATE_SONAR* = 1'i32
const CONST_TURTLEBOT3_MSGS_SENSORSTATE_ILLUMINATION* = 1'i32
const CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUTTON0* = 1'i32
const CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUTTON1* = 2'i32
const CONST_TURTLEBOT3_MSGS_SENSORSTATE_ERROR_LEFT_MOTOR* = 1'i32
const CONST_TURTLEBOT3_MSGS_SENSORSTATE_ERROR_RIGHT_MOTOR* = 2'i32
const CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_ON* = 1'i32
const CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_OFF* = 2'i32
const CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_DISABLE* = 0'i32
const CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_ENABLE* = 1'i32
const CONST_DYNAMIXEL_SDK_PROTOCOL_VERSION_2_0* = 2'i32
const CONST_DYNAMIXEL_SDK_COMM_SUCCESS* = 0'i32
const CONST_DYNAMIXEL_SDK_COMM_TX_FAIL* = -1001'i32

const OfficialRecordChunks = [
  ",turtlebot3_msgs/SensorState,turtlebot3_msgs/msg/SensorState,turtlebot3_msgs/msg/Sound,turtlebot3_msgs/msg/VersionInfo,turtlebot3_msgs/srv/Sound_Request,turtlebot3_msgs/srv/Sound_Response,dynamixel_sdk_custom_interfaces/msg/SetPosition,dynamixel_sdk_custom_interfaces/srv/GetPosition_Request,dynamixel_sdk_custom_interfaces/srv/GetPosition_Response,dynamixel_workbench_msgs/msg/DynamixelState,dynamixel_workbench_msgs/msg/DynamixelStateList,dynamixel_workbench_msgs/srv/DynamixelCommand_Request,dynamixel_workbench_msgs/srv/DynamixelCommand_Response,dynamixel_workbench_msgs/msg/XM,dynamixel_workbench_msgs/srv/GetDynamixelInfo_Request,dynamixel_workbench_msgs/srv/GetDynamixelInfo_Response,turtlebot3_msgs/srv/TakePanorama_Request,turtlebot3_msgs/srv/TakePanorama_Response,",
]
const RouteChunks = [
  ",/robotis/read,/robotis/read,/robotis/call,/robotis/call,/robotis/publish,/robotis/publish,",
]
const FeedbackRouteChunks = [
  ",/robotis/read,",
]
const CommandRouteChunks = [
  ",/robotis/call,/robotis/publish,",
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
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.robotis.v1"), import_name("version"))) extern uint32_t uwrosv2_nim_plat_robotis_version(void);""".}
proc rawVersionImpl(): uint32 {.importc: "uwrosv2_nim_plat_robotis_version", cdecl.}
proc rawVersion*(): uint32 {.cdecl.} = rawVersionImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.robotis.v1"), import_name("profile"))) extern uint32_t uwrosv2_nim_plat_robotis_profile(void);""".}
proc rawProfileImpl(): uint32 {.importc: "uwrosv2_nim_plat_robotis_profile", cdecl.}
proc rawProfile*(): uint32 {.cdecl.} = rawProfileImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.robotis.v1"), import_name("wire.encode"))) extern uint32_t uwrosv2_nim_plat_robotis_wire_encode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawEncodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_robotis_wire_encode", cdecl.}
proc rawEncode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawEncodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.robotis.v1"), import_name("wire.decode"))) extern uint32_t uwrosv2_nim_plat_robotis_wire_decode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawDecodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_robotis_wire_decode", cdecl.}
proc rawDecode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawDecodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.robotis.v1"), import_name("feedback.submit"))) extern uint32_t uwrosv2_nim_plat_robotis_feedback_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_robotis_feedback_submit", cdecl.}
proc rawFeedbackSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.robotis.v1"), import_name("feedback.take"))) extern uint32_t uwrosv2_nim_plat_robotis_feedback_take(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackTakeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_robotis_feedback_take", cdecl.}
proc rawFeedbackTake*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackTakeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.robotis.v1"), import_name("command.submit"))) extern uint32_t uwrosv2_nim_plat_robotis_command_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_robotis_command_submit", cdecl.}
proc rawCommandSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.robotis.v1"), import_name("command.result"))) extern uint32_t uwrosv2_nim_plat_robotis_command_result(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandResultImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_robotis_command_result", cdecl.}
proc rawCommandResult*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandResultImpl(a0, a1, a2, a3, a4, a5, a6)

type
  ObservationRecord* = object
    wire: array[2048, byte]
    positions: array[4, int]
    wireSize: int
    bumper*: uint8
    left_encoder*: int32
    right_encoder*: int32
    battery*: float32
  RobotClient* = object
    memoryIndex*: uint32
    capability*: uint64

proc sampleObservation*(): ObservationRecord =
  result.bumper = uint8(3)
  result.left_encoder = int32(-105)
  result.right_encoder = int32(300)
  result.battery = 12.25'f32

proc decodeObservation*(data: openArray[byte], recOut: var ObservationRecord): bool =
  if data.len > recOut.wire.len: return false
  recOut.wireSize = data.len
  for i in 0 ..< data.len: recOut.wire[i] = data[i]
  var v_bumper: uint8
  if not read_bumper(data, v_bumper, addr recOut.positions[0]): return false
  recOut.bumper = v_bumper
  var v_left_encoder: int32
  if not read_left_encoder(data, v_left_encoder, addr recOut.positions[1]): return false
  recOut.left_encoder = v_left_encoder
  var v_right_encoder: int32
  if not read_right_encoder(data, v_right_encoder, addr recOut.positions[2]): return false
  recOut.right_encoder = v_right_encoder
  var v_battery: float32
  if not read_battery(data, v_battery, addr recOut.positions[3]): return false
  recOut.battery = v_battery
  return true

proc encodeObservation*(rec: ObservationRecord, outBuf: var openArray[byte]): int =
  let size = if rec.wireSize == 0: sampleFrame.len else: rec.wireSize
  if outBuf.len < size: return 0
  for i in 0 ..< size: outBuf[i] = if rec.wireSize == 0: sampleFrame[i] else: rec.wire[i]
  let at0 = if rec.wireSize == 0: 21 else: rec.positions[0]
  outBuf[at0] = cast[uint8](rec.bumper)
  let at1 = if rec.wireSize == 0: 37 else: rec.positions[1]
  let u_left_encoder = uint64(cast[uint32](rec.left_encoder))
  outBuf[at1 + 0] = uint8((u_left_encoder shr 0) and 0xff'u64)
  outBuf[at1 + 1] = uint8((u_left_encoder shr 8) and 0xff'u64)
  outBuf[at1 + 2] = uint8((u_left_encoder shr 16) and 0xff'u64)
  outBuf[at1 + 3] = uint8((u_left_encoder shr 24) and 0xff'u64)
  let at2 = if rec.wireSize == 0: 41 else: rec.positions[2]
  let u_right_encoder = uint64(cast[uint32](rec.right_encoder))
  outBuf[at2 + 0] = uint8((u_right_encoder shr 0) and 0xff'u64)
  outBuf[at2 + 1] = uint8((u_right_encoder shr 8) and 0xff'u64)
  outBuf[at2 + 2] = uint8((u_right_encoder shr 16) and 0xff'u64)
  outBuf[at2 + 3] = uint8((u_right_encoder shr 24) and 0xff'u64)
  let at3 = if rec.wireSize == 0: 45 else: rec.positions[3]
  let u_battery = uint64(cast[uint32](rec.battery))
  outBuf[at3 + 0] = uint8((u_battery shr 0) and 0xff'u64)
  outBuf[at3 + 1] = uint8((u_battery shr 8) and 0xff'u64)
  outBuf[at3 + 2] = uint8((u_battery shr 16) and 0xff'u64)
  outBuf[at3 + 3] = uint8((u_battery shr 24) and 0xff'u64)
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
const DXL_TORQUE_DISABLE* = 0'i32
const DXL_TORQUE_ENABLE* = 1'i32
const DXL_MODE_CURRENT* = 0'i32
const DXL_MODE_VELOCITY* = 1'i32
const DXL_MODE_POSITION* = 3'i32
const DXL_MODE_EXT_POSITION* = 4'i32
const TB3_BUMPER_NONE* = 0'i32
const DXL_COMM_SUCCESS* = 0'i32

proc wrosReadI32Le(b: openArray[byte], off: int): int32 =
  let u = uint32(b[off]) or (uint32(b[off + 1]) shl 8) or (uint32(b[off + 2]) shl 16) or (uint32(b[off + 3]) shl 24)
  cast[int32](u)

proc wrosWriteI32Le(b: var openArray[byte], off: int, v: int32) =
  let u = cast[uint32](v)
  b[off] = uint8(u and 0xff'u32); b[off + 1] = uint8((u shr 8) and 0xff'u32)
  b[off + 2] = uint8((u shr 16) and 0xff'u32); b[off + 3] = uint8((u shr 24) and 0xff'u32)

type
  DynamixelOperatingModeCmd* = object
    dxlMotorId*: int32
    operatingMode*: int32
    torqueEnableBit*: int32
    protocolVer*: int32
    baudrateCode*: int32
  DynamixelSyncGoalCmd* = object
    servoCount*: int32
    targetMotorId*: int32
    goalTickPos*: int32
    profileVelTicks*: int32
    goalCurrentMa*: int32
  DynamixelRegisterIoCmd* = object
    regAddr*: int32
    regWidthBytes*: int32
    regVal*: int32
    tb3SoundId*: int32
    ledStatusBit*: int32
  DynamixelBusTelemetry* = object
    bumperStateMask*: int32
    battVoltageMv*: int32
    leftEncTicks*: int32
    rightEncTicks*: int32
    hwErrStatus*: int32
  DynamixelTorqueModeClient* = object
    client*: RobotClient
    nextSeq*: uint64
  DynamixelSyncWriteClient* = object
    client*: RobotClient
    nextSeq*: uint64
  DynamixelControlTableClient* = object
    client*: RobotClient
    nextSeq*: uint64
  DynamixelBusTelemetryClient* = object
    client*: RobotClient
    nextSeq*: uint64
  MujocoDriverResult* = object
    remoteStatus*: uint64
    bodyLen*: uint64
    echoedSeq*: uint64

proc sampleDynamixelOperatingModeCmd*(): DynamixelOperatingModeCmd =
  result.dxlMotorId = 1'i32
  result.operatingMode = 3'i32
  result.torqueEnableBit = 1'i32
  result.protocolVer = 2'i32
  result.baudrateCode = 3'i32

proc validate*(r: DynamixelOperatingModeCmd): bool =
  if r.dxlMotorId < 1'i32 or r.dxlMotorId > 252'i32: return false
  if r.operatingMode < 0'i32 or r.operatingMode > 16'i32: return false
  if r.torqueEnableBit < 0'i32 or r.torqueEnableBit > 1'i32: return false
  if r.protocolVer < 1'i32 or r.protocolVer > 2'i32: return false
  if r.baudrateCode < 0'i32 or r.baudrateCode > 7'i32: return false
  true

proc encode*(r: DynamixelOperatingModeCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464998401'i32)
  wrosWriteI32Le(outBuf, 4, r.dxlMotorId)
  wrosWriteI32Le(outBuf, 8, r.operatingMode)
  wrosWriteI32Le(outBuf, 12, r.torqueEnableBit)
  wrosWriteI32Le(outBuf, 16, r.protocolVer)
  wrosWriteI32Le(outBuf, 20, r.baudrateCode)
  24

proc decodeDynamixelOperatingModeCmd*(data: openArray[byte], recOut: var DynamixelOperatingModeCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464998401'i32: return false
  recOut.dxlMotorId = wrosReadI32Le(data, 4)
  recOut.operatingMode = wrosReadI32Le(data, 8)
  recOut.torqueEnableBit = wrosReadI32Le(data, 12)
  recOut.protocolVer = wrosReadI32Le(data, 16)
  recOut.baudrateCode = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleDynamixelSyncGoalCmd*(): DynamixelSyncGoalCmd =
  result.servoCount = 4'i32
  result.targetMotorId = 2'i32
  result.goalTickPos = 2048'i32
  result.profileVelTicks = 150'i32
  result.goalCurrentMa = 600'i32

proc validate*(r: DynamixelSyncGoalCmd): bool =
  if r.servoCount < 1'i32 or r.servoCount > 12'i32: return false
  if r.targetMotorId < 1'i32 or r.targetMotorId > 252'i32: return false
  if r.goalTickPos < -1048575'i32 or r.goalTickPos > 1048575'i32: return false
  if r.profileVelTicks < 0'i32 or r.profileVelTicks > 32767'i32: return false
  if r.goalCurrentMa < -5000'i32 or r.goalCurrentMa > 5000'i32: return false
  true

proc encode*(r: DynamixelSyncGoalCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464998402'i32)
  wrosWriteI32Le(outBuf, 4, r.servoCount)
  wrosWriteI32Le(outBuf, 8, r.targetMotorId)
  wrosWriteI32Le(outBuf, 12, r.goalTickPos)
  wrosWriteI32Le(outBuf, 16, r.profileVelTicks)
  wrosWriteI32Le(outBuf, 20, r.goalCurrentMa)
  24

proc decodeDynamixelSyncGoalCmd*(data: openArray[byte], recOut: var DynamixelSyncGoalCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464998402'i32: return false
  recOut.servoCount = wrosReadI32Le(data, 4)
  recOut.targetMotorId = wrosReadI32Le(data, 8)
  recOut.goalTickPos = wrosReadI32Le(data, 12)
  recOut.profileVelTicks = wrosReadI32Le(data, 16)
  recOut.goalCurrentMa = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleDynamixelRegisterIoCmd*(): DynamixelRegisterIoCmd =
  result.regAddr = 116'i32
  result.regWidthBytes = 4'i32
  result.regVal = 2048'i32
  result.tb3SoundId = 1'i32
  result.ledStatusBit = 1'i32

proc validate*(r: DynamixelRegisterIoCmd): bool =
  if r.regAddr < 0'i32 or r.regAddr > 650'i32: return false
  if r.regWidthBytes < 1'i32 or r.regWidthBytes > 4'i32: return false
  if r.regVal < -1000000'i32 or r.regVal > 1000000'i32: return false
  if r.tb3SoundId < 0'i32 or r.tb3SoundId > 6'i32: return false
  if r.ledStatusBit < 0'i32 or r.ledStatusBit > 1'i32: return false
  true

proc encode*(r: DynamixelRegisterIoCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464998403'i32)
  wrosWriteI32Le(outBuf, 4, r.regAddr)
  wrosWriteI32Le(outBuf, 8, r.regWidthBytes)
  wrosWriteI32Le(outBuf, 12, r.regVal)
  wrosWriteI32Le(outBuf, 16, r.tb3SoundId)
  wrosWriteI32Le(outBuf, 20, r.ledStatusBit)
  24

proc decodeDynamixelRegisterIoCmd*(data: openArray[byte], recOut: var DynamixelRegisterIoCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464998403'i32: return false
  recOut.regAddr = wrosReadI32Le(data, 4)
  recOut.regWidthBytes = wrosReadI32Le(data, 8)
  recOut.regVal = wrosReadI32Le(data, 12)
  recOut.tb3SoundId = wrosReadI32Le(data, 16)
  recOut.ledStatusBit = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleDynamixelBusTelemetry*(): DynamixelBusTelemetry =
  result.bumperStateMask = 0'i32
  result.battVoltageMv = 11800'i32
  result.leftEncTicks = 4096'i32
  result.rightEncTicks = 4100'i32
  result.hwErrStatus = 0'i32

proc validate*(r: DynamixelBusTelemetry): bool =
  if r.bumperStateMask < 0'i32 or r.bumperStateMask > 15'i32: return false
  if r.battVoltageMv < 9500'i32 or r.battVoltageMv > 13200'i32: return false
  if r.leftEncTicks < -10000000'i32 or r.leftEncTicks > 10000000'i32: return false
  if r.rightEncTicks < -10000000'i32 or r.rightEncTicks > 10000000'i32: return false
  if r.hwErrStatus < 0'i32 or r.hwErrStatus > 255'i32: return false
  true

proc encode*(r: DynamixelBusTelemetry, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464998404'i32)
  wrosWriteI32Le(outBuf, 4, r.bumperStateMask)
  wrosWriteI32Le(outBuf, 8, r.battVoltageMv)
  wrosWriteI32Le(outBuf, 12, r.leftEncTicks)
  wrosWriteI32Le(outBuf, 16, r.rightEncTicks)
  wrosWriteI32Le(outBuf, 20, r.hwErrStatus)
  24

proc decodeDynamixelBusTelemetry*(data: openArray[byte], recOut: var DynamixelBusTelemetry): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464998404'i32: return false
  recOut.bumperStateMask = wrosReadI32Le(data, 4)
  recOut.battVoltageMv = wrosReadI32Le(data, 8)
  recOut.leftEncTicks = wrosReadI32Le(data, 12)
  recOut.rightEncTicks = wrosReadI32Le(data, 16)
  recOut.hwErrStatus = wrosReadI32Le(data, 20)
  recOut.validate()

proc initDynamixelTorqueModeClient*(client: RobotClient): DynamixelTorqueModeClient =
  DynamixelTorqueModeClient(client: client, nextSeq: 1'u64)

proc setOperatingModeAndTorque*(s: var DynamixelTorqueModeClient, cmd: DynamixelOperatingModeCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initDynamixelSyncWriteClient*(client: RobotClient): DynamixelSyncWriteClient =
  DynamixelSyncWriteClient(client: client, nextSeq: 1'u64)

proc groupSyncWriteGoalPositions*(s: var DynamixelSyncWriteClient, cmd: DynamixelSyncGoalCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initDynamixelControlTableClient*(client: RobotClient): DynamixelControlTableClient =
  DynamixelControlTableClient(client: client, nextSeq: 1'u64)

proc writeControlTableRegister*(s: var DynamixelControlTableClient, cmd: DynamixelRegisterIoCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initDynamixelBusTelemetryClient*(client: RobotClient): DynamixelBusTelemetryClient =
  DynamixelBusTelemetryClient(client: client, nextSeq: 1'u64)

proc decodeTurtleBot3SensorState*(s: var DynamixelBusTelemetryClient, cmd: DynamixelBusTelemetry, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitFeedbackSeq(seq, wire, dst, writtenOut)

const NativeMethodChunks = [
  ",PortHandler::openPort,PortHandler::setBaudRate,PacketHandler::ping,PacketHandler::write1ByteTxRx,PacketHandler::write4ByteTxRx,PacketHandler::read4ByteTxRx,GroupSyncWrite::addParam,GroupSyncWrite::txPacket,GroupSyncRead::txRxPacket,GroupBulkWrite::txPacket,GroupBulkRead::txRxPacket,TurtleBot3::drive,TurtleBot3::setSound,TurtleBot3::getSensorState,PortHandler::closePort,PacketHandler::getRxPacketError,",
]
const NativeGroupChunks = [
  ",dynamixel_sdk,turtlebot3_msgs,dynamixel_workbench_msgs,",
]
proc hasNativeMethod*(name: string): bool = wrosChunkContains(NativeMethodChunks, name)
proc hasNativeGroup*(name: string): bool = wrosChunkContains(NativeGroupChunks, name)
const MujocoSubmitBytes* = 288
const MujocoResultBytes* = 40
const MujocoStatusOutOfRange* = 13'u64
const MujocoNq* = 27
const MujocoNv* = 26
const MujocoNu* = 20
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
