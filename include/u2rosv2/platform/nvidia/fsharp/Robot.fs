module UwRosV2.PlatformRobot
open System
open System.Runtime.InteropServices

let extensionModule = "uwvm_ros_v2.platform_extension.nvidia.v1"
let defaultVersion = 196864u
let defaultProfileId = 4155559655u
let hasProfile = true
let hasRt = false
let bigEndianCdrFlag = 1UL <<< 32
let rmwBufferFlag = 1UL <<< 33
let profileCount = 1
let wireTypeCount = 1
let officialRecordCount = 19
let officialConstantCount = 13
let routeCount = 3
let routeSampleCount = 3
let feedbackRouteCount = 1
let commandRouteCount = 2
let rtOpCount = 0
let nativeMethodCount = 16
let PROFILE_ISAAC_NOVA_3_1_0 = 4155559655u
let WIRE_TYPE_ISAAC_ROS_NOVA_INTERFACES_ENCODERTICKS = 1u
let CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_CORRELATEDTIMESTAMP_SYNC_PTP_LOCKED = 1
let CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_CORRELATEDTIMESTAMP_SYNC_PHC_READY = 2
let CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_ENCODERTICKS_WHEEL_LEFT = 0
let CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_ENCODERTICKS_WHEEL_RIGHT = 1
let CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_NOVADIAGNOSTICS_ORIN_NOMINAL = 0
let CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_NOVADIAGNOSTICS_ORIN_THERMAL_WARN = 1
let CONST_NAV2_CONTROLLER_NAV_CMD_AUTONOMOUS = 2
let CONST_ISAAC_ROS_SEGWAY_RMP_RMP_ENABLE_MOTORS = 1
let CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_NOVADIAGNOSTICS_ORIN_THERMAL_CRIT = 2
let CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_CORRELATEDTIMESTAMP_SYNC_HOLDOVER = 3
let CONST_ISAAC_ROS_SEGWAY_RMP_RMP_DISABLE_MOTORS = 0
let CONST_NAV2_CONTROLLER_NAV_CMD_TELEOP = 1
let CONST_ISAAC_ROS_NOVA_NOVA_CARTER_DOF = 2

let private officialRecordChunk (idx: int) : string =
    match idx with
    | 0 -> ",isaac_ros_nova_interfaces/EncoderTicks,isaac_ros_nova_interfaces/msg/EncoderTicks,isaac_ros_nova_interfaces/msg/CorrelatedTimestamp,isaac_ros_nova_interfaces/msg/NovaDiagnostics,sensor_msgs/msg/JointState,sensor_msgs/msg/Imu,sensor_msgs/msg/BatteryState,nav_msgs/msg/Odometry,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistStamped,diagnostic_msgs/msg/DiagnosticArray,std_srvs/srv/SetBool_Request,std_srvs/srv/SetBool_Response,isaac_ros_nova_interfaces/msg/NovaStatus,isaac_ros_segway_rmp/msg/SegwayStatus,isaac_ros_segway_rmp/srv/ResetIntegrator_Request,isaac_ros_segway_rmp/srv/ResetIntegrator_Response,sensor_msgs/msg/LaserScan,nav_msgs/msg/Path,"
    | _ -> ""

let private routeChunk (idx: int) : string =
    match idx with
    | 0 -> ",/nvidia/read,/nvidia/call,/nvidia/publish,"
    | _ -> ""

let private feedbackRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/nvidia/read,"
    | _ -> ""

let private commandRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/nvidia/call,/nvidia/publish,"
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

[<DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_version")>]
extern uint32 rawVersion()
[<DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_profile")>]
extern uint32 rawProfile()
[<DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_wire_decode")>]
extern uint32 rawDecode(uint64 typeId, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_wire_encode")>]
extern uint32 rawEncode(uint64 sel, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_feedback_submit")>]
extern uint32 rawFeedbackSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_feedback_take")>]
extern uint32 rawFeedbackTake(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_command_submit")>]
extern uint32 rawCommandSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_command_result")>]
extern uint32 rawCommandResult(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)

let domainDof = 4
let domainControlHz = 100
let NOVA_STATE_UNCONFIGURED = 1
let NOVA_STATE_ACTIVE = 3
let NOVA_NAV_TELEOP = 1
let NOVA_NAV_AUTONOMOUS = 2
let NOVA_HAWK_SYNC_ON = 1
let NOVA_LIDAR_XT32 = 2
let NOVA_CORRELATE_OK = 0
let NOVA_FAULT_NONE = 0

let private readI32Le (b: byte array) (off: int) : int =
    int ((uint32 b.[off]) ||| ((uint32 b.[off + 1]) <<< 8) ||| ((uint32 b.[off + 2]) <<< 16) ||| ((uint32 b.[off + 3]) <<< 24))
let private writeI32Le (b: byte array) (off: int) (v: int) : unit =
    let u = uint32 v
    b.[off] <- byte (u &&& 0xffu); b.[off + 1] <- byte ((u >>> 8) &&& 0xffu)
    b.[off + 2] <- byte ((u >>> 16) &&& 0xffu); b.[off + 3] <- byte ((u >>> 24) &&& 0xffu)

type NovaLifecycleModeCmd = {
    LifecycleReqCode: int
    NavModeCode: int
    RmpDriveEnable: int
    SensorRigMask: int
    WatchdogMs: int
} with
    member this.Validate() : bool =
        this.LifecycleReqCode >= 1 && this.LifecycleReqCode <= 4 && this.NavModeCode >= 0 && this.NavModeCode <= 3 && this.RmpDriveEnable >= 0 && this.RmpDriveEnable <= 1 && this.SensorRigMask >= 0 && this.SensorRigMask <= 63 && this.WatchdogMs >= 20 && this.WatchdogMs <= 5000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464996865
        writeI32Le outBuf 4 this.LifecycleReqCode
        writeI32Le outBuf 8 this.NavModeCode
        writeI32Le outBuf 12 this.RmpDriveEnable
        writeI32Le outBuf 16 this.SensorRigMask
        writeI32Le outBuf 20 this.WatchdogMs
        24
    static member Sample() : NovaLifecycleModeCmd = {
        LifecycleReqCode = 3
        NavModeCode = 2
        RmpDriveEnable = 1
        SensorRigMask = 15
        WatchdogMs = 200
    }
    static member Decode(data: byte array) : NovaLifecycleModeCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464996865 then None else
        let r = {
            LifecycleReqCode = readI32Le data 4
            NavModeCode = readI32Le data 8
            RmpDriveEnable = readI32Le data 12
            SensorRigMask = readI32Le data 16
            WatchdogMs = readI32Le data 20
        }
        if r.Validate() then Some r else None

type NovaChassisNavCmd = {
    CmdPriorityCode: int
    VxMmS: int
    VyMmS: int
    WzMradS: int
    WheelLimitRpm: int
} with
    member this.Validate() : bool =
        this.CmdPriorityCode >= 0 && this.CmdPriorityCode <= 4 && this.VxMmS >= -2000 && this.VxMmS <= 2000 && this.VyMmS >= -500 && this.VyMmS <= 500 && this.WzMradS >= -2500 && this.WzMradS <= 2500 && this.WheelLimitRpm >= 10 && this.WheelLimitRpm <= 400
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464996866
        writeI32Le outBuf 4 this.CmdPriorityCode
        writeI32Le outBuf 8 this.VxMmS
        writeI32Le outBuf 12 this.VyMmS
        writeI32Le outBuf 16 this.WzMradS
        writeI32Le outBuf 20 this.WheelLimitRpm
        24
    static member Sample() : NovaChassisNavCmd = {
        CmdPriorityCode = 2
        VxMmS = 1100
        VyMmS = 0
        WzMradS = 350
        WheelLimitRpm = 180
    }
    static member Decode(data: byte array) : NovaChassisNavCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464996866 then None else
        let r = {
            CmdPriorityCode = readI32Le data 4
            VxMmS = readI32Le data 8
            VyMmS = readI32Le data 12
            WzMradS = readI32Le data 16
            WheelLimitRpm = readI32Le data 20
        }
        if r.Validate() then Some r else None

type NovaSensorSyncCmd = {
    SyncEnableBit: int
    HawkFpsHz: int
    LidarHz: int
    PtpOffsetUs: int
    ExposureUs: int
} with
    member this.Validate() : bool =
        this.SyncEnableBit >= 0 && this.SyncEnableBit <= 1 && this.HawkFpsHz >= 10 && this.HawkFpsHz <= 60 && this.LidarHz >= 5 && this.LidarHz <= 20 && this.PtpOffsetUs >= -1000 && this.PtpOffsetUs <= 1000 && this.ExposureUs >= 100 && this.ExposureUs <= 30000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464996867
        writeI32Le outBuf 4 this.SyncEnableBit
        writeI32Le outBuf 8 this.HawkFpsHz
        writeI32Le outBuf 12 this.LidarHz
        writeI32Le outBuf 16 this.PtpOffsetUs
        writeI32Le outBuf 20 this.ExposureUs
        24
    static member Sample() : NovaSensorSyncCmd = {
        SyncEnableBit = 1
        HawkFpsHz = 30
        LidarHz = 10
        PtpOffsetUs = 12
        ExposureUs = 8500
    }
    static member Decode(data: byte array) : NovaSensorSyncCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464996867 then None else
        let r = {
            SyncEnableBit = readI32Le data 4
            HawkFpsHz = readI32Le data 8
            LidarHz = readI32Le data 12
            PtpOffsetUs = readI32Le data 16
            ExposureUs = readI32Le data 20
        }
        if r.Validate() then Some r else None

type NovaHealthTelemetry = {
    PlatformStateCode: int
    LeftTicksDelta: int
    RightTicksDelta: int
    CorrelateErrUs: int
    OrinTempMc: int
} with
    member this.Validate() : bool =
        this.PlatformStateCode >= 1 && this.PlatformStateCode <= 4 && this.LeftTicksDelta >= -100000 && this.LeftTicksDelta <= 100000 && this.RightTicksDelta >= -100000 && this.RightTicksDelta <= 100000 && this.CorrelateErrUs >= 0 && this.CorrelateErrUs <= 5000 && this.OrinTempMc >= 0 && this.OrinTempMc <= 95000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464996868
        writeI32Le outBuf 4 this.PlatformStateCode
        writeI32Le outBuf 8 this.LeftTicksDelta
        writeI32Le outBuf 12 this.RightTicksDelta
        writeI32Le outBuf 16 this.CorrelateErrUs
        writeI32Le outBuf 20 this.OrinTempMc
        24
    static member Sample() : NovaHealthTelemetry = {
        PlatformStateCode = 3
        LeftTicksDelta = 2048
        RightTicksDelta = 2052
        CorrelateErrUs = 45
        OrinTempMc = 54200
    }
    static member Decode(data: byte array) : NovaHealthTelemetry option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464996868 then None else
        let r = {
            PlatformStateCode = readI32Le data 4
            LeftTicksDelta = readI32Le data 8
            RightTicksDelta = readI32Le data 12
            CorrelateErrUs = readI32Le data 16
            OrinTempMc = readI32Le data 20
        }
        if r.Validate() then Some r else None

type ObservationRecord = {
    WireFrame: byte array
    Positions: int array
    LeftTicks: uint32
    RightTicks: uint32
    EncoderTimestamp: uint64
}

let sampleObservation () : ObservationRecord = {
    WireFrame = UwRosV2.PlatformObservation.sampleFrame
    Positions = [| 24; 28; 36 |]
    LeftTicks = 305419896u
    RightTicks = 7654321u
    EncoderTimestamp = 4294967301UL
}

let decodeObservation (data: byte array) : ObservationRecord option =
    if isNull data then None else
    let data = Array.copy data
    match UwRosV2.PlatformObservation.projectAt data data.Length 1 3 0 with
    | None -> None
    | Some (b_left_ticks, at_left_ticks) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 1 4 0 with
    | None -> None
    | Some (b_right_ticks, at_right_ticks) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 1 5 0 with
    | None -> None
    | Some (b_encoder_timestamp, at_encoder_timestamp) ->
    Some {
        WireFrame = data
        Positions = [| at_left_ticks; at_right_ticks; at_encoder_timestamp |]
        LeftTicks = BitConverter.ToUInt32(BitConverter.GetBytes(b_left_ticks), 0)
        RightTicks = BitConverter.ToUInt32(BitConverter.GetBytes(b_right_ticks), 0)
        EncoderTimestamp = b_encoder_timestamp
    }

let encodeObservation (recVal: ObservationRecord) (dst: byte array) : int =
    let baseFrame = recVal.WireFrame
    if isNull dst || dst.Length < baseFrame.Length then -1 else
    Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length)
    let at0 = recVal.Positions.[0]
    let fb_left_ticks = BitConverter.GetBytes(recVal.LeftTicks)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_left_ticks)
    Array.Copy(fb_left_ticks, 0, dst, at0, 4)
    if baseFrame.[1] = 0uy then Array.Reverse(dst, at0, 4)
    let at1 = recVal.Positions.[1]
    let fb_right_ticks = BitConverter.GetBytes(recVal.RightTicks)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_right_ticks)
    Array.Copy(fb_right_ticks, 0, dst, at1, 4)
    if baseFrame.[1] = 0uy then Array.Reverse(dst, at1, 4)
    let at2 = recVal.Positions.[2]
    let fb_encoder_timestamp = BitConverter.GetBytes(recVal.EncoderTimestamp)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_encoder_timestamp)
    Array.Copy(fb_encoder_timestamp, 0, dst, at2, 8)
    if baseFrame.[1] = 0uy then Array.Reverse(dst, at2, 8)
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

type NovaSystemLifecycleClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.ActivateNovaManager(cmd: NovaLifecycleModeCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type NovaOdometryNavClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.SendCarterTwistCommand(cmd: NovaChassisNavCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type NovaHawkSensorSyncClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.ConfigureHawkPtpSync(cmd: NovaSensorSyncCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type NovaHealthTelemetryClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.DecodeEncoderTicks(cmd: NovaHealthTelemetry, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitFeedbackSeq(seq, wire, dst)

let mujocoSubmitBytes = 288
let mujocoResultBytes = 40
let mujocoStatusOutOfRange = 13UL
let mujocoNq = 15
let mujocoNv = 14
let mujocoNu = 8
let mujocoDirectSteps = 128
let private nativeMethodChunks : string array = [|
    ",NovaNode::OnConfigure,NovaNode::OnActivate,CorrelatedTimestampDriver::Publish,EncoderTicksNode::PublishTicks,HawkDriverNode::StartStream,LidarDriverNode::StartScan,SegwayRmpNode::SendCmdVel,SegwayRmpNode::GetOdometry,SegwayRmpNode::GetBatteryState,NovaPreflightChecker::RunAll,NovaDiagAggregator::Collect,PtpClockSync::CheckOffset,NovaNode::OnDeactivate,SegwayRmpNode::ResetOdometry,CorrelatedTimestampDriver::Sync,PtpClockSync::GetClockState,"
|]
let private nativeGroupChunks : string array = [|
    ",isaac_ros_nova_interfaces,isaac_ros_nova,isaac_ros_segway_rmp,"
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
