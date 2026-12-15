# Complete deep_robotics Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.
import wros_platform_obs

const ExtensionModule* = "uwvm_ros_v2.platform_extension.deep_robotics.v1"
const DefaultVersion* = 65792'u32
const DefaultProfileId* = 247606524'u32
const HasProfile* = true
const HasRt* = false
const BigEndianCdrFlag* = 1'u64 shl 32
const RmwBufferFlag* = 1'u64 shl 33
const WireTypeCount* = 44
const ProfileCount* = 21
const OfficialRecordCount* = 44
const OfficialConstantCount* = 14
const RouteCount* = 435
const RouteSampleCount* = 16
const FeedbackRouteCount* = 197
const CommandRouteCount* = 238
const RtOpCount* = 0
const NativeMethodCount* = 16

const PROFILE_DR02_MONITOR_1_0_0* = 1560655757'u32
const PROFILE_DR02_PRO_SIM_1_2_0* = 4030549708'u32
const PROFILE_DR02_PRO_1_4_0* = 2278995488'u32
const PROFILE_DR02_STD_SIM_1_2_0* = 4005795130'u32
const PROFILE_DR02_STD_1_3_0* = 2332643467'u32
const PROFILE_DRDDS_1_1_0* = 247606524'u32
const PROFILE_LITE3_TRANSFER_0_0_0* = 3410881450'u32
const PROFILE_LITE3_UDP_0_1_0* = 2832499959'u32
const PROFILE_LITE3_1_3_0* = 3602970516'u32
const PROFILE_M20_MONITOR_1_0_0* = 2963382702'u32
const PROFILE_M20_PRO_1_4_1* = 2960084068'u32
const PROFILE_M20_1_4_1* = 1139889934'u32
const PROFILE_M20S_MONITOR_1_0_0* = 3213968151'u32
const PROFILE_M20S_1_4_1* = 13283751'u32
const PROFILE_ROBOTSERVER_SDK_MONITOR_0_1_0* = 749285645'u32
const PROFILE_S10_MONITOR_1_0_0* = 3586260183'u32
const PROFILE_S10_PIPER_1_0_0* = 1476170863'u32
const PROFILE_S10_1_4_1* = 422194407'u32
const PROFILE_X30_MONITOR_3_0_26* = 4011931858'u32
const PROFILE_X30_ROS1_4_0_0* = 3741754872'u32
const PROFILE_X30_UDP_2_2_90* = 83968907'u32
const WIRE_TYPE_DRDDS_MSG_JOINTSDATACMD* = 6503542'u32
const WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_RESPONSE* = 88451506'u32
const WIRE_TYPE_DRDDS_MSG_NAVSAT* = 320355540'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3* = 330273489'u32
const WIRE_TYPE_DRDDS_SRV_STDSRVINT32_RESPONSE* = 455343043'u32
const WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHT* = 500446598'u32
const WIRE_TYPE_DRDDS_MSG_BATTERYDATAVALUE* = 898730677'u32
const WIRE_TYPE_STD_MSGS_MSG_HEADER* = 1051438685'u32
const WIRE_TYPE_DRDDS_MSG_FAULTEVENTARRAY* = 1169682312'u32
const WIRE_TYPE_STD_MSGS_MSG_STRING* = 1195749121'u32
const WIRE_TYPE_SENSOR_MSGS_MSG_IMU* = 1719955074'u32
const WIRE_TYPE_DRDDS_MSG_IMUDATA* = 1833565664'u32
const WIRE_TYPE_DRDDS_MSG_MOTIONINFO* = 2075917733'u32
const WIRE_TYPE_DRDDS_MSG_GAITVALUE* = 2079150903'u32
const WIRE_TYPE_DRDDS_MSG_STDMSGINT32* = 2207489839'u32
const WIRE_TYPE_DRDDS_MSG_NAVCMDVALUE* = 2261145161'u32
const WIRE_TYPE_DRDDS_MSG_JOINTSCMD* = 2305776406'u32
const WIRE_TYPE_DRDDS_MSG_IMUDATAVALUE* = 2431855057'u32
const WIRE_TYPE_DRDDS_MSG_JOINTS* = 2447685958'u32
const WIRE_TYPE_DRDDS_MSG_STEERVALUE* = 2508219293'u32
const WIRE_TYPE_DRDDS_MSG_JOINTDATACMD* = 2528055727'u32
const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME* = 2749373673'u32
const WIRE_TYPE_DRDDS_MSG_JOINTSDATA* = 2828764262'u32
const WIRE_TYPE_DRDDS_MSG_STEER* = 2889427812'u32
const WIRE_TYPE_DRDDS_MSG_STDMSGFLOAT32* = 2891988608'u32
const WIRE_TYPE_DRDDS_MSG_BATTERYDATA* = 2960186268'u32
const WIRE_TYPE_DRDDS_MSG_MOTIONINFOVALUE* = 2985065866'u32
const WIRE_TYPE_DRDDS_MSG_MOTIONSTATEVALUE* = 3040727479'u32
const WIRE_TYPE_DRDDS_MSG_NAVSATVALUE* = 3047259309'u32
const WIRE_TYPE_DRDDS_MSG_JOINTCMDVALUE* = 3090543092'u32
const WIRE_TYPE_DRDDS_MSG_JOINTDATA* = 3199845825'u32
const WIRE_TYPE_DRDDS_MSG_STDSTATUS* = 3224625190'u32
const WIRE_TYPE_DRDDS_MSG_JOINTVALUE* = 3412194622'u32
const WIRE_TYPE_DRDDS_MSG_NAVCMD* = 3535129880'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION* = 3542516987'u32
const WIRE_TYPE_DRDDS_MSG_FAULTEVENT* = 3551257139'u32
const WIRE_TYPE_DRDDS_MSG_JOINTSDATACMDVALUE* = 3644397911'u32
const WIRE_TYPE_DRDDS_MSG_GAIT* = 3723199382'u32
const WIRE_TYPE_DRDDS_MSG_METATYPE* = 3852858626'u32
const WIRE_TYPE_DRDDS_MSG_MOTIONSTATE* = 3862930198'u32
const WIRE_TYPE_DRDDS_SRV_STDSRVINT32_REQUEST* = 3865500445'u32
const WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHTVALUE* = 3920556359'u32
const WIRE_TYPE_DRDDS_MSG_JOINTSDATAVALUE* = 4030343271'u32
const WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_REQUEST* = 4082438254'u32
const CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ALERT* = 6'i32
const CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_CRITICAL* = 5'i32
const CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_DEBUG* = 0'i32
const CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_EMERG* = 7'i32
const CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ERROR* = 4'i32
const CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_INFO* = 1'i32
const CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_NOTICE* = 2'i32
const CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_WARN* = 3'i32
const CONST_DRDDS_MSG_FAULTEVENT_TYPE_START* = 1'i32
const CONST_DRDDS_MSG_FAULTEVENT_TYPE_STOP* = 2'i32
const CONST_DRDDS_MSG_GAIT_GAIT_TROT* = 1'i32
const CONST_DRDDS_MSG_GAIT_GAIT_PRONK* = 2'i32
const CONST_DRDDS_MSG_ROBOTSTATE_MODE_STAND* = 1'i32
const CONST_DRDDS_MSG_ROBOTSTATE_MODE_DAMPING* = 0'i32

const OfficialRecordChunks = [
  ",builtin_interfaces/msg/Time,drdds/msg/BatteryData,drdds/msg/BatteryDataValue,drdds/msg/FaultEvent,drdds/msg/FaultEventArray,drdds/msg/Gait,drdds/msg/GaitValue,drdds/msg/ImuData,drdds/msg/ImuDataValue,drdds/msg/JointCmdValue,drdds/msg/JointData,drdds/msg/JointDataCmd,drdds/msg/JointValue,drdds/msg/Joints,drdds/msg/JointsCmd,drdds/msg/JointsData,drdds/msg/JointsDataCmd,drdds/msg/JointsDataCmdValue,drdds/msg/JointsDataValue,drdds/msg/LedStatusLight,drdds/msg/LedStatusLightValue,drdds/msg/MetaType,drdds/msg/MotionInfo,drdds/msg/MotionInfoValue,drdds/msg/MotionState,drdds/msg/MotionStateValue,drdds/msg/NavCmd,drdds/msg/NavCmdValue,drdds/msg/NavSat,drdds/msg/NavSatValue,drdds/msg/StdMsgFloat32,drdds/msg/StdMsgInt32,drdds/msg/StdStatus,drdds/msg/Steer,drdds/msg/SteerValue,drdds/srv/StdSrvInt32_Request,drdds/srv/StdSrvInt32_Response,drdds/srv/StdSrvString_Request,drdds/srv/StdSrvString_Response,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Vector3,sensor_msgs/msg/Imu,std_msgs/msg/Header,std_msgs/msg/String,",
]
const RouteChunks = [
  ",/monitor/3145729/15728640,/monitor/3145730/15728640,/monitor/3145828/15728640,/monitor/3145855/15728640,/IMU_DATA_BASE,/IMU_DATA_HEAD,/monitor/3145730/4194305,/DEVELOPER_MODE,/site_bind/drdds/srv/StdSrvInt32,/DEVELOPER_MODE,/site_bind/drdds/srv/StdSrvInt32,/monitor/3145729/1048578,/monitor/3145729/2097154,/monitor/3145729/3145730,/monitor/3145730/4194306,/monitor/3145828/5,",
]
const FeedbackRouteChunks = [
  ",/monitor/3145729/15728640,/monitor/3145730/15728640,/monitor/3145828/15728640,/monitor/3145855/15728640,/IMU_DATA_BASE,/IMU_DATA_HEAD,",
]
const CommandRouteChunks = [
  ",/monitor/3145730/4194305,/DEVELOPER_MODE,/site_bind/drdds/srv/StdSrvInt32,/monitor/3145729/1048578,/monitor/3145729/2097154,/monitor/3145729/3145730,/monitor/3145730/4194306,/monitor/3145828/5,",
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
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.deep_robotics.v1"), import_name("version"))) extern uint32_t uwrosv2_nim_plat_deep_robotics_version(void);""".}
proc rawVersionImpl(): uint32 {.importc: "uwrosv2_nim_plat_deep_robotics_version", cdecl.}
proc rawVersion*(): uint32 {.cdecl.} = rawVersionImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.deep_robotics.v1"), import_name("profile"))) extern uint32_t uwrosv2_nim_plat_deep_robotics_profile(void);""".}
proc rawProfileImpl(): uint32 {.importc: "uwrosv2_nim_plat_deep_robotics_profile", cdecl.}
proc rawProfile*(): uint32 {.cdecl.} = rawProfileImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.deep_robotics.v1"), import_name("wire.encode"))) extern uint32_t uwrosv2_nim_plat_deep_robotics_wire_encode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawEncodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_deep_robotics_wire_encode", cdecl.}
proc rawEncode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawEncodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.deep_robotics.v1"), import_name("wire.decode"))) extern uint32_t uwrosv2_nim_plat_deep_robotics_wire_decode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawDecodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_deep_robotics_wire_decode", cdecl.}
proc rawDecode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawDecodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.deep_robotics.v1"), import_name("feedback.submit"))) extern uint32_t uwrosv2_nim_plat_deep_robotics_feedback_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_deep_robotics_feedback_submit", cdecl.}
proc rawFeedbackSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.deep_robotics.v1"), import_name("feedback.take"))) extern uint32_t uwrosv2_nim_plat_deep_robotics_feedback_take(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackTakeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_deep_robotics_feedback_take", cdecl.}
proc rawFeedbackTake*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackTakeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.deep_robotics.v1"), import_name("command.submit"))) extern uint32_t uwrosv2_nim_plat_deep_robotics_command_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_deep_robotics_command_submit", cdecl.}
proc rawCommandSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.deep_robotics.v1"), import_name("command.result"))) extern uint32_t uwrosv2_nim_plat_deep_robotics_command_result(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandResultImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_deep_robotics_command_result", cdecl.}
proc rawCommandResult*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandResultImpl(a0, a1, a2, a3, a4, a5, a6)

type
  ObservationRecord* = object
    wire: array[43, byte]
    positions: array[4, int]
    wireSize: int
    roll*: float32
    yaw*: float32
    omega_z*: float32
    acc_z*: float32
  RobotClient* = object
    memoryIndex*: uint32
    capability*: uint64

proc sampleObservation*(): ObservationRecord =
  result.roll = 0.25'f32
  result.yaw = -0.75'f32
  result.omega_z = 1.5'f32
  result.acc_z = 9.5'f32

proc decodeObservation*(data: openArray[byte], recOut: var ObservationRecord): bool =
  if data.len > recOut.wire.len: return false
  recOut.wireSize = data.len
  for i in 0 ..< data.len: recOut.wire[i] = data[i]
  var v_roll: float32
  if not read_roll(data, v_roll, addr recOut.positions[0]): return false
  recOut.roll = v_roll
  var v_yaw: float32
  if not read_yaw(data, v_yaw, addr recOut.positions[1]): return false
  recOut.yaw = v_yaw
  var v_omega_z: float32
  if not read_omega_z(data, v_omega_z, addr recOut.positions[2]): return false
  recOut.omega_z = v_omega_z
  var v_acc_z: float32
  if not read_acc_z(data, v_acc_z, addr recOut.positions[3]): return false
  recOut.acc_z = v_acc_z
  return true

proc encodeObservation*(rec: ObservationRecord, outBuf: var openArray[byte]): int =
  let size = if rec.wireSize == 0: sampleFrame.len else: rec.wireSize
  if outBuf.len < size: return 0
  for i in 0 ..< size: outBuf[i] = if rec.wireSize == 0: sampleFrame[i] else: rec.wire[i]
  let at0 = if rec.wireSize == 0: 4 else: rec.positions[0]
  let u_roll = uint64(cast[uint32](rec.roll))
  outBuf[at0 + 0] = uint8((u_roll shr 0) and 0xff'u64)
  outBuf[at0 + 1] = uint8((u_roll shr 8) and 0xff'u64)
  outBuf[at0 + 2] = uint8((u_roll shr 16) and 0xff'u64)
  outBuf[at0 + 3] = uint8((u_roll shr 24) and 0xff'u64)
  if outBuf[1] == 0:
    for k in 0 ..< 2: swap(outBuf[at0+k], outBuf[at0+3-k])
  let at1 = if rec.wireSize == 0: 12 else: rec.positions[1]
  let u_yaw = uint64(cast[uint32](rec.yaw))
  outBuf[at1 + 0] = uint8((u_yaw shr 0) and 0xff'u64)
  outBuf[at1 + 1] = uint8((u_yaw shr 8) and 0xff'u64)
  outBuf[at1 + 2] = uint8((u_yaw shr 16) and 0xff'u64)
  outBuf[at1 + 3] = uint8((u_yaw shr 24) and 0xff'u64)
  if outBuf[1] == 0:
    for k in 0 ..< 2: swap(outBuf[at1+k], outBuf[at1+3-k])
  let at2 = if rec.wireSize == 0: 24 else: rec.positions[2]
  let u_omega_z = uint64(cast[uint32](rec.omega_z))
  outBuf[at2 + 0] = uint8((u_omega_z shr 0) and 0xff'u64)
  outBuf[at2 + 1] = uint8((u_omega_z shr 8) and 0xff'u64)
  outBuf[at2 + 2] = uint8((u_omega_z shr 16) and 0xff'u64)
  outBuf[at2 + 3] = uint8((u_omega_z shr 24) and 0xff'u64)
  if outBuf[1] == 0:
    for k in 0 ..< 2: swap(outBuf[at2+k], outBuf[at2+3-k])
  let at3 = if rec.wireSize == 0: 36 else: rec.positions[3]
  let u_acc_z = uint64(cast[uint32](rec.acc_z))
  outBuf[at3 + 0] = uint8((u_acc_z shr 0) and 0xff'u64)
  outBuf[at3 + 1] = uint8((u_acc_z shr 8) and 0xff'u64)
  outBuf[at3 + 2] = uint8((u_acc_z shr 16) and 0xff'u64)
  outBuf[at3 + 3] = uint8((u_acc_z shr 24) and 0xff'u64)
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
  var raw: array[43, byte]
  let n = encodeObservation(rec, raw)
  if n <= 0: return 22'u32
  c.encodeWire(typeId, bigEndian, raw[0 ..< n], dst, writtenOut)

const DomainDof* = 12
const DomainControlHz* = 1000'u32
const DR_MODE_PASSIVE* = 0'i32
const DR_MODE_STAND_UP* = 1'i32
const DR_MODE_TROT* = 2'i32
const DR_MODE_JOINT_RT* = 4'i32
const DR_GAIT_NORMAL* = 0'i32
const DR_GAIT_STAIRS* = 1'i32
const DR_PAYLOAD_POWER_ON* = 1'i32
const DR_IMU_NOMINAL* = 0'i32

proc wrosReadI32Le(b: openArray[byte], off: int): int32 =
  let u = uint32(b[off]) or (uint32(b[off + 1]) shl 8) or (uint32(b[off + 2]) shl 16) or (uint32(b[off + 3]) shl 24)
  cast[int32](u)

proc wrosWriteI32Le(b: var openArray[byte], off: int, v: int32) =
  let u = cast[uint32](v)
  b[off] = uint8(u and 0xff'u32); b[off + 1] = uint8((u shr 8) and 0xff'u32)
  b[off + 2] = uint8((u shr 16) and 0xff'u32); b[off + 3] = uint8((u shr 24) and 0xff'u32)

type
  DeepRoboticsGaitModeCmd* = object
    robotModeCode*: int32
    gaitTypeCode*: int32
    bodyHeightMm*: int32
    standEnableBit*: int32
    watchdogMs*: int32
  DeepRoboticsJointTorqueCmd* = object
    legIndex*: int32
    jointIndex*: int32
    posQMrad*: int32
    velDqMradS*: int32
    torqueFfMnm*: int32
  DeepRoboticsPayloadIoCmd* = object
    payloadRailBit*: int32
    lidarPowerBit*: int32
    headlightPct*: int32
    gaitStepHeightMm*: int32
    auxPortIdx*: int32
  DeepRoboticsStateTelemetry* = object
    robotModeCode*: int32
    imuRollMrad*: int32
    footContactMask*: int32
    battVoltageMv*: int32
    jointTempMc*: int32
  DeepRoboticsGaitModeClient* = object
    client*: RobotClient
    nextSeq*: uint64
  DeepRoboticsJointTorqueClient* = object
    client*: RobotClient
    nextSeq*: uint64
  DeepRoboticsPayloadIoClient* = object
    client*: RobotClient
    nextSeq*: uint64
  DeepRoboticsStateTelemetryClient* = object
    client*: RobotClient
    nextSeq*: uint64
  MujocoDriverResult* = object
    remoteStatus*: uint64
    bodyLen*: uint64
    echoedSeq*: uint64

proc sampleDeepRoboticsGaitModeCmd*(): DeepRoboticsGaitModeCmd =
  result.robotModeCode = 2'i32
  result.gaitTypeCode = 1'i32
  result.bodyHeightMm = 320'i32
  result.standEnableBit = 1'i32
  result.watchdogMs = 100'i32

proc validate*(r: DeepRoboticsGaitModeCmd): bool =
  if r.robotModeCode < 0'i32 or r.robotModeCode > 6'i32: return false
  if r.gaitTypeCode < 0'i32 or r.gaitTypeCode > 4'i32: return false
  if r.bodyHeightMm < 180'i32 or r.bodyHeightMm > 480'i32: return false
  if r.standEnableBit < 0'i32 or r.standEnableBit > 1'i32: return false
  if r.watchdogMs < 10'i32 or r.watchdogMs > 2000'i32: return false
  true

proc encode*(r: DeepRoboticsGaitModeCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464993537'i32)
  wrosWriteI32Le(outBuf, 4, r.robotModeCode)
  wrosWriteI32Le(outBuf, 8, r.gaitTypeCode)
  wrosWriteI32Le(outBuf, 12, r.bodyHeightMm)
  wrosWriteI32Le(outBuf, 16, r.standEnableBit)
  wrosWriteI32Le(outBuf, 20, r.watchdogMs)
  24

proc decodeDeepRoboticsGaitModeCmd*(data: openArray[byte], recOut: var DeepRoboticsGaitModeCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464993537'i32: return false
  recOut.robotModeCode = wrosReadI32Le(data, 4)
  recOut.gaitTypeCode = wrosReadI32Le(data, 8)
  recOut.bodyHeightMm = wrosReadI32Le(data, 12)
  recOut.standEnableBit = wrosReadI32Le(data, 16)
  recOut.watchdogMs = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleDeepRoboticsJointTorqueCmd*(): DeepRoboticsJointTorqueCmd =
  result.legIndex = 0'i32
  result.jointIndex = 2'i32
  result.posQMrad = -780'i32
  result.velDqMradS = 1500'i32
  result.torqueFfMnm = 12000'i32

proc validate*(r: DeepRoboticsJointTorqueCmd): bool =
  if r.legIndex < 0'i32 or r.legIndex > 3'i32: return false
  if r.jointIndex < 0'i32 or r.jointIndex > 11'i32: return false
  if r.posQMrad < -3142'i32 or r.posQMrad > 3142'i32: return false
  if r.velDqMradS < -12000'i32 or r.velDqMradS > 12000'i32: return false
  if r.torqueFfMnm < -80000'i32 or r.torqueFfMnm > 80000'i32: return false
  true

proc encode*(r: DeepRoboticsJointTorqueCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464993538'i32)
  wrosWriteI32Le(outBuf, 4, r.legIndex)
  wrosWriteI32Le(outBuf, 8, r.jointIndex)
  wrosWriteI32Le(outBuf, 12, r.posQMrad)
  wrosWriteI32Le(outBuf, 16, r.velDqMradS)
  wrosWriteI32Le(outBuf, 20, r.torqueFfMnm)
  24

proc decodeDeepRoboticsJointTorqueCmd*(data: openArray[byte], recOut: var DeepRoboticsJointTorqueCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464993538'i32: return false
  recOut.legIndex = wrosReadI32Le(data, 4)
  recOut.jointIndex = wrosReadI32Le(data, 8)
  recOut.posQMrad = wrosReadI32Le(data, 12)
  recOut.velDqMradS = wrosReadI32Le(data, 16)
  recOut.torqueFfMnm = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleDeepRoboticsPayloadIoCmd*(): DeepRoboticsPayloadIoCmd =
  result.payloadRailBit = 1'i32
  result.lidarPowerBit = 1'i32
  result.headlightPct = 75'i32
  result.gaitStepHeightMm = 90'i32
  result.auxPortIdx = 1'i32

proc validate*(r: DeepRoboticsPayloadIoCmd): bool =
  if r.payloadRailBit < 0'i32 or r.payloadRailBit > 1'i32: return false
  if r.lidarPowerBit < 0'i32 or r.lidarPowerBit > 1'i32: return false
  if r.headlightPct < 0'i32 or r.headlightPct > 100'i32: return false
  if r.gaitStepHeightMm < 20'i32 or r.gaitStepHeightMm > 180'i32: return false
  if r.auxPortIdx < 0'i32 or r.auxPortIdx > 7'i32: return false
  true

proc encode*(r: DeepRoboticsPayloadIoCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464993539'i32)
  wrosWriteI32Le(outBuf, 4, r.payloadRailBit)
  wrosWriteI32Le(outBuf, 8, r.lidarPowerBit)
  wrosWriteI32Le(outBuf, 12, r.headlightPct)
  wrosWriteI32Le(outBuf, 16, r.gaitStepHeightMm)
  wrosWriteI32Le(outBuf, 20, r.auxPortIdx)
  24

proc decodeDeepRoboticsPayloadIoCmd*(data: openArray[byte], recOut: var DeepRoboticsPayloadIoCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464993539'i32: return false
  recOut.payloadRailBit = wrosReadI32Le(data, 4)
  recOut.lidarPowerBit = wrosReadI32Le(data, 8)
  recOut.headlightPct = wrosReadI32Le(data, 12)
  recOut.gaitStepHeightMm = wrosReadI32Le(data, 16)
  recOut.auxPortIdx = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleDeepRoboticsStateTelemetry*(): DeepRoboticsStateTelemetry =
  result.robotModeCode = 2'i32
  result.imuRollMrad = 8'i32
  result.footContactMask = 10'i32
  result.battVoltageMv = 49500'i32
  result.jointTempMc = 43000'i32

proc validate*(r: DeepRoboticsStateTelemetry): bool =
  if r.robotModeCode < 0'i32 or r.robotModeCode > 6'i32: return false
  if r.imuRollMrad < -1570'i32 or r.imuRollMrad > 1570'i32: return false
  if r.footContactMask < 0'i32 or r.footContactMask > 15'i32: return false
  if r.battVoltageMv < 36000'i32 or r.battVoltageMv > 58800'i32: return false
  if r.jointTempMc < -10000'i32 or r.jointTempMc > 95000'i32: return false
  true

proc encode*(r: DeepRoboticsStateTelemetry, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464993540'i32)
  wrosWriteI32Le(outBuf, 4, r.robotModeCode)
  wrosWriteI32Le(outBuf, 8, r.imuRollMrad)
  wrosWriteI32Le(outBuf, 12, r.footContactMask)
  wrosWriteI32Le(outBuf, 16, r.battVoltageMv)
  wrosWriteI32Le(outBuf, 20, r.jointTempMc)
  24

proc decodeDeepRoboticsStateTelemetry*(data: openArray[byte], recOut: var DeepRoboticsStateTelemetry): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464993540'i32: return false
  recOut.robotModeCode = wrosReadI32Le(data, 4)
  recOut.imuRollMrad = wrosReadI32Le(data, 8)
  recOut.footContactMask = wrosReadI32Le(data, 12)
  recOut.battVoltageMv = wrosReadI32Le(data, 16)
  recOut.jointTempMc = wrosReadI32Le(data, 20)
  recOut.validate()

proc initDeepRoboticsGaitModeClient*(client: RobotClient): DeepRoboticsGaitModeClient =
  DeepRoboticsGaitModeClient(client: client, nextSeq: 1'u64)

proc setLocomotionGait*(s: var DeepRoboticsGaitModeClient, cmd: DeepRoboticsGaitModeCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initDeepRoboticsJointTorqueClient*(client: RobotClient): DeepRoboticsJointTorqueClient =
  DeepRoboticsJointTorqueClient(client: client, nextSeq: 1'u64)

proc sendLegJointCommand*(s: var DeepRoboticsJointTorqueClient, cmd: DeepRoboticsJointTorqueCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initDeepRoboticsPayloadIoClient*(client: RobotClient): DeepRoboticsPayloadIoClient =
  DeepRoboticsPayloadIoClient(client: client, nextSeq: 1'u64)

proc configurePayloadRails*(s: var DeepRoboticsPayloadIoClient, cmd: DeepRoboticsPayloadIoCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initDeepRoboticsStateTelemetryClient*(client: RobotClient): DeepRoboticsStateTelemetryClient =
  DeepRoboticsStateTelemetryClient(client: client, nextSeq: 1'u64)

proc decodeImuAndContact*(s: var DeepRoboticsStateTelemetryClient, cmd: DeepRoboticsStateTelemetry, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitFeedbackSeq(seq, wire, dst, writtenOut)

const NativeMethodChunks = [
  ",Sender::SendCmd,Sender::RobotCtl,Sender::AllJointBackZero,Receiver::GetRobotData,Receiver::GetImuData,Receiver::GetJointData,ParseCommand::SetGait,ParseCommand::SendMove,ParseCommand::StandUp,ParseCommand::LieDown,ParseCommand::TriggerDamping,ParseCommand::SetPayloadPower,ParseCommand::YawTurn,ParseCommand::RollPitch,Receiver::GetBatteryData,Receiver::GetFaultEvents,",
]
const NativeGroupChunks = [
  ",drdds,dr_sdk,",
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
