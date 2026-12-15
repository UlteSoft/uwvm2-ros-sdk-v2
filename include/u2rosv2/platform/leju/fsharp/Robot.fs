module UwRosV2.PlatformRobot
open System
open System.Runtime.InteropServices

let extensionModule = "uwvm_ros_v2.platform_extension.leju.v1"
let defaultVersion = 65536u
let defaultProfileId = 1738202912u
let hasProfile = true
let hasRt = false
let bigEndianCdrFlag = 1UL <<< 32
let rmwBufferFlag = 1UL <<< 33
let profileCount = 2
let wireTypeCount = 1
let officialRecordCount = 17
let officialConstantCount = 13
let routeCount = 6
let routeSampleCount = 6
let feedbackRouteCount = 2
let commandRouteCount = 4
let rtOpCount = 0
let nativeMethodCount = 16
let PROFILE_KUAVO_ROS2_1_0_0 = 3019308907u
let PROFILE_KUAVO_1_0_0 = 1738202912u
let WIRE_TYPE_KUAVO_MSGS_BATTERYINFO = 1u
let CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_KEEP = 0
let CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_AUTO = 1
let CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_EXTERN = 2
let CONST_KUAVO_MSGS_MSG_BATTERYINFO_BATT_STATUS_DISCHARGING = 0
let CONST_KUAVO_MSGS_MSG_BATTERYINFO_BATT_STATUS_CHARGING = 1
let CONST_KUAVO_MSGS_MSG_ROBOTHANDPOSITION_HAND_LEFT = 0
let CONST_KUAVO_MSGS_MSG_ROBOTHANDPOSITION_HAND_RIGHT = 1
let CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_TROT = 2
let CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_STANCE = 0
let CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_WALK = 1
let CONST_KUAVO_MSGS_MSG_SENSORSDATA_KUAVO_CONTROL_HZ = 500
let CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_RL = 3
let CONST_KUAVO_MSGS_SRV_CHANGEARMCTRLMODE_RESULT_OK = 0

let private officialRecordChunk (idx: int) : string =
    match idx with
    | 0 -> ",kuavo_msgs/BatteryInfo,kuavo_msgs/msg/BatteryInfo,kuavo_msgs/msg/sensorsData,kuavo_msgs/msg/jointCmd,kuavo_msgs/msg/jointData,kuavo_msgs/msg/imuData,kuavo_msgs/msg/endEffectorData,kuavo_msgs/msg/robotHandPosition,kuavo_msgs/msg/robotHeadMotionData,kuavo_msgs/msg/gaitTimeName,kuavo_msgs/msg/footPose,kuavo_msgs/srv/changeArmCtrlMode_Request,kuavo_msgs/srv/changeArmCtrlMode_Response,kuavo_msgs/srv/changeTorsoCtrlMode_Request,kuavo_msgs/srv/changeTorsoCtrlMode_Response,kuavo_msgs/srv/fkSrv_Request,kuavo_msgs/srv/fkSrv_Response,"
    | _ -> ""

let private routeChunk (idx: int) : string =
    match idx with
    | 0 -> ",/leju/read,/leju/read,/leju/publish,/leju/call,/leju/call,/leju/publish,"
    | _ -> ""

let private feedbackRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/leju/read,"
    | _ -> ""

let private commandRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/leju/publish,/leju/call,"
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

[<DllImport("wros_platform", EntryPoint = "wros_plat_leju_version")>]
extern uint32 rawVersion()
[<DllImport("wros_platform", EntryPoint = "wros_plat_leju_profile")>]
extern uint32 rawProfile()
[<DllImport("wros_platform", EntryPoint = "wros_plat_leju_wire_decode")>]
extern uint32 rawDecode(uint64 typeId, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_leju_wire_encode")>]
extern uint32 rawEncode(uint64 sel, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_leju_feedback_submit")>]
extern uint32 rawFeedbackSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_leju_feedback_take")>]
extern uint32 rawFeedbackTake(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_leju_command_submit")>]
extern uint32 rawCommandSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_leju_command_result")>]
extern uint32 rawCommandResult(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)

let domainDof = 28
let domainControlHz = 500
let KUAVO_PHASE_PASSIVE = 0
let KUAVO_PHASE_STAND = 1
let KUAVO_PHASE_TROT_WALK = 2
let KUAVO_PHASE_ARM_TRAJ = 3
let KUAVO_ARM_MODE_AUTO = 2
let KUAVO_HAND_SIDE_LEFT = 0
let KUAVO_HAND_SIDE_RIGHT = 1
let KUAVO_BMS_NORMAL = 1

let private readI32Le (b: byte array) (off: int) : int =
    int ((uint32 b.[off]) ||| ((uint32 b.[off + 1]) <<< 8) ||| ((uint32 b.[off + 2]) <<< 16) ||| ((uint32 b.[off + 3]) <<< 24))
let private writeI32Le (b: byte array) (off: int) (v: int) : unit =
    let u = uint32 v
    b.[off] <- byte (u &&& 0xffu); b.[off + 1] <- byte ((u >>> 8) &&& 0xffu)
    b.[off + 2] <- byte ((u >>> 16) &&& 0xffu); b.[off + 3] <- byte ((u >>> 24) &&& 0xffu)

type KuavoPhaseModeCmd = {
    GaitPhaseCode: int
    ArmCtrlMode: int
    ChassisEnableBit: int
    CalibZeroBit: int
    WatchdogMs: int
} with
    member this.Validate() : bool =
        this.GaitPhaseCode >= 0 && this.GaitPhaseCode <= 6 && this.ArmCtrlMode >= 0 && this.ArmCtrlMode <= 3 && this.ChassisEnableBit >= 0 && this.ChassisEnableBit <= 1 && this.CalibZeroBit >= 0 && this.CalibZeroBit <= 1 && this.WatchdogMs >= 10 && this.WatchdogMs <= 5000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464996353
        writeI32Le outBuf 4 this.GaitPhaseCode
        writeI32Le outBuf 8 this.ArmCtrlMode
        writeI32Le outBuf 12 this.ChassisEnableBit
        writeI32Le outBuf 16 this.CalibZeroBit
        writeI32Le outBuf 20 this.WatchdogMs
        24
    static member Sample() : KuavoPhaseModeCmd = {
        GaitPhaseCode = 2
        ArmCtrlMode = 2
        ChassisEnableBit = 1
        CalibZeroBit = 0
        WatchdogMs = 100
    }
    static member Decode(data: byte array) : KuavoPhaseModeCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464996353 then None else
        let r = {
            GaitPhaseCode = readI32Le data 4
            ArmCtrlMode = readI32Le data 8
            ChassisEnableBit = readI32Le data 12
            CalibZeroBit = readI32Le data 16
            WatchdogMs = readI32Le data 20
        }
        if r.Validate() then Some r else None

type KuavoWholeBodyJointCmd = {
    JointSlotIdx: int
    QDesMrad: int
    DqDesMradS: int
    CmdVxMmS: int
    CmdWzMradS: int
} with
    member this.Validate() : bool =
        this.JointSlotIdx >= 0 && this.JointSlotIdx <= 27 && this.QDesMrad >= -3142 && this.QDesMrad <= 3142 && this.DqDesMradS >= -8000 && this.DqDesMradS <= 8000 && this.CmdVxMmS >= -1200 && this.CmdVxMmS <= 1500 && this.CmdWzMradS >= -1200 && this.CmdWzMradS <= 1200
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464996354
        writeI32Le outBuf 4 this.JointSlotIdx
        writeI32Le outBuf 8 this.QDesMrad
        writeI32Le outBuf 12 this.DqDesMradS
        writeI32Le outBuf 16 this.CmdVxMmS
        writeI32Le outBuf 20 this.CmdWzMradS
        24
    static member Sample() : KuavoWholeBodyJointCmd = {
        JointSlotIdx = 4
        QDesMrad = 320
        DqDesMradS = 600
        CmdVxMmS = 450
        CmdWzMradS = 0
    }
    static member Decode(data: byte array) : KuavoWholeBodyJointCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464996354 then None else
        let r = {
            JointSlotIdx = readI32Le data 4
            QDesMrad = readI32Le data 8
            DqDesMradS = readI32Le data 12
            CmdVxMmS = readI32Le data 16
            CmdWzMradS = readI32Le data 20
        }
        if r.Validate() then Some r else None

type KuavoDexHandHeadCmd = {
    HandSideCode: int
    FingerMask: int
    GraspPermille: int
    HeadYawMrad: int
    HeadPitchMrad: int
} with
    member this.Validate() : bool =
        this.HandSideCode >= 0 && this.HandSideCode <= 1 && this.FingerMask >= 0 && this.FingerMask <= 63 && this.GraspPermille >= 0 && this.GraspPermille <= 1000 && this.HeadYawMrad >= -1200 && this.HeadYawMrad <= 1200 && this.HeadPitchMrad >= -600 && this.HeadPitchMrad <= 600
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464996355
        writeI32Le outBuf 4 this.HandSideCode
        writeI32Le outBuf 8 this.FingerMask
        writeI32Le outBuf 12 this.GraspPermille
        writeI32Le outBuf 16 this.HeadYawMrad
        writeI32Le outBuf 20 this.HeadPitchMrad
        24
    static member Sample() : KuavoDexHandHeadCmd = {
        HandSideCode = 1
        FingerMask = 31
        GraspPermille = 700
        HeadYawMrad = 100
        HeadPitchMrad = -150
    }
    static member Decode(data: byte array) : KuavoDexHandHeadCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464996355 then None else
        let r = {
            HandSideCode = readI32Le data 4
            FingerMask = readI32Le data 8
            GraspPermille = readI32Le data 12
            HeadYawMrad = readI32Le data 16
            HeadPitchMrad = readI32Le data 20
        }
        if r.Validate() then Some r else None

type KuavoHumanoidTelemetry = {
    GaitPhaseCode: int
    PackVoltageMv: int
    BattSocPct: int
    JointQMrad: int
    TempMaxMc: int
} with
    member this.Validate() : bool =
        this.GaitPhaseCode >= 0 && this.GaitPhaseCode <= 6 && this.PackVoltageMv >= 38000 && this.PackVoltageMv <= 58800 && this.BattSocPct >= 0 && this.BattSocPct <= 100 && this.JointQMrad >= -3142 && this.JointQMrad <= 3142 && this.TempMaxMc >= -10000 && this.TempMaxMc <= 90000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464996356
        writeI32Le outBuf 4 this.GaitPhaseCode
        writeI32Le outBuf 8 this.PackVoltageMv
        writeI32Le outBuf 12 this.BattSocPct
        writeI32Le outBuf 16 this.JointQMrad
        writeI32Le outBuf 20 this.TempMaxMc
        24
    static member Sample() : KuavoHumanoidTelemetry = {
        GaitPhaseCode = 2
        PackVoltageMv = 51200
        BattSocPct = 86
        JointQMrad = 318
        TempMaxMc = 38500
    }
    static member Decode(data: byte array) : KuavoHumanoidTelemetry option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464996356 then None else
        let r = {
            GaitPhaseCode = readI32Le data 4
            PackVoltageMv = readI32Le data 8
            BattSocPct = readI32Le data 12
            JointQMrad = readI32Le data 16
            TempMaxMc = readI32Le data 20
        }
        if r.Validate() then Some r else None

type ObservationRecord = {
    WireFrame: byte array
    Positions: int array
    Voltage: uint32
    Current: int32
    Percentage: uint8
    Temperatures: int16
}

let sampleObservation () : ObservationRecord = {
    WireFrame = UwRosV2.PlatformObservation.sampleFrame
    Positions = [| 1; 5; 17; 26 |]
    Voltage = 48750u
    Current = int32 (-2100)
    Percentage = uint8 (65)
    Temperatures = int16 (-3)
}

let decodeObservation (data: byte array) : ObservationRecord option =
    if isNull data then None else
    let data = Array.copy data
    match UwRosV2.PlatformObservation.projectAt data data.Length 0 1 0 with
    | None -> None
    | Some (b_voltage, at_voltage) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 0 2 0 with
    | None -> None
    | Some (b_current, at_current) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 0 5 0 with
    | None -> None
    | Some (b_percentage, at_percentage) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 0 8 1 with
    | None -> None
    | Some (b_temperatures, at_temperatures) ->
    Some {
        WireFrame = data
        Positions = [| at_voltage; at_current; at_percentage; at_temperatures |]
        Voltage = BitConverter.ToUInt32(BitConverter.GetBytes(b_voltage), 0)
        Current = BitConverter.ToInt32(BitConverter.GetBytes(b_current), 0)
        Percentage = byte (b_percentage &&& 0xffUL)
        Temperatures = BitConverter.ToInt16(BitConverter.GetBytes(b_temperatures), 0)
    }

let encodeObservation (recVal: ObservationRecord) (dst: byte array) : int =
    let baseFrame = recVal.WireFrame
    if isNull dst || dst.Length < baseFrame.Length then -1 else
    Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length)
    let at0 = recVal.Positions.[0]
    let fb_voltage = BitConverter.GetBytes(recVal.Voltage)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_voltage)
    Array.Copy(fb_voltage, 0, dst, at0, 4)
    let at1 = recVal.Positions.[1]
    let fb_current = BitConverter.GetBytes(recVal.Current)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_current)
    Array.Copy(fb_current, 0, dst, at1, 4)
    let at2 = recVal.Positions.[2]
    dst.[at2] <- byte recVal.Percentage
    let at3 = recVal.Positions.[3]
    let fb_temperatures = BitConverter.GetBytes(recVal.Temperatures)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_temperatures)
    Array.Copy(fb_temperatures, 0, dst, at3, 2)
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

type KuavoPhaseLifecycleClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.ChangeGaitPhaseAndArmMode(cmd: KuavoPhaseModeCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type KuavoWholeBodyMotionClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.PublishWholeBodyCmd(cmd: KuavoWholeBodyJointCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type KuavoDexHandHeadClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.ControlDexHandAndHead(cmd: KuavoDexHandHeadCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type KuavoHumanoidTelemetryClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.ReadBatteryAndSensors(cmd: KuavoHumanoidTelemetry, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitFeedbackSeq(seq, wire, dst)

let mujocoSubmitBytes = 288
let mujocoResultBytes = 40
let mujocoStatusOutOfRange = 13UL
let mujocoNq = 15
let mujocoNv = 13
let mujocoNu = 3
let mujocoDirectSteps = 128
let private nativeMethodChunks : string array = [|
    ",KuavoRobot::init,KuavoRobot::controlArm,KuavoRobot::controlHand,KuavoRobot::controlHead,KuavoRobot::walk,KuavoRobot::stance,KuavoRobot::trot,KuavoRobot::changeArmCtrlMode,KuavoRobot::changeTorsoCtrlMode,KuavoRobot::getRobotState,KuavoRobot::getBatteryInfo,KuavoRobot::getImuData,KuavoRobot::solveFK,KuavoRobot::solveIK,KuavoRobot::emergencyStop,KuavoRobot::resetFault,"
|]
let private nativeGroupChunks : string array = [|
    ",kuavo_msgs,kuavo_sdk,"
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
