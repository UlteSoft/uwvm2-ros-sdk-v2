module UwRosV2.PlatformRobot
open System
open System.Runtime.InteropServices

let extensionModule = "uwvm_ros_v2.platform_extension.yaskawa.v1"
let defaultVersion = 512u
let defaultProfileId = 2733954916u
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
let PROFILE_MOTOROS2_0_2_0 = 2733954916u
let WIRE_TYPE_MOTOROS2_INTERFACES_ERRORINFO = 1u
let CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_READY = 0
let CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_UNSPECIFIED = 1
let CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_ALARM = 2
let CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_HOLD = 4
let CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_SUCCESS = 0
let CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_BUSY = 1
let CONST_MOTOROS2_INTERFACES_MSG_ERRORINFO_ERR_NOT_IN_REMOTE = 1027
let CONST_MOTOROS2_INTERFACES_SRV_STARTTRAJMODE_RESULT_OK = 0
let CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_ESTOP = 8
let CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_SERVO_OFF = 16
let CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_INVALID_DATA = 2
let CONST_MOTOROS2_INTERFACES_MSG_ERRORINFO_ERR_INVALID_FRAME = 1028
let CONST_MOTOROS2_INTERFACES_SRV_STARTTRAJMODE_RESULT_NOT_READY = 1

let private officialRecordChunk (idx: int) : string =
    match idx with
    | 0 -> ",motoros2_interfaces/ErrorInfo,motoros2_interfaces/msg/ErrorInfo,motoros2_interfaces/msg/MotionReady,motoros2_interfaces/msg/QueueResultEnum,motoros2_interfaces/srv/StartTrajMode_Request,motoros2_interfaces/srv/StartTrajMode_Response,motoros2_interfaces/srv/StopTrajMode_Request,motoros2_interfaces/srv/StopTrajMode_Response,motoros2_interfaces/srv/ReadSingleIO_Request,motoros2_interfaces/srv/ReadSingleIO_Response,motoros2_interfaces/srv/WriteSingleIO_Request,motoros2_interfaces/srv/WriteSingleIO_Response,motoros2_interfaces/srv/ResetError_Request,motoros2_interfaces/srv/ResetError_Response,motoros2_interfaces/msg/LogItem,motoros2_interfaces/srv/StartPointQueueMode_Request,motoros2_interfaces/srv/StartPointQueueMode_Response,motoros2_interfaces/srv/SelectTool_Request,motoros2_interfaces/srv/SelectTool_Response,"
    | _ -> ""

let private routeChunk (idx: int) : string =
    match idx with
    | 0 -> ",/yaskawa/read,/yaskawa/publish,/yaskawa/call,"
    | _ -> ""

let private feedbackRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/yaskawa/read,"
    | _ -> ""

let private commandRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/yaskawa/publish,/yaskawa/call,"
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

[<DllImport("wros_platform", EntryPoint = "wros_plat_yaskawa_version")>]
extern uint32 rawVersion()
[<DllImport("wros_platform", EntryPoint = "wros_plat_yaskawa_profile")>]
extern uint32 rawProfile()
[<DllImport("wros_platform", EntryPoint = "wros_plat_yaskawa_wire_decode")>]
extern uint32 rawDecode(uint64 typeId, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_yaskawa_wire_encode")>]
extern uint32 rawEncode(uint64 sel, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_yaskawa_feedback_submit")>]
extern uint32 rawFeedbackSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_yaskawa_feedback_take")>]
extern uint32 rawFeedbackTake(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_yaskawa_command_submit")>]
extern uint32 rawCommandSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_yaskawa_command_result")>]
extern uint32 rawCommandResult(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)

let domainDof = 6
let domainControlHz = 250
let MOTOROS2_READY_CODE = 0
let MOTOROS2_SERVOS_ON = 1
let MOTOROS2_TRAJ_ACTIVE = 1
let MOTOROS2_TRAJ_ABORT = 2
let MOTOROS2_ERR_NOT_READY = 1027
let MOTOROS2_IO_INPUT = 0
let MOTOROS2_IO_OUTPUT = 1
let MOTOROS2_GROUP_R1 = 0

let private readI32Le (b: byte array) (off: int) : int =
    int ((uint32 b.[off]) ||| ((uint32 b.[off + 1]) <<< 8) ||| ((uint32 b.[off + 2]) <<< 16) ||| ((uint32 b.[off + 3]) <<< 24))
let private writeI32Le (b: byte array) (off: int) (v: int) : unit =
    let u = uint32 v
    b.[off] <- byte (u &&& 0xffu); b.[off + 1] <- byte ((u >>> 8) &&& 0xffu)
    b.[off + 2] <- byte ((u >>> 16) &&& 0xffu); b.[off + 3] <- byte ((u >>> 24) &&& 0xffu)

type MotoRos2TrajModeCmd = {
    TrajModeOp: int
    ServoEnableBit: int
    MotionGroupIdx: int
    ClearAlarmBit: int
    WatchdogMs: int
} with
    member this.Validate() : bool =
        this.TrajModeOp >= 0 && this.TrajModeOp <= 3 && this.ServoEnableBit >= 0 && this.ServoEnableBit <= 1 && this.MotionGroupIdx >= 0 && this.MotionGroupIdx <= 3 && this.ClearAlarmBit >= 0 && this.ClearAlarmBit <= 1 && this.WatchdogMs >= 10 && this.WatchdogMs <= 5000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1465000961
        writeI32Le outBuf 4 this.TrajModeOp
        writeI32Le outBuf 8 this.ServoEnableBit
        writeI32Le outBuf 12 this.MotionGroupIdx
        writeI32Le outBuf 16 this.ClearAlarmBit
        writeI32Le outBuf 20 this.WatchdogMs
        24
    static member Sample() : MotoRos2TrajModeCmd = {
        TrajModeOp = 1
        ServoEnableBit = 1
        MotionGroupIdx = 0
        ClearAlarmBit = 1
        WatchdogMs = 100
    }
    static member Decode(data: byte array) : MotoRos2TrajModeCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1465000961 then None else
        let r = {
            TrajModeOp = readI32Le data 4
            ServoEnableBit = readI32Le data 8
            MotionGroupIdx = readI32Le data 12
            ClearAlarmBit = readI32Le data 16
            WatchdogMs = readI32Le data 20
        }
        if r.Validate() then Some r else None

type MotoRos2JointTrajPtCmd = {
    GroupIdx: int
    JointIdx: int
    PosMrad: int
    VelMradS: int
    TimeFromStartMs: int
} with
    member this.Validate() : bool =
        this.GroupIdx >= 0 && this.GroupIdx <= 3 && this.JointIdx >= 0 && this.JointIdx <= 5 && this.PosMrad >= -3142 && this.PosMrad <= 3142 && this.VelMradS >= -4000 && this.VelMradS <= 4000 && this.TimeFromStartMs >= 4 && this.TimeFromStartMs <= 30000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1465000962
        writeI32Le outBuf 4 this.GroupIdx
        writeI32Le outBuf 8 this.JointIdx
        writeI32Le outBuf 12 this.PosMrad
        writeI32Le outBuf 16 this.VelMradS
        writeI32Le outBuf 20 this.TimeFromStartMs
        24
    static member Sample() : MotoRos2JointTrajPtCmd = {
        GroupIdx = 0
        JointIdx = 2
        PosMrad = 523
        VelMradS = 800
        TimeFromStartMs = 40
    }
    static member Decode(data: byte array) : MotoRos2JointTrajPtCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1465000962 then None else
        let r = {
            GroupIdx = readI32Le data 4
            JointIdx = readI32Le data 8
            PosMrad = readI32Le data 12
            VelMradS = readI32Le data 16
            TimeFromStartMs = readI32Le data 20
        }
        if r.Validate() then Some r else None

type MotoRos2SingleIoCmd = {
    IoWriteBit: int
    IoAddress: int
    IoByteVal: int
    GroupIoWidth: int
    RegisterVal: int
} with
    member this.Validate() : bool =
        this.IoWriteBit >= 0 && this.IoWriteBit <= 1 && this.IoAddress >= 1 && this.IoAddress <= 4096 && this.IoByteVal >= 0 && this.IoByteVal <= 255 && this.GroupIoWidth >= 1 && this.GroupIoWidth <= 16 && this.RegisterVal >= 0 && this.RegisterVal <= 65535
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1465000963
        writeI32Le outBuf 4 this.IoWriteBit
        writeI32Le outBuf 8 this.IoAddress
        writeI32Le outBuf 12 this.IoByteVal
        writeI32Le outBuf 16 this.GroupIoWidth
        writeI32Le outBuf 20 this.RegisterVal
        24
    static member Sample() : MotoRos2SingleIoCmd = {
        IoWriteBit = 1
        IoAddress = 1001
        IoByteVal = 1
        GroupIoWidth = 8
        RegisterVal = 42
    }
    static member Decode(data: byte array) : MotoRos2SingleIoCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1465000963 then None else
        let r = {
            IoWriteBit = readI32Le data 4
            IoAddress = readI32Le data 8
            IoByteVal = readI32Le data 12
            GroupIoWidth = readI32Le data 16
            RegisterVal = readI32Le data 20
        }
        if r.Validate() then Some r else None

type MotoRos2ControllerTelemetry = {
    MotionReadyBit: int
    ErrorCode: int
    ServosOnBit: int
    MeasQMrad: int
    TeachPendantMode: int
} with
    member this.Validate() : bool =
        this.MotionReadyBit >= 0 && this.MotionReadyBit <= 1 && this.ErrorCode >= 0 && this.ErrorCode <= 9999 && this.ServosOnBit >= 0 && this.ServosOnBit <= 1 && this.MeasQMrad >= -3142 && this.MeasQMrad <= 3142 && this.TeachPendantMode >= 0 && this.TeachPendantMode <= 2
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1465000964
        writeI32Le outBuf 4 this.MotionReadyBit
        writeI32Le outBuf 8 this.ErrorCode
        writeI32Le outBuf 12 this.ServosOnBit
        writeI32Le outBuf 16 this.MeasQMrad
        writeI32Le outBuf 20 this.TeachPendantMode
        24
    static member Sample() : MotoRos2ControllerTelemetry = {
        MotionReadyBit = 1
        ErrorCode = 1027
        ServosOnBit = 1
        MeasQMrad = 522
        TeachPendantMode = 2
    }
    static member Decode(data: byte array) : MotoRos2ControllerTelemetry option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1465000964 then None else
        let r = {
            MotionReadyBit = readI32Le data 4
            ErrorCode = readI32Le data 8
            ServosOnBit = readI32Le data 12
            MeasQMrad = readI32Le data 16
            TeachPendantMode = readI32Le data 20
        }
        if r.Validate() then Some r else None

type ObservationRecord = {
    WireFrame: byte array
    Positions: int array
    Number: uint32
    SubCode: int32
    DatetimeSec: int32
    DatetimeNanosec: uint32
}

let sampleObservation () : ObservationRecord = {
    WireFrame = UwRosV2.PlatformObservation.sampleFrame
    Positions = [| 4; 20; 24; 28 |]
    Number = 1027u
    SubCode = int32 (-2)
    DatetimeSec = int32 (-1)
    DatetimeNanosec = 1000u
}

let decodeObservation (data: byte array) : ObservationRecord option =
    if isNull data then None else
    let data = Array.copy data
    match UwRosV2.PlatformObservation.projectAt data data.Length 1 0 0 with
    | None -> None
    | Some (b_number, at_number) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 1 2 0 with
    | None -> None
    | Some (b_sub_code, at_sub_code) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 1 3 0 with
    | None -> None
    | Some (b_datetime_sec, at_datetime_sec) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 1 4 0 with
    | None -> None
    | Some (b_datetime_nanosec, at_datetime_nanosec) ->
    Some {
        WireFrame = data
        Positions = [| at_number; at_sub_code; at_datetime_sec; at_datetime_nanosec |]
        Number = BitConverter.ToUInt32(BitConverter.GetBytes(b_number), 0)
        SubCode = BitConverter.ToInt32(BitConverter.GetBytes(b_sub_code), 0)
        DatetimeSec = BitConverter.ToInt32(BitConverter.GetBytes(b_datetime_sec), 0)
        DatetimeNanosec = BitConverter.ToUInt32(BitConverter.GetBytes(b_datetime_nanosec), 0)
    }

let encodeObservation (recVal: ObservationRecord) (dst: byte array) : int =
    let baseFrame = recVal.WireFrame
    if isNull dst || dst.Length < baseFrame.Length then -1 else
    Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length)
    let at0 = recVal.Positions.[0]
    let fb_number = BitConverter.GetBytes(recVal.Number)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_number)
    Array.Copy(fb_number, 0, dst, at0, 4)
    if baseFrame.[1] = 0uy then Array.Reverse(dst, at0, 4)
    let at1 = recVal.Positions.[1]
    let fb_sub_code = BitConverter.GetBytes(recVal.SubCode)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_sub_code)
    Array.Copy(fb_sub_code, 0, dst, at1, 4)
    if baseFrame.[1] = 0uy then Array.Reverse(dst, at1, 4)
    let at2 = recVal.Positions.[2]
    let fb_datetime_sec = BitConverter.GetBytes(recVal.DatetimeSec)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_datetime_sec)
    Array.Copy(fb_datetime_sec, 0, dst, at2, 4)
    if baseFrame.[1] = 0uy then Array.Reverse(dst, at2, 4)
    let at3 = recVal.Positions.[3]
    let fb_datetime_nanosec = BitConverter.GetBytes(recVal.DatetimeNanosec)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_datetime_nanosec)
    Array.Copy(fb_datetime_nanosec, 0, dst, at3, 4)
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

type MotoRos2ServoModeClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.StartTrajectoryMode(cmd: MotoRos2TrajModeCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type MotoRos2TrajQueueClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.SendJointTrajectoryPoint(cmd: MotoRos2JointTrajPtCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type MotoRos2IoRegisterClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.WriteSingleIoAddress(cmd: MotoRos2SingleIoCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type MotoRos2StatusTelemetryClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.DecodeErrorInfoAndStatus(cmd: MotoRos2ControllerTelemetry, dst: byte array) : (uint32 * int) =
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
let mujocoNu = 0
let mujocoDirectSteps = 128
let private nativeMethodChunks : string array = [|
    ",MotoRos2::Init,MotoRos2::StartTrajMode,MotoRos2::StopTrajMode,MotoRos2::ResetError,MotoRos2::StartPointQueueMode,MotoRos2::QueueTrajPoint,MotoRos2::ReadSingleIO,MotoRos2::WriteSingleIO,MotoRos2::ReadGroupIO,MotoRos2::WriteGroupIO,MotoRos2::ReadMRegister,MotoRos2::WriteMRegister,MotoRos2::GetMotionReady,MotoRos2::GetErrorInfo,MotoRos2::SelectTool,MotoRos2::StopPointQueueMode,"
|]
let private nativeGroupChunks : string array = [|
    ",motoros2_interfaces,motoros2_client_interface,"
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
