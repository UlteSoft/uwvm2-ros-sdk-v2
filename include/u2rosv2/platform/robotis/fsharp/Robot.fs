module UwRosV2.PlatformRobot
open System
open System.Runtime.InteropServices

let extensionModule = "uwvm_ros_v2.platform_extension.robotis.v1"
let defaultVersion = 66054u
let defaultProfileId = 169880558u
let hasProfile = true
let hasRt = false
let bigEndianCdrFlag = 1UL <<< 32
let rmwBufferFlag = 1UL <<< 33
let profileCount = 2
let wireTypeCount = 1
let officialRecordCount = 18
let officialConstantCount = 16
let routeCount = 6
let routeSampleCount = 6
let feedbackRouteCount = 2
let commandRouteCount = 4
let rtOpCount = 0
let nativeMethodCount = 16
let PROFILE_TURTLEBOT3_ROS2_2_2_6 = 2017983292u
let PROFILE_TURTLEBOT3_1_2_6 = 169880558u
let WIRE_TYPE_TURTLEBOT3_MSGS_SENSORSTATE = 1u
let CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUMPER_FORWARD = 1
let CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUMPER_BACKWARD = 2
let CONST_TURTLEBOT3_MSGS_SENSORSTATE_CLIFF = 1
let CONST_TURTLEBOT3_MSGS_SENSORSTATE_SONAR = 1
let CONST_TURTLEBOT3_MSGS_SENSORSTATE_ILLUMINATION = 1
let CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUTTON0 = 1
let CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUTTON1 = 2
let CONST_TURTLEBOT3_MSGS_SENSORSTATE_ERROR_LEFT_MOTOR = 1
let CONST_TURTLEBOT3_MSGS_SENSORSTATE_ERROR_RIGHT_MOTOR = 2
let CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_ON = 1
let CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_OFF = 2
let CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_DISABLE = 0
let CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_ENABLE = 1
let CONST_DYNAMIXEL_SDK_PROTOCOL_VERSION_2_0 = 2
let CONST_DYNAMIXEL_SDK_COMM_SUCCESS = 0
let CONST_DYNAMIXEL_SDK_COMM_TX_FAIL = -1001

let private officialRecordChunk (idx: int) : string =
    match idx with
    | 0 -> ",turtlebot3_msgs/SensorState,turtlebot3_msgs/msg/SensorState,turtlebot3_msgs/msg/Sound,turtlebot3_msgs/msg/VersionInfo,turtlebot3_msgs/srv/Sound_Request,turtlebot3_msgs/srv/Sound_Response,dynamixel_sdk_custom_interfaces/msg/SetPosition,dynamixel_sdk_custom_interfaces/srv/GetPosition_Request,dynamixel_sdk_custom_interfaces/srv/GetPosition_Response,dynamixel_workbench_msgs/msg/DynamixelState,dynamixel_workbench_msgs/msg/DynamixelStateList,dynamixel_workbench_msgs/srv/DynamixelCommand_Request,dynamixel_workbench_msgs/srv/DynamixelCommand_Response,dynamixel_workbench_msgs/msg/XM,dynamixel_workbench_msgs/srv/GetDynamixelInfo_Request,dynamixel_workbench_msgs/srv/GetDynamixelInfo_Response,turtlebot3_msgs/srv/TakePanorama_Request,turtlebot3_msgs/srv/TakePanorama_Response,"
    | _ -> ""

let private routeChunk (idx: int) : string =
    match idx with
    | 0 -> ",/robotis/read,/robotis/read,/robotis/call,/robotis/call,/robotis/publish,/robotis/publish,"
    | _ -> ""

let private feedbackRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/robotis/read,"
    | _ -> ""

let private commandRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/robotis/call,/robotis/publish,"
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

[<DllImport("wros_platform", EntryPoint = "wros_plat_robotis_version")>]
extern uint32 rawVersion()
[<DllImport("wros_platform", EntryPoint = "wros_plat_robotis_profile")>]
extern uint32 rawProfile()
[<DllImport("wros_platform", EntryPoint = "wros_plat_robotis_wire_decode")>]
extern uint32 rawDecode(uint64 typeId, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_robotis_wire_encode")>]
extern uint32 rawEncode(uint64 sel, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_robotis_feedback_submit")>]
extern uint32 rawFeedbackSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_robotis_feedback_take")>]
extern uint32 rawFeedbackTake(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_robotis_command_submit")>]
extern uint32 rawCommandSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_robotis_command_result")>]
extern uint32 rawCommandResult(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)

let domainDof = 6
let domainControlHz = 250
let DXL_TORQUE_DISABLE = 0
let DXL_TORQUE_ENABLE = 1
let DXL_MODE_CURRENT = 0
let DXL_MODE_VELOCITY = 1
let DXL_MODE_POSITION = 3
let DXL_MODE_EXT_POSITION = 4
let TB3_BUMPER_NONE = 0
let DXL_COMM_SUCCESS = 0

let private readI32Le (b: byte array) (off: int) : int =
    int ((uint32 b.[off]) ||| ((uint32 b.[off + 1]) <<< 8) ||| ((uint32 b.[off + 2]) <<< 16) ||| ((uint32 b.[off + 3]) <<< 24))
let private writeI32Le (b: byte array) (off: int) (v: int) : unit =
    let u = uint32 v
    b.[off] <- byte (u &&& 0xffu); b.[off + 1] <- byte ((u >>> 8) &&& 0xffu)
    b.[off + 2] <- byte ((u >>> 16) &&& 0xffu); b.[off + 3] <- byte ((u >>> 24) &&& 0xffu)

type DynamixelOperatingModeCmd = {
    DxlMotorId: int
    OperatingMode: int
    TorqueEnableBit: int
    ProtocolVer: int
    BaudrateCode: int
} with
    member this.Validate() : bool =
        this.DxlMotorId >= 1 && this.DxlMotorId <= 252 && this.OperatingMode >= 0 && this.OperatingMode <= 16 && this.TorqueEnableBit >= 0 && this.TorqueEnableBit <= 1 && this.ProtocolVer >= 1 && this.ProtocolVer <= 2 && this.BaudrateCode >= 0 && this.BaudrateCode <= 7
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464998401
        writeI32Le outBuf 4 this.DxlMotorId
        writeI32Le outBuf 8 this.OperatingMode
        writeI32Le outBuf 12 this.TorqueEnableBit
        writeI32Le outBuf 16 this.ProtocolVer
        writeI32Le outBuf 20 this.BaudrateCode
        24
    static member Sample() : DynamixelOperatingModeCmd = {
        DxlMotorId = 1
        OperatingMode = 3
        TorqueEnableBit = 1
        ProtocolVer = 2
        BaudrateCode = 3
    }
    static member Decode(data: byte array) : DynamixelOperatingModeCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464998401 then None else
        let r = {
            DxlMotorId = readI32Le data 4
            OperatingMode = readI32Le data 8
            TorqueEnableBit = readI32Le data 12
            ProtocolVer = readI32Le data 16
            BaudrateCode = readI32Le data 20
        }
        if r.Validate() then Some r else None

type DynamixelSyncGoalCmd = {
    ServoCount: int
    TargetMotorId: int
    GoalTickPos: int
    ProfileVelTicks: int
    GoalCurrentMa: int
} with
    member this.Validate() : bool =
        this.ServoCount >= 1 && this.ServoCount <= 12 && this.TargetMotorId >= 1 && this.TargetMotorId <= 252 && this.GoalTickPos >= -1048575 && this.GoalTickPos <= 1048575 && this.ProfileVelTicks >= 0 && this.ProfileVelTicks <= 32767 && this.GoalCurrentMa >= -5000 && this.GoalCurrentMa <= 5000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464998402
        writeI32Le outBuf 4 this.ServoCount
        writeI32Le outBuf 8 this.TargetMotorId
        writeI32Le outBuf 12 this.GoalTickPos
        writeI32Le outBuf 16 this.ProfileVelTicks
        writeI32Le outBuf 20 this.GoalCurrentMa
        24
    static member Sample() : DynamixelSyncGoalCmd = {
        ServoCount = 4
        TargetMotorId = 2
        GoalTickPos = 2048
        ProfileVelTicks = 150
        GoalCurrentMa = 600
    }
    static member Decode(data: byte array) : DynamixelSyncGoalCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464998402 then None else
        let r = {
            ServoCount = readI32Le data 4
            TargetMotorId = readI32Le data 8
            GoalTickPos = readI32Le data 12
            ProfileVelTicks = readI32Le data 16
            GoalCurrentMa = readI32Le data 20
        }
        if r.Validate() then Some r else None

type DynamixelRegisterIoCmd = {
    RegAddr: int
    RegWidthBytes: int
    RegVal: int
    Tb3SoundId: int
    LedStatusBit: int
} with
    member this.Validate() : bool =
        this.RegAddr >= 0 && this.RegAddr <= 650 && this.RegWidthBytes >= 1 && this.RegWidthBytes <= 4 && this.RegVal >= -1000000 && this.RegVal <= 1000000 && this.Tb3SoundId >= 0 && this.Tb3SoundId <= 6 && this.LedStatusBit >= 0 && this.LedStatusBit <= 1
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464998403
        writeI32Le outBuf 4 this.RegAddr
        writeI32Le outBuf 8 this.RegWidthBytes
        writeI32Le outBuf 12 this.RegVal
        writeI32Le outBuf 16 this.Tb3SoundId
        writeI32Le outBuf 20 this.LedStatusBit
        24
    static member Sample() : DynamixelRegisterIoCmd = {
        RegAddr = 116
        RegWidthBytes = 4
        RegVal = 2048
        Tb3SoundId = 1
        LedStatusBit = 1
    }
    static member Decode(data: byte array) : DynamixelRegisterIoCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464998403 then None else
        let r = {
            RegAddr = readI32Le data 4
            RegWidthBytes = readI32Le data 8
            RegVal = readI32Le data 12
            Tb3SoundId = readI32Le data 16
            LedStatusBit = readI32Le data 20
        }
        if r.Validate() then Some r else None

type DynamixelBusTelemetry = {
    BumperStateMask: int
    BattVoltageMv: int
    LeftEncTicks: int
    RightEncTicks: int
    HwErrStatus: int
} with
    member this.Validate() : bool =
        this.BumperStateMask >= 0 && this.BumperStateMask <= 15 && this.BattVoltageMv >= 9500 && this.BattVoltageMv <= 13200 && this.LeftEncTicks >= -10000000 && this.LeftEncTicks <= 10000000 && this.RightEncTicks >= -10000000 && this.RightEncTicks <= 10000000 && this.HwErrStatus >= 0 && this.HwErrStatus <= 255
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464998404
        writeI32Le outBuf 4 this.BumperStateMask
        writeI32Le outBuf 8 this.BattVoltageMv
        writeI32Le outBuf 12 this.LeftEncTicks
        writeI32Le outBuf 16 this.RightEncTicks
        writeI32Le outBuf 20 this.HwErrStatus
        24
    static member Sample() : DynamixelBusTelemetry = {
        BumperStateMask = 0
        BattVoltageMv = 11800
        LeftEncTicks = 4096
        RightEncTicks = 4100
        HwErrStatus = 0
    }
    static member Decode(data: byte array) : DynamixelBusTelemetry option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464998404 then None else
        let r = {
            BumperStateMask = readI32Le data 4
            BattVoltageMv = readI32Le data 8
            LeftEncTicks = readI32Le data 12
            RightEncTicks = readI32Le data 16
            HwErrStatus = readI32Le data 20
        }
        if r.Validate() then Some r else None

type ObservationRecord = {
    WireFrame: byte array
    Positions: int array
    Bumper: uint8
    LeftEncoder: int32
    RightEncoder: int32
    Battery: float32
}

let sampleObservation () : ObservationRecord = {
    WireFrame = UwRosV2.PlatformObservation.sampleFrame
    Positions = [| 21; 37; 41; 45 |]
    Bumper = uint8 (3)
    LeftEncoder = int32 (-105)
    RightEncoder = int32 (300)
    Battery = 12.25f
}

let decodeObservation (data: byte array) : ObservationRecord option =
    if isNull data then None else
    let data = Array.copy data
    match UwRosV2.PlatformObservation.projectAt data data.Length 0 4 0 with
    | None -> None
    | Some (b_bumper, at_bumper) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 0 11 0 with
    | None -> None
    | Some (b_left_encoder, at_left_encoder) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 0 12 0 with
    | None -> None
    | Some (b_right_encoder, at_right_encoder) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 0 13 0 with
    | None -> None
    | Some (b_battery, at_battery) ->
    Some {
        WireFrame = data
        Positions = [| at_bumper; at_left_encoder; at_right_encoder; at_battery |]
        Bumper = byte (b_bumper &&& 0xffUL)
        LeftEncoder = BitConverter.ToInt32(BitConverter.GetBytes(b_left_encoder), 0)
        RightEncoder = BitConverter.ToInt32(BitConverter.GetBytes(b_right_encoder), 0)
        Battery = BitConverter.ToSingle(BitConverter.GetBytes(b_battery), 0)
    }

let encodeObservation (recVal: ObservationRecord) (dst: byte array) : int =
    let baseFrame = recVal.WireFrame
    if isNull dst || dst.Length < baseFrame.Length then -1 else
    Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length)
    let at0 = recVal.Positions.[0]
    dst.[at0] <- byte recVal.Bumper
    let at1 = recVal.Positions.[1]
    let fb_left_encoder = BitConverter.GetBytes(recVal.LeftEncoder)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_left_encoder)
    Array.Copy(fb_left_encoder, 0, dst, at1, 4)
    let at2 = recVal.Positions.[2]
    let fb_right_encoder = BitConverter.GetBytes(recVal.RightEncoder)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_right_encoder)
    Array.Copy(fb_right_encoder, 0, dst, at2, 4)
    let at3 = recVal.Positions.[3]
    let fb_battery = BitConverter.GetBytes(recVal.Battery)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_battery)
    Array.Copy(fb_battery, 0, dst, at3, 4)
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

type DynamixelTorqueModeClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.SetOperatingModeAndTorque(cmd: DynamixelOperatingModeCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type DynamixelSyncWriteClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.GroupSyncWriteGoalPositions(cmd: DynamixelSyncGoalCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type DynamixelControlTableClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.WriteControlTableRegister(cmd: DynamixelRegisterIoCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type DynamixelBusTelemetryClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.DecodeTurtleBot3SensorState(cmd: DynamixelBusTelemetry, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitFeedbackSeq(seq, wire, dst)

let mujocoSubmitBytes = 288
let mujocoResultBytes = 40
let mujocoStatusOutOfRange = 13UL
let mujocoNq = 27
let mujocoNv = 26
let mujocoNu = 20
let mujocoDirectSteps = 128
let private nativeMethodChunks : string array = [|
    ",PortHandler::openPort,PortHandler::setBaudRate,PacketHandler::ping,PacketHandler::write1ByteTxRx,PacketHandler::write4ByteTxRx,PacketHandler::read4ByteTxRx,GroupSyncWrite::addParam,GroupSyncWrite::txPacket,GroupSyncRead::txRxPacket,GroupBulkWrite::txPacket,GroupBulkRead::txRxPacket,TurtleBot3::drive,TurtleBot3::setSound,TurtleBot3::getSensorState,PortHandler::closePort,PacketHandler::getRxPacketError,"
|]
let private nativeGroupChunks : string array = [|
    ",dynamixel_sdk,turtlebot3_msgs,dynamixel_workbench_msgs,"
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
