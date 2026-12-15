# Complete fourier Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.
import wros_platform_obs

const ExtensionModule* = "uwvm_ros_v2.platform_extension.fourier.v1"
const DefaultVersion* = 262401'u32
const DefaultProfileId* = 2370013281'u32
const HasProfile* = true
const HasRt* = false
const BigEndianCdrFlag* = 1'u64 shl 32
const RmwBufferFlag* = 1'u64 shl 33
const WireTypeCount* = 45
const ProfileCount* = 107
const OfficialRecordCount* = 45
const OfficialConstantCount* = 13
const RouteCount* = 7172
const RouteSampleCount* = 16
const FeedbackRouteCount* = 229
const CommandRouteCount* = 6943
const RtOpCount* = 0
const NativeMethodCount* = 16

const PROFILE_AURORA_CLIENT_0_1_1* = 2892376631'u32
const PROFILE_AURORA_CLIENT_0_1_8* = 2741378060'u32
const PROFILE_AURORA_1_3_0* = 2011830247'u32
const PROFILE_AURORA_1_3_0_MAIN* = 2376261751'u32
const PROFILE_AURORA_4_0_6* = 3978289731'u32
const PROFILE_AURORA_4_0_6_INTEGRATION* = 4240708892'u32
const PROFILE_AURORA_4_1_0* = 2353235662'u32
const PROFILE_AURORA_4_1_1* = 2370013281'u32
const PROFILE_AURORA_4_1_1_PREMERGE* = 3803469215'u32
const PROFILE_DEXHAND_0_2_2* = 2943553531'u32
const PROFILE_DEXHAND_0_2_4* = 3044219245'u32
const PROFILE_DHX_0_0_2* = 1420821209'u32
const PROFILE_DYNALINK_GR1_0_0_0* = 1436029982'u32
const PROFILE_DYNALINK_GR2_0_0_0* = 1218649427'u32
const PROFILE_DYNALINK_M4_0_0_0* = 1017925311'u32
const PROFILE_DYNALINK_N1_4_0_0* = 3786196247'u32
const PROFILE_FSA_CPP_2_0_0_2* = 1514622335'u32
const PROFILE_FSA_CPP_3_0_0_15* = 411255628'u32
const PROFILE_FSA_0_1_1* = 578879137'u32
const PROFILE_FSA_0_2_4* = 3668693491'u32
const PROFILE_FSA_0_2_6* = 3702248729'u32
const PROFILE_FSA_0_2_7* = 3685471110'u32
const PROFILE_FSA_0_2_8* = 3870024919'u32
const PROFILE_FSA_0_2_9* = 3853247300'u32
const PROFILE_FSA_0_3_1* = 4174293867'u32
const PROFILE_FSA_0_3_10* = 139968577'u32
const PROFILE_FSA_0_3_11* = 123190958'u32
const PROFILE_FSA_0_3_12* = 106413339'u32
const PROFILE_FSA_0_3_13* = 89635720'u32
const PROFILE_FSA_0_3_14* = 207079053'u32
const PROFILE_FSA_0_3_15* = 190301434'u32
const PROFILE_FSA_0_3_16* = 173523815'u32
const PROFILE_FSA_0_3_17* = 156746196'u32
const PROFILE_FSA_0_3_2* = 4191071486'u32
const PROFILE_FSA_0_3_3* = 4207849105'u32
const PROFILE_FSA_0_3_6* = 4258181962'u32
const PROFILE_FSA_0_3_7* = 4274959581'u32
const PROFILE_FSA_0_3_8* = 4023295296'u32
const PROFILE_FSA_0_3_9* = 4040072915'u32
const PROFILE_GRX_CLIENT_0_1_0* = 2637727115'u32
const PROFILE_GRX_CLIENT_0_1_1* = 2620949496'u32
const PROFILE_GRX_CLIENT_0_1_1_RC_3* = 3537502543'u32
const PROFILE_GRX_CLIENT_0_1_1_RC_6* = 3453614448'u32
const PROFILE_GRX_CLIENT_0_1_2* = 2671282353'u32
const PROFILE_GRX_CLIENT_0_1_3* = 2654504734'u32
const PROFILE_GRX_CLIENT_0_1_4* = 2704837591'u32
const PROFILE_GRX_CLIENT_0_1_5* = 2688059972'u32
const PROFILE_GRX_CLIENT_0_2_0_DEVEL* = 2570195493'u32
const PROFILE_GRX_CLIENT_0_2_0_MAIN* = 4250951320'u32
const PROFILE_GRX_CLIENT_0_2_0A1* = 2055065136'u32
const PROFILE_GRX_CLIENT_0_2_0A3* = 2088620374'u32
const PROFILE_GRX_CLIENT_0_2_0A4* = 2138953231'u32
const PROFILE_GRX_CLIENT_0_2_0A5* = 2122175612'u32
const PROFILE_GRX_CLIENT_0_2_0A6* = 2172508469'u32
const PROFILE_GRX_CLIENT_0_2_0A7* = 2155730850'u32
const PROFILE_GRX_CLIENT_0_2_0A8* = 2206063707'u32
const PROFILE_GRX_DDS_0_1_0B0* = 89502285'u32
const PROFILE_GRX_DDS_0_1_2B0* = 3666791687'u32
const PROFILE_GRX_DDS_0_1_3B0* = 3818782136'u32
const PROFILE_GRX_DDS_0_1_4B0* = 1216222561'u32
const PROFILE_GRX_DDS_0_1_5B0* = 3795812666'u32
const PROFILE_GRX_DDS_0_1_6B0* = 2645976731'u32
const PROFILE_GRX_DDS_0_1_7B0* = 660877708'u32
const PROFILE_GRX_DDS_0_1_8B0* = 2353285429'u32
const PROFILE_GRX_DDS_0_1_9B0* = 627565646'u32
const PROFILE_GRX_DDS_0_2_1A0* = 2549930728'u32
const PROFILE_GRX_DDS_0_2_2A0* = 1206630649'u32
const PROFILE_GRX_DDS_0_2_3A0* = 986543986'u32
const PROFILE_GRX_DDS_0_2_3B0* = 885731177'u32
const PROFILE_GRX_DDS_0_2_4A0* = 1643297115'u32
const PROFILE_GRX_DDS_0_2_4B0* = 3488290752'u32
const PROFILE_GRX_DDS_0_2_5_DEV1* = 3026990059'u32
const PROFILE_GRX_DDS_0_2_5B0* = 1178422479'u32
const PROFILE_GRX_DDS_0_2_6_DEV1* = 3331445604'u32
const PROFILE_GRX_DDS_0_2_6_DEV2* = 3381778461'u32
const PROFILE_GRX_DDS_0_2_6B0* = 2328258414'u32
const PROFILE_GRX_DDS_0_2_7A0* = 2007358942'u32
const PROFILE_GRX_DDS_0_2_7B0* = 1906546133'u32
const PROFILE_GRX_DDS_0_2_8_DEV1* = 962966290'u32
const PROFILE_GRX_DDS_0_2_8A0* = 2622535367'u32
const PROFILE_GRX_DDS_0_2_8B0* = 172561708'u32
const PROFILE_GRX_DEPLOY_0_0_0* = 1209231448'u32
const PROFILE_NOETIC_0_0_0* = 2478883527'u32
const PROFILE_NOETIC_0_0_0_FEATURE_STAND* = 3090560993'u32
const PROFILE_ROCS_1_1_3* = 2261680913'u32
const PROFILE_ROCS_1_1_4* = 2278458532'u32
const PROFILE_ROCS_1_2_0* = 341653109'u32
const PROFILE_ROCS_1_2_1* = 324875490'u32
const PROFILE_ROCS_1_2_2* = 308097871'u32
const PROFILE_ROCS_1_2_3* = 291320252'u32
const PROFILE_ROCS_1_2_4* = 274542633'u32
const PROFILE_ROCS_1_2_6* = 240987395'u32
const PROFILE_ROCS_1_2_7* = 224209776'u32
const PROFILE_ROCS_1_2_8* = 475874061'u32
const PROFILE_ROCS_1_3_0* = 2910900622'u32
const PROFILE_ROCS_1_3_1* = 2927678241'u32
const PROFILE_ROCS_1_3_10* = 3318498243'u32
const PROFILE_ROCS_1_3_11* = 3301720624'u32
const PROFILE_ROCS_1_3_2* = 2877345384'u32
const PROFILE_ROCS_1_3_3* = 2894123003'u32
const PROFILE_ROCS_1_3_4* = 2978011098'u32
const PROFILE_ROCS_1_3_5* = 2994788717'u32
const PROFILE_ROCS_1_3_6* = 2944455860'u32
const PROFILE_ROCS_1_3_7* = 2961233479'u32
const PROFILE_ROCS_1_3_8* = 2776679670'u32
const PROFILE_ROCS_1_3_9* = 2793457289'u32
const PROFILE_WEBOTS_0_0_1* = 2437704512'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE_RESULT* = 55612778'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND* = 266683178'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_LEASERESULT* = 291363906'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES_RESULT* = 330320585'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODEENTRY* = 365132990'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND_RESULT* = 439292324'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTMATCHSTATUS* = 533032029'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND_RESULT* = 576723152'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_MESSAGEHEADER* = 769455799'u32
const WIRE_TYPE_FOURIER_BRIDGE_MSG_RESULT* = 869664793'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE_RESULT* = 995209720'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA* = 1180376929'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES* = 1188020143'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANSTATEENTRY* = 1201726192'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA* = 1260248895'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE* = 1520577427'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND* = 1602578552'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE* = 1616528380'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_ROBOTINFO* = 1764886989'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLLERPARAM* = 1799113704'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA_RESULT* = 1983510070'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATEENTRY* = 2112844464'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_STATEINFO* = 2245434116'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE* = 2283311854'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPSTATE* = 2375212114'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANCOMMAND* = 2486149816'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE* = 2565791024'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND_RESULT* = 2728161305'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_OPERATIONRESULT* = 2734410941'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND* = 2788916863'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE_RESULT* = 2954359500'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND* = 3088926404'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA_RESULT* = 3236017369'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_GROUPOVERRIDEPARAM* = 3236428031'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTSTATUS* = 3326552388'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND_RESULT* = 3355762774'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_CONNECTIONOPTIONS* = 3577675531'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_LEASEOPTION* = 3627151910'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_AUTHORITYRESOURCESTATUS* = 4017605162'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE_RESULT* = 4069950077'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA_RESULT* = 4158059459'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_JOINTCOMMAND* = 4186617398'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPCOMMAND* = 4189478350'u32
const WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA* = 4255332106'u32
const WIRE_TYPE_FOURIER_BRIDGE_MSG_ARGUMENTS* = 4294830324'u32
const CONST_FOURIER_FSMSTATE_PASSIVE* = 0'i32
const CONST_FOURIER_FSMSTATE_PD_STAND* = 1'i32
const CONST_FOURIER_FSMSTATE_WALK* = 2'i32
const CONST_FOURIER_FSMSTATE_RL_LOCOMOTION* = 10'i32
const CONST_FOURIER_UPPERBODYMODE_IDLE* = 0'i32
const CONST_FOURIER_UPPERBODYMODE_ACTUATED* = 1'i32
const CONST_FOURIER_HANDSIDE_LEFT* = 0'i32
const CONST_FOURIER_HANDSIDE_RIGHT* = 1'i32
const CONST_FOURIER_CONTROLMODE_TORQUE* = 0'i32
const CONST_FOURIER_CONTROLMODE_VELOCITY* = 1'i32
const CONST_FOURIER_CONTROLMODE_POSITION* = 2'i32
const CONST_FOURIER_CONTROLMODE_PD_IMPEDANCE* = 3'i32
const CONST_FOURIER_AURORASTATUS_OK* = 0'i32

const OfficialRecordChunks = [
  ",fourier_aurora/msg/AuroraState,fourier_aurora/msg/AuroraState_Result,fourier_aurora/msg/AuthorityResourceStatus,fourier_aurora/msg/BaseData,fourier_aurora/msg/BaseData_Result,fourier_aurora/msg/CartesianCommand,fourier_aurora/msg/CartesianStateEntry,fourier_aurora/msg/ConnectionOptions,fourier_aurora/msg/ContactData,fourier_aurora/msg/ContactData_Result,fourier_aurora/msg/ControlGroupCommand,fourier_aurora/msg/ControlGroupCommand_Result,fourier_aurora/msg/ControlGroupState,fourier_aurora/msg/ControlGroupStateEntry,fourier_aurora/msg/ControlGroupState_Result,fourier_aurora/msg/ControllerParam,fourier_aurora/msg/EndpointMatchStatus,fourier_aurora/msg/EndpointStatus,fourier_aurora/msg/ErrorCodeEntry,fourier_aurora/msg/ErrorCodes,fourier_aurora/msg/ErrorCodes_Result,fourier_aurora/msg/EstimatorData,fourier_aurora/msg/EstimatorData_Result,fourier_aurora/msg/GroupOverrideParam,fourier_aurora/msg/JointCommand,fourier_aurora/msg/LeaseOption,fourier_aurora/msg/LeaseResult,fourier_aurora/msg/MessageHeader,fourier_aurora/msg/MotionCommand,fourier_aurora/msg/MotionCommand_Result,fourier_aurora/msg/MotionState,fourier_aurora/msg/MotionState_Result,fourier_aurora/msg/MotorConfigurationCommand,fourier_aurora/msg/MotorConfigurationCommand_Result,fourier_aurora/msg/MotorConfigurationGroupCommand,fourier_aurora/msg/MotorConfigurationGroupState,fourier_aurora/msg/MotorConfigurationState,fourier_aurora/msg/MotorConfigurationState_Result,fourier_aurora/msg/OperationResult,fourier_aurora/msg/RobotInfo,fourier_aurora/msg/StateInfo,fourier_aurora/msg/SubControllerCommand,fourier_aurora/msg/SubControllerCommand_Result,fourier_bridge/msg/Arguments,fourier_bridge/msg/Result,",
]
const RouteChunks = [
  ",/aurora_state,/base_data_pub,/contact_data_pub,/dds/aurora_state,/dds/base_data_pub,/dds/contact_data_pub,/fourier_aurora_client/AuroraClient/get_base_data,/fourier_aurora_client/AuroraClient/get_cartesian_state,/fourier_aurora_client/AuroraClient/get_contact_data,/fourier_aurora_client/AuroraClient/get_fsm_state,/fourier_aurora_client/AuroraClient/get_group_state,/fourier_aurora_client/AuroraClient/close,/fourier_aurora_client/AuroraClient/set_fsm_state,/fourier_aurora_client/AuroraClient/set_joint_positions,/fourier_aurora_client/AuroraClient/set_motor_cfg,/fourier_aurora_client/AuroraClient/set_stand_pose,",
]
const FeedbackRouteChunks = [
  ",/aurora_state,/base_data_pub,/contact_data_pub,/dds/aurora_state,/dds/base_data_pub,/dds/contact_data_pub,",
]
const CommandRouteChunks = [
  ",/fourier_aurora_client/AuroraClient/get_base_data,/fourier_aurora_client/AuroraClient/get_cartesian_state,/fourier_aurora_client/AuroraClient/get_contact_data,/fourier_aurora_client/AuroraClient/get_fsm_state,/fourier_aurora_client/AuroraClient/get_group_state,/fourier_aurora_client/AuroraClient/close,/fourier_aurora_client/AuroraClient/set_fsm_state,/fourier_aurora_client/AuroraClient/set_joint_positions,/fourier_aurora_client/AuroraClient/set_motor_cfg,/fourier_aurora_client/AuroraClient/set_stand_pose,",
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
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.fourier.v1"), import_name("version"))) extern uint32_t uwrosv2_nim_plat_fourier_version(void);""".}
proc rawVersionImpl(): uint32 {.importc: "uwrosv2_nim_plat_fourier_version", cdecl.}
proc rawVersion*(): uint32 {.cdecl.} = rawVersionImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.fourier.v1"), import_name("profile"))) extern uint32_t uwrosv2_nim_plat_fourier_profile(void);""".}
proc rawProfileImpl(): uint32 {.importc: "uwrosv2_nim_plat_fourier_profile", cdecl.}
proc rawProfile*(): uint32 {.cdecl.} = rawProfileImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.fourier.v1"), import_name("wire.encode"))) extern uint32_t uwrosv2_nim_plat_fourier_wire_encode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawEncodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_fourier_wire_encode", cdecl.}
proc rawEncode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawEncodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.fourier.v1"), import_name("wire.decode"))) extern uint32_t uwrosv2_nim_plat_fourier_wire_decode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawDecodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_fourier_wire_decode", cdecl.}
proc rawDecode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawDecodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.fourier.v1"), import_name("feedback.submit"))) extern uint32_t uwrosv2_nim_plat_fourier_feedback_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_fourier_feedback_submit", cdecl.}
proc rawFeedbackSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.fourier.v1"), import_name("feedback.take"))) extern uint32_t uwrosv2_nim_plat_fourier_feedback_take(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackTakeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_fourier_feedback_take", cdecl.}
proc rawFeedbackTake*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackTakeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.fourier.v1"), import_name("command.submit"))) extern uint32_t uwrosv2_nim_plat_fourier_command_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_fourier_command_submit", cdecl.}
proc rawCommandSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.fourier.v1"), import_name("command.result"))) extern uint32_t uwrosv2_nim_plat_fourier_command_result(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandResultImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_fourier_command_result", cdecl.}
proc rawCommandResult*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandResultImpl(a0, a1, a2, a3, a4, a5, a6)

type
  ObservationRecord* = object
    wire: array[2048, byte]
    positions: array[5, int]
    wireSize: int
    timestamp*: int64
    q*: float64
    q_dot*: float64
    lf_touch*: float64
    rf_touch*: float64
  RobotClient* = object
    memoryIndex*: uint32
    capability*: uint64

proc sampleObservation*(): ObservationRecord =
  result.timestamp = int64(4294967302)
  result.q = -0.125'f64
  result.q_dot = 0.5'f64
  result.lf_touch = 0.25'f64
  result.rf_touch = 0.75'f64

proc decodeObservation*(data: openArray[byte], recOut: var ObservationRecord): bool =
  if data.len > recOut.wire.len: return false
  recOut.wireSize = data.len
  for i in 0 ..< data.len: recOut.wire[i] = data[i]
  var v_timestamp: int64
  if not read_timestamp(data, v_timestamp, addr recOut.positions[0]): return false
  recOut.timestamp = v_timestamp
  var v_q: float64
  if not read_q(data, 1, v_q, addr recOut.positions[1]): return false
  recOut.q = v_q
  var v_q_dot: float64
  if not read_q_dot(data, 1, v_q_dot, addr recOut.positions[2]): return false
  recOut.q_dot = v_q_dot
  var v_lf_touch: float64
  if not read_lf_touch(data, v_lf_touch, addr recOut.positions[3]): return false
  recOut.lf_touch = v_lf_touch
  var v_rf_touch: float64
  if not read_rf_touch(data, v_rf_touch, addr recOut.positions[4]): return false
  recOut.rf_touch = v_rf_touch
  return true

proc encodeObservation*(rec: ObservationRecord, outBuf: var openArray[byte]): int =
  let size = if rec.wireSize == 0: sampleFrame.len else: rec.wireSize
  if outBuf.len < size: return 0
  for i in 0 ..< size: outBuf[i] = if rec.wireSize == 0: sampleFrame[i] else: rec.wire[i]
  let at0 = if rec.wireSize == 0: 8 else: rec.positions[0]
  let u_timestamp = uint64(cast[uint64](rec.timestamp))
  outBuf[at0 + 0] = uint8((u_timestamp shr 56) and 0xff'u64)
  outBuf[at0 + 1] = uint8((u_timestamp shr 48) and 0xff'u64)
  outBuf[at0 + 2] = uint8((u_timestamp shr 40) and 0xff'u64)
  outBuf[at0 + 3] = uint8((u_timestamp shr 32) and 0xff'u64)
  outBuf[at0 + 4] = uint8((u_timestamp shr 24) and 0xff'u64)
  outBuf[at0 + 5] = uint8((u_timestamp shr 16) and 0xff'u64)
  outBuf[at0 + 6] = uint8((u_timestamp shr 8) and 0xff'u64)
  outBuf[at0 + 7] = uint8((u_timestamp shr 0) and 0xff'u64)
  let at1 = if rec.wireSize == 0: 28 else: rec.positions[1]
  let u_q = cast[uint64](rec.q)
  outBuf[at1 + 0] = uint8((u_q shr 56) and 0xff'u64)
  outBuf[at1 + 1] = uint8((u_q shr 48) and 0xff'u64)
  outBuf[at1 + 2] = uint8((u_q shr 40) and 0xff'u64)
  outBuf[at1 + 3] = uint8((u_q shr 32) and 0xff'u64)
  outBuf[at1 + 4] = uint8((u_q shr 24) and 0xff'u64)
  outBuf[at1 + 5] = uint8((u_q shr 16) and 0xff'u64)
  outBuf[at1 + 6] = uint8((u_q shr 8) and 0xff'u64)
  outBuf[at1 + 7] = uint8((u_q shr 0) and 0xff'u64)
  let at2 = if rec.wireSize == 0: 44 else: rec.positions[2]
  let u_q_dot = cast[uint64](rec.q_dot)
  outBuf[at2 + 0] = uint8((u_q_dot shr 56) and 0xff'u64)
  outBuf[at2 + 1] = uint8((u_q_dot shr 48) and 0xff'u64)
  outBuf[at2 + 2] = uint8((u_q_dot shr 40) and 0xff'u64)
  outBuf[at2 + 3] = uint8((u_q_dot shr 32) and 0xff'u64)
  outBuf[at2 + 4] = uint8((u_q_dot shr 24) and 0xff'u64)
  outBuf[at2 + 5] = uint8((u_q_dot shr 16) and 0xff'u64)
  outBuf[at2 + 6] = uint8((u_q_dot shr 8) and 0xff'u64)
  outBuf[at2 + 7] = uint8((u_q_dot shr 0) and 0xff'u64)
  let at3 = if rec.wireSize == 0: 132 else: rec.positions[3]
  let u_lf_touch = cast[uint64](rec.lf_touch)
  outBuf[at3 + 0] = uint8((u_lf_touch shr 56) and 0xff'u64)
  outBuf[at3 + 1] = uint8((u_lf_touch shr 48) and 0xff'u64)
  outBuf[at3 + 2] = uint8((u_lf_touch shr 40) and 0xff'u64)
  outBuf[at3 + 3] = uint8((u_lf_touch shr 32) and 0xff'u64)
  outBuf[at3 + 4] = uint8((u_lf_touch shr 24) and 0xff'u64)
  outBuf[at3 + 5] = uint8((u_lf_touch shr 16) and 0xff'u64)
  outBuf[at3 + 6] = uint8((u_lf_touch shr 8) and 0xff'u64)
  outBuf[at3 + 7] = uint8((u_lf_touch shr 0) and 0xff'u64)
  let at4 = if rec.wireSize == 0: 140 else: rec.positions[4]
  let u_rf_touch = cast[uint64](rec.rf_touch)
  outBuf[at4 + 0] = uint8((u_rf_touch shr 56) and 0xff'u64)
  outBuf[at4 + 1] = uint8((u_rf_touch shr 48) and 0xff'u64)
  outBuf[at4 + 2] = uint8((u_rf_touch shr 40) and 0xff'u64)
  outBuf[at4 + 3] = uint8((u_rf_touch shr 32) and 0xff'u64)
  outBuf[at4 + 4] = uint8((u_rf_touch shr 24) and 0xff'u64)
  outBuf[at4 + 5] = uint8((u_rf_touch shr 16) and 0xff'u64)
  outBuf[at4 + 6] = uint8((u_rf_touch shr 8) and 0xff'u64)
  outBuf[at4 + 7] = uint8((u_rf_touch shr 0) and 0xff'u64)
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

const DomainDof* = 32
const DomainControlHz* = 500'u32
const FOURIER_FSM_PASSIVE* = 0'i32
const FOURIER_FSM_STAND_UP* = 1'i32
const FOURIER_FSM_WALK* = 2'i32
const FOURIER_FSM_RL_CONTROL* = 10'i32
const FOURIER_PD_LOW_LEVEL* = 1'i32
const FOURIER_HAND_LEFT* = 0'i32
const FOURIER_HAND_RIGHT* = 1'i32
const FOURIER_UPPER_ACTIVE* = 1'i32

proc wrosReadI32Le(b: openArray[byte], off: int): int32 =
  let u = uint32(b[off]) or (uint32(b[off + 1]) shl 8) or (uint32(b[off + 2]) shl 16) or (uint32(b[off + 3]) shl 24)
  cast[int32](u)

proc wrosWriteI32Le(b: var openArray[byte], off: int, v: int32) =
  let u = cast[uint32](v)
  b[off] = uint8(u and 0xff'u32); b[off + 1] = uint8((u shr 8) and 0xff'u32)
  b[off + 2] = uint8((u shr 16) and 0xff'u32); b[off + 3] = uint8((u shr 24) and 0xff'u32)

type
  FourierFsmStateCmd* = object
    fsmStateCode*: int32
    upperModeCode*: int32
    vxCmdMmS*: int32
    vyawMradS*: int32
    safetyStandBit*: int32
  FourierWholeBodyPdCmd* = object
    bodySegmentCode*: int32
    jointIndex*: int32
    qDesMrad*: int32
    dqDesMradS*: int32
    kpGainMilli*: int32
  FourierDexHandCmd* = object
    handSideCode*: int32
    fingerIdx*: int32
    anglePermille*: int32
    forceCapMn*: int32
    speedPermille*: int32
  FourierAuroraTelemetry* = object
    fsmStateCode*: int32
    baseVxMmS*: int32
    jointQMrad*: int32
    imuPitchMrad*: int32
    battSocPct*: int32
  FourierFsmLifecycleClient* = object
    client*: RobotClient
    nextSeq*: uint64
  FourierWholeBodyPdClient* = object
    client*: RobotClient
    nextSeq*: uint64
  FourierDexHandClient* = object
    client*: RobotClient
    nextSeq*: uint64
  FourierAuroraTelemetryClient* = object
    client*: RobotClient
    nextSeq*: uint64
  MujocoDriverResult* = object
    remoteStatus*: uint64
    bodyLen*: uint64
    echoedSeq*: uint64

proc sampleFourierFsmStateCmd*(): FourierFsmStateCmd =
  result.fsmStateCode = 2'i32
  result.upperModeCode = 1'i32
  result.vxCmdMmS = 500'i32
  result.vyawMradS = 0'i32
  result.safetyStandBit = 1'i32

proc validate*(r: FourierFsmStateCmd): bool =
  if r.fsmStateCode < 0'i32 or r.fsmStateCode > 12'i32: return false
  if r.upperModeCode < 0'i32 or r.upperModeCode > 4'i32: return false
  if r.vxCmdMmS < -1500'i32 or r.vxCmdMmS > 2000'i32: return false
  if r.vyawMradS < -1500'i32 or r.vyawMradS > 1500'i32: return false
  if r.safetyStandBit < 0'i32 or r.safetyStandBit > 1'i32: return false
  true

proc encode*(r: FourierFsmStateCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464995073'i32)
  wrosWriteI32Le(outBuf, 4, r.fsmStateCode)
  wrosWriteI32Le(outBuf, 8, r.upperModeCode)
  wrosWriteI32Le(outBuf, 12, r.vxCmdMmS)
  wrosWriteI32Le(outBuf, 16, r.vyawMradS)
  wrosWriteI32Le(outBuf, 20, r.safetyStandBit)
  24

proc decodeFourierFsmStateCmd*(data: openArray[byte], recOut: var FourierFsmStateCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464995073'i32: return false
  recOut.fsmStateCode = wrosReadI32Le(data, 4)
  recOut.upperModeCode = wrosReadI32Le(data, 8)
  recOut.vxCmdMmS = wrosReadI32Le(data, 12)
  recOut.vyawMradS = wrosReadI32Le(data, 16)
  recOut.safetyStandBit = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleFourierWholeBodyPdCmd*(): FourierWholeBodyPdCmd =
  result.bodySegmentCode = 0'i32
  result.jointIndex = 5'i32
  result.qDesMrad = 250'i32
  result.dqDesMradS = 400'i32
  result.kpGainMilli = 120000'i32

proc validate*(r: FourierWholeBodyPdCmd): bool =
  if r.bodySegmentCode < 0'i32 or r.bodySegmentCode > 4'i32: return false
  if r.jointIndex < 0'i32 or r.jointIndex > 31'i32: return false
  if r.qDesMrad < -3142'i32 or r.qDesMrad > 3142'i32: return false
  if r.dqDesMradS < -8000'i32 or r.dqDesMradS > 8000'i32: return false
  if r.kpGainMilli < 0'i32 or r.kpGainMilli > 600000'i32: return false
  true

proc encode*(r: FourierWholeBodyPdCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464995074'i32)
  wrosWriteI32Le(outBuf, 4, r.bodySegmentCode)
  wrosWriteI32Le(outBuf, 8, r.jointIndex)
  wrosWriteI32Le(outBuf, 12, r.qDesMrad)
  wrosWriteI32Le(outBuf, 16, r.dqDesMradS)
  wrosWriteI32Le(outBuf, 20, r.kpGainMilli)
  24

proc decodeFourierWholeBodyPdCmd*(data: openArray[byte], recOut: var FourierWholeBodyPdCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464995074'i32: return false
  recOut.bodySegmentCode = wrosReadI32Le(data, 4)
  recOut.jointIndex = wrosReadI32Le(data, 8)
  recOut.qDesMrad = wrosReadI32Le(data, 12)
  recOut.dqDesMradS = wrosReadI32Le(data, 16)
  recOut.kpGainMilli = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleFourierDexHandCmd*(): FourierDexHandCmd =
  result.handSideCode = 1'i32
  result.fingerIdx = 0'i32
  result.anglePermille = 650'i32
  result.forceCapMn = 6000'i32
  result.speedPermille = 500'i32

proc validate*(r: FourierDexHandCmd): bool =
  if r.handSideCode < 0'i32 or r.handSideCode > 1'i32: return false
  if r.fingerIdx < 0'i32 or r.fingerIdx > 5'i32: return false
  if r.anglePermille < 0'i32 or r.anglePermille > 1000'i32: return false
  if r.forceCapMn < 200'i32 or r.forceCapMn > 20000'i32: return false
  if r.speedPermille < 10'i32 or r.speedPermille > 1000'i32: return false
  true

proc encode*(r: FourierDexHandCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464995075'i32)
  wrosWriteI32Le(outBuf, 4, r.handSideCode)
  wrosWriteI32Le(outBuf, 8, r.fingerIdx)
  wrosWriteI32Le(outBuf, 12, r.anglePermille)
  wrosWriteI32Le(outBuf, 16, r.forceCapMn)
  wrosWriteI32Le(outBuf, 20, r.speedPermille)
  24

proc decodeFourierDexHandCmd*(data: openArray[byte], recOut: var FourierDexHandCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464995075'i32: return false
  recOut.handSideCode = wrosReadI32Le(data, 4)
  recOut.fingerIdx = wrosReadI32Le(data, 8)
  recOut.anglePermille = wrosReadI32Le(data, 12)
  recOut.forceCapMn = wrosReadI32Le(data, 16)
  recOut.speedPermille = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleFourierAuroraTelemetry*(): FourierAuroraTelemetry =
  result.fsmStateCode = 2'i32
  result.baseVxMmS = 495'i32
  result.jointQMrad = 248'i32
  result.imuPitchMrad = 15'i32
  result.battSocPct = 91'i32

proc validate*(r: FourierAuroraTelemetry): bool =
  if r.fsmStateCode < 0'i32 or r.fsmStateCode > 12'i32: return false
  if r.baseVxMmS < -2000'i32 or r.baseVxMmS > 2500'i32: return false
  if r.jointQMrad < -3142'i32 or r.jointQMrad > 3142'i32: return false
  if r.imuPitchMrad < -1570'i32 or r.imuPitchMrad > 1570'i32: return false
  if r.battSocPct < 0'i32 or r.battSocPct > 100'i32: return false
  true

proc encode*(r: FourierAuroraTelemetry, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464995076'i32)
  wrosWriteI32Le(outBuf, 4, r.fsmStateCode)
  wrosWriteI32Le(outBuf, 8, r.baseVxMmS)
  wrosWriteI32Le(outBuf, 12, r.jointQMrad)
  wrosWriteI32Le(outBuf, 16, r.imuPitchMrad)
  wrosWriteI32Le(outBuf, 20, r.battSocPct)
  24

proc decodeFourierAuroraTelemetry*(data: openArray[byte], recOut: var FourierAuroraTelemetry): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464995076'i32: return false
  recOut.fsmStateCode = wrosReadI32Le(data, 4)
  recOut.baseVxMmS = wrosReadI32Le(data, 8)
  recOut.jointQMrad = wrosReadI32Le(data, 12)
  recOut.imuPitchMrad = wrosReadI32Le(data, 16)
  recOut.battSocPct = wrosReadI32Le(data, 20)
  recOut.validate()

proc initFourierFsmLifecycleClient*(client: RobotClient): FourierFsmLifecycleClient =
  FourierFsmLifecycleClient(client: client, nextSeq: 1'u64)

proc setAuroraFsmState*(s: var FourierFsmLifecycleClient, cmd: FourierFsmStateCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initFourierWholeBodyPdClient*(client: RobotClient): FourierWholeBodyPdClient =
  FourierWholeBodyPdClient(client: client, nextSeq: 1'u64)

proc setJointPdCommand*(s: var FourierWholeBodyPdClient, cmd: FourierWholeBodyPdCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initFourierDexHandClient*(client: RobotClient): FourierDexHandClient =
  FourierDexHandClient(client: client, nextSeq: 1'u64)

proc setDexHandFingers*(s: var FourierDexHandClient, cmd: FourierDexHandCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initFourierAuroraTelemetryClient*(client: RobotClient): FourierAuroraTelemetryClient =
  FourierAuroraTelemetryClient(client: client, nextSeq: 1'u64)

proc decodeAuroraState*(s: var FourierAuroraTelemetryClient, cmd: FourierAuroraTelemetry, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitFeedbackSeq(seq, wire, dst, writtenOut)

const NativeMethodChunks = [
  ",AuroraClient::Init,AuroraClient::SetFsmState,AuroraClient::GetFsmState,AuroraClient::SetVelocityCommand,AuroraClient::SetJointPosition,AuroraClient::SetJointPd,AuroraClient::SetUpperBodyMode,AuroraClient::GetJointPosition,AuroraClient::GetJointVelocity,AuroraClient::GetJointEffort,AuroraClient::GetBaseRpy,AuroraClient::GetBaseOmega,AuroraClient::SetDexHand,AuroraClient::GetDexHandState,AuroraClient::Close,AuroraClient::GetBatteryState,",
]
const NativeGroupChunks = [
  ",fourier_aurora,lcm_wire,",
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
