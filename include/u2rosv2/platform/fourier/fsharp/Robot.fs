module UwRosV2.PlatformRobot
open System
open System.Runtime.InteropServices

let extensionModule = "uwvm_ros_v2.platform_extension.fourier.v1"
let defaultVersion = 262401u
let defaultProfileId = 2370013281u
let hasProfile = true
let hasRt = false
let bigEndianCdrFlag = 1UL <<< 32
let rmwBufferFlag = 1UL <<< 33
let profileCount = 107
let wireTypeCount = 45
let officialRecordCount = 45
let officialConstantCount = 13
let routeCount = 7172
let routeSampleCount = 16
let feedbackRouteCount = 229
let commandRouteCount = 6943
let rtOpCount = 0
let nativeMethodCount = 16
let PROFILE_AURORA_CLIENT_0_1_1 = 2892376631u
let PROFILE_AURORA_CLIENT_0_1_8 = 2741378060u
let PROFILE_AURORA_1_3_0 = 2011830247u
let PROFILE_AURORA_1_3_0_MAIN = 2376261751u
let PROFILE_AURORA_4_0_6 = 3978289731u
let PROFILE_AURORA_4_0_6_INTEGRATION = 4240708892u
let PROFILE_AURORA_4_1_0 = 2353235662u
let PROFILE_AURORA_4_1_1 = 2370013281u
let PROFILE_AURORA_4_1_1_PREMERGE = 3803469215u
let PROFILE_DEXHAND_0_2_2 = 2943553531u
let PROFILE_DEXHAND_0_2_4 = 3044219245u
let PROFILE_DHX_0_0_2 = 1420821209u
let PROFILE_DYNALINK_GR1_0_0_0 = 1436029982u
let PROFILE_DYNALINK_GR2_0_0_0 = 1218649427u
let PROFILE_DYNALINK_M4_0_0_0 = 1017925311u
let PROFILE_DYNALINK_N1_4_0_0 = 3786196247u
let PROFILE_FSA_CPP_2_0_0_2 = 1514622335u
let PROFILE_FSA_CPP_3_0_0_15 = 411255628u
let PROFILE_FSA_0_1_1 = 578879137u
let PROFILE_FSA_0_2_4 = 3668693491u
let PROFILE_FSA_0_2_6 = 3702248729u
let PROFILE_FSA_0_2_7 = 3685471110u
let PROFILE_FSA_0_2_8 = 3870024919u
let PROFILE_FSA_0_2_9 = 3853247300u
let PROFILE_FSA_0_3_1 = 4174293867u
let PROFILE_FSA_0_3_10 = 139968577u
let PROFILE_FSA_0_3_11 = 123190958u
let PROFILE_FSA_0_3_12 = 106413339u
let PROFILE_FSA_0_3_13 = 89635720u
let PROFILE_FSA_0_3_14 = 207079053u
let PROFILE_FSA_0_3_15 = 190301434u
let PROFILE_FSA_0_3_16 = 173523815u
let PROFILE_FSA_0_3_17 = 156746196u
let PROFILE_FSA_0_3_2 = 4191071486u
let PROFILE_FSA_0_3_3 = 4207849105u
let PROFILE_FSA_0_3_6 = 4258181962u
let PROFILE_FSA_0_3_7 = 4274959581u
let PROFILE_FSA_0_3_8 = 4023295296u
let PROFILE_FSA_0_3_9 = 4040072915u
let PROFILE_GRX_CLIENT_0_1_0 = 2637727115u
let PROFILE_GRX_CLIENT_0_1_1 = 2620949496u
let PROFILE_GRX_CLIENT_0_1_1_RC_3 = 3537502543u
let PROFILE_GRX_CLIENT_0_1_1_RC_6 = 3453614448u
let PROFILE_GRX_CLIENT_0_1_2 = 2671282353u
let PROFILE_GRX_CLIENT_0_1_3 = 2654504734u
let PROFILE_GRX_CLIENT_0_1_4 = 2704837591u
let PROFILE_GRX_CLIENT_0_1_5 = 2688059972u
let PROFILE_GRX_CLIENT_0_2_0_DEVEL = 2570195493u
let PROFILE_GRX_CLIENT_0_2_0_MAIN = 4250951320u
let PROFILE_GRX_CLIENT_0_2_0A1 = 2055065136u
let PROFILE_GRX_CLIENT_0_2_0A3 = 2088620374u
let PROFILE_GRX_CLIENT_0_2_0A4 = 2138953231u
let PROFILE_GRX_CLIENT_0_2_0A5 = 2122175612u
let PROFILE_GRX_CLIENT_0_2_0A6 = 2172508469u
let PROFILE_GRX_CLIENT_0_2_0A7 = 2155730850u
let PROFILE_GRX_CLIENT_0_2_0A8 = 2206063707u
let PROFILE_GRX_DDS_0_1_0B0 = 89502285u
let PROFILE_GRX_DDS_0_1_2B0 = 3666791687u
let PROFILE_GRX_DDS_0_1_3B0 = 3818782136u
let PROFILE_GRX_DDS_0_1_4B0 = 1216222561u
let PROFILE_GRX_DDS_0_1_5B0 = 3795812666u
let PROFILE_GRX_DDS_0_1_6B0 = 2645976731u
let PROFILE_GRX_DDS_0_1_7B0 = 660877708u
let PROFILE_GRX_DDS_0_1_8B0 = 2353285429u
let PROFILE_GRX_DDS_0_1_9B0 = 627565646u
let PROFILE_GRX_DDS_0_2_1A0 = 2549930728u
let PROFILE_GRX_DDS_0_2_2A0 = 1206630649u
let PROFILE_GRX_DDS_0_2_3A0 = 986543986u
let PROFILE_GRX_DDS_0_2_3B0 = 885731177u
let PROFILE_GRX_DDS_0_2_4A0 = 1643297115u
let PROFILE_GRX_DDS_0_2_4B0 = 3488290752u
let PROFILE_GRX_DDS_0_2_5_DEV1 = 3026990059u
let PROFILE_GRX_DDS_0_2_5B0 = 1178422479u
let PROFILE_GRX_DDS_0_2_6_DEV1 = 3331445604u
let PROFILE_GRX_DDS_0_2_6_DEV2 = 3381778461u
let PROFILE_GRX_DDS_0_2_6B0 = 2328258414u
let PROFILE_GRX_DDS_0_2_7A0 = 2007358942u
let PROFILE_GRX_DDS_0_2_7B0 = 1906546133u
let PROFILE_GRX_DDS_0_2_8_DEV1 = 962966290u
let PROFILE_GRX_DDS_0_2_8A0 = 2622535367u
let PROFILE_GRX_DDS_0_2_8B0 = 172561708u
let PROFILE_GRX_DEPLOY_0_0_0 = 1209231448u
let PROFILE_NOETIC_0_0_0 = 2478883527u
let PROFILE_NOETIC_0_0_0_FEATURE_STAND = 3090560993u
let PROFILE_ROCS_1_1_3 = 2261680913u
let PROFILE_ROCS_1_1_4 = 2278458532u
let PROFILE_ROCS_1_2_0 = 341653109u
let PROFILE_ROCS_1_2_1 = 324875490u
let PROFILE_ROCS_1_2_2 = 308097871u
let PROFILE_ROCS_1_2_3 = 291320252u
let PROFILE_ROCS_1_2_4 = 274542633u
let PROFILE_ROCS_1_2_6 = 240987395u
let PROFILE_ROCS_1_2_7 = 224209776u
let PROFILE_ROCS_1_2_8 = 475874061u
let PROFILE_ROCS_1_3_0 = 2910900622u
let PROFILE_ROCS_1_3_1 = 2927678241u
let PROFILE_ROCS_1_3_10 = 3318498243u
let PROFILE_ROCS_1_3_11 = 3301720624u
let PROFILE_ROCS_1_3_2 = 2877345384u
let PROFILE_ROCS_1_3_3 = 2894123003u
let PROFILE_ROCS_1_3_4 = 2978011098u
let PROFILE_ROCS_1_3_5 = 2994788717u
let PROFILE_ROCS_1_3_6 = 2944455860u
let PROFILE_ROCS_1_3_7 = 2961233479u
let PROFILE_ROCS_1_3_8 = 2776679670u
let PROFILE_ROCS_1_3_9 = 2793457289u
let PROFILE_WEBOTS_0_0_1 = 2437704512u
let WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE_RESULT = 55612778u
let WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND = 266683178u
let WIRE_TYPE_FOURIER_AURORA_MSG_LEASERESULT = 291363906u
let WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES_RESULT = 330320585u
let WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODEENTRY = 365132990u
let WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND_RESULT = 439292324u
let WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTMATCHSTATUS = 533032029u
let WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND_RESULT = 576723152u
let WIRE_TYPE_FOURIER_AURORA_MSG_MESSAGEHEADER = 769455799u
let WIRE_TYPE_FOURIER_BRIDGE_MSG_RESULT = 869664793u
let WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE_RESULT = 995209720u
let WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA = 1180376929u
let WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES = 1188020143u
let WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANSTATEENTRY = 1201726192u
let WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA = 1260248895u
let WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE = 1520577427u
let WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND = 1602578552u
let WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE = 1616528380u
let WIRE_TYPE_FOURIER_AURORA_MSG_ROBOTINFO = 1764886989u
let WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLLERPARAM = 1799113704u
let WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA_RESULT = 1983510070u
let WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATEENTRY = 2112844464u
let WIRE_TYPE_FOURIER_AURORA_MSG_STATEINFO = 2245434116u
let WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE = 2283311854u
let WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPSTATE = 2375212114u
let WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANCOMMAND = 2486149816u
let WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE = 2565791024u
let WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND_RESULT = 2728161305u
let WIRE_TYPE_FOURIER_AURORA_MSG_OPERATIONRESULT = 2734410941u
let WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND = 2788916863u
let WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE_RESULT = 2954359500u
let WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND = 3088926404u
let WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA_RESULT = 3236017369u
let WIRE_TYPE_FOURIER_AURORA_MSG_GROUPOVERRIDEPARAM = 3236428031u
let WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTSTATUS = 3326552388u
let WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND_RESULT = 3355762774u
let WIRE_TYPE_FOURIER_AURORA_MSG_CONNECTIONOPTIONS = 3577675531u
let WIRE_TYPE_FOURIER_AURORA_MSG_LEASEOPTION = 3627151910u
let WIRE_TYPE_FOURIER_AURORA_MSG_AUTHORITYRESOURCESTATUS = 4017605162u
let WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE_RESULT = 4069950077u
let WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA_RESULT = 4158059459u
let WIRE_TYPE_FOURIER_AURORA_MSG_JOINTCOMMAND = 4186617398u
let WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPCOMMAND = 4189478350u
let WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA = 4255332106u
let WIRE_TYPE_FOURIER_BRIDGE_MSG_ARGUMENTS = 4294830324u
let CONST_FOURIER_FSMSTATE_PASSIVE = 0
let CONST_FOURIER_FSMSTATE_PD_STAND = 1
let CONST_FOURIER_FSMSTATE_WALK = 2
let CONST_FOURIER_FSMSTATE_RL_LOCOMOTION = 10
let CONST_FOURIER_UPPERBODYMODE_IDLE = 0
let CONST_FOURIER_UPPERBODYMODE_ACTUATED = 1
let CONST_FOURIER_HANDSIDE_LEFT = 0
let CONST_FOURIER_HANDSIDE_RIGHT = 1
let CONST_FOURIER_CONTROLMODE_TORQUE = 0
let CONST_FOURIER_CONTROLMODE_VELOCITY = 1
let CONST_FOURIER_CONTROLMODE_POSITION = 2
let CONST_FOURIER_CONTROLMODE_PD_IMPEDANCE = 3
let CONST_FOURIER_AURORASTATUS_OK = 0

let private officialRecordChunk (idx: int) : string =
    match idx with
    | 0 -> ",fourier_aurora/msg/AuroraState,fourier_aurora/msg/AuroraState_Result,fourier_aurora/msg/AuthorityResourceStatus,fourier_aurora/msg/BaseData,fourier_aurora/msg/BaseData_Result,fourier_aurora/msg/CartesianCommand,fourier_aurora/msg/CartesianStateEntry,fourier_aurora/msg/ConnectionOptions,fourier_aurora/msg/ContactData,fourier_aurora/msg/ContactData_Result,fourier_aurora/msg/ControlGroupCommand,fourier_aurora/msg/ControlGroupCommand_Result,fourier_aurora/msg/ControlGroupState,fourier_aurora/msg/ControlGroupStateEntry,fourier_aurora/msg/ControlGroupState_Result,fourier_aurora/msg/ControllerParam,fourier_aurora/msg/EndpointMatchStatus,fourier_aurora/msg/EndpointStatus,fourier_aurora/msg/ErrorCodeEntry,fourier_aurora/msg/ErrorCodes,fourier_aurora/msg/ErrorCodes_Result,fourier_aurora/msg/EstimatorData,fourier_aurora/msg/EstimatorData_Result,fourier_aurora/msg/GroupOverrideParam,fourier_aurora/msg/JointCommand,fourier_aurora/msg/LeaseOption,fourier_aurora/msg/LeaseResult,fourier_aurora/msg/MessageHeader,fourier_aurora/msg/MotionCommand,fourier_aurora/msg/MotionCommand_Result,fourier_aurora/msg/MotionState,fourier_aurora/msg/MotionState_Result,fourier_aurora/msg/MotorConfigurationCommand,fourier_aurora/msg/MotorConfigurationCommand_Result,fourier_aurora/msg/MotorConfigurationGroupCommand,fourier_aurora/msg/MotorConfigurationGroupState,fourier_aurora/msg/MotorConfigurationState,fourier_aurora/msg/MotorConfigurationState_Result,fourier_aurora/msg/OperationResult,fourier_aurora/msg/RobotInfo,fourier_aurora/msg/StateInfo,fourier_aurora/msg/SubControllerCommand,fourier_aurora/msg/SubControllerCommand_Result,fourier_bridge/msg/Arguments,fourier_bridge/msg/Result,"
    | _ -> ""

let private routeChunk (idx: int) : string =
    match idx with
    | 0 -> ",/aurora_state,/base_data_pub,/contact_data_pub,/dds/aurora_state,/dds/base_data_pub,/dds/contact_data_pub,/fourier_aurora_client/AuroraClient/get_base_data,/fourier_aurora_client/AuroraClient/get_cartesian_state,/fourier_aurora_client/AuroraClient/get_contact_data,/fourier_aurora_client/AuroraClient/get_fsm_state,/fourier_aurora_client/AuroraClient/get_group_state,/fourier_aurora_client/AuroraClient/close,/fourier_aurora_client/AuroraClient/set_fsm_state,/fourier_aurora_client/AuroraClient/set_joint_positions,/fourier_aurora_client/AuroraClient/set_motor_cfg,/fourier_aurora_client/AuroraClient/set_stand_pose,"
    | _ -> ""

let private feedbackRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/aurora_state,/base_data_pub,/contact_data_pub,/dds/aurora_state,/dds/base_data_pub,/dds/contact_data_pub,"
    | _ -> ""

let private commandRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/fourier_aurora_client/AuroraClient/get_base_data,/fourier_aurora_client/AuroraClient/get_cartesian_state,/fourier_aurora_client/AuroraClient/get_contact_data,/fourier_aurora_client/AuroraClient/get_fsm_state,/fourier_aurora_client/AuroraClient/get_group_state,/fourier_aurora_client/AuroraClient/close,/fourier_aurora_client/AuroraClient/set_fsm_state,/fourier_aurora_client/AuroraClient/set_joint_positions,/fourier_aurora_client/AuroraClient/set_motor_cfg,/fourier_aurora_client/AuroraClient/set_stand_pose,"
    | _ -> ""

let hasOfficialRecord (name: string) : bool =
    if String.IsNullOrEmpty(name) || name.Contains(",") then false else
    let needle = "," + name + ","
    let rec loop i = if i >= 1 then false elif (officialRecordChunk i).Contains(needle) then true else loop (i + 1)
    loop 0

let hasRoute (endpoint: string) : bool =
    if String.IsNullOrEmpty(endpoint) || endpoint.Contains(",") then false else
    let needle = "," + endpoint + ","
    let rec loop i = if i >= 1 then false elif (routeChunk i).Contains(needle) then true else loop (i + 1)
    loop 0

let routeRole (endpoint: string) : string option =
    if String.IsNullOrEmpty(endpoint) || endpoint.Contains(",") then None else
    let needle = "," + endpoint + ","
    let rec loopFb i = if i >= 1 then false elif (feedbackRouteChunk i).Contains(needle) then true else loopFb (i + 1)
    let rec loopCmd i = if i >= 1 then false elif (commandRouteChunk i).Contains(needle) then true else loopCmd (i + 1)
    if loopFb 0 then Some "feedback" elif loopCmd 0 then Some "command" else None

let agpPageCount (totalLen: uint64) (pageCap: uint32) : uint64 =
    if totalLen = 0UL || pageCap = 0u then 0UL else
    let c = uint64 pageCap
    (totalLen - 1UL) / c + 1UL

let rtOpName (typeId: uint32) : string option =
    None

type AgpPage = { Flags: uint32; TotalLen: uint64; PageOffset: uint32; PageLen: uint32; Payload: byte array }

let encodeAgpPage (flags: uint32) (totalLen: uint64) (pageOffset: uint32) (payload: byte array) (dst: byte array) : int =
    let plen = if isNull payload then 0 else payload.Length
    if (uint64 pageOffset) + (uint64 plen) > totalLen || isNull dst || dst.Length < 24 + plen then -1 else
    dst.[0] <- 0x41uy; dst.[1] <- 0x47uy; dst.[2] <- 0x50uy; dst.[3] <- 0x01uy
    for i = 0 to 3 do dst.[4 + i] <- byte ((flags >>> (i * 8)) &&& 0xffu)
    for i = 0 to 7 do dst.[8 + i] <- byte ((totalLen >>> (i * 8)) &&& 0xffUL)
    for i = 0 to 3 do dst.[16 + i] <- byte ((pageOffset >>> (i * 8)) &&& 0xffu)
    let plU = uint32 plen
    for i = 0 to 3 do dst.[20 + i] <- byte ((plU >>> (i * 8)) &&& 0xffu)
    if plen > 0 then Array.Copy(payload, 0, dst, 24, plen)
    24 + plen

let decodeAgpPage (frame: byte array) : AgpPage option =
    if isNull frame || frame.Length < 24 || frame.[0] <> 0x41uy || frame.[1] <> 0x47uy || frame.[2] <> 0x50uy || frame.[3] <> 0x01uy then None else
    let mutable fl = 0u
    let mutable tl = 0UL
    let mutable off = 0u
    let mutable pl = 0u
    for i = 0 to 3 do fl <- fl ||| ((uint32 frame.[4 + i]) <<< (i * 8))
    for i = 0 to 7 do tl <- tl ||| ((uint64 frame.[8 + i]) <<< (i * 8))
    for i = 0 to 3 do off <- off ||| ((uint32 frame.[16 + i]) <<< (i * 8))
    for i = 0 to 3 do pl <- pl ||| ((uint32 frame.[20 + i]) <<< (i * 8))
    if 24UL + (uint64 pl) <> (uint64 frame.Length) || (uint64 off) + (uint64 pl) > tl then None else
    let pay = Array.zeroCreate<byte> (frame.Length - 24)
    if pay.Length > 0 then Array.Copy(frame, 24, pay, 0, pay.Length)
    Some { Flags = fl; TotalLen = tl; PageOffset = off; PageLen = pl; Payload = pay }

[<DllImport("wros_platform", EntryPoint = "wros_plat_fourier_version")>]
extern uint32 rawVersion()
[<DllImport("wros_platform", EntryPoint = "wros_plat_fourier_profile")>]
extern uint32 rawProfile()
[<DllImport("wros_platform", EntryPoint = "wros_plat_fourier_wire_decode")>]
extern uint32 rawDecode(uint64 typeId, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_fourier_wire_encode")>]
extern uint32 rawEncode(uint64 sel, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_fourier_feedback_submit")>]
extern uint32 rawFeedbackSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_fourier_feedback_take")>]
extern uint32 rawFeedbackTake(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_fourier_command_submit")>]
extern uint32 rawCommandSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_fourier_command_result")>]
extern uint32 rawCommandResult(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)

let domainDof = 32
let domainControlHz = 500
let FOURIER_FSM_PASSIVE = 0
let FOURIER_FSM_STAND_UP = 1
let FOURIER_FSM_WALK = 2
let FOURIER_FSM_RL_CONTROL = 10
let FOURIER_PD_LOW_LEVEL = 1
let FOURIER_HAND_LEFT = 0
let FOURIER_HAND_RIGHT = 1
let FOURIER_UPPER_ACTIVE = 1

let private readI32Le (b: byte array) (off: int) : int =
    int ((uint32 b.[off]) ||| ((uint32 b.[off + 1]) <<< 8) ||| ((uint32 b.[off + 2]) <<< 16) ||| ((uint32 b.[off + 3]) <<< 24))
let private writeI32Le (b: byte array) (off: int) (v: int) : unit =
    let u = uint32 v
    b.[off] <- byte (u &&& 0xffu); b.[off + 1] <- byte ((u >>> 8) &&& 0xffu)
    b.[off + 2] <- byte ((u >>> 16) &&& 0xffu); b.[off + 3] <- byte ((u >>> 24) &&& 0xffu)

type FourierFsmStateCmd = {
    FsmStateCode: int
    UpperModeCode: int
    VxCmdMmS: int
    VyawMradS: int
    SafetyStandBit: int
} with
    member this.Validate() : bool =
        this.FsmStateCode >= 0 && this.FsmStateCode <= 12 && this.UpperModeCode >= 0 && this.UpperModeCode <= 4 && this.VxCmdMmS >= -1500 && this.VxCmdMmS <= 2000 && this.VyawMradS >= -1500 && this.VyawMradS <= 1500 && this.SafetyStandBit >= 0 && this.SafetyStandBit <= 1
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464995073
        writeI32Le outBuf 4 this.FsmStateCode
        writeI32Le outBuf 8 this.UpperModeCode
        writeI32Le outBuf 12 this.VxCmdMmS
        writeI32Le outBuf 16 this.VyawMradS
        writeI32Le outBuf 20 this.SafetyStandBit
        24
    static member Sample() : FourierFsmStateCmd = {
        FsmStateCode = 2
        UpperModeCode = 1
        VxCmdMmS = 500
        VyawMradS = 0
        SafetyStandBit = 1
    }
    static member Decode(data: byte array) : FourierFsmStateCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464995073 then None else
        let r = {
            FsmStateCode = readI32Le data 4
            UpperModeCode = readI32Le data 8
            VxCmdMmS = readI32Le data 12
            VyawMradS = readI32Le data 16
            SafetyStandBit = readI32Le data 20
        }
        if r.Validate() then Some r else None

type FourierWholeBodyPdCmd = {
    BodySegmentCode: int
    JointIndex: int
    QDesMrad: int
    DqDesMradS: int
    KpGainMilli: int
} with
    member this.Validate() : bool =
        this.BodySegmentCode >= 0 && this.BodySegmentCode <= 4 && this.JointIndex >= 0 && this.JointIndex <= 31 && this.QDesMrad >= -3142 && this.QDesMrad <= 3142 && this.DqDesMradS >= -8000 && this.DqDesMradS <= 8000 && this.KpGainMilli >= 0 && this.KpGainMilli <= 600000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464995074
        writeI32Le outBuf 4 this.BodySegmentCode
        writeI32Le outBuf 8 this.JointIndex
        writeI32Le outBuf 12 this.QDesMrad
        writeI32Le outBuf 16 this.DqDesMradS
        writeI32Le outBuf 20 this.KpGainMilli
        24
    static member Sample() : FourierWholeBodyPdCmd = {
        BodySegmentCode = 0
        JointIndex = 5
        QDesMrad = 250
        DqDesMradS = 400
        KpGainMilli = 120000
    }
    static member Decode(data: byte array) : FourierWholeBodyPdCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464995074 then None else
        let r = {
            BodySegmentCode = readI32Le data 4
            JointIndex = readI32Le data 8
            QDesMrad = readI32Le data 12
            DqDesMradS = readI32Le data 16
            KpGainMilli = readI32Le data 20
        }
        if r.Validate() then Some r else None

type FourierDexHandCmd = {
    HandSideCode: int
    FingerIdx: int
    AnglePermille: int
    ForceCapMn: int
    SpeedPermille: int
} with
    member this.Validate() : bool =
        this.HandSideCode >= 0 && this.HandSideCode <= 1 && this.FingerIdx >= 0 && this.FingerIdx <= 5 && this.AnglePermille >= 0 && this.AnglePermille <= 1000 && this.ForceCapMn >= 200 && this.ForceCapMn <= 20000 && this.SpeedPermille >= 10 && this.SpeedPermille <= 1000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464995075
        writeI32Le outBuf 4 this.HandSideCode
        writeI32Le outBuf 8 this.FingerIdx
        writeI32Le outBuf 12 this.AnglePermille
        writeI32Le outBuf 16 this.ForceCapMn
        writeI32Le outBuf 20 this.SpeedPermille
        24
    static member Sample() : FourierDexHandCmd = {
        HandSideCode = 1
        FingerIdx = 0
        AnglePermille = 650
        ForceCapMn = 6000
        SpeedPermille = 500
    }
    static member Decode(data: byte array) : FourierDexHandCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464995075 then None else
        let r = {
            HandSideCode = readI32Le data 4
            FingerIdx = readI32Le data 8
            AnglePermille = readI32Le data 12
            ForceCapMn = readI32Le data 16
            SpeedPermille = readI32Le data 20
        }
        if r.Validate() then Some r else None

type FourierAuroraTelemetry = {
    FsmStateCode: int
    BaseVxMmS: int
    JointQMrad: int
    ImuPitchMrad: int
    BattSocPct: int
} with
    member this.Validate() : bool =
        this.FsmStateCode >= 0 && this.FsmStateCode <= 12 && this.BaseVxMmS >= -2000 && this.BaseVxMmS <= 2500 && this.JointQMrad >= -3142 && this.JointQMrad <= 3142 && this.ImuPitchMrad >= -1570 && this.ImuPitchMrad <= 1570 && this.BattSocPct >= 0 && this.BattSocPct <= 100
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464995076
        writeI32Le outBuf 4 this.FsmStateCode
        writeI32Le outBuf 8 this.BaseVxMmS
        writeI32Le outBuf 12 this.JointQMrad
        writeI32Le outBuf 16 this.ImuPitchMrad
        writeI32Le outBuf 20 this.BattSocPct
        24
    static member Sample() : FourierAuroraTelemetry = {
        FsmStateCode = 2
        BaseVxMmS = 495
        JointQMrad = 248
        ImuPitchMrad = 15
        BattSocPct = 91
    }
    static member Decode(data: byte array) : FourierAuroraTelemetry option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464995076 then None else
        let r = {
            FsmStateCode = readI32Le data 4
            BaseVxMmS = readI32Le data 8
            JointQMrad = readI32Le data 12
            ImuPitchMrad = readI32Le data 16
            BattSocPct = readI32Le data 20
        }
        if r.Validate() then Some r else None

type ObservationRecord = {
    WireFrame: byte array
    Positions: int array
    Timestamp: int64
    Q: float
    QDot: float
    LfTouch: float
    RfTouch: float
}

let sampleObservation () : ObservationRecord = {
    WireFrame = UwRosV2.PlatformObservation.sampleFrame
    Positions = [| 8; 28; 44; 132; 140 |]
    Timestamp = 4294967302L
    Q = -0.125
    QDot = 0.5
    LfTouch = 0.25
    RfTouch = 0.75
}

let decodeObservation (data: byte array) : ObservationRecord option =
    if isNull data then None else
    let data = Array.copy data
    match UwRosV2.PlatformObservation.projectAt data data.Length 2 0 0 with
    | None -> None
    | Some (b_timestamp, at_timestamp) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 2 2 1 with
    | None -> None
    | Some (b_q, at_q) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 2 3 1 with
    | None -> None
    | Some (b_q_dot, at_q_dot) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 2 7 0 with
    | None -> None
    | Some (b_lf_touch, at_lf_touch) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 2 8 0 with
    | None -> None
    | Some (b_rf_touch, at_rf_touch) ->
    Some {
        WireFrame = data
        Positions = [| at_timestamp; at_q; at_q_dot; at_lf_touch; at_rf_touch |]
        Timestamp = BitConverter.ToInt64(BitConverter.GetBytes(b_timestamp), 0)
        Q = BitConverter.ToDouble(BitConverter.GetBytes(b_q), 0)
        QDot = BitConverter.ToDouble(BitConverter.GetBytes(b_q_dot), 0)
        LfTouch = BitConverter.ToDouble(BitConverter.GetBytes(b_lf_touch), 0)
        RfTouch = BitConverter.ToDouble(BitConverter.GetBytes(b_rf_touch), 0)
    }

let encodeObservation (recVal: ObservationRecord) (dst: byte array) : int =
    let baseFrame = recVal.WireFrame
    if isNull dst || dst.Length < baseFrame.Length then -1 else
    Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length)
    let at0 = recVal.Positions.[0]
    let fb_timestamp = BitConverter.GetBytes(recVal.Timestamp)
    if BitConverter.IsLittleEndian then Array.Reverse(fb_timestamp)
    Array.Copy(fb_timestamp, 0, dst, at0, 8)
    let at1 = recVal.Positions.[1]
    let fb_q = BitConverter.GetBytes(recVal.Q)
    if BitConverter.IsLittleEndian then Array.Reverse(fb_q)
    Array.Copy(fb_q, 0, dst, at1, 8)
    let at2 = recVal.Positions.[2]
    let fb_q_dot = BitConverter.GetBytes(recVal.QDot)
    if BitConverter.IsLittleEndian then Array.Reverse(fb_q_dot)
    Array.Copy(fb_q_dot, 0, dst, at2, 8)
    let at3 = recVal.Positions.[3]
    let fb_lf_touch = BitConverter.GetBytes(recVal.LfTouch)
    if BitConverter.IsLittleEndian then Array.Reverse(fb_lf_touch)
    Array.Copy(fb_lf_touch, 0, dst, at3, 8)
    let at4 = recVal.Positions.[4]
    let fb_rf_touch = BitConverter.GetBytes(recVal.RfTouch)
    if BitConverter.IsLittleEndian then Array.Reverse(fb_rf_touch)
    Array.Copy(fb_rf_touch, 0, dst, at4, 8)
    baseFrame.Length

let encodeCommandEnvelope (seq: uint64) (payload: byte array) (dst: byte array) : int =
    let plen = if isNull payload then 0 else payload.Length
    if isNull dst || dst.Length < 8 + plen then -1 else
    for i = 0 to 7 do dst.[i] <- byte ((seq >>> (i * 8)) &&& 0xffUL)
    if plen > 0 then Array.Copy(payload, 0, dst, 8, plen)
    8 + plen

let decodeFeedbackEnvelope (frame: byte array) : (uint64 * byte array) option =
    if isNull frame || frame.Length < 8 then None else
    let mutable seq = 0UL
    for i = 0 to 7 do seq <- seq ||| (uint64 frame.[i] <<< (i * 8))
    let p = Array.zeroCreate<byte> (frame.Length - 8)
    if p.Length > 0 then Array.Copy(frame, 8, p, 0, p.Length)
    Some (seq, p)

let private invokeIo (memIdx: uint32) (arg0: uint64) (src: byte array) (dst: byte array) (fn: uint64 * uint32 * uint64 * uint64 * uint64 * uint64 * uint64 -> uint32) : (uint32 * int) =
    let sLen = if isNull src then 0 else src.Length
    let dLen = if isNull dst then 0 else dst.Length
    let sPtr = Marshal.AllocHGlobal(max 1 sLen)
    let dPtr = Marshal.AllocHGlobal(max 1 dLen)
    let wPtr = Marshal.AllocHGlobal(8)
    try
        if sLen > 0 then Marshal.Copy(src, 0, sPtr, sLen)
        Marshal.WriteInt64(wPtr, 0L)
        let sAddr = uint64 (sPtr.ToInt64())
        let dAddr = uint64 (dPtr.ToInt64())
        let wAddr = uint64 (wPtr.ToInt64())
        let st = if memIdx <> 0u then 22u else fn(arg0, memIdx, sAddr, uint64 sLen, dAddr, uint64 dLen, wAddr)
        let got = int (Marshal.ReadInt64(wPtr))
        if got > 0 && not (isNull dst) then Marshal.Copy(dPtr, dst, 0, min got dLen)
        (st, got)
    finally
        Marshal.FreeHGlobal(wPtr)
        Marshal.FreeHGlobal(dPtr)
        Marshal.FreeHGlobal(sPtr)

type RobotClient(memoryIndex: uint32, capability: uint64) =
    new() = RobotClient(0u, 0UL)
    member _.Version() = rawVersion()
    member _.Profile() = rawProfile()
    member _.EncodeWire(typeId: uint32, bigEndian: bool, src: byte array, dst: byte array) =
        let sel = (uint64 typeId) ||| (if bigEndian then bigEndianCdrFlag else 0UL)
        invokeIo memoryIndex sel src dst (fun (a, m, s, sl, d, dl, w) -> rawEncode(a, m, s, sl, d, dl, w))
    member _.DecodeWire(typeId: uint32, rmwBuffer: bool, src: byte array, dst: byte array) =
        let sel = (uint64 typeId) ||| (if rmwBuffer then rmwBufferFlag else 0UL)
        invokeIo memoryIndex sel src dst (fun (a, m, s, sl, d, dl, w) -> rawDecode(a, m, s, sl, d, dl, w))
    member _.FeedbackSubmit(req: byte array, dst: byte array) =
        invokeIo memoryIndex capability req dst (fun (a, m, s, sl, d, dl, w) -> rawFeedbackSubmit(a, m, s, sl, d, dl, w))
    member _.FeedbackTake(req: byte array, dst: byte array) =
        invokeIo memoryIndex capability req dst (fun (a, m, s, sl, d, dl, w) -> rawFeedbackTake(a, m, s, sl, d, dl, w))
    member _.CommandSubmit(req: byte array, dst: byte array) =
        invokeIo memoryIndex capability req dst (fun (a, m, s, sl, d, dl, w) -> rawCommandSubmit(a, m, s, sl, d, dl, w))
    member _.CommandResult(req: byte array, dst: byte array) =
        invokeIo memoryIndex capability req dst (fun (a, m, s, sl, d, dl, w) -> rawCommandResult(a, m, s, sl, d, dl, w))
    member this.SubmitCommandSeq(seq: uint64, payload: byte array, dst: byte array) =
        let plen = if isNull payload then 0 else payload.Length
        let env = Array.zeroCreate<byte> (8 + plen)
        let n = encodeCommandEnvelope seq payload env
        if n <= 0 then (22u, 0) else this.CommandSubmit(env, dst)
    member this.SubmitFeedbackSeq(seq: uint64, payload: byte array, dst: byte array) =
        let plen = if isNull payload then 0 else payload.Length
        let env = Array.zeroCreate<byte> (8 + plen)
        let n = encodeCommandEnvelope seq payload env
        if n <= 0 then (22u, 0) else this.FeedbackSubmit(env, dst)
    member this.EncodeObservationWire(recVal: ObservationRecord, typeId: uint32, bigEndian: bool, dst: byte array) =
        let raw = Array.zeroCreate<byte> recVal.WireFrame.Length
        let n = encodeObservation recVal raw
        if n <= 0 then (22u, 0) else this.EncodeWire(typeId, bigEndian, raw, dst)

type FourierFsmLifecycleClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.SetAuroraFsmState(cmd: FourierFsmStateCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type FourierWholeBodyPdClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.SetJointPdCommand(cmd: FourierWholeBodyPdCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type FourierDexHandClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.SetDexHandFingers(cmd: FourierDexHandCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type FourierAuroraTelemetryClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.DecodeAuroraState(cmd: FourierAuroraTelemetry, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitFeedbackSeq(seq, wire, dst)

let mujocoSubmitBytes = 288
let mujocoResultBytes = 40
let mujocoStatusOutOfRange = 13UL
let mujocoNq = 30
let mujocoNv = 29
let mujocoNu = 23
let mujocoDirectSteps = 128
let private nativeMethodChunks : string array = [|
    ",AuroraClient::Init,AuroraClient::SetFsmState,AuroraClient::GetFsmState,AuroraClient::SetVelocityCommand,AuroraClient::SetJointPosition,AuroraClient::SetJointPd,AuroraClient::SetUpperBodyMode,AuroraClient::GetJointPosition,AuroraClient::GetJointVelocity,AuroraClient::GetJointEffort,AuroraClient::GetBaseRpy,AuroraClient::GetBaseOmega,AuroraClient::SetDexHand,AuroraClient::GetDexHandState,AuroraClient::Close,AuroraClient::GetBatteryState,"
|]
let private nativeGroupChunks : string array = [|
    ",fourier_aurora,lcm_wire,"
|]
let hasNativeMethod (name: string) : bool =
    if System.String.IsNullOrEmpty(name) || name.Contains(",") then false else
    let needle = "," + name + ","
    Array.exists (fun (ch: string) -> ch.Contains(needle)) nativeMethodChunks
let hasNativeGroup (name: string) : bool =
    if System.String.IsNullOrEmpty(name) || name.Contains(",") then false else
    let needle = "," + name + ","
    Array.exists (fun (ch: string) -> ch.Contains(needle)) nativeGroupChunks
let private mujocoSubmitTemplate288 : byte array = [|
    0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x08uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x13uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x73uy; 0x69uy; 0x6duy; 0x75uy; 0x6cuy; 0x61uy; 0x74uy; 0x69uy; 0x6fuy; 0x6euy; 0x2euy; 0x70uy; 0x6fuy; 0x73uy; 0x69uy; 0x74uy;
    0x69uy; 0x6fuy; 0x6euy; 0x20uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x24uy; 0xaeuy; 0x95uy; 0x88uy; 0x42uy;
    0x51uy; 0x20uy; 0xe8uy; 0xf9uy; 0x80uy; 0x6auy; 0x7cuy; 0xb1uy; 0x67uy; 0x77uy; 0x99uy; 0xb1uy; 0x4cuy; 0xe7uy; 0xd9uy; 0x15uy;
    0xe8uy; 0x2fuy; 0xc3uy; 0x3buy; 0x7euy; 0xf6uy; 0xb1uy; 0x69uy; 0x7euy; 0xbcuy; 0xc4uy; 0x19uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x00uy; 0x00uy; 0x00uy; 0x73uy; 0x69uy; 0x6duy; 0x75uy; 0x6cuy; 0x61uy; 0x74uy; 0x69uy; 0x6fuy; 0x6euy; 0x2euy; 0x72uy; 0x61uy;
    0x64uy; 0x69uy; 0x61uy; 0x6euy; 0x2euy; 0x6cuy; 0x6fuy; 0x67uy; 0x69uy; 0x63uy; 0x61uy; 0x6cuy; 0x20uy; 0x00uy; 0x00uy; 0x00uy;
    0x00uy; 0x00uy; 0x00uy; 0x00uy; 0xdduy; 0x64uy; 0x8euy; 0xc1uy; 0xe0uy; 0x0buy; 0xb0uy; 0xacuy; 0x63uy; 0x44uy; 0x0euy; 0x21uy;
    0x22uy; 0xc9uy; 0xe3uy; 0xdcuy; 0x9buy; 0xe9uy; 0xe6uy; 0x35uy; 0xffuy; 0x3buy; 0xb2uy; 0xf7uy; 0x7cuy; 0x8auy; 0x45uy; 0x3auy;
    0x20uy; 0x04uy; 0xaauy; 0x24uy; 0x10uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x73uy; 0x69uy; 0x6duy; 0x75uy;
    0x6cuy; 0x61uy; 0x74uy; 0x69uy; 0x6fuy; 0x6euy; 0x2euy; 0x6auy; 0x6fuy; 0x69uy; 0x6euy; 0x74uy; 0x04uy; 0x00uy; 0x00uy; 0x00uy;
    0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x6cuy; 0x65uy; 0x36uy; 0x34uy; 0x08uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy
|]
let private writeU64Le (b: byte array) (off: int) (v: uint64) : unit =
    for i = 0 to 7 do b.[off + i] <- byte ((v >>> (i * 8)) &&& 0xffUL)
let private readU64Le (b: byte array) (off: int) : uint64 =
    let mutable r = 0UL
    for i = 0 to 7 do r <- r ||| ((uint64 b.[off + i]) <<< (i * 8))
    r
type MujocoDriverResult = { RemoteStatus: uint64; BodyLen: uint64; EchoedSeq: uint64 }
let mujocoAdmitTargetMrad (angleMrad: int) : bool =
    angleMrad >= -1000 && angleMrad <= 1000
let mujocoComputePdMilli (targetMrad: int) (qposMrad: int) (qvelMradS: int) : int =
    let diff = int64 targetMrad - int64 qposMrad
    let num = 2000L * diff - 100L * int64 qvelMradS
    let q = num / 1000L
    if q > 1000L then 1000 elif q < -1000L then -1000 else int q
let mujocoEncodeDriverSubmit (seq: uint64) (deadlineNs: uint64) (angleMrad: int) (outBuf: byte array) : int =
    if isNull outBuf || outBuf.Length < 288 || not (mujocoAdmitTargetMrad angleMrad) then -1 else
    System.Array.Copy(mujocoSubmitTemplate288, 0, outBuf, 0, 288)
    writeU64Le outBuf 0 seq
    writeU64Le outBuf 8 deadlineNs
    writeU64Le outBuf 32 seq
    let fb = System.BitConverter.GetBytes((float angleMrad) / 1000.0)
    if not System.BitConverter.IsLittleEndian then System.Array.Reverse(fb)
    System.Array.Copy(fb, 0, outBuf, 256, 8)
    writeU64Le outBuf 280 deadlineNs
    288
let mujocoDecodeDriverResult (frame: byte array) : MujocoDriverResult option =
    if isNull frame || frame.Length < 24 then None else
    Some { RemoteStatus = readU64Le frame 0; BodyLen = readU64Le frame 8; EchoedSeq = readU64Le frame 16 }
