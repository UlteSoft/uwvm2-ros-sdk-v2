module UwRosV2.PlatformRobot
open System
open System.Runtime.InteropServices

let extensionModule = "uwvm_ros_v2.platform_extension.ros2.v1"
let defaultVersion = 131072u
let defaultProfileId = 1436092777u
let hasProfile = true
let hasRt = false
let bigEndianCdrFlag = 1UL <<< 32
let rmwBufferFlag = 1UL <<< 33
let profileCount = 4
let wireTypeCount = 6
let officialRecordCount = 21
let officialConstantCount = 13
let routeCount = 17
let routeSampleCount = 12
let feedbackRouteCount = 13
let commandRouteCount = 4
let rtOpCount = 0
let nativeMethodCount = 16
let PROFILE_HUMBLE_2_0_0 = 3154917560u
let PROFILE_JAZZY_2_0_0 = 1436092777u
let PROFILE_KHI_ROS2_1_0_0 = 2383469745u
let PROFILE_MELFA_ROS2_1_0_0 = 1090713434u
let WIRE_TYPE_BUILTIN_INTERFACES_DURATION = 1u
let WIRE_TYPE_KHI_MSGS_MSG_ACTUALCURRENT = 391925530u
let WIRE_TYPE_KHI_MSGS_MSG_ERRORINFO = 1673698667u
let WIRE_TYPE_MELFA_MSGS_MSG_CONTROLMODE = 3875915072u
let WIRE_TYPE_MELFA_MSGS_MSG_CONTROLLERTYPE = 3450438218u
let WIRE_TYPE_MELFA_MSGS_MSG_GPIOSTATE = 1865653082u
let CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNCONFIGURED = 1
let CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_INACTIVE = 2
let CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_ACTIVE = 3
let CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_FINALIZED = 4
let CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CONFIGURE = 1
let CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVATE = 3
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4
let CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DEACTIVATE = 4
let CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CLEANUP = 2
let CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_UNCONFIGURED_SHUTDOWN = 5
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6

let private officialRecordChunk (idx: int) : string =
    match idx with
    | 0 -> ",builtin_interfaces/Duration,khi_msgs/msg/ActualCurrent,khi_msgs/msg/ErrorInfo,melfa_msgs/msg/ControlMode,melfa_msgs/msg/ControllerType,melfa_msgs/msg/GpioState,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,rcl_interfaces/msg/Parameter,rcl_interfaces/msg/ParameterValue,rcl_interfaces/srv/SetParameters_Request,rcl_interfaces/srv/SetParameters_Response,lifecycle_msgs/msg/State,lifecycle_msgs/msg/Transition,lifecycle_msgs/srv/ChangeState_Request,lifecycle_msgs/srv/ChangeState_Response,action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,unique_identifier_msgs/msg/UUID,"
    | _ -> ""

let private routeChunk (idx: int) : string =
    match idx with
    | 0 -> ",/ros2/read,/ros2/read,/ros2/publish,/ros2/publish,/ros2/call,/ros2/call,/khi_controller0/khi_publisher/actual_current,/khi_controller0/khi_publisher/error_info,/gpio_controller/controller_type,/gpio_controller/hand_io_state,/gpio_controller/io_control_mode,/gpio_controller/io_unit_state,"
    | _ -> ""

let private feedbackRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/ros2/read,/khi_controller0/khi_publisher/actual_current,/khi_controller0/khi_publisher/error_info,/gpio_controller/controller_type,/gpio_controller/hand_io_state,/gpio_controller/io_control_mode,/gpio_controller/io_unit_state,"
    | _ -> ""

let private commandRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/ros2/publish,/ros2/call,"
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

[<DllImport("wros_platform", EntryPoint = "wros_plat_ros2_version")>]
extern uint32 rawVersion()
[<DllImport("wros_platform", EntryPoint = "wros_plat_ros2_profile")>]
extern uint32 rawProfile()
[<DllImport("wros_platform", EntryPoint = "wros_plat_ros2_wire_decode")>]
extern uint32 rawDecode(uint64 typeId, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_ros2_wire_encode")>]
extern uint32 rawEncode(uint64 sel, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_ros2_feedback_submit")>]
extern uint32 rawFeedbackSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_ros2_feedback_take")>]
extern uint32 rawFeedbackTake(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_ros2_command_submit")>]
extern uint32 rawCommandSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_ros2_command_result")>]
extern uint32 rawCommandResult(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)

let domainDof = 8
let domainControlHz = 500
let ROS2_LC_UNCONFIGURED = 1
let ROS2_LC_INACTIVE = 2
let ROS2_LC_ACTIVE = 3
let ROS2_LC_FINALIZED = 4
let ROS2_QOS_SYSTEM_DEFAULT = 0
let ROS2_QOS_SENSOR_DATA = 1
let ROS2_QOS_RELIABLE = 1
let ROS2_ACTION_EXECUTING = 2

let private readI32Le (b: byte array) (off: int) : int =
    int ((uint32 b.[off]) ||| ((uint32 b.[off + 1]) <<< 8) ||| ((uint32 b.[off + 2]) <<< 16) ||| ((uint32 b.[off + 3]) <<< 24))
let private writeI32Le (b: byte array) (off: int) (v: int) : unit =
    let u = uint32 v
    b.[off] <- byte (u &&& 0xffu); b.[off + 1] <- byte ((u >>> 8) &&& 0xffu)
    b.[off + 2] <- byte ((u >>> 16) &&& 0xffu); b.[off + 3] <- byte ((u >>> 24) &&& 0xffu)

type Ros2LifecycleTransitionCmd = {
    TransitionId: int
    TargetStateId: int
    IntraProcessBit: int
    ExecutorThreads: int
    LivelinessMs: int
} with
    member this.Validate() : bool =
        this.TransitionId >= 1 && this.TransitionId <= 7 && this.TargetStateId >= 1 && this.TargetStateId <= 4 && this.IntraProcessBit >= 0 && this.IntraProcessBit <= 1 && this.ExecutorThreads >= 1 && this.ExecutorThreads <= 16 && this.LivelinessMs >= 10 && this.LivelinessMs <= 10000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464999169
        writeI32Le outBuf 4 this.TransitionId
        writeI32Le outBuf 8 this.TargetStateId
        writeI32Le outBuf 12 this.IntraProcessBit
        writeI32Le outBuf 16 this.ExecutorThreads
        writeI32Le outBuf 20 this.LivelinessMs
        24
    static member Sample() : Ros2LifecycleTransitionCmd = {
        TransitionId = 3
        TargetStateId = 3
        IntraProcessBit = 1
        ExecutorThreads = 1
        LivelinessMs = 500
    }
    static member Decode(data: byte array) : Ros2LifecycleTransitionCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464999169 then None else
        let r = {
            TransitionId = readI32Le data 4
            TargetStateId = readI32Le data 8
            IntraProcessBit = readI32Le data 12
            ExecutorThreads = readI32Le data 16
            LivelinessMs = readI32Le data 20
        }
        if r.Validate() then Some r else None

type Ros2QosPublishCmd = {
    ReliabilityCode: int
    DurabilityCode: int
    HistoryDepth: int
    DeadlineMs: int
    DurationSec: int
} with
    member this.Validate() : bool =
        this.ReliabilityCode >= 0 && this.ReliabilityCode <= 2 && this.DurabilityCode >= 0 && this.DurabilityCode <= 2 && this.HistoryDepth >= 1 && this.HistoryDepth <= 1024 && this.DeadlineMs >= 1 && this.DeadlineMs <= 10000 && this.DurationSec >= 0 && this.DurationSec <= 86400
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464999170
        writeI32Le outBuf 4 this.ReliabilityCode
        writeI32Le outBuf 8 this.DurabilityCode
        writeI32Le outBuf 12 this.HistoryDepth
        writeI32Le outBuf 16 this.DeadlineMs
        writeI32Le outBuf 20 this.DurationSec
        24
    static member Sample() : Ros2QosPublishCmd = {
        ReliabilityCode = 1
        DurabilityCode = 1
        HistoryDepth = 10
        DeadlineMs = 20
        DurationSec = 2
    }
    static member Decode(data: byte array) : Ros2QosPublishCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464999170 then None else
        let r = {
            ReliabilityCode = readI32Le data 4
            DurabilityCode = readI32Le data 8
            HistoryDepth = readI32Le data 12
            DeadlineMs = readI32Le data 16
            DurationSec = readI32Le data 20
        }
        if r.Validate() then Some r else None

type Ros2ActionGoalCmd = {
    GoalOpCode: int
    UuidTagHi: int
    FeedbackRateHz: int
    TimeoutMs: int
    CancelAllBit: int
} with
    member this.Validate() : bool =
        this.GoalOpCode >= 1 && this.GoalOpCode <= 4 && this.UuidTagHi >= 1 && this.UuidTagHi <= 999999 && this.FeedbackRateHz >= 1 && this.FeedbackRateHz <= 500 && this.TimeoutMs >= 10 && this.TimeoutMs <= 60000 && this.CancelAllBit >= 0 && this.CancelAllBit <= 1
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464999171
        writeI32Le outBuf 4 this.GoalOpCode
        writeI32Le outBuf 8 this.UuidTagHi
        writeI32Le outBuf 12 this.FeedbackRateHz
        writeI32Le outBuf 16 this.TimeoutMs
        writeI32Le outBuf 20 this.CancelAllBit
        24
    static member Sample() : Ros2ActionGoalCmd = {
        GoalOpCode = 1
        UuidTagHi = 2048
        FeedbackRateHz = 50
        TimeoutMs = 5000
        CancelAllBit = 0
    }
    static member Decode(data: byte array) : Ros2ActionGoalCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464999171 then None else
        let r = {
            GoalOpCode = readI32Le data 4
            UuidTagHi = readI32Le data 8
            FeedbackRateHz = readI32Le data 12
            TimeoutMs = readI32Le data 16
            CancelAllBit = readI32Le data 20
        }
        if r.Validate() then Some r else None

type Ros2ExecutorTelemetry = {
    LifecycleStateId: int
    DurSec: int
    DurSubsecUs: int
    QosDeadlineMissed: int
    ExecutorJitterUs: int
} with
    member this.Validate() : bool =
        this.LifecycleStateId >= 1 && this.LifecycleStateId <= 4 && this.DurSec >= -1000000 && this.DurSec <= 1000000 && this.DurSubsecUs >= 0 && this.DurSubsecUs <= 999999 && this.QosDeadlineMissed >= 0 && this.QosDeadlineMissed <= 10000 && this.ExecutorJitterUs >= 0 && this.ExecutorJitterUs <= 50000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464999172
        writeI32Le outBuf 4 this.LifecycleStateId
        writeI32Le outBuf 8 this.DurSec
        writeI32Le outBuf 12 this.DurSubsecUs
        writeI32Le outBuf 16 this.QosDeadlineMissed
        writeI32Le outBuf 20 this.ExecutorJitterUs
        24
    static member Sample() : Ros2ExecutorTelemetry = {
        LifecycleStateId = 3
        DurSec = 4
        DurSubsecUs = 50000
        QosDeadlineMissed = 0
        ExecutorJitterUs = 42
    }
    static member Decode(data: byte array) : Ros2ExecutorTelemetry option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464999172 then None else
        let r = {
            LifecycleStateId = readI32Le data 4
            DurSec = readI32Le data 8
            DurSubsecUs = readI32Le data 12
            QosDeadlineMissed = readI32Le data 16
            ExecutorJitterUs = readI32Le data 20
        }
        if r.Validate() then Some r else None

type ObservationRecord = {
    WireFrame: byte array
    Positions: int array
    Sec: int32
    Nanosec: uint32
}

let sampleObservation () : ObservationRecord = {
    WireFrame = UwRosV2.PlatformObservation.sampleFrame
    Positions = [| 4; 8 |]
    Sec = int32 (-2)
    Nanosec = 300000000u
}

let decodeObservation (data: byte array) : ObservationRecord option =
    if isNull data then None else
    let data = Array.copy data
    match UwRosV2.PlatformObservation.projectAt data data.Length 1 0 0 with
    | None -> None
    | Some (b_sec, at_sec) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 1 1 0 with
    | None -> None
    | Some (b_nanosec, at_nanosec) ->
    Some {
        WireFrame = data
        Positions = [| at_sec; at_nanosec |]
        Sec = BitConverter.ToInt32(BitConverter.GetBytes(b_sec), 0)
        Nanosec = BitConverter.ToUInt32(BitConverter.GetBytes(b_nanosec), 0)
    }

let encodeObservation (recVal: ObservationRecord) (dst: byte array) : int =
    let baseFrame = recVal.WireFrame
    if isNull dst || dst.Length < baseFrame.Length then -1 else
    Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length)
    let at0 = recVal.Positions.[0]
    let fb_sec = BitConverter.GetBytes(recVal.Sec)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_sec)
    Array.Copy(fb_sec, 0, dst, at0, 4)
    if baseFrame.[1] = 0uy then Array.Reverse(dst, at0, 4)
    let at1 = recVal.Positions.[1]
    let fb_nanosec = BitConverter.GetBytes(recVal.Nanosec)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_nanosec)
    Array.Copy(fb_nanosec, 0, dst, at1, 4)
    if baseFrame.[1] = 0uy then Array.Reverse(dst, at1, 4)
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

type Ros2LifecycleNodeClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.TriggerLifecycleTransition(cmd: Ros2LifecycleTransitionCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type Ros2QosPublisherClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.PublishWithQosProfile(cmd: Ros2QosPublishCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type Ros2ActionServiceClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.SendGoalOrCancelAction(cmd: Ros2ActionGoalCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type Ros2ExecutorTelemetryClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.ReadDurationAndQosMetrics(cmd: Ros2ExecutorTelemetry, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitFeedbackSeq(seq, wire, dst)

let mujocoSubmitBytes = 288
let mujocoResultBytes = 40
let mujocoStatusOutOfRange = 13UL
let mujocoNq = 13
let mujocoNv = 13
let mujocoNu = 8
let mujocoDirectSteps = 128
let private nativeMethodChunks : string array = [|
    ",rclcpp::Node::create_publisher,rclcpp::Node::create_subscription,rclcpp::Node::create_client,rclcpp::Node::create_service,rclcpp::Node::create_wall_timer,rclcpp::Node::declare_parameter,LifecycleNode::on_configure,LifecycleNode::on_activate,LifecycleNode::trigger_transition,rclcpp_action::Client::async_send_goal,rclcpp_action::Client::async_cancel_goal,SingleThreadedExecutor::spin,rclcpp::init,rclcpp::shutdown,LifecycleNode::on_deactivate,LifecycleNode::on_cleanup,"
|]
let private nativeGroupChunks : string array = [|
    ",rclcpp,rclcpp_lifecycle,rclcpp_action,builtin_interfaces,"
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
