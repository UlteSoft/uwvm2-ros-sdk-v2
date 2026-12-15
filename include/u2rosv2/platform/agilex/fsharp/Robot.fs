module UwRosV2.PlatformRobot
open System
open System.Runtime.InteropServices

let extensionModule = "uwvm_ros_v2.platform_extension.agilex.v1"
let defaultVersion = 771u
let defaultProfileId = 3566125322u
let hasProfile = true
let hasRt = false
let bigEndianCdrFlag = 1UL <<< 32
let rmwBufferFlag = 1UL <<< 33
let profileCount = 14
let wireTypeCount = 20
let officialRecordCount = 20
let officialConstantCount = 14
let routeCount = 89
let routeSampleCount = 16
let feedbackRouteCount = 66
let commandRouteCount = 23
let rtOpCount = 0
let nativeMethodCount = 16
let PROFILE_BUNKER_ROS2_0_1_0 = 4088204024u
let PROFILE_BUNKER_ROS_0_3_3 = 1158266563u
let PROFILE_HUNTER_ROS2_0_0_0 = 602953770u
let PROFILE_HUNTER_ROS_0_0_0 = 2556491372u
let PROFILE_LIMO_ROS2_0_0_1 = 1803409470u
let PROFILE_LIMO_ROS_0_0_0 = 2011160489u
let PROFILE_RANGER_ROS2_0_0_1 = 3843848140u
let PROFILE_RANGER_ROS_0_1_0 = 1994716960u
let PROFILE_SCOUT_MINI_OMNI_ROS_0_3_3 = 3115481864u
let PROFILE_SCOUT_ROS2_0_1_0 = 2966649747u
let PROFILE_SCOUT_ROS_0_3_3 = 3566125322u
let PROFILE_TITAN_ROS_0_1_0 = 371417601u
let PROFILE_TRACER_ROS2_0_1_0 = 3984242740u
let PROFILE_TRACER_ROS_0_0_0 = 1704217659u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489u
let WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTBMSSTATUS = 756478153u
let WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258u
let WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTSTATUS = 1545351409u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019u
let WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE = 1872740098u
let WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTLIGHTSTATE = 1904982770u
let WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY = 1939916691u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE = 2430634955u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210u
let WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673u
let WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTMOTORSTATE = 3246500489u
let WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTLIGHTCMD = 3284720527u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE = 3617021779u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED = 3741478445u
let WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTDRIVERSTATE = 3772078606u
let WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTRSSTATUS = 4263365726u
let CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_BREATH = 2
let CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CONST_OFF = 0
let CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CONST_ON = 1
let CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CUSTOM = 3
let CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_LIGHT_ID_FRONT = 0
let CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_LIGHT_ID_REAR = 1
let CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_FRONT_LEFT = 1
let CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_FRONT_RIGHT = 0
let CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_REAR_LEFT = 3
let CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_REAR_RIGHT = 2
let CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_BASE_STATE_NORMAL = 0
let CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_BASE_STATE_ESTOP = 1
let CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_CONTROL_MODE_RC = 0
let CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_CONTROL_MODE_CAN = 1

let private officialRecordChunk (idx: int) : string =
    match idx with
    | 0 -> ",builtin_interfaces/msg/Time,geometry_msgs/msg/Point,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistWithCovariance,geometry_msgs/msg/Vector3,nav_msgs/msg/Odometry,scout_msgs/msg/ScoutBmsStatus,scout_msgs/msg/ScoutDriverState,scout_msgs/msg/ScoutLightCmd,scout_msgs/msg/ScoutLightState,scout_msgs/msg/ScoutMotorState,scout_msgs/msg/ScoutRsStatus,scout_msgs/msg/ScoutStatus,std_msgs/msg/Header,tf2_msgs/msg/TFMessage,"
    | _ -> ""

let private routeChunk (idx: int) : string =
    match idx with
    | 0 -> ",/bunker_rc_state,/bunker_status,/odom,/tf,/bms_status_msg,/bunker_status,/reset_odom_integrator,/ranger_light_control,/scout_light_control,/light_control,/scout_light_control,/cmd_vel,/cmd_vel,/cmd_vel,/cmd_vel,/cmd_vel,"
    | _ -> ""

let private feedbackRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/bunker_rc_state,/bunker_status,/odom,/tf,/bms_status_msg,"
    | _ -> ""

let private commandRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/reset_odom_integrator,/ranger_light_control,/scout_light_control,/light_control,/cmd_vel,"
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

[<DllImport("wros_platform", EntryPoint = "wros_plat_agilex_version")>]
extern uint32 rawVersion()
[<DllImport("wros_platform", EntryPoint = "wros_plat_agilex_profile")>]
extern uint32 rawProfile()
[<DllImport("wros_platform", EntryPoint = "wros_plat_agilex_wire_decode")>]
extern uint32 rawDecode(uint64 typeId, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_agilex_wire_encode")>]
extern uint32 rawEncode(uint64 sel, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_agilex_feedback_submit")>]
extern uint32 rawFeedbackSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_agilex_feedback_take")>]
extern uint32 rawFeedbackTake(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_agilex_command_submit")>]
extern uint32 rawCommandSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_agilex_command_result")>]
extern uint32 rawCommandResult(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)

let domainDof = 6
let domainControlHz = 200
let AGILEX_CTRL_IDLE = 0
let AGILEX_CTRL_CAN = 1
let AGILEX_CTRL_RC = 2
let AGILEX_LIGHT_CONST_ON = 1
let AGILEX_LIGHT_BREATH = 2
let AGILEX_PARK_OFF = 0
let AGILEX_PARK_ON = 1
let AGILEX_GRIPPER_ENABLE = 1

let private readI32Le (b: byte array) (off: int) : int =
    int ((uint32 b.[off]) ||| ((uint32 b.[off + 1]) <<< 8) ||| ((uint32 b.[off + 2]) <<< 16) ||| ((uint32 b.[off + 3]) <<< 24))
let private writeI32Le (b: byte array) (off: int) (v: int) : unit =
    let u = uint32 v
    b.[off] <- byte (u &&& 0xffu); b.[off + 1] <- byte ((u >>> 8) &&& 0xffu)
    b.[off + 2] <- byte ((u >>> 16) &&& 0xffu); b.[off + 3] <- byte ((u >>> 24) &&& 0xffu)

type AgilexChassisModeCmd = {
    CtrlModeCode: int
    ParkBrakeFlag: int
    CanBusIdx: int
    BaseStateReq: int
    WatchdogMs: int
} with
    member this.Validate() : bool =
        this.CtrlModeCode >= 0 && this.CtrlModeCode <= 3 && this.ParkBrakeFlag >= 0 && this.ParkBrakeFlag <= 1 && this.CanBusIdx >= 0 && this.CanBusIdx <= 3 && this.BaseStateReq >= 0 && this.BaseStateReq <= 4 && this.WatchdogMs >= 20 && this.WatchdogMs <= 2000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464992513
        writeI32Le outBuf 4 this.CtrlModeCode
        writeI32Le outBuf 8 this.ParkBrakeFlag
        writeI32Le outBuf 12 this.CanBusIdx
        writeI32Le outBuf 16 this.BaseStateReq
        writeI32Le outBuf 20 this.WatchdogMs
        24
    static member Sample() : AgilexChassisModeCmd = {
        CtrlModeCode = 1
        ParkBrakeFlag = 0
        CanBusIdx = 0
        BaseStateReq = 1
        WatchdogMs = 100
    }
    static member Decode(data: byte array) : AgilexChassisModeCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464992513 then None else
        let r = {
            CtrlModeCode = readI32Le data 4
            ParkBrakeFlag = readI32Le data 8
            CanBusIdx = readI32Le data 12
            BaseStateReq = readI32Le data 16
            WatchdogMs = readI32Le data 20
        }
        if r.Validate() then Some r else None

type AgilexTwistArmCmd = {
    DriveModeCode: int
    ArmJointIdx: int
    LinearXMmS: int
    AngularZMradS: int
    JointPosMrad: int
} with
    member this.Validate() : bool =
        this.DriveModeCode >= 0 && this.DriveModeCode <= 3 && this.ArmJointIdx >= 0 && this.ArmJointIdx <= 5 && this.LinearXMmS >= -3000 && this.LinearXMmS <= 3000 && this.AngularZMradS >= -2500 && this.AngularZMradS <= 2500 && this.JointPosMrad >= -3142 && this.JointPosMrad <= 3142
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464992514
        writeI32Le outBuf 4 this.DriveModeCode
        writeI32Le outBuf 8 this.ArmJointIdx
        writeI32Le outBuf 12 this.LinearXMmS
        writeI32Le outBuf 16 this.AngularZMradS
        writeI32Le outBuf 20 this.JointPosMrad
        24
    static member Sample() : AgilexTwistArmCmd = {
        DriveModeCode = 1
        ArmJointIdx = 0
        LinearXMmS = 600
        AngularZMradS = 300
        JointPosMrad = 420
    }
    static member Decode(data: byte array) : AgilexTwistArmCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464992514 then None else
        let r = {
            DriveModeCode = readI32Le data 4
            ArmJointIdx = readI32Le data 8
            LinearXMmS = readI32Le data 12
            AngularZMradS = readI32Le data 16
            JointPosMrad = readI32Le data 20
        }
        if r.Validate() then Some r else None

type AgilexPiperGripperCmd = {
    GripperEnableFlag: int
    StrokeUm: int
    EffortMn: int
    LightModeCode: int
    LightPct: int
} with
    member this.Validate() : bool =
        this.GripperEnableFlag >= 0 && this.GripperEnableFlag <= 1 && this.StrokeUm >= 0 && this.StrokeUm <= 70000 && this.EffortMn >= 500 && this.EffortMn <= 50000 && this.LightModeCode >= 0 && this.LightModeCode <= 3 && this.LightPct >= 0 && this.LightPct <= 100
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464992515
        writeI32Le outBuf 4 this.GripperEnableFlag
        writeI32Le outBuf 8 this.StrokeUm
        writeI32Le outBuf 12 this.EffortMn
        writeI32Le outBuf 16 this.LightModeCode
        writeI32Le outBuf 20 this.LightPct
        24
    static member Sample() : AgilexPiperGripperCmd = {
        GripperEnableFlag = 1
        StrokeUm = 35000
        EffortMn = 15000
        LightModeCode = 1
        LightPct = 80
    }
    static member Decode(data: byte array) : AgilexPiperGripperCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464992515 then None else
        let r = {
            GripperEnableFlag = readI32Le data 4
            StrokeUm = readI32Le data 8
            EffortMn = readI32Le data 12
            LightModeCode = readI32Le data 16
            LightPct = readI32Le data 20
        }
        if r.Validate() then Some r else None

type AgilexPlatformTelemetry = {
    CtrlModeCode: int
    BmsVoltageMv: int
    BmsCurrentMa: int
    MeasVelMmS: int
    FaultCodeWord: int
} with
    member this.Validate() : bool =
        this.CtrlModeCode >= 0 && this.CtrlModeCode <= 3 && this.BmsVoltageMv >= 20000 && this.BmsVoltageMv <= 30500 && this.BmsCurrentMa >= -50000 && this.BmsCurrentMa <= 50000 && this.MeasVelMmS >= -3000 && this.MeasVelMmS <= 3000 && this.FaultCodeWord >= 0 && this.FaultCodeWord <= 65535
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464992516
        writeI32Le outBuf 4 this.CtrlModeCode
        writeI32Le outBuf 8 this.BmsVoltageMv
        writeI32Le outBuf 12 this.BmsCurrentMa
        writeI32Le outBuf 16 this.MeasVelMmS
        writeI32Le outBuf 20 this.FaultCodeWord
        24
    static member Sample() : AgilexPlatformTelemetry = {
        CtrlModeCode = 1
        BmsVoltageMv = 26400
        BmsCurrentMa = 3200
        MeasVelMmS = 595
        FaultCodeWord = 0
    }
    static member Decode(data: byte array) : AgilexPlatformTelemetry option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464992516 then None else
        let r = {
            CtrlModeCode = readI32Le data 4
            BmsVoltageMv = readI32Le data 8
            BmsCurrentMa = readI32Le data 12
            MeasVelMmS = readI32Le data 16
            FaultCodeWord = readI32Le data 20
        }
        if r.Validate() then Some r else None

type ObservationRecord = {
    WireFrame: byte array
    Positions: int array
    Soc: float
    BatteryVoltage: float
    BatteryCurrent: float
    AlarmStatus1: uint8
}

let sampleObservation () : ObservationRecord = {
    WireFrame = UwRosV2.PlatformObservation.sampleFrame
    Positions = [| 0; 16; 24; 40 |]
    Soc = 73.5
    BatteryVoltage = 48.25
    BatteryCurrent = -1.5
    AlarmStatus1 = uint8 (2)
}

let decodeObservation (data: byte array) : ObservationRecord option =
    if isNull data then None else
    let data = Array.copy data
    match UwRosV2.PlatformObservation.projectAt data data.Length 0 0 0 with
    | None -> None
    | Some (b_soc, at_soc) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 0 2 0 with
    | None -> None
    | Some (b_battery_voltage, at_battery_voltage) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 0 3 0 with
    | None -> None
    | Some (b_battery_current, at_battery_current) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 0 5 0 with
    | None -> None
    | Some (b_alarm_status_1, at_alarm_status_1) ->
    Some {
        WireFrame = data
        Positions = [| at_soc; at_battery_voltage; at_battery_current; at_alarm_status_1 |]
        Soc = BitConverter.ToDouble(BitConverter.GetBytes(b_soc), 0)
        BatteryVoltage = BitConverter.ToDouble(BitConverter.GetBytes(b_battery_voltage), 0)
        BatteryCurrent = BitConverter.ToDouble(BitConverter.GetBytes(b_battery_current), 0)
        AlarmStatus1 = byte (b_alarm_status_1 &&& 0xffUL)
    }

let encodeObservation (recVal: ObservationRecord) (dst: byte array) : int =
    let baseFrame = recVal.WireFrame
    if isNull dst || dst.Length < baseFrame.Length then -1 else
    Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length)
    let at0 = recVal.Positions.[0]
    let fb_soc = BitConverter.GetBytes(recVal.Soc)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_soc)
    Array.Copy(fb_soc, 0, dst, at0, 8)
    let at1 = recVal.Positions.[1]
    let fb_battery_voltage = BitConverter.GetBytes(recVal.BatteryVoltage)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_battery_voltage)
    Array.Copy(fb_battery_voltage, 0, dst, at1, 8)
    let at2 = recVal.Positions.[2]
    let fb_battery_current = BitConverter.GetBytes(recVal.BatteryCurrent)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_battery_current)
    Array.Copy(fb_battery_current, 0, dst, at2, 8)
    let at3 = recVal.Positions.[3]
    dst.[at3] <- byte recVal.AlarmStatus1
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

type AgilexChassisModeClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.EnableCanControlMode(cmd: AgilexChassisModeCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type AgilexMobilityArmClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.SendMotionTwistOrJoint(cmd: AgilexTwistArmCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type AgilexPiperGripperClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.SetGripperAndLights(cmd: AgilexPiperGripperCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type AgilexPlatformTelemetryClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.DecodeBmsAndMotion(cmd: AgilexPlatformTelemetry, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitFeedbackSeq(seq, wire, dst)

let mujocoSubmitBytes = 288
let mujocoResultBytes = 40
let mujocoStatusOutOfRange = 13UL
let mujocoNq = 8
let mujocoNv = 8
let mujocoNu = 7
let mujocoDirectSteps = 128
let private nativeMethodChunks : string array = [|
    ",ScoutBase::Connect,ScoutBase::EnableCommandedMode,ScoutBase::SetMotionCommand,ScoutBase::SetLightCommand,ScoutBase::GetRobotState,ScoutBase::GetActuatorState,ScoutBase::GetBmsStatus,ScoutBase::ResetErrorStatus,PiperInterface::EnableArm,PiperInterface::DisableArm,PiperInterface::JointCtrl,PiperInterface::EndPoseCtrl,PiperInterface::GripperCtrl,PiperInterface::EmergencyStop,PiperInterface::GetArmStatus,PiperInterface::GetJointFeedback,"
|]
let private nativeGroupChunks : string array = [|
    ",scout_msgs,piper_msgs,ugv_sdk,"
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
