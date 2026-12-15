module UwRosV2.PlatformRobot
open System
open System.Runtime.InteropServices

let extensionModule = "uwvm_ros_v2.platform_extension.ros.v1"
let defaultVersion = 131072u
let defaultProfileId = 2483816442u
let hasProfile = true
let hasRt = false
let bigEndianCdrFlag = 1UL <<< 32
let rmwBufferFlag = 1UL <<< 33
let profileCount = 2
let wireTypeCount = 1
let officialRecordCount = 16
let officialConstantCount = 13
let routeCount = 6
let routeSampleCount = 6
let feedbackRouteCount = 2
let commandRouteCount = 4
let rtOpCount = 0
let nativeMethodCount = 16
let PROFILE_COMMON_2_0_0 = 2483816442u
let PROFILE_ROS1_1_15_0 = 3097326217u
let WIRE_TYPE_GEOMETRY_MSGS_QUATERNION = 1u
let CONST_ROS1_BRIDGE_BRIDGE_ROS1_TO_ROS2 = 1
let CONST_ROS1_BRIDGE_BRIDGE_ROS2_TO_ROS1 = 2
let CONST_ROS1_BRIDGE_BRIDGE_BIDIRECTIONAL = 3
let CONST_GEOMETRY_MSGS_MSG_QUATERNION_QUATERNION_BYTES = 32
let CONST_TF2_ROS_TF_STATIC_TRUE = 1
let CONST_TF2_ROS_TF_STATIC_FALSE = 0
let CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING = 1
let CONST_STD_SRVS_SRV_SETBOOL_SUCCESS_TRUE = 1
let CONST_GEOMETRY_MSGS_MSG_POSE_POSE_BYTES = 56
let CONST_GEOMETRY_MSGS_MSG_TRANSFORM_TRANSFORM_BYTES = 56
let CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING = 2
let CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL = 4
let CONST_STD_SRVS_SRV_SETBOOL_SUCCESS_FALSE = 0

let private officialRecordChunk (idx: int) : string =
    match idx with
    | 0 -> ",geometry_msgs/Quaternion,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Vector3,geometry_msgs/msg/Point,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/WrenchStamped,tf2_msgs/msg/TFMessage,tf2_msgs/srv/FrameGraph_Request,tf2_msgs/srv/FrameGraph_Response,sensor_msgs/msg/JointState,nav_msgs/msg/Odometry,std_msgs/msg/Header,"
    | _ -> ""

let private routeChunk (idx: int) : string =
    match idx with
    | 0 -> ",/ros/read,/ros/read,/ros/publish,/ros/call,/ros/publish,/ros/call,"
    | _ -> ""

let private feedbackRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/ros/read,"
    | _ -> ""

let private commandRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/ros/publish,/ros/call,"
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

[<DllImport("wros_platform", EntryPoint = "wros_plat_ros_version")>]
extern uint32 rawVersion()
[<DllImport("wros_platform", EntryPoint = "wros_plat_ros_profile")>]
extern uint32 rawProfile()
[<DllImport("wros_platform", EntryPoint = "wros_plat_ros_wire_decode")>]
extern uint32 rawDecode(uint64 typeId, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_ros_wire_encode")>]
extern uint32 rawEncode(uint64 sel, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_ros_feedback_submit")>]
extern uint32 rawFeedbackSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_ros_feedback_take")>]
extern uint32 rawFeedbackTake(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_ros_command_submit")>]
extern uint32 rawCommandSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_ros_command_result")>]
extern uint32 rawCommandResult(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)

let domainDof = 8
let domainControlHz = 200
let ROS_BRIDGE_INACTIVE = 0
let ROS_BRIDGE_ROS1_TO_ROS2 = 1
let ROS_BRIDGE_ROS2_TO_ROS1 = 2
let ROS_BRIDGE_BIDIRECTIONAL = 3
let ROS_QOS_RELIABLE = 1
let ROS_QOS_BEST_EFFORT = 2
let ROS_TF_STATIC = 1
let ROS_TF_DYNAMIC = 0

let private readI32Le (b: byte array) (off: int) : int =
    int ((uint32 b.[off]) ||| ((uint32 b.[off + 1]) <<< 8) ||| ((uint32 b.[off + 2]) <<< 16) ||| ((uint32 b.[off + 3]) <<< 24))
let private writeI32Le (b: byte array) (off: int) (v: int) : unit =
    let u = uint32 v
    b.[off] <- byte (u &&& 0xffu); b.[off + 1] <- byte ((u >>> 8) &&& 0xffu)
    b.[off + 2] <- byte ((u >>> 16) &&& 0xffu); b.[off + 3] <- byte ((u >>> 24) &&& 0xffu)

type RosBridgeRouteModeCmd = {
    BridgeDirCode: int
    QosReliability: int
    LatchDurability: int
    QueueDepth: int
    BridgeChannelId: int
} with
    member this.Validate() : bool =
        this.BridgeDirCode >= 0 && this.BridgeDirCode <= 3 && this.QosReliability >= 1 && this.QosReliability <= 2 && this.LatchDurability >= 0 && this.LatchDurability <= 2 && this.QueueDepth >= 1 && this.QueueDepth <= 1024 && this.BridgeChannelId >= 1 && this.BridgeChannelId <= 4096
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464998657
        writeI32Le outBuf 4 this.BridgeDirCode
        writeI32Le outBuf 8 this.QosReliability
        writeI32Le outBuf 12 this.LatchDurability
        writeI32Le outBuf 16 this.QueueDepth
        writeI32Le outBuf 20 this.BridgeChannelId
        24
    static member Sample() : RosBridgeRouteModeCmd = {
        BridgeDirCode = 3
        QosReliability = 1
        LatchDurability = 1
        QueueDepth = 16
        BridgeChannelId = 1
    }
    static member Decode(data: byte array) : RosBridgeRouteModeCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464998657 then None else
        let r = {
            BridgeDirCode = readI32Le data 4
            QosReliability = readI32Le data 8
            LatchDurability = readI32Le data 12
            QueueDepth = readI32Le data 16
            BridgeChannelId = readI32Le data 20
        }
        if r.Validate() then Some r else None

type RosTf2TransformFrameCmd = {
    TfStaticBit: int
    QuatXMilli: int
    QuatYMilli: int
    QuatZMilli: int
    QuatWMilli: int
} with
    member this.Validate() : bool =
        this.TfStaticBit >= 0 && this.TfStaticBit <= 1 && this.QuatXMilli >= -1000 && this.QuatXMilli <= 1000 && this.QuatYMilli >= -1000 && this.QuatYMilli <= 1000 && this.QuatZMilli >= -1000 && this.QuatZMilli <= 1000 && this.QuatWMilli >= -1000 && this.QuatWMilli <= 1000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464998658
        writeI32Le outBuf 4 this.TfStaticBit
        writeI32Le outBuf 8 this.QuatXMilli
        writeI32Le outBuf 12 this.QuatYMilli
        writeI32Le outBuf 16 this.QuatZMilli
        writeI32Le outBuf 20 this.QuatWMilli
        24
    static member Sample() : RosTf2TransformFrameCmd = {
        TfStaticBit = 0
        QuatXMilli = 0
        QuatYMilli = 0
        QuatZMilli = 707
        QuatWMilli = 707
    }
    static member Decode(data: byte array) : RosTf2TransformFrameCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464998658 then None else
        let r = {
            TfStaticBit = readI32Le data 4
            QuatXMilli = readI32Le data 8
            QuatYMilli = readI32Le data 12
            QuatZMilli = readI32Le data 16
            QuatWMilli = readI32Le data 20
        }
        if r.Validate() then Some r else None

type RosRelayTopicCmd = {
    TopicHashMod: int
    PayloadCapBytes: int
    BigEndianBit: int
    RmwWrapBit: int
    ThrottleHz: int
} with
    member this.Validate() : bool =
        this.TopicHashMod >= 1 && this.TopicHashMod <= 999999 && this.PayloadCapBytes >= 8 && this.PayloadCapBytes <= 65536 && this.BigEndianBit >= 0 && this.BigEndianBit <= 1 && this.RmwWrapBit >= 0 && this.RmwWrapBit <= 1 && this.ThrottleHz >= 1 && this.ThrottleHz <= 1000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464998659
        writeI32Le outBuf 4 this.TopicHashMod
        writeI32Le outBuf 8 this.PayloadCapBytes
        writeI32Le outBuf 12 this.BigEndianBit
        writeI32Le outBuf 16 this.RmwWrapBit
        writeI32Le outBuf 20 this.ThrottleHz
        24
    static member Sample() : RosRelayTopicCmd = {
        TopicHashMod = 1042
        PayloadCapBytes = 512
        BigEndianBit = 0
        RmwWrapBit = 1
        ThrottleHz = 50
    }
    static member Decode(data: byte array) : RosRelayTopicCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464998659 then None else
        let r = {
            TopicHashMod = readI32Le data 4
            PayloadCapBytes = readI32Le data 8
            BigEndianBit = readI32Le data 12
            RmwWrapBit = readI32Le data 16
            ThrottleHz = readI32Le data 20
        }
        if r.Validate() then Some r else None

type RosBridgeTelemetry = {
    BridgeDirCode: int
    TxMsgCount: int
    DropCount: int
    TranscodeLatUs: int
    ClockSkewUs: int
} with
    member this.Validate() : bool =
        this.BridgeDirCode >= 0 && this.BridgeDirCode <= 3 && this.TxMsgCount >= 0 && this.TxMsgCount <= 10000000 && this.DropCount >= 0 && this.DropCount <= 100000 && this.TranscodeLatUs >= 1 && this.TranscodeLatUs <= 50000 && this.ClockSkewUs >= -100000 && this.ClockSkewUs <= 100000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464998660
        writeI32Le outBuf 4 this.BridgeDirCode
        writeI32Le outBuf 8 this.TxMsgCount
        writeI32Le outBuf 12 this.DropCount
        writeI32Le outBuf 16 this.TranscodeLatUs
        writeI32Le outBuf 20 this.ClockSkewUs
        24
    static member Sample() : RosBridgeTelemetry = {
        BridgeDirCode = 3
        TxMsgCount = 1024
        DropCount = 0
        TranscodeLatUs = 18
        ClockSkewUs = 4
    }
    static member Decode(data: byte array) : RosBridgeTelemetry option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464998660 then None else
        let r = {
            BridgeDirCode = readI32Le data 4
            TxMsgCount = readI32Le data 8
            DropCount = readI32Le data 12
            TranscodeLatUs = readI32Le data 16
            ClockSkewUs = readI32Le data 20
        }
        if r.Validate() then Some r else None

type ObservationRecord = {
    WireFrame: byte array
    Positions: int array
    X: float
    Y: float
    Z: float
    W: float
}

let sampleObservation () : ObservationRecord = {
    WireFrame = UwRosV2.PlatformObservation.sampleFrame
    Positions = [| 4; 12; 20; 28 |]
    X = 0.5
    Y = -0.5
    Z = 0.5
    W = 0.5
}

let decodeObservation (data: byte array) : ObservationRecord option =
    if isNull data then None else
    let data = Array.copy data
    match UwRosV2.PlatformObservation.projectAt data data.Length 3 0 0 with
    | None -> None
    | Some (b_x, at_x) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 3 1 0 with
    | None -> None
    | Some (b_y, at_y) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 3 2 0 with
    | None -> None
    | Some (b_z, at_z) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 3 3 0 with
    | None -> None
    | Some (b_w, at_w) ->
    Some {
        WireFrame = data
        Positions = [| at_x; at_y; at_z; at_w |]
        X = BitConverter.ToDouble(BitConverter.GetBytes(b_x), 0)
        Y = BitConverter.ToDouble(BitConverter.GetBytes(b_y), 0)
        Z = BitConverter.ToDouble(BitConverter.GetBytes(b_z), 0)
        W = BitConverter.ToDouble(BitConverter.GetBytes(b_w), 0)
    }

let encodeObservation (recVal: ObservationRecord) (dst: byte array) : int =
    let baseFrame = recVal.WireFrame
    if isNull dst || dst.Length < baseFrame.Length then -1 else
    Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length)
    let at0 = recVal.Positions.[0]
    let fb_x = BitConverter.GetBytes(recVal.X)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_x)
    Array.Copy(fb_x, 0, dst, at0, 8)
    if baseFrame.Length <> 32 && baseFrame.[1] = 0uy then Array.Reverse(dst, at0, 8)
    let at1 = recVal.Positions.[1]
    let fb_y = BitConverter.GetBytes(recVal.Y)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_y)
    Array.Copy(fb_y, 0, dst, at1, 8)
    if baseFrame.Length <> 32 && baseFrame.[1] = 0uy then Array.Reverse(dst, at1, 8)
    let at2 = recVal.Positions.[2]
    let fb_z = BitConverter.GetBytes(recVal.Z)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_z)
    Array.Copy(fb_z, 0, dst, at2, 8)
    if baseFrame.Length <> 32 && baseFrame.[1] = 0uy then Array.Reverse(dst, at2, 8)
    let at3 = recVal.Positions.[3]
    let fb_w = BitConverter.GetBytes(recVal.W)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_w)
    Array.Copy(fb_w, 0, dst, at3, 8)
    if baseFrame.Length <> 32 && baseFrame.[1] = 0uy then Array.Reverse(dst, at3, 8)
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

type RosBridgeLifecycleClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.ConfigureBridgeDirection(cmd: RosBridgeRouteModeCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type RosTf2TransformClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.BroadcastTransformQuaternion(cmd: RosTf2TransformFrameCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type RosRelayChannelClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.TranscodeAndRelayTopic(cmd: RosRelayTopicCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type RosBridgeTelemetryClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.DecodeBridgeHealth(cmd: RosBridgeTelemetry, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitFeedbackSeq(seq, wire, dst)

let mujocoSubmitBytes = 288
let mujocoResultBytes = 40
let mujocoStatusOutOfRange = 13UL
let mujocoNq = 7
let mujocoNv = 7
let mujocoNu = 7
let mujocoDirectSteps = 128
let private nativeMethodChunks : string array = [|
    ",BridgeFactory::create_bridge,BridgeFactory::convert_ros1_to_ros2,BridgeFactory::convert_ros2_to_ros1,TransformBroadcaster::sendTransform,StaticTransformBroadcaster::sendTransform,BufferCore::lookupTransform,Quaternion::normalize,Quaternion::toMatrix,Header::stampNow,Header::setFrameId,Odometry::getPose,BridgeStats::getDroppedCount,BufferCore::canTransform,TransformBroadcaster::sendTransforms,Quaternion::fromRPY,BridgeFactory::destroy_bridge,"
|]
let private nativeGroupChunks : string array = [|
    ",geometry_msgs,tf2_msgs,sensor_msgs,ros1_bridge,"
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
