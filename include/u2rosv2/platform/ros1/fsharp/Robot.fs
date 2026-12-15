module UwRosV2.PlatformRobot
open System
open System.Runtime.InteropServices

let extensionModule = "uwvm_ros_v2.platform_extension.ros1.v1"
let defaultVersion = 69376u
let defaultProfileId = 2787983830u
let hasProfile = true
let hasRt = false
let bigEndianCdrFlag = 1UL <<< 32
let rmwBufferFlag = 1UL <<< 33
let profileCount = 1
let wireTypeCount = 1
let officialRecordCount = 20
let officialConstantCount = 13
let routeCount = 3
let routeSampleCount = 3
let feedbackRouteCount = 1
let commandRouteCount = 2
let rtOpCount = 0
let nativeMethodCount = 16
let PROFILE_NOETIC_1_15_0 = 2787983830u
let WIRE_TYPE_STD_MSGS_TIME = 1u
let CONST_ACTIONLIB_MSGS_GOALSTATUS_PENDING = 0
let CONST_ACTIONLIB_MSGS_GOALSTATUS_ACTIVE = 1
let CONST_ACTIONLIB_MSGS_GOALSTATUS_PREEMPTED = 2
let CONST_ACTIONLIB_MSGS_GOALSTATUS_SUCCEEDED = 3
let CONST_ACTIONLIB_MSGS_GOALSTATUS_ABORTED = 4
let CONST_ACTIONLIB_MSGS_GOALSTATUS_REJECTED = 5
let CONST_ROSCPP_TRANSPORTHINTS_TCP_NODELAY = 1
let CONST_STD_MSGS_TIME_TIME_WIRE_BYTES = 8
let CONST_ACTIONLIB_MSGS_GOALSTATUS_RECALLING = 7
let CONST_ACTIONLIB_MSGS_GOALSTATUS_RECALLED = 8
let CONST_ACTIONLIB_MSGS_GOALSTATUS_LOST = 9
let CONST_ROSCPP_TRANSPORTHINTS_UDP_UNRELIABLE = 2
let CONST_STD_MSGS_DURATION_DURATION_WIRE_BYTES = 8

let private officialRecordChunk (idx: int) : string =
    match idx with
    | 0 -> ",std_msgs/Time,std_msgs/Duration,std_msgs/Header,std_msgs/String,std_msgs/Bool,std_msgs/Float64MultiArray,std_srvs/EmptyRequest,std_srvs/EmptyResponse,std_srvs/SetBoolRequest,std_srvs/SetBoolResponse,std_srvs/TriggerRequest,std_srvs/TriggerResponse,actionlib_msgs/GoalID,actionlib_msgs/GoalStatus,actionlib_msgs/GoalStatusArray,std_srvs/SetBool,std_srvs/Trigger,actionlib_msgs/GoalIDArray,rosgraph_msgs/Log,geometry_msgs/Twist,"
    | _ -> ""

let private routeChunk (idx: int) : string =
    match idx with
    | 0 -> ",/ros1/read,/ros1/call,/ros1/publish,"
    | _ -> ""

let private feedbackRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/ros1/read,"
    | _ -> ""

let private commandRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/ros1/call,/ros1/publish,"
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

[<DllImport("wros_platform", EntryPoint = "wros_plat_ros1_version")>]
extern uint32 rawVersion()
[<DllImport("wros_platform", EntryPoint = "wros_plat_ros1_profile")>]
extern uint32 rawProfile()
[<DllImport("wros_platform", EntryPoint = "wros_plat_ros1_wire_decode")>]
extern uint32 rawDecode(uint64 typeId, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_ros1_wire_encode")>]
extern uint32 rawEncode(uint64 sel, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_ros1_feedback_submit")>]
extern uint32 rawFeedbackSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_ros1_feedback_take")>]
extern uint32 rawFeedbackTake(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_ros1_command_submit")>]
extern uint32 rawCommandSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_ros1_command_result")>]
extern uint32 rawCommandResult(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)

let domainDof = 8
let domainControlHz = 200
let ROS1_NODE_STOPPED = 0
let ROS1_NODE_SPINNING = 1
let ROS1_TCP_NODELAY = 1
let ROS1_LATCH_TRUE = 1
let ROS1_GOAL_PENDING = 0
let ROS1_GOAL_ACTIVE = 1
let ROS1_GOAL_SUCCEEDED = 3
let ROS1_PARAM_FOUND = 1

let private readI32Le (b: byte array) (off: int) : int =
    int ((uint32 b.[off]) ||| ((uint32 b.[off + 1]) <<< 8) ||| ((uint32 b.[off + 2]) <<< 16) ||| ((uint32 b.[off + 3]) <<< 24))
let private writeI32Le (b: byte array) (off: int) (v: int) : unit =
    let u = uint32 v
    b.[off] <- byte (u &&& 0xffu); b.[off + 1] <- byte ((u >>> 8) &&& 0xffu)
    b.[off + 2] <- byte ((u >>> 16) &&& 0xffu); b.[off + 3] <- byte ((u >>> 24) &&& 0xffu)

type Ros1NodeLifecycleCmd = {
    SpinModeCode: int
    SpinRateHz: int
    TcpNodelayBit: int
    ParamCacheKb: int
    MasterPollMs: int
} with
    member this.Validate() : bool =
        this.SpinModeCode >= 0 && this.SpinModeCode <= 2 && this.SpinRateHz >= 1 && this.SpinRateHz <= 1000 && this.TcpNodelayBit >= 0 && this.TcpNodelayBit <= 1 && this.ParamCacheKb >= 1 && this.ParamCacheKb <= 4096 && this.MasterPollMs >= 10 && this.MasterPollMs <= 10000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464998913
        writeI32Le outBuf 4 this.SpinModeCode
        writeI32Le outBuf 8 this.SpinRateHz
        writeI32Le outBuf 12 this.TcpNodelayBit
        writeI32Le outBuf 16 this.ParamCacheKb
        writeI32Le outBuf 20 this.MasterPollMs
        24
    static member Sample() : Ros1NodeLifecycleCmd = {
        SpinModeCode = 1
        SpinRateHz = 100
        TcpNodelayBit = 1
        ParamCacheKb = 64
        MasterPollMs = 500
    }
    static member Decode(data: byte array) : Ros1NodeLifecycleCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464998913 then None else
        let r = {
            SpinModeCode = readI32Le data 4
            SpinRateHz = readI32Le data 8
            TcpNodelayBit = readI32Le data 12
            ParamCacheKb = readI32Le data 16
            MasterPollMs = readI32Le data 20
        }
        if r.Validate() then Some r else None

type Ros1TopicPublishCmd = {
    QueueSizeMsgs: int
    LatchFlagBit: int
    HeaderSeqNum: int
    StampSec: int
    StampSubsecUs: int
} with
    member this.Validate() : bool =
        this.QueueSizeMsgs >= 1 && this.QueueSizeMsgs <= 1024 && this.LatchFlagBit >= 0 && this.LatchFlagBit <= 1 && this.HeaderSeqNum >= 0 && this.HeaderSeqNum <= 10000000 && this.StampSec >= 0 && this.StampSec <= 10000000 && this.StampSubsecUs >= 0 && this.StampSubsecUs <= 999999
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464998914
        writeI32Le outBuf 4 this.QueueSizeMsgs
        writeI32Le outBuf 8 this.LatchFlagBit
        writeI32Le outBuf 12 this.HeaderSeqNum
        writeI32Le outBuf 16 this.StampSec
        writeI32Le outBuf 20 this.StampSubsecUs
        24
    static member Sample() : Ros1TopicPublishCmd = {
        QueueSizeMsgs = 10
        LatchFlagBit = 0
        HeaderSeqNum = 42
        StampSec = 1700000
        StampSubsecUs = 25000
    }
    static member Decode(data: byte array) : Ros1TopicPublishCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464998914 then None else
        let r = {
            QueueSizeMsgs = readI32Le data 4
            LatchFlagBit = readI32Le data 8
            HeaderSeqNum = readI32Le data 12
            StampSec = readI32Le data 16
            StampSubsecUs = readI32Le data 20
        }
        if r.Validate() then Some r else None

type Ros1ServiceGoalCmd = {
    RpcKindCode: int
    GoalIdNum: int
    WaitTimeoutMs: int
    PersistentBit: int
    PreemptReqBit: int
} with
    member this.Validate() : bool =
        this.RpcKindCode >= 1 && this.RpcKindCode <= 2 && this.GoalIdNum >= 1 && this.GoalIdNum <= 999999 && this.WaitTimeoutMs >= 10 && this.WaitTimeoutMs <= 60000 && this.PersistentBit >= 0 && this.PersistentBit <= 1 && this.PreemptReqBit >= 0 && this.PreemptReqBit <= 1
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464998915
        writeI32Le outBuf 4 this.RpcKindCode
        writeI32Le outBuf 8 this.GoalIdNum
        writeI32Le outBuf 12 this.WaitTimeoutMs
        writeI32Le outBuf 16 this.PersistentBit
        writeI32Le outBuf 20 this.PreemptReqBit
        24
    static member Sample() : Ros1ServiceGoalCmd = {
        RpcKindCode = 1
        GoalIdNum = 77
        WaitTimeoutMs = 2000
        PersistentBit = 1
        PreemptReqBit = 0
    }
    static member Decode(data: byte array) : Ros1ServiceGoalCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464998915 then None else
        let r = {
            RpcKindCode = readI32Le data 4
            GoalIdNum = readI32Le data 8
            WaitTimeoutMs = readI32Le data 12
            PersistentBit = readI32Le data 16
            PreemptReqBit = readI32Le data 20
        }
        if r.Validate() then Some r else None

type Ros1MasterGraphTelemetry = {
    NodeStateCode: int
    TimeSec: int
    TimeSubsecUs: int
    SubCount: int
    DroppedMsgs: int
} with
    member this.Validate() : bool =
        this.NodeStateCode >= 0 && this.NodeStateCode <= 2 && this.TimeSec >= 0 && this.TimeSec <= 10000000 && this.TimeSubsecUs >= 0 && this.TimeSubsecUs <= 999999 && this.SubCount >= 0 && this.SubCount <= 512 && this.DroppedMsgs >= 0 && this.DroppedMsgs <= 100000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464998916
        writeI32Le outBuf 4 this.NodeStateCode
        writeI32Le outBuf 8 this.TimeSec
        writeI32Le outBuf 12 this.TimeSubsecUs
        writeI32Le outBuf 16 this.SubCount
        writeI32Le outBuf 20 this.DroppedMsgs
        24
    static member Sample() : Ros1MasterGraphTelemetry = {
        NodeStateCode = 1
        TimeSec = 1700000
        TimeSubsecUs = 50000
        SubCount = 4
        DroppedMsgs = 0
    }
    static member Decode(data: byte array) : Ros1MasterGraphTelemetry option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464998916 then None else
        let r = {
            NodeStateCode = readI32Le data 4
            TimeSec = readI32Le data 8
            TimeSubsecUs = readI32Le data 12
            SubCount = readI32Le data 16
            DroppedMsgs = readI32Le data 20
        }
        if r.Validate() then Some r else None

type ObservationRecord = {
    WireFrame: byte array
    Positions: int array
    DataSec: uint32
    DataNsec: uint32
}

let sampleObservation () : ObservationRecord = {
    WireFrame = UwRosV2.PlatformObservation.sampleFrame
    Positions = [| 0; 4 |]
    DataSec = 301u
    DataNsec = 750000000u
}

let decodeObservation (data: byte array) : ObservationRecord option =
    if isNull data then None else
    let data = Array.copy data
    match UwRosV2.PlatformObservation.projectAt data data.Length 0 0 0 with
    | None -> None
    | Some (b_data_sec, at_data_sec) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 0 1 0 with
    | None -> None
    | Some (b_data_nsec, at_data_nsec) ->
    Some {
        WireFrame = data
        Positions = [| at_data_sec; at_data_nsec |]
        DataSec = BitConverter.ToUInt32(BitConverter.GetBytes(b_data_sec), 0)
        DataNsec = BitConverter.ToUInt32(BitConverter.GetBytes(b_data_nsec), 0)
    }

let encodeObservation (recVal: ObservationRecord) (dst: byte array) : int =
    let baseFrame = recVal.WireFrame
    if isNull dst || dst.Length < baseFrame.Length then -1 else
    Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length)
    let at0 = recVal.Positions.[0]
    let fb_data_sec = BitConverter.GetBytes(recVal.DataSec)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_data_sec)
    Array.Copy(fb_data_sec, 0, dst, at0, 4)
    let at1 = recVal.Positions.[1]
    let fb_data_nsec = BitConverter.GetBytes(recVal.DataNsec)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_data_nsec)
    Array.Copy(fb_data_nsec, 0, dst, at1, 4)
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

type Ros1NodeHandleClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.InitNodeHandleAndRate(cmd: Ros1NodeLifecycleCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type Ros1TopicPublisherClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.PublishRos1Message(cmd: Ros1TopicPublishCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type Ros1ServiceActionClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.CallServiceOrActionGoal(cmd: Ros1ServiceGoalCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type Ros1GraphTelemetryClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.DecodeRos1TimeAndStats(cmd: Ros1MasterGraphTelemetry, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitFeedbackSeq(seq, wire, dst)

let mujocoSubmitBytes = 288
let mujocoResultBytes = 40
let mujocoStatusOutOfRange = 13UL
let mujocoNq = 6
let mujocoNv = 6
let mujocoNu = 6
let mujocoDirectSteps = 128
let private nativeMethodChunks : string array = [|
    ",ros::init,ros::NodeHandle::advertise,ros::NodeHandle::subscribe,ros::NodeHandle::serviceClient,ros::NodeHandle::advertiseService,ros::NodeHandle::getParam,ros::NodeHandle::setParam,ros::Publisher::publish,ros::ServiceClient::call,ros::Time::now,ros::Rate::sleep,ros::spinOnce,actionlib::SimpleActionClient::sendGoal,actionlib::SimpleActionClient::waitForResult,ros::shutdown,ros::Duration::sleep,"
|]
let private nativeGroupChunks : string array = [|
    ",roscpp,std_msgs,std_srvs,actionlib_msgs,"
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
