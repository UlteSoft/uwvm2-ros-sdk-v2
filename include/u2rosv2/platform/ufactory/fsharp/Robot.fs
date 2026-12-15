module UwRosV2.PlatformRobot
open System
open System.Runtime.InteropServices

let extensionModule = "uwvm_ros_v2.platform_extension.ufactory.v1"
let defaultVersion = 65536u
let defaultProfileId = 740312003u
let hasProfile = true
let hasRt = false
let bigEndianCdrFlag = 1UL <<< 32
let rmwBufferFlag = 1UL <<< 33
let profileCount = 2
let wireTypeCount = 1
let officialRecordCount = 20
let officialConstantCount = 13
let routeCount = 6
let routeSampleCount = 6
let feedbackRouteCount = 2
let commandRouteCount = 4
let rtOpCount = 0
let nativeMethodCount = 16
let PROFILE_XARM_ROS2_2_0_0 = 2924500240u
let PROFILE_XARM_ROS_1_0_0 = 740312003u
let WIRE_TYPE_XARM_MSGS_IOSTATE = 1u
let CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_POS_TRAJ = 0
let CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_SERVO_J = 1
let CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_TEACH_J = 2
let CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_CART_VEL = 5
let CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_SPORT = 1
let CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_READY = 2
let CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_STOP = 4
let CONST_XARM_MSGS_MSG_IOSTATE_DIGITAL_PORT_COUNT = 8
let CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_PAUSE = 3
let CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_SYS_ERROR = 5
let CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_CART_LINEAR = 4
let CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_JOG = 6
let CONST_XARM_MSGS_MSG_IOSTATE_CGPIO_INPUT_COUNT = 16

let private officialRecordChunk (idx: int) : string =
    match idx with
    | 0 -> ",xarm_msgs/IOState,xarm_msgs/msg/IOState,xarm_msgs/msg/RobotMsg,xarm_msgs/msg/CIOState,xarm_msgs/msg/MoveVelocity,xarm_msgs/srv/MoveJoint_Request,xarm_msgs/srv/MoveJoint_Response,xarm_msgs/srv/MoveCartesian_Request,xarm_msgs/srv/MoveCartesian_Response,xarm_msgs/srv/SetInt16_Request,xarm_msgs/srv/SetInt16_Response,xarm_msgs/srv/GripperMove_Request,xarm_msgs/srv/GripperMove_Response,xarm_msgs/srv/SetDigitalIO_Request,xarm_msgs/srv/SetDigitalIO_Response,xarm_msgs/msg/FtcSnapshot,xarm_msgs/srv/SetFloat32_Request,xarm_msgs/srv/SetFloat32_Response,xarm_msgs/srv/Call_Request,xarm_msgs/srv/Call_Response,"
    | _ -> ""

let private routeChunk (idx: int) : string =
    match idx with
    | 0 -> ",/ufactory/read,/ufactory/read,/ufactory/call,/ufactory/publish,/ufactory/call,/ufactory/publish,"
    | _ -> ""

let private feedbackRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/ufactory/read,"
    | _ -> ""

let private commandRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/ufactory/call,/ufactory/publish,"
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

[<DllImport("wros_platform", EntryPoint = "wros_plat_ufactory_version")>]
extern uint32 rawVersion()
[<DllImport("wros_platform", EntryPoint = "wros_plat_ufactory_profile")>]
extern uint32 rawProfile()
[<DllImport("wros_platform", EntryPoint = "wros_plat_ufactory_wire_decode")>]
extern uint32 rawDecode(uint64 typeId, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_ufactory_wire_encode")>]
extern uint32 rawEncode(uint64 sel, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_ufactory_feedback_submit")>]
extern uint32 rawFeedbackSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_ufactory_feedback_take")>]
extern uint32 rawFeedbackTake(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_ufactory_command_submit")>]
extern uint32 rawCommandSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_ufactory_command_result")>]
extern uint32 rawCommandResult(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)

let domainDof = 7
let domainControlHz = 250
let XARM_MODE_POS_TRAJ = 0
let XARM_MODE_SERVO_J = 1
let XARM_MODE_JOINT_TEACH = 2
let XARM_MODE_CART_VEL = 5
let XARM_STATE_SPORT = 1
let XARM_STATE_READY = 2
let XARM_STATE_STOP = 4
let XARM_ERR_NONE = 0

let private readI32Le (b: byte array) (off: int) : int =
    int ((uint32 b.[off]) ||| ((uint32 b.[off + 1]) <<< 8) ||| ((uint32 b.[off + 2]) <<< 16) ||| ((uint32 b.[off + 3]) <<< 24))
let private writeI32Le (b: byte array) (off: int) (v: int) : unit =
    let u = uint32 v
    b.[off] <- byte (u &&& 0xffu); b.[off + 1] <- byte ((u >>> 8) &&& 0xffu)
    b.[off + 2] <- byte ((u >>> 16) &&& 0xffu); b.[off + 3] <- byte ((u >>> 24) &&& 0xffu)

type XArmAxisStateModeCmd = {
    MotionEnableBit: int
    CtrlModeCode: int
    RobotStateReq: int
    CleanErrorBit: int
    AxisDofCnt: int
} with
    member this.Validate() : bool =
        this.MotionEnableBit >= 0 && this.MotionEnableBit <= 1 && this.CtrlModeCode >= 0 && this.CtrlModeCode <= 7 && this.RobotStateReq >= 0 && this.RobotStateReq <= 5 && this.CleanErrorBit >= 0 && this.CleanErrorBit <= 1 && this.AxisDofCnt >= 5 && this.AxisDofCnt <= 7
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464999937
        writeI32Le outBuf 4 this.MotionEnableBit
        writeI32Le outBuf 8 this.CtrlModeCode
        writeI32Le outBuf 12 this.RobotStateReq
        writeI32Le outBuf 16 this.CleanErrorBit
        writeI32Le outBuf 20 this.AxisDofCnt
        24
    static member Sample() : XArmAxisStateModeCmd = {
        MotionEnableBit = 1
        CtrlModeCode = 1
        RobotStateReq = 0
        CleanErrorBit = 1
        AxisDofCnt = 7
    }
    static member Decode(data: byte array) : XArmAxisStateModeCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464999937 then None else
        let r = {
            MotionEnableBit = readI32Le data 4
            CtrlModeCode = readI32Le data 8
            RobotStateReq = readI32Le data 12
            CleanErrorBit = readI32Le data 16
            AxisDofCnt = readI32Le data 20
        }
        if r.Validate() then Some r else None

type XArmServoJointCmd = {
    ServoStreamBit: int
    AxisIndex: int
    AngleMdeg: int
    SpeedMdegS: int
    AccMdegS2: int
} with
    member this.Validate() : bool =
        this.ServoStreamBit >= 0 && this.ServoStreamBit <= 1 && this.AxisIndex >= 0 && this.AxisIndex <= 6 && this.AngleMdeg >= -360000 && this.AngleMdeg <= 360000 && this.SpeedMdegS >= 100 && this.SpeedMdegS <= 180000 && this.AccMdegS2 >= 100 && this.AccMdegS2 <= 500000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464999938
        writeI32Le outBuf 4 this.ServoStreamBit
        writeI32Le outBuf 8 this.AxisIndex
        writeI32Le outBuf 12 this.AngleMdeg
        writeI32Le outBuf 16 this.SpeedMdegS
        writeI32Le outBuf 20 this.AccMdegS2
        24
    static member Sample() : XArmServoJointCmd = {
        ServoStreamBit = 1
        AxisIndex = 2
        AngleMdeg = 45000
        SpeedMdegS = 30000
        AccMdegS2 = 60000
    }
    static member Decode(data: byte array) : XArmServoJointCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464999938 then None else
        let r = {
            ServoStreamBit = readI32Le data 4
            AxisIndex = readI32Le data 8
            AngleMdeg = readI32Le data 12
            SpeedMdegS = readI32Le data 16
            AccMdegS2 = readI32Le data 20
        }
        if r.Validate() then Some r else None

type XArmGripperIoCmd = {
    GripperEnableBit: int
    GripperPosTicks: int
    GripperSpeedTicks: int
    TgpioDoMask: int
    CgpioDoMask: int
} with
    member this.Validate() : bool =
        this.GripperEnableBit >= 0 && this.GripperEnableBit <= 1 && this.GripperPosTicks >= 0 && this.GripperPosTicks <= 850 && this.GripperSpeedTicks >= 100 && this.GripperSpeedTicks <= 5000 && this.TgpioDoMask >= 0 && this.TgpioDoMask <= 3 && this.CgpioDoMask >= 0 && this.CgpioDoMask <= 255
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464999939
        writeI32Le outBuf 4 this.GripperEnableBit
        writeI32Le outBuf 8 this.GripperPosTicks
        writeI32Le outBuf 12 this.GripperSpeedTicks
        writeI32Le outBuf 16 this.TgpioDoMask
        writeI32Le outBuf 20 this.CgpioDoMask
        24
    static member Sample() : XArmGripperIoCmd = {
        GripperEnableBit = 1
        GripperPosTicks = 450
        GripperSpeedTicks = 1500
        TgpioDoMask = 1
        CgpioDoMask = 2
    }
    static member Decode(data: byte array) : XArmGripperIoCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464999939 then None else
        let r = {
            GripperEnableBit = readI32Le data 4
            GripperPosTicks = readI32Le data 8
            GripperSpeedTicks = readI32Le data 12
            TgpioDoMask = readI32Le data 16
            CgpioDoMask = readI32Le data 20
        }
        if r.Validate() then Some r else None

type XArmRealtimeTelemetry = {
    ErrCode: int
    WarnCode: int
    DigitalIoWord: int
    MeasQMdeg: int
    CollisionSens: int
} with
    member this.Validate() : bool =
        this.ErrCode >= 0 && this.ErrCode <= 255 && this.WarnCode >= 0 && this.WarnCode <= 255 && this.DigitalIoWord >= 0 && this.DigitalIoWord <= 65535 && this.MeasQMdeg >= -360000 && this.MeasQMdeg <= 360000 && this.CollisionSens >= 0 && this.CollisionSens <= 5
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464999940
        writeI32Le outBuf 4 this.ErrCode
        writeI32Le outBuf 8 this.WarnCode
        writeI32Le outBuf 12 this.DigitalIoWord
        writeI32Le outBuf 16 this.MeasQMdeg
        writeI32Le outBuf 20 this.CollisionSens
        24
    static member Sample() : XArmRealtimeTelemetry = {
        ErrCode = 0
        WarnCode = 0
        DigitalIoWord = 1
        MeasQMdeg = 44990
        CollisionSens = 3
    }
    static member Decode(data: byte array) : XArmRealtimeTelemetry option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464999940 then None else
        let r = {
            ErrCode = readI32Le data 4
            WarnCode = readI32Le data 8
            DigitalIoWord = readI32Le data 12
            MeasQMdeg = readI32Le data 16
            CollisionSens = readI32Le data 20
        }
        if r.Validate() then Some r else None

type ObservationRecord = {
    WireFrame: byte array
    Positions: int array
    Digital1: int32
    Digital2: int32
    Analog1: float32
    Analog2: float32
}

let sampleObservation () : ObservationRecord = {
    WireFrame = UwRosV2.PlatformObservation.sampleFrame
    Positions = [| 0; 4; 8; 12 |]
    Digital1 = int32 (1)
    Digital2 = int32 (0)
    Analog1 = 1.25f
    Analog2 = 3.5f
}

let decodeObservation (data: byte array) : ObservationRecord option =
    if isNull data then None else
    let data = Array.copy data
    match UwRosV2.PlatformObservation.projectAt data data.Length 0 0 0 with
    | None -> None
    | Some (b_digital_1, at_digital_1) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 0 1 0 with
    | None -> None
    | Some (b_digital_2, at_digital_2) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 0 2 0 with
    | None -> None
    | Some (b_analog_1, at_analog_1) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 0 3 0 with
    | None -> None
    | Some (b_analog_2, at_analog_2) ->
    Some {
        WireFrame = data
        Positions = [| at_digital_1; at_digital_2; at_analog_1; at_analog_2 |]
        Digital1 = BitConverter.ToInt32(BitConverter.GetBytes(b_digital_1), 0)
        Digital2 = BitConverter.ToInt32(BitConverter.GetBytes(b_digital_2), 0)
        Analog1 = BitConverter.ToSingle(BitConverter.GetBytes(b_analog_1), 0)
        Analog2 = BitConverter.ToSingle(BitConverter.GetBytes(b_analog_2), 0)
    }

let encodeObservation (recVal: ObservationRecord) (dst: byte array) : int =
    let baseFrame = recVal.WireFrame
    if isNull dst || dst.Length < baseFrame.Length then -1 else
    Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length)
    let at0 = recVal.Positions.[0]
    let fb_digital_1 = BitConverter.GetBytes(recVal.Digital1)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_digital_1)
    Array.Copy(fb_digital_1, 0, dst, at0, 4)
    let at1 = recVal.Positions.[1]
    let fb_digital_2 = BitConverter.GetBytes(recVal.Digital2)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_digital_2)
    Array.Copy(fb_digital_2, 0, dst, at1, 4)
    let at2 = recVal.Positions.[2]
    let fb_analog_1 = BitConverter.GetBytes(recVal.Analog1)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_analog_1)
    Array.Copy(fb_analog_1, 0, dst, at2, 4)
    let at3 = recVal.Positions.[3]
    let fb_analog_2 = BitConverter.GetBytes(recVal.Analog2)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_analog_2)
    Array.Copy(fb_analog_2, 0, dst, at3, 4)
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

type XArmMotionStateClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.EnableAndConfigureMode(cmd: XArmAxisStateModeCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type XArmServoMotionClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.SendServoJointSetpoint(cmd: XArmServoJointCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type XArmGripperCioClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.ControlGripperAndGpio(cmd: XArmGripperIoCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type XArmRealtimeTelemetryClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.DecodeIoAndErrorState(cmd: XArmRealtimeTelemetry, dst: byte array) : (uint32 * int) =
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
    ",XArmAPI::motion_enable,XArmAPI::set_mode,XArmAPI::set_state,XArmAPI::clean_error,XArmAPI::clean_warn,XArmAPI::set_servo_angle,XArmAPI::set_servo_angle_j,XArmAPI::set_position,XArmAPI::set_servo_cartesian,XArmAPI::set_gripper_enable,XArmAPI::set_gripper_position,XArmAPI::set_tgpio_digital,XArmAPI::set_cgpio_digital,XArmAPI::get_state,XArmAPI::get_err_warn_code,XArmAPI::emergency_stop,"
|]
let private nativeGroupChunks : string array = [|
    ",xarm_msgs,xarm_api,XArmAPI,"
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
