# Complete booster Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.
import wros_platform_obs

const ExtensionModule* = "uwvm_ros_v2.platform_extension.booster.v1"
const DefaultVersion* = 0'u32
const DefaultProfileId* = 1381128135'u32
const HasProfile* = true
const HasRt* = false
const BigEndianCdrFlag* = 1'u64 shl 32
const RmwBufferFlag* = 1'u64 shl 33
const WireTypeCount* = 44
const ProfileCount* = 3
const OfficialRecordCount* = 44
const OfficialConstantCount* = 22
const RouteCount* = 256
const RouteSampleCount* = 16
const FeedbackRouteCount* = 77
const CommandRouteCount* = 179
const RtOpCount* = 0
const NativeMethodCount* = 16

const PROFILE_DDS_0_1_0* = 2156572553'u32
const PROFILE_ROBOCUP_0_0_0* = 3719475107'u32
const PROFILE_ROS2_0_0_0* = 1381128135'u32
const WIRE_TYPE_BOOSTER_INTERFACE_MSG_ODOMETER* = 133884411'u32
const WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE* = 232456162'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3* = 330273489'u32
const WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTSTATESMSG* = 921379441'u32
const WIRE_TYPE_STD_MSGS_MSG_HEADER* = 1051438685'u32
const WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_RESPONSE* = 1212298560'u32
const WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO* = 1264000006'u32
const WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDCOMMAND* = 1328383740'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE* = 1403995258'u32
const WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2* = 1505041768'u32
const WIRE_TYPE_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG* = 1539807115'u32
const WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORSTATE* = 1566055396'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT* = 1571244019'u32
const WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWCMD* = 1574650312'u32
const WIRE_TYPE_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE* = 1590628540'u32
const WIRE_TYPE_SENSOR_MSGS_MSG_IMU* = 1719955074'u32
const WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORCMD* = 1741710169'u32
const WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIRESPMSG* = 1759816953'u32
const WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTREPLAYTRAJID* = 1794595277'u32
const WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE* = 1872740098'u32
const WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDACTIONSTATUS* = 1896550415'u32
const WIRE_TYPE_BOOSTER_INTERFACE_MSG_REMOTECONTROLLERSTATE* = 1912194301'u32
const WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY* = 1939916691'u32
const WIRE_TYPE_BOOSTER_INTERFACE_MSG_PRONEBODYCONTROLSTATUS* = 2035415419'u32
const WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST* = 2356305858'u32
const WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_REQUEST* = 2423911084'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE* = 2430634955'u32
const WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIREQMSG* = 2625770875'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST* = 2728878210'u32
const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME* = 2749373673'u32
const WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE* = 2818941008'u32
const WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_REQUEST* = 2949663358'u32
const WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDDDSMSG* = 3202059037'u32
const WIRE_TYPE_BOOSTER_INTERFACE_MSG_IMUSTATE* = 3345205692'u32
const WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDPARAM* = 3398891788'u32
const WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD* = 3512663715'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION* = 3542516987'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE* = 3617021779'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM* = 3634546013'u32
const WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWSTATE* = 3714408117'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED* = 3741478445'u32
const WIRE_TYPE_BOOSTER_INTERFACE_MSG_SUBTITLE* = 3785134926'u32
const WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_RESPONSE* = 3951959874'u32
const WIRE_TYPE_BOOSTER_INTERFACE_MSG_RAWBYTESMSG* = 4207518768'u32
const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_DOUBLE_CLICK* = 1'i32
const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_END* = 1'i32
const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_HOLD* = 0'i32
const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_START* = 1'i32
const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_DOWN* = 0'i32
const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_UP* = 1'i32
const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_SINGLE_CLICK* = 0'i32
const CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_TRIPLE_CLICK* = 0'i32
const CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_HAS_FALLEN* = 2'i32
const CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_FALLING* = 1'i32
const CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_GETTING_UP* = 3'i32
const CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_READY* = 0'i32
const CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_PARALLEL* = 0'i32
const CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_SERIAL* = 1'i32
const CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32* = 7'i32
const CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64* = 8'i32
const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16* = 3'i32
const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32* = 5'i32
const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8* = 1'i32
const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16* = 4'i32
const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32* = 6'i32
const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8* = 2'i32

const OfficialRecordChunks = [
  ",booster_interface/msg/BoosterApiReqMsg,booster_interface/msg/BoosterApiRespMsg,booster_interface/msg/ButtonEventMsg,booster_interface/msg/FallDownState,booster_interface/msg/HandActionStatus,booster_interface/msg/HandCommand,booster_interface/msg/HandDdsMsg,booster_interface/msg/HandParam,booster_interface/msg/ImuState,booster_interface/msg/LowCmd,booster_interface/msg/LowState,booster_interface/msg/MotorCmd,booster_interface/msg/MotorState,booster_interface/msg/Odometer,booster_interface/msg/ProneBodyControlStatus,booster_interface/msg/RawBytesMsg,booster_interface/msg/RemoteControllerState,booster_interface/msg/RobotReplayTrajID,booster_interface/msg/RobotStatesMsg,booster_interface/msg/Subtitle,booster_interface/srv/AgentService_Request,booster_interface/srv/AgentService_Response,booster_interface/srv/RpcService_Request,booster_interface/srv/RpcService_Response,builtin_interfaces/msg/Time,geometry_msgs/msg/Point,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistWithCovariance,geometry_msgs/msg/Vector3,nav_msgs/msg/Odometry,sensor_msgs/msg/CameraInfo,sensor_msgs/msg/Image,sensor_msgs/msg/Imu,sensor_msgs/msg/JointState,sensor_msgs/msg/PointCloud2,sensor_msgs/msg/PointField,sensor_msgs/msg/RegionOfInterest,std_msgs/msg/Header,tf2_msgs/msg/TFMessage,",
]
const RouteChunks = [
  ",/ai_subtitle,/battery_state,/booster/audio/bluetooth_events,/booster/audio/errors,/booster/audio/events,/booster/audio/progress,/CameraApiTopic,/HandEyeCalibApiTopic,/HandEyeCalibApiTopic,/HandEyeCalibApiTopic,/LightControlApiTopic,/HandEyeCalibApiTopic,/HandEyeCalibApiTopic,/booster_rpc_service,/booster_rpc_service,/booster_rpc_service,",
]
const FeedbackRouteChunks = [
  ",/ai_subtitle,/battery_state,/booster/audio/bluetooth_events,/booster/audio/errors,/booster/audio/events,/booster/audio/progress,",
]
const CommandRouteChunks = [
  ",/CameraApiTopic,/HandEyeCalibApiTopic,/LightControlApiTopic,/booster_rpc_service,",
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
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.booster.v1"), import_name("version"))) extern uint32_t uwrosv2_nim_plat_booster_version(void);""".}
proc rawVersionImpl(): uint32 {.importc: "uwrosv2_nim_plat_booster_version", cdecl.}
proc rawVersion*(): uint32 {.cdecl.} = rawVersionImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.booster.v1"), import_name("profile"))) extern uint32_t uwrosv2_nim_plat_booster_profile(void);""".}
proc rawProfileImpl(): uint32 {.importc: "uwrosv2_nim_plat_booster_profile", cdecl.}
proc rawProfile*(): uint32 {.cdecl.} = rawProfileImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.booster.v1"), import_name("wire.encode"))) extern uint32_t uwrosv2_nim_plat_booster_wire_encode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawEncodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_booster_wire_encode", cdecl.}
proc rawEncode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawEncodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.booster.v1"), import_name("wire.decode"))) extern uint32_t uwrosv2_nim_plat_booster_wire_decode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawDecodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_booster_wire_decode", cdecl.}
proc rawDecode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawDecodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.booster.v1"), import_name("feedback.submit"))) extern uint32_t uwrosv2_nim_plat_booster_feedback_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_booster_feedback_submit", cdecl.}
proc rawFeedbackSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.booster.v1"), import_name("feedback.take"))) extern uint32_t uwrosv2_nim_plat_booster_feedback_take(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackTakeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_booster_feedback_take", cdecl.}
proc rawFeedbackTake*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackTakeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.booster.v1"), import_name("command.submit"))) extern uint32_t uwrosv2_nim_plat_booster_command_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_booster_command_submit", cdecl.}
proc rawCommandSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.booster.v1"), import_name("command.result"))) extern uint32_t uwrosv2_nim_plat_booster_command_result(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandResultImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_booster_command_result", cdecl.}
proc rawCommandResult*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandResultImpl(a0, a1, a2, a3, a4, a5, a6)

type
  ObservationRecord* = object
    wire: array[43, byte]
    positions: array[3, int]
    wireSize: int
    rpy*: float32
    gyro*: float32
    acc*: float32
  RobotClient* = object
    memoryIndex*: uint32
    capability*: uint64

proc sampleObservation*(): ObservationRecord =
  result.rpy = 0.25'f32
  result.gyro = -1.5'f32
  result.acc = 9.75'f32

proc decodeObservation*(data: openArray[byte], recOut: var ObservationRecord): bool =
  if data.len > recOut.wire.len: return false
  recOut.wireSize = data.len
  for i in 0 ..< data.len: recOut.wire[i] = data[i]
  var v_rpy: float32
  if not read_rpy(data, 1, v_rpy, addr recOut.positions[0]): return false
  recOut.rpy = v_rpy
  var v_gyro: float32
  if not read_gyro(data, 1, v_gyro, addr recOut.positions[1]): return false
  recOut.gyro = v_gyro
  var v_acc: float32
  if not read_acc(data, 1, v_acc, addr recOut.positions[2]): return false
  recOut.acc = v_acc
  return true

proc encodeObservation*(rec: ObservationRecord, outBuf: var openArray[byte]): int =
  let size = if rec.wireSize == 0: sampleFrame.len else: rec.wireSize
  if outBuf.len < size: return 0
  for i in 0 ..< size: outBuf[i] = if rec.wireSize == 0: sampleFrame[i] else: rec.wire[i]
  let at0 = if rec.wireSize == 0: 8 else: rec.positions[0]
  let u_rpy = uint64(cast[uint32](rec.rpy))
  outBuf[at0 + 0] = uint8((u_rpy shr 0) and 0xff'u64)
  outBuf[at0 + 1] = uint8((u_rpy shr 8) and 0xff'u64)
  outBuf[at0 + 2] = uint8((u_rpy shr 16) and 0xff'u64)
  outBuf[at0 + 3] = uint8((u_rpy shr 24) and 0xff'u64)
  if outBuf[1] == 0:
    for k in 0 ..< 2: swap(outBuf[at0+k], outBuf[at0+3-k])
  let at1 = if rec.wireSize == 0: 20 else: rec.positions[1]
  let u_gyro = uint64(cast[uint32](rec.gyro))
  outBuf[at1 + 0] = uint8((u_gyro shr 0) and 0xff'u64)
  outBuf[at1 + 1] = uint8((u_gyro shr 8) and 0xff'u64)
  outBuf[at1 + 2] = uint8((u_gyro shr 16) and 0xff'u64)
  outBuf[at1 + 3] = uint8((u_gyro shr 24) and 0xff'u64)
  if outBuf[1] == 0:
    for k in 0 ..< 2: swap(outBuf[at1+k], outBuf[at1+3-k])
  let at2 = if rec.wireSize == 0: 32 else: rec.positions[2]
  let u_acc = uint64(cast[uint32](rec.acc))
  outBuf[at2 + 0] = uint8((u_acc shr 0) and 0xff'u64)
  outBuf[at2 + 1] = uint8((u_acc shr 8) and 0xff'u64)
  outBuf[at2 + 2] = uint8((u_acc shr 16) and 0xff'u64)
  outBuf[at2 + 3] = uint8((u_acc shr 24) and 0xff'u64)
  if outBuf[1] == 0:
    for k in 0 ..< 2: swap(outBuf[at2+k], outBuf[at2+3-k])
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
  var raw: array[43, byte]
  let n = encodeObservation(rec, raw)
  if n <= 0: return 22'u32
  c.encodeWire(typeId, bigEndian, raw[0 ..< n], dst, writtenOut)

const DomainDof* = 23
const DomainControlHz* = 500'u32
const BOOSTER_MODE_DAMPING* = 0'i32
const BOOSTER_MODE_PREPARE* = 1'i32
const BOOSTER_MODE_WALKING* = 2'i32
const BOOSTER_MODE_CUSTOM* = 3'i32
const BOOSTER_HAND_LEFT* = 0'i32
const BOOSTER_HAND_RIGHT* = 1'i32
const BOOSTER_LED_READY* = 2'i32
const BOOSTER_SUBTITLE_EN* = 1'i32

proc wrosReadI32Le(b: openArray[byte], off: int): int32 =
  let u = uint32(b[off]) or (uint32(b[off + 1]) shl 8) or (uint32(b[off + 2]) shl 16) or (uint32(b[off + 3]) shl 24)
  cast[int32](u)

proc wrosWriteI32Le(b: var openArray[byte], off: int, v: int32) =
  let u = cast[uint32](v)
  b[off] = uint8(u and 0xff'u32); b[off + 1] = uint8((u shr 8) and 0xff'u32)
  b[off + 2] = uint8((u shr 16) and 0xff'u32); b[off + 3] = uint8((u shr 24) and 0xff'u32)

type
  BoosterLocoModeCmd* = object
    locoModeCode*: int32
    prepareHeightMm*: int32
    gaitEnableBit*: int32
    recoverTriggerBit*: int32
    apiTokenId*: int32
  BoosterLowMotorCmd* = object
    motorSlotIdx*: int32
    posQMrad*: int32
    velDqMradS*: int32
    kpGainMilli*: int32
    kdGainMilli*: int32
  BoosterHeadHandAuxCmd* = object
    handSideCode*: int32
    headPitchMrad*: int32
    headYawMrad*: int32
    handClosePermille*: int32
    ledPatternCode*: int32
  BoosterDiagTelemetry* = object
    locoModeCode*: int32
    imuPitchMrad*: int32
    bodyVxMmS*: int32
    battSocPct*: int32
    tempMaxMc*: int32
  BoosterLocoModeClient* = object
    client*: RobotClient
    nextSeq*: uint64
  BoosterLowMotorClient* = object
    client*: RobotClient
    nextSeq*: uint64
  BoosterHeadHandAuxClient* = object
    client*: RobotClient
    nextSeq*: uint64
  BoosterDiagTelemetryClient* = object
    client*: RobotClient
    nextSeq*: uint64
  MujocoDriverResult* = object
    remoteStatus*: uint64
    bodyLen*: uint64
    echoedSeq*: uint64

proc sampleBoosterLocoModeCmd*(): BoosterLocoModeCmd =
  result.locoModeCode = 2'i32
  result.prepareHeightMm = 680'i32
  result.gaitEnableBit = 1'i32
  result.recoverTriggerBit = 0'i32
  result.apiTokenId = 2001'i32

proc validate*(r: BoosterLocoModeCmd): bool =
  if r.locoModeCode < 0'i32 or r.locoModeCode > 5'i32: return false
  if r.prepareHeightMm < 200'i32 or r.prepareHeightMm > 900'i32: return false
  if r.gaitEnableBit < 0'i32 or r.gaitEnableBit > 1'i32: return false
  if r.recoverTriggerBit < 0'i32 or r.recoverTriggerBit > 1'i32: return false
  if r.apiTokenId < 1000'i32 or r.apiTokenId > 9999'i32: return false
  true

proc encode*(r: BoosterLocoModeCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464992769'i32)
  wrosWriteI32Le(outBuf, 4, r.locoModeCode)
  wrosWriteI32Le(outBuf, 8, r.prepareHeightMm)
  wrosWriteI32Le(outBuf, 12, r.gaitEnableBit)
  wrosWriteI32Le(outBuf, 16, r.recoverTriggerBit)
  wrosWriteI32Le(outBuf, 20, r.apiTokenId)
  24

proc decodeBoosterLocoModeCmd*(data: openArray[byte], recOut: var BoosterLocoModeCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464992769'i32: return false
  recOut.locoModeCode = wrosReadI32Le(data, 4)
  recOut.prepareHeightMm = wrosReadI32Le(data, 8)
  recOut.gaitEnableBit = wrosReadI32Le(data, 12)
  recOut.recoverTriggerBit = wrosReadI32Le(data, 16)
  recOut.apiTokenId = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleBoosterLowMotorCmd*(): BoosterLowMotorCmd =
  result.motorSlotIdx = 4'i32
  result.posQMrad = 350'i32
  result.velDqMradS = 900'i32
  result.kpGainMilli = 45000'i32
  result.kdGainMilli = 2500'i32

proc validate*(r: BoosterLowMotorCmd): bool =
  if r.motorSlotIdx < 0'i32 or r.motorSlotIdx > 22'i32: return false
  if r.posQMrad < -3142'i32 or r.posQMrad > 3142'i32: return false
  if r.velDqMradS < -8000'i32 or r.velDqMradS > 8000'i32: return false
  if r.kpGainMilli < 0'i32 or r.kpGainMilli > 500000'i32: return false
  if r.kdGainMilli < 0'i32 or r.kdGainMilli > 50000'i32: return false
  true

proc encode*(r: BoosterLowMotorCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464992770'i32)
  wrosWriteI32Le(outBuf, 4, r.motorSlotIdx)
  wrosWriteI32Le(outBuf, 8, r.posQMrad)
  wrosWriteI32Le(outBuf, 12, r.velDqMradS)
  wrosWriteI32Le(outBuf, 16, r.kpGainMilli)
  wrosWriteI32Le(outBuf, 20, r.kdGainMilli)
  24

proc decodeBoosterLowMotorCmd*(data: openArray[byte], recOut: var BoosterLowMotorCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464992770'i32: return false
  recOut.motorSlotIdx = wrosReadI32Le(data, 4)
  recOut.posQMrad = wrosReadI32Le(data, 8)
  recOut.velDqMradS = wrosReadI32Le(data, 12)
  recOut.kpGainMilli = wrosReadI32Le(data, 16)
  recOut.kdGainMilli = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleBoosterHeadHandAuxCmd*(): BoosterHeadHandAuxCmd =
  result.handSideCode = 0'i32
  result.headPitchMrad = 150'i32
  result.headYawMrad = -100'i32
  result.handClosePermille = 500'i32
  result.ledPatternCode = 2'i32

proc validate*(r: BoosterHeadHandAuxCmd): bool =
  if r.handSideCode < 0'i32 or r.handSideCode > 1'i32: return false
  if r.headPitchMrad < -600'i32 or r.headPitchMrad > 600'i32: return false
  if r.headYawMrad < -1200'i32 or r.headYawMrad > 1200'i32: return false
  if r.handClosePermille < 0'i32 or r.handClosePermille > 1000'i32: return false
  if r.ledPatternCode < 0'i32 or r.ledPatternCode > 7'i32: return false
  true

proc encode*(r: BoosterHeadHandAuxCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464992771'i32)
  wrosWriteI32Le(outBuf, 4, r.handSideCode)
  wrosWriteI32Le(outBuf, 8, r.headPitchMrad)
  wrosWriteI32Le(outBuf, 12, r.headYawMrad)
  wrosWriteI32Le(outBuf, 16, r.handClosePermille)
  wrosWriteI32Le(outBuf, 20, r.ledPatternCode)
  24

proc decodeBoosterHeadHandAuxCmd*(data: openArray[byte], recOut: var BoosterHeadHandAuxCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464992771'i32: return false
  recOut.handSideCode = wrosReadI32Le(data, 4)
  recOut.headPitchMrad = wrosReadI32Le(data, 8)
  recOut.headYawMrad = wrosReadI32Le(data, 12)
  recOut.handClosePermille = wrosReadI32Le(data, 16)
  recOut.ledPatternCode = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleBoosterDiagTelemetry*(): BoosterDiagTelemetry =
  result.locoModeCode = 2'i32
  result.imuPitchMrad = 12'i32
  result.bodyVxMmS = 800'i32
  result.battSocPct = 89'i32
  result.tempMaxMc = 41200'i32

proc validate*(r: BoosterDiagTelemetry): bool =
  if r.locoModeCode < 0'i32 or r.locoModeCode > 5'i32: return false
  if r.imuPitchMrad < -1570'i32 or r.imuPitchMrad > 1570'i32: return false
  if r.bodyVxMmS < -2000'i32 or r.bodyVxMmS > 2500'i32: return false
  if r.battSocPct < 0'i32 or r.battSocPct > 100'i32: return false
  if r.tempMaxMc < -10000'i32 or r.tempMaxMc > 95000'i32: return false
  true

proc encode*(r: BoosterDiagTelemetry, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464992772'i32)
  wrosWriteI32Le(outBuf, 4, r.locoModeCode)
  wrosWriteI32Le(outBuf, 8, r.imuPitchMrad)
  wrosWriteI32Le(outBuf, 12, r.bodyVxMmS)
  wrosWriteI32Le(outBuf, 16, r.battSocPct)
  wrosWriteI32Le(outBuf, 20, r.tempMaxMc)
  24

proc decodeBoosterDiagTelemetry*(data: openArray[byte], recOut: var BoosterDiagTelemetry): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464992772'i32: return false
  recOut.locoModeCode = wrosReadI32Le(data, 4)
  recOut.imuPitchMrad = wrosReadI32Le(data, 8)
  recOut.bodyVxMmS = wrosReadI32Le(data, 12)
  recOut.battSocPct = wrosReadI32Le(data, 16)
  recOut.tempMaxMc = wrosReadI32Le(data, 20)
  recOut.validate()

proc initBoosterLocoModeClient*(client: RobotClient): BoosterLocoModeClient =
  BoosterLocoModeClient(client: client, nextSeq: 1'u64)

proc changeLocomotionMode*(s: var BoosterLocoModeClient, cmd: BoosterLocoModeCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initBoosterLowMotorClient*(client: RobotClient): BoosterLowMotorClient =
  BoosterLowMotorClient(client: client, nextSeq: 1'u64)

proc publishLowLevelMotorCmd*(s: var BoosterLowMotorClient, cmd: BoosterLowMotorCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initBoosterHeadHandAuxClient*(client: RobotClient): BoosterHeadHandAuxClient =
  BoosterHeadHandAuxClient(client: client, nextSeq: 1'u64)

proc rotateHeadAndControlHand*(s: var BoosterHeadHandAuxClient, cmd: BoosterHeadHandAuxCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initBoosterDiagTelemetryClient*(client: RobotClient): BoosterDiagTelemetryClient =
  BoosterDiagTelemetryClient(client: client, nextSeq: 1'u64)

proc decodeImuAndMotorDiag*(s: var BoosterDiagTelemetryClient, cmd: BoosterDiagTelemetry, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitFeedbackSeq(seq, wire, dst, writtenOut)

const NativeMethodChunks = [
  ",B1LocoClient::Init,B1LocoClient::ChangeMode,B1LocoClient::Move,B1LocoClient::RotateHead,B1LocoClient::GetMode,B1LocoClient::ControlDexterousHand,B1LocoClient::WaveHand,B1LocoClient::Handshake,B1LocoClient::SwitchHandEndEffectorControlMode,B1LocoClient::SendApiRequest,B1LowClient::Init,B1LowClient::PublishLowCmd,B1LowClient::SubscribeLowState,B1LowClient::SubscribeImu,B1LowClient::SubscribeOdometer,B1AudioClient::SubscribeSubtitle,",
]
const NativeGroupChunks = [
  ",booster_interface,booster_robotics_sdk,",
]
proc hasNativeMethod*(name: string): bool = wrosChunkContains(NativeMethodChunks, name)
proc hasNativeGroup*(name: string): bool = wrosChunkContains(NativeGroupChunks, name)
const MujocoSubmitBytes* = 288
const MujocoResultBytes* = 40
const MujocoStatusOutOfRange* = 13'u64
const MujocoNq* = 30
const MujocoNv* = 29
const MujocoNu* = 23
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
