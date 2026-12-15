module UwRosV2.PlatformRobot
open System
open System.Runtime.InteropServices

let extensionModule = "uwvm_ros_v2.platform_extension.trossen.v1"
let defaultVersion = 65536u
let defaultProfileId = 2513120984u
let hasProfile = true
let hasRt = false
let bigEndianCdrFlag = 1UL <<< 32
let rmwBufferFlag = 1UL <<< 33
let profileCount = 2
let wireTypeCount = 1
let officialRecordCount = 19
let officialConstantCount = 13
let routeCount = 6
let routeSampleCount = 6
let feedbackRouteCount = 2
let commandRouteCount = 4
let rtOpCount = 0
let nativeMethodCount = 16
let PROFILE_INTERBOTIX_ROS2_2_0_0 = 3548952230u
let PROFILE_INTERBOTIX_1_0_0 = 2513120984u
let WIRE_TYPE_INTERBOTIX_XS_MSGS_JOINTTEMPS = 1u
let CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_POSITION = 0
let CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_EXT_POSITION = 1
let CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_VELOCITY = 2
let CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_PWM = 3
let CONST_INTERBOTIX_XS_MSGS_SRV_TORQUEENABLE_CMD_TYPE_GROUP = 0
let CONST_INTERBOTIX_XS_MSGS_SRV_TORQUEENABLE_CMD_TYPE_SINGLE = 1
let CONST_INTERBOTIX_XS_MSGS_MSG_JOINTTEMPS_SHUTDOWN_TEMP_C = 80
let CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_DEFAULT_PWM = 250
let CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_CURRENT = 4
let CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_CURRENT_POS = 5
let CONST_INTERBOTIX_XS_MSGS_MSG_JOINTTEMPS_WARN_TEMP_C = 70
let CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_MIN_PWM = 150
let CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_MAX_PWM = 350

let private officialRecordChunk (idx: int) : string =
    match idx with
    | 0 -> ",interbotix_xs_msgs/JointTemps,interbotix_xs_msgs/msg/JointTemps,interbotix_xs_msgs/msg/JointGroupCommand,interbotix_xs_msgs/msg/JointSingleCommand,interbotix_xs_msgs/msg/JointTrajectoryCommand,interbotix_xs_msgs/msg/ArmJoy,interbotix_xs_msgs/srv/OperatingModes_Request,interbotix_xs_msgs/srv/OperatingModes_Response,interbotix_xs_msgs/srv/TorqueEnable_Request,interbotix_xs_msgs/srv/TorqueEnable_Response,interbotix_xs_msgs/srv/RegisterValues_Request,interbotix_xs_msgs/srv/RegisterValues_Response,interbotix_xs_msgs/srv/RobotInfo_Request,interbotix_xs_msgs/srv/RobotInfo_Response,interbotix_xs_msgs/msg/TurretJoy,interbotix_xs_msgs/msg/LocobotJoy,interbotix_xs_msgs/msg/HexJoy,interbotix_xs_msgs/srv/Reboot_Request,interbotix_xs_msgs/srv/Reboot_Response,"
    | _ -> ""

let private routeChunk (idx: int) : string =
    match idx with
    | 0 -> ",/trossen/read,/trossen/read,/trossen/publish,/trossen/call,/trossen/call,/trossen/publish,"
    | _ -> ""

let private feedbackRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/trossen/read,"
    | _ -> ""

let private commandRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/trossen/publish,/trossen/call,"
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

[<DllImport("wros_platform", EntryPoint = "wros_plat_trossen_version")>]
extern uint32 rawVersion()
[<DllImport("wros_platform", EntryPoint = "wros_plat_trossen_profile")>]
extern uint32 rawProfile()
[<DllImport("wros_platform", EntryPoint = "wros_plat_trossen_wire_decode")>]
extern uint32 rawDecode(uint64 typeId, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_trossen_wire_encode")>]
extern uint32 rawEncode(uint64 sel, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_trossen_feedback_submit")>]
extern uint32 rawFeedbackSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_trossen_feedback_take")>]
extern uint32 rawFeedbackTake(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_trossen_command_submit")>]
extern uint32 rawCommandSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_trossen_command_result")>]
extern uint32 rawCommandResult(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)

let domainDof = 6
let domainControlHz = 200
let INTERBOTIX_OP_POSITION = 0
let INTERBOTIX_OP_EXT_POSITION = 1
let INTERBOTIX_OP_VELOCITY = 2
let INTERBOTIX_OP_PWM = 3
let INTERBOTIX_TORQUE_ON = 1
let INTERBOTIX_TORQUE_OFF = 0
let INTERBOTIX_GRIPPER_RELEASE = 0
let INTERBOTIX_GRIPPER_GRASP = 1

let private readI32Le (b: byte array) (off: int) : int =
    int ((uint32 b.[off]) ||| ((uint32 b.[off + 1]) <<< 8) ||| ((uint32 b.[off + 2]) <<< 16) ||| ((uint32 b.[off + 3]) <<< 24))
let private writeI32Le (b: byte array) (off: int) (v: int) : unit =
    let u = uint32 v
    b.[off] <- byte (u &&& 0xffu); b.[off + 1] <- byte ((u >>> 8) &&& 0xffu)
    b.[off + 2] <- byte ((u >>> 16) &&& 0xffu); b.[off + 3] <- byte ((u >>> 24) &&& 0xffu)

type InterbotixOperatingModeCmd = {
    CmdTargetType: int
    OperatingMode: int
    TorqueEnableBit: int
    ProfileVelMs: int
    ProfileAccMs: int
} with
    member this.Validate() : bool =
        this.CmdTargetType >= 0 && this.CmdTargetType <= 2 && this.OperatingMode >= 0 && this.OperatingMode <= 5 && this.TorqueEnableBit >= 0 && this.TorqueEnableBit <= 1 && this.ProfileVelMs >= 0 && this.ProfileVelMs <= 10000 && this.ProfileAccMs >= 0 && this.ProfileAccMs <= 5000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464999425
        writeI32Le outBuf 4 this.CmdTargetType
        writeI32Le outBuf 8 this.OperatingMode
        writeI32Le outBuf 12 this.TorqueEnableBit
        writeI32Le outBuf 16 this.ProfileVelMs
        writeI32Le outBuf 20 this.ProfileAccMs
        24
    static member Sample() : InterbotixOperatingModeCmd = {
        CmdTargetType = 0
        OperatingMode = 0
        TorqueEnableBit = 1
        ProfileVelMs = 1200
        ProfileAccMs = 300
    }
    static member Decode(data: byte array) : InterbotixOperatingModeCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464999425 then None else
        let r = {
            CmdTargetType = readI32Le data 4
            OperatingMode = readI32Le data 8
            TorqueEnableBit = readI32Le data 12
            ProfileVelMs = readI32Le data 16
            ProfileAccMs = readI32Le data 20
        }
        if r.Validate() then Some r else None

type InterbotixJointGroupCmd = {
    GroupIdx: int
    JointIdx: int
    AngleMrad: int
    MovingTimeMs: int
    AccelTimeMs: int
} with
    member this.Validate() : bool =
        this.GroupIdx >= 0 && this.GroupIdx <= 4 && this.JointIdx >= 0 && this.JointIdx <= 5 && this.AngleMrad >= -3142 && this.AngleMrad <= 3142 && this.MovingTimeMs >= 10 && this.MovingTimeMs <= 30000 && this.AccelTimeMs >= 0 && this.AccelTimeMs <= 10000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464999426
        writeI32Le outBuf 4 this.GroupIdx
        writeI32Le outBuf 8 this.JointIdx
        writeI32Le outBuf 12 this.AngleMrad
        writeI32Le outBuf 16 this.MovingTimeMs
        writeI32Le outBuf 20 this.AccelTimeMs
        24
    static member Sample() : InterbotixJointGroupCmd = {
        GroupIdx = 0
        JointIdx = 1
        AngleMrad = 520
        MovingTimeMs = 1500
        AccelTimeMs = 300
    }
    static member Decode(data: byte array) : InterbotixJointGroupCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464999426 then None else
        let r = {
            GroupIdx = readI32Le data 4
            JointIdx = readI32Le data 8
            AngleMrad = readI32Le data 12
            MovingTimeMs = readI32Le data 16
            AccelTimeMs = readI32Le data 20
        }
        if r.Validate() then Some r else None

type InterbotixGripperPwmCmd = {
    GripperModeCode: int
    PwmCmdTicks: int
    DelayMs: int
    PressurePermille: int
    SleepPoseBit: int
} with
    member this.Validate() : bool =
        this.GripperModeCode >= 0 && this.GripperModeCode <= 2 && this.PwmCmdTicks >= -500 && this.PwmCmdTicks <= 500 && this.DelayMs >= 0 && this.DelayMs <= 5000 && this.PressurePermille >= 100 && this.PressurePermille <= 1000 && this.SleepPoseBit >= 0 && this.SleepPoseBit <= 1
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464999427
        writeI32Le outBuf 4 this.GripperModeCode
        writeI32Le outBuf 8 this.PwmCmdTicks
        writeI32Le outBuf 12 this.DelayMs
        writeI32Le outBuf 16 this.PressurePermille
        writeI32Le outBuf 20 this.SleepPoseBit
        24
    static member Sample() : InterbotixGripperPwmCmd = {
        GripperModeCode = 1
        PwmCmdTicks = 250
        DelayMs = 400
        PressurePermille = 550
        SleepPoseBit = 0
    }
    static member Decode(data: byte array) : InterbotixGripperPwmCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464999427 then None else
        let r = {
            GripperModeCode = readI32Le data 4
            PwmCmdTicks = readI32Le data 8
            DelayMs = readI32Le data 12
            PressurePermille = readI32Le data 16
            SleepPoseBit = readI32Le data 20
        }
        if r.Validate() then Some r else None

type InterbotixArmTelemetry = {
    JointCount: int
    WaistTempC: int
    ShoulderTempC: int
    MeasQMrad: int
    TorqueEnabledBit: int
} with
    member this.Validate() : bool =
        this.JointCount >= 1 && this.JointCount <= 8 && this.WaistTempC >= 0 && this.WaistTempC <= 85 && this.ShoulderTempC >= 0 && this.ShoulderTempC <= 85 && this.MeasQMrad >= -3142 && this.MeasQMrad <= 3142 && this.TorqueEnabledBit >= 0 && this.TorqueEnabledBit <= 1
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464999428
        writeI32Le outBuf 4 this.JointCount
        writeI32Le outBuf 8 this.WaistTempC
        writeI32Le outBuf 12 this.ShoulderTempC
        writeI32Le outBuf 16 this.MeasQMrad
        writeI32Le outBuf 20 this.TorqueEnabledBit
        24
    static member Sample() : InterbotixArmTelemetry = {
        JointCount = 6
        WaistTempC = 41
        ShoulderTempC = 43
        MeasQMrad = 518
        TorqueEnabledBit = 1
    }
    static member Decode(data: byte array) : InterbotixArmTelemetry option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464999428 then None else
        let r = {
            JointCount = readI32Le data 4
            WaistTempC = readI32Le data 8
            ShoulderTempC = readI32Le data 12
            MeasQMrad = readI32Le data 16
            TorqueEnabledBit = readI32Le data 20
        }
        if r.Validate() then Some r else None

type ObservationRecord = {
    WireFrame: byte array
    Positions: int array
    Temps: int32
}

let sampleObservation () : ObservationRecord = {
    WireFrame = UwRosV2.PlatformObservation.sampleFrame
    Positions = [| 32 |]
    Temps = int32 (41)
}

let decodeObservation (data: byte array) : ObservationRecord option =
    if isNull data then None else
    let data = Array.copy data
    match UwRosV2.PlatformObservation.projectAt data data.Length 0 1 1 with
    | None -> None
    | Some (b_temps, at_temps) ->
    Some {
        WireFrame = data
        Positions = [| at_temps |]
        Temps = BitConverter.ToInt32(BitConverter.GetBytes(b_temps), 0)
    }

let encodeObservation (recVal: ObservationRecord) (dst: byte array) : int =
    let baseFrame = recVal.WireFrame
    if isNull dst || dst.Length < baseFrame.Length then -1 else
    Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length)
    let at0 = recVal.Positions.[0]
    let fb_temps = BitConverter.GetBytes(recVal.Temps)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_temps)
    Array.Copy(fb_temps, 0, dst, at0, 4)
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

type InterbotixModeConfigClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.SetOperatingModeAndTorque(cmd: InterbotixOperatingModeCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type InterbotixJointGroupClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.PublishJointGroupCommand(cmd: InterbotixJointGroupCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type InterbotixGripperPwmClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.ActuateGripperPwm(cmd: InterbotixGripperPwmCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type InterbotixArmTelemetryClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.ReadJointTempsAndLoads(cmd: InterbotixArmTelemetry, dst: byte array) : (uint32 * int) =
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
    ",InterbotixManipulatorXS::start_robot,InterbotixArmXSInterface::set_ee_pose_components,InterbotixArmXSInterface::set_joint_positions,InterbotixArmXSInterface::go_to_home_pose,InterbotixArmXSInterface::go_to_sleep_pose,InterbotixGripperXSInterface::grasp,InterbotixGripperXSInterface::release,InterbotixRobotXSCore::robot_set_operating_modes,InterbotixRobotXSCore::robot_torque_enable,InterbotixRobotXSCore::robot_set_motor_registers,InterbotixRobotXSCore::robot_get_motor_registers,InterbotixRobotXSCore::robot_write_commands,InterbotixManipulatorXS::stop_robot,InterbotixArmXSInterface::set_joint_velocities,InterbotixRobotXSCore::robot_reboot_motors,InterbotixGripperXSInterface::set_pressure,"
|]
let private nativeGroupChunks : string array = [|
    ",interbotix_xs_msgs,interbotix_xs_modules,"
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
