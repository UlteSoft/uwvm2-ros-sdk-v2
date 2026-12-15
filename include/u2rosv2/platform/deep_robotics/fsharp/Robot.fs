module UwRosV2.PlatformRobot
open System
open System.Runtime.InteropServices

let extensionModule = "uwvm_ros_v2.platform_extension.deep_robotics.v1"
let defaultVersion = 65792u
let defaultProfileId = 247606524u
let hasProfile = true
let hasRt = false
let bigEndianCdrFlag = 1UL <<< 32
let rmwBufferFlag = 1UL <<< 33
let profileCount = 21
let wireTypeCount = 44
let officialRecordCount = 44
let officialConstantCount = 14
let routeCount = 435
let routeSampleCount = 16
let feedbackRouteCount = 197
let commandRouteCount = 238
let rtOpCount = 0
let nativeMethodCount = 16
let PROFILE_DR02_MONITOR_1_0_0 = 1560655757u
let PROFILE_DR02_PRO_SIM_1_2_0 = 4030549708u
let PROFILE_DR02_PRO_1_4_0 = 2278995488u
let PROFILE_DR02_STD_SIM_1_2_0 = 4005795130u
let PROFILE_DR02_STD_1_3_0 = 2332643467u
let PROFILE_DRDDS_1_1_0 = 247606524u
let PROFILE_LITE3_TRANSFER_0_0_0 = 3410881450u
let PROFILE_LITE3_UDP_0_1_0 = 2832499959u
let PROFILE_LITE3_1_3_0 = 3602970516u
let PROFILE_M20_MONITOR_1_0_0 = 2963382702u
let PROFILE_M20_PRO_1_4_1 = 2960084068u
let PROFILE_M20_1_4_1 = 1139889934u
let PROFILE_M20S_MONITOR_1_0_0 = 3213968151u
let PROFILE_M20S_1_4_1 = 13283751u
let PROFILE_ROBOTSERVER_SDK_MONITOR_0_1_0 = 749285645u
let PROFILE_S10_MONITOR_1_0_0 = 3586260183u
let PROFILE_S10_PIPER_1_0_0 = 1476170863u
let PROFILE_S10_1_4_1 = 422194407u
let PROFILE_X30_MONITOR_3_0_26 = 4011931858u
let PROFILE_X30_ROS1_4_0_0 = 3741754872u
let PROFILE_X30_UDP_2_2_90 = 83968907u
let WIRE_TYPE_DRDDS_MSG_JOINTSDATACMD = 6503542u
let WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_RESPONSE = 88451506u
let WIRE_TYPE_DRDDS_MSG_NAVSAT = 320355540u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489u
let WIRE_TYPE_DRDDS_SRV_STDSRVINT32_RESPONSE = 455343043u
let WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHT = 500446598u
let WIRE_TYPE_DRDDS_MSG_BATTERYDATAVALUE = 898730677u
let WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685u
let WIRE_TYPE_DRDDS_MSG_FAULTEVENTARRAY = 1169682312u
let WIRE_TYPE_STD_MSGS_MSG_STRING = 1195749121u
let WIRE_TYPE_SENSOR_MSGS_MSG_IMU = 1719955074u
let WIRE_TYPE_DRDDS_MSG_IMUDATA = 1833565664u
let WIRE_TYPE_DRDDS_MSG_MOTIONINFO = 2075917733u
let WIRE_TYPE_DRDDS_MSG_GAITVALUE = 2079150903u
let WIRE_TYPE_DRDDS_MSG_STDMSGINT32 = 2207489839u
let WIRE_TYPE_DRDDS_MSG_NAVCMDVALUE = 2261145161u
let WIRE_TYPE_DRDDS_MSG_JOINTSCMD = 2305776406u
let WIRE_TYPE_DRDDS_MSG_IMUDATAVALUE = 2431855057u
let WIRE_TYPE_DRDDS_MSG_JOINTS = 2447685958u
let WIRE_TYPE_DRDDS_MSG_STEERVALUE = 2508219293u
let WIRE_TYPE_DRDDS_MSG_JOINTDATACMD = 2528055727u
let WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673u
let WIRE_TYPE_DRDDS_MSG_JOINTSDATA = 2828764262u
let WIRE_TYPE_DRDDS_MSG_STEER = 2889427812u
let WIRE_TYPE_DRDDS_MSG_STDMSGFLOAT32 = 2891988608u
let WIRE_TYPE_DRDDS_MSG_BATTERYDATA = 2960186268u
let WIRE_TYPE_DRDDS_MSG_MOTIONINFOVALUE = 2985065866u
let WIRE_TYPE_DRDDS_MSG_MOTIONSTATEVALUE = 3040727479u
let WIRE_TYPE_DRDDS_MSG_NAVSATVALUE = 3047259309u
let WIRE_TYPE_DRDDS_MSG_JOINTCMDVALUE = 3090543092u
let WIRE_TYPE_DRDDS_MSG_JOINTDATA = 3199845825u
let WIRE_TYPE_DRDDS_MSG_STDSTATUS = 3224625190u
let WIRE_TYPE_DRDDS_MSG_JOINTVALUE = 3412194622u
let WIRE_TYPE_DRDDS_MSG_NAVCMD = 3535129880u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987u
let WIRE_TYPE_DRDDS_MSG_FAULTEVENT = 3551257139u
let WIRE_TYPE_DRDDS_MSG_JOINTSDATACMDVALUE = 3644397911u
let WIRE_TYPE_DRDDS_MSG_GAIT = 3723199382u
let WIRE_TYPE_DRDDS_MSG_METATYPE = 3852858626u
let WIRE_TYPE_DRDDS_MSG_MOTIONSTATE = 3862930198u
let WIRE_TYPE_DRDDS_SRV_STDSRVINT32_REQUEST = 3865500445u
let WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHTVALUE = 3920556359u
let WIRE_TYPE_DRDDS_MSG_JOINTSDATAVALUE = 4030343271u
let WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_REQUEST = 4082438254u
let CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ALERT = 6
let CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_CRITICAL = 5
let CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_DEBUG = 0
let CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_EMERG = 7
let CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ERROR = 4
let CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_INFO = 1
let CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_NOTICE = 2
let CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_WARN = 3
let CONST_DRDDS_MSG_FAULTEVENT_TYPE_START = 1
let CONST_DRDDS_MSG_FAULTEVENT_TYPE_STOP = 2
let CONST_DRDDS_MSG_GAIT_GAIT_TROT = 1
let CONST_DRDDS_MSG_GAIT_GAIT_PRONK = 2
let CONST_DRDDS_MSG_ROBOTSTATE_MODE_STAND = 1
let CONST_DRDDS_MSG_ROBOTSTATE_MODE_DAMPING = 0

let private officialRecordChunk (idx: int) : string =
    match idx with
    | 0 -> ",builtin_interfaces/msg/Time,drdds/msg/BatteryData,drdds/msg/BatteryDataValue,drdds/msg/FaultEvent,drdds/msg/FaultEventArray,drdds/msg/Gait,drdds/msg/GaitValue,drdds/msg/ImuData,drdds/msg/ImuDataValue,drdds/msg/JointCmdValue,drdds/msg/JointData,drdds/msg/JointDataCmd,drdds/msg/JointValue,drdds/msg/Joints,drdds/msg/JointsCmd,drdds/msg/JointsData,drdds/msg/JointsDataCmd,drdds/msg/JointsDataCmdValue,drdds/msg/JointsDataValue,drdds/msg/LedStatusLight,drdds/msg/LedStatusLightValue,drdds/msg/MetaType,drdds/msg/MotionInfo,drdds/msg/MotionInfoValue,drdds/msg/MotionState,drdds/msg/MotionStateValue,drdds/msg/NavCmd,drdds/msg/NavCmdValue,drdds/msg/NavSat,drdds/msg/NavSatValue,drdds/msg/StdMsgFloat32,drdds/msg/StdMsgInt32,drdds/msg/StdStatus,drdds/msg/Steer,drdds/msg/SteerValue,drdds/srv/StdSrvInt32_Request,drdds/srv/StdSrvInt32_Response,drdds/srv/StdSrvString_Request,drdds/srv/StdSrvString_Response,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Vector3,sensor_msgs/msg/Imu,std_msgs/msg/Header,std_msgs/msg/String,"
    | _ -> ""

let private routeChunk (idx: int) : string =
    match idx with
    | 0 -> ",/monitor/3145729/15728640,/monitor/3145730/15728640,/monitor/3145828/15728640,/monitor/3145855/15728640,/IMU_DATA_BASE,/IMU_DATA_HEAD,/monitor/3145730/4194305,/DEVELOPER_MODE,/site_bind/drdds/srv/StdSrvInt32,/DEVELOPER_MODE,/site_bind/drdds/srv/StdSrvInt32,/monitor/3145729/1048578,/monitor/3145729/2097154,/monitor/3145729/3145730,/monitor/3145730/4194306,/monitor/3145828/5,"
    | _ -> ""

let private feedbackRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/monitor/3145729/15728640,/monitor/3145730/15728640,/monitor/3145828/15728640,/monitor/3145855/15728640,/IMU_DATA_BASE,/IMU_DATA_HEAD,"
    | _ -> ""

let private commandRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/monitor/3145730/4194305,/DEVELOPER_MODE,/site_bind/drdds/srv/StdSrvInt32,/monitor/3145729/1048578,/monitor/3145729/2097154,/monitor/3145729/3145730,/monitor/3145730/4194306,/monitor/3145828/5,"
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

[<DllImport("wros_platform", EntryPoint = "wros_plat_deep_robotics_version")>]
extern uint32 rawVersion()
[<DllImport("wros_platform", EntryPoint = "wros_plat_deep_robotics_profile")>]
extern uint32 rawProfile()
[<DllImport("wros_platform", EntryPoint = "wros_plat_deep_robotics_wire_decode")>]
extern uint32 rawDecode(uint64 typeId, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_deep_robotics_wire_encode")>]
extern uint32 rawEncode(uint64 sel, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_deep_robotics_feedback_submit")>]
extern uint32 rawFeedbackSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_deep_robotics_feedback_take")>]
extern uint32 rawFeedbackTake(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_deep_robotics_command_submit")>]
extern uint32 rawCommandSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_deep_robotics_command_result")>]
extern uint32 rawCommandResult(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)

let domainDof = 12
let domainControlHz = 1000
let DR_MODE_PASSIVE = 0
let DR_MODE_STAND_UP = 1
let DR_MODE_TROT = 2
let DR_MODE_JOINT_RT = 4
let DR_GAIT_NORMAL = 0
let DR_GAIT_STAIRS = 1
let DR_PAYLOAD_POWER_ON = 1
let DR_IMU_NOMINAL = 0

let private readI32Le (b: byte array) (off: int) : int =
    int ((uint32 b.[off]) ||| ((uint32 b.[off + 1]) <<< 8) ||| ((uint32 b.[off + 2]) <<< 16) ||| ((uint32 b.[off + 3]) <<< 24))
let private writeI32Le (b: byte array) (off: int) (v: int) : unit =
    let u = uint32 v
    b.[off] <- byte (u &&& 0xffu); b.[off + 1] <- byte ((u >>> 8) &&& 0xffu)
    b.[off + 2] <- byte ((u >>> 16) &&& 0xffu); b.[off + 3] <- byte ((u >>> 24) &&& 0xffu)

type DeepRoboticsGaitModeCmd = {
    RobotModeCode: int
    GaitTypeCode: int
    BodyHeightMm: int
    StandEnableBit: int
    WatchdogMs: int
} with
    member this.Validate() : bool =
        this.RobotModeCode >= 0 && this.RobotModeCode <= 6 && this.GaitTypeCode >= 0 && this.GaitTypeCode <= 4 && this.BodyHeightMm >= 180 && this.BodyHeightMm <= 480 && this.StandEnableBit >= 0 && this.StandEnableBit <= 1 && this.WatchdogMs >= 10 && this.WatchdogMs <= 2000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464993537
        writeI32Le outBuf 4 this.RobotModeCode
        writeI32Le outBuf 8 this.GaitTypeCode
        writeI32Le outBuf 12 this.BodyHeightMm
        writeI32Le outBuf 16 this.StandEnableBit
        writeI32Le outBuf 20 this.WatchdogMs
        24
    static member Sample() : DeepRoboticsGaitModeCmd = {
        RobotModeCode = 2
        GaitTypeCode = 1
        BodyHeightMm = 320
        StandEnableBit = 1
        WatchdogMs = 100
    }
    static member Decode(data: byte array) : DeepRoboticsGaitModeCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464993537 then None else
        let r = {
            RobotModeCode = readI32Le data 4
            GaitTypeCode = readI32Le data 8
            BodyHeightMm = readI32Le data 12
            StandEnableBit = readI32Le data 16
            WatchdogMs = readI32Le data 20
        }
        if r.Validate() then Some r else None

type DeepRoboticsJointTorqueCmd = {
    LegIndex: int
    JointIndex: int
    PosQMrad: int
    VelDqMradS: int
    TorqueFfMnm: int
} with
    member this.Validate() : bool =
        this.LegIndex >= 0 && this.LegIndex <= 3 && this.JointIndex >= 0 && this.JointIndex <= 11 && this.PosQMrad >= -3142 && this.PosQMrad <= 3142 && this.VelDqMradS >= -12000 && this.VelDqMradS <= 12000 && this.TorqueFfMnm >= -80000 && this.TorqueFfMnm <= 80000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464993538
        writeI32Le outBuf 4 this.LegIndex
        writeI32Le outBuf 8 this.JointIndex
        writeI32Le outBuf 12 this.PosQMrad
        writeI32Le outBuf 16 this.VelDqMradS
        writeI32Le outBuf 20 this.TorqueFfMnm
        24
    static member Sample() : DeepRoboticsJointTorqueCmd = {
        LegIndex = 0
        JointIndex = 2
        PosQMrad = -780
        VelDqMradS = 1500
        TorqueFfMnm = 12000
    }
    static member Decode(data: byte array) : DeepRoboticsJointTorqueCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464993538 then None else
        let r = {
            LegIndex = readI32Le data 4
            JointIndex = readI32Le data 8
            PosQMrad = readI32Le data 12
            VelDqMradS = readI32Le data 16
            TorqueFfMnm = readI32Le data 20
        }
        if r.Validate() then Some r else None

type DeepRoboticsPayloadIoCmd = {
    PayloadRailBit: int
    LidarPowerBit: int
    HeadlightPct: int
    GaitStepHeightMm: int
    AuxPortIdx: int
} with
    member this.Validate() : bool =
        this.PayloadRailBit >= 0 && this.PayloadRailBit <= 1 && this.LidarPowerBit >= 0 && this.LidarPowerBit <= 1 && this.HeadlightPct >= 0 && this.HeadlightPct <= 100 && this.GaitStepHeightMm >= 20 && this.GaitStepHeightMm <= 180 && this.AuxPortIdx >= 0 && this.AuxPortIdx <= 7
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464993539
        writeI32Le outBuf 4 this.PayloadRailBit
        writeI32Le outBuf 8 this.LidarPowerBit
        writeI32Le outBuf 12 this.HeadlightPct
        writeI32Le outBuf 16 this.GaitStepHeightMm
        writeI32Le outBuf 20 this.AuxPortIdx
        24
    static member Sample() : DeepRoboticsPayloadIoCmd = {
        PayloadRailBit = 1
        LidarPowerBit = 1
        HeadlightPct = 75
        GaitStepHeightMm = 90
        AuxPortIdx = 1
    }
    static member Decode(data: byte array) : DeepRoboticsPayloadIoCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464993539 then None else
        let r = {
            PayloadRailBit = readI32Le data 4
            LidarPowerBit = readI32Le data 8
            HeadlightPct = readI32Le data 12
            GaitStepHeightMm = readI32Le data 16
            AuxPortIdx = readI32Le data 20
        }
        if r.Validate() then Some r else None

type DeepRoboticsStateTelemetry = {
    RobotModeCode: int
    ImuRollMrad: int
    FootContactMask: int
    BattVoltageMv: int
    JointTempMc: int
} with
    member this.Validate() : bool =
        this.RobotModeCode >= 0 && this.RobotModeCode <= 6 && this.ImuRollMrad >= -1570 && this.ImuRollMrad <= 1570 && this.FootContactMask >= 0 && this.FootContactMask <= 15 && this.BattVoltageMv >= 36000 && this.BattVoltageMv <= 58800 && this.JointTempMc >= -10000 && this.JointTempMc <= 95000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464993540
        writeI32Le outBuf 4 this.RobotModeCode
        writeI32Le outBuf 8 this.ImuRollMrad
        writeI32Le outBuf 12 this.FootContactMask
        writeI32Le outBuf 16 this.BattVoltageMv
        writeI32Le outBuf 20 this.JointTempMc
        24
    static member Sample() : DeepRoboticsStateTelemetry = {
        RobotModeCode = 2
        ImuRollMrad = 8
        FootContactMask = 10
        BattVoltageMv = 49500
        JointTempMc = 43000
    }
    static member Decode(data: byte array) : DeepRoboticsStateTelemetry option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464993540 then None else
        let r = {
            RobotModeCode = readI32Le data 4
            ImuRollMrad = readI32Le data 8
            FootContactMask = readI32Le data 12
            BattVoltageMv = readI32Le data 16
            JointTempMc = readI32Le data 20
        }
        if r.Validate() then Some r else None

type ObservationRecord = {
    WireFrame: byte array
    Positions: int array
    Roll: float32
    Yaw: float32
    OmegaZ: float32
    AccZ: float32
}

let sampleObservation () : ObservationRecord = {
    WireFrame = UwRosV2.PlatformObservation.sampleFrame
    Positions = [| 4; 12; 24; 36 |]
    Roll = 0.25f
    Yaw = -0.75f
    OmegaZ = 1.5f
    AccZ = 9.5f
}

let decodeObservation (data: byte array) : ObservationRecord option =
    if isNull data then None else
    let data = Array.copy data
    match UwRosV2.PlatformObservation.projectAt data data.Length 1 0 0 with
    | None -> None
    | Some (b_roll, at_roll) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 1 2 0 with
    | None -> None
    | Some (b_yaw, at_yaw) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 1 5 0 with
    | None -> None
    | Some (b_omega_z, at_omega_z) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 1 8 0 with
    | None -> None
    | Some (b_acc_z, at_acc_z) ->
    Some {
        WireFrame = data
        Positions = [| at_roll; at_yaw; at_omega_z; at_acc_z |]
        Roll = BitConverter.ToSingle(BitConverter.GetBytes(b_roll), 0)
        Yaw = BitConverter.ToSingle(BitConverter.GetBytes(b_yaw), 0)
        OmegaZ = BitConverter.ToSingle(BitConverter.GetBytes(b_omega_z), 0)
        AccZ = BitConverter.ToSingle(BitConverter.GetBytes(b_acc_z), 0)
    }

let encodeObservation (recVal: ObservationRecord) (dst: byte array) : int =
    let baseFrame = recVal.WireFrame
    if isNull dst || dst.Length < baseFrame.Length then -1 else
    Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length)
    let at0 = recVal.Positions.[0]
    let fb_roll = BitConverter.GetBytes(recVal.Roll)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_roll)
    Array.Copy(fb_roll, 0, dst, at0, 4)
    if baseFrame.[1] = 0uy then Array.Reverse(dst, at0, 4)
    let at1 = recVal.Positions.[1]
    let fb_yaw = BitConverter.GetBytes(recVal.Yaw)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_yaw)
    Array.Copy(fb_yaw, 0, dst, at1, 4)
    if baseFrame.[1] = 0uy then Array.Reverse(dst, at1, 4)
    let at2 = recVal.Positions.[2]
    let fb_omega_z = BitConverter.GetBytes(recVal.OmegaZ)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_omega_z)
    Array.Copy(fb_omega_z, 0, dst, at2, 4)
    if baseFrame.[1] = 0uy then Array.Reverse(dst, at2, 4)
    let at3 = recVal.Positions.[3]
    let fb_acc_z = BitConverter.GetBytes(recVal.AccZ)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_acc_z)
    Array.Copy(fb_acc_z, 0, dst, at3, 4)
    if baseFrame.[1] = 0uy then Array.Reverse(dst, at3, 4)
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

type DeepRoboticsGaitModeClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.SetLocomotionGait(cmd: DeepRoboticsGaitModeCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type DeepRoboticsJointTorqueClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.SendLegJointCommand(cmd: DeepRoboticsJointTorqueCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type DeepRoboticsPayloadIoClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.ConfigurePayloadRails(cmd: DeepRoboticsPayloadIoCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type DeepRoboticsStateTelemetryClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.DecodeImuAndContact(cmd: DeepRoboticsStateTelemetry, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitFeedbackSeq(seq, wire, dst)

let mujocoSubmitBytes = 288
let mujocoResultBytes = 40
let mujocoStatusOutOfRange = 13UL
let mujocoNq = 19
let mujocoNv = 18
let mujocoNu = 12
let mujocoDirectSteps = 128
let private nativeMethodChunks : string array = [|
    ",Sender::SendCmd,Sender::RobotCtl,Sender::AllJointBackZero,Receiver::GetRobotData,Receiver::GetImuData,Receiver::GetJointData,ParseCommand::SetGait,ParseCommand::SendMove,ParseCommand::StandUp,ParseCommand::LieDown,ParseCommand::TriggerDamping,ParseCommand::SetPayloadPower,ParseCommand::YawTurn,ParseCommand::RollPitch,Receiver::GetBatteryData,Receiver::GetFaultEvents,"
|]
let private nativeGroupChunks : string array = [|
    ",drdds,dr_sdk,"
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
