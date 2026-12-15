module UwRosV2.PlatformRobot
open System
open System.Runtime.InteropServices

let extensionModule = "uwvm_ros_v2.platform_extension.realman.v1"
let defaultVersion = 131584u
let defaultProfileId = 1788676199u
let hasProfile = true
let hasRt = false
let bigEndianCdrFlag = 1UL <<< 32
let rmwBufferFlag = 1UL <<< 33
let profileCount = 1
let wireTypeCount = 1
let officialRecordCount = 18
let officialConstantCount = 13
let routeCount = 3
let routeSampleCount = 3
let feedbackRouteCount = 1
let commandRouteCount = 2
let rtOpCount = 0
let nativeMethodCount = 16
let PROFILE_RM_ROS2_2_2_0 = 1788676199u
let WIRE_TYPE_RM_ROS_INTERFACES_JOINTERRORCODE = 1u
let CONST_RM_ROS_INTERFACES_MSG_JOINTERRORCODE_DOF_RM65 = 6
let CONST_RM_ROS_INTERFACES_MSG_JOINTERRORCODE_DOF_RM75 = 7
let CONST_RM_ROS_INTERFACES_MSG_MOVEJ_MAX_SPEED_PCT = 100
let CONST_RM_ROS_INTERFACES_MSG_GRIPPERPICK_GRIPPER_PICK_FORCE = 350
let CONST_RM_ROS_INTERFACES_MSG_HANDPOSTURE_POSTURE_OPEN = 1
let CONST_RM_ROS_INTERFACES_MSG_HANDPOSTURE_POSTURE_GRASP = 2
let CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_2 = 2
let CONST_RM_ROS_INTERFACES_MSG_STOP_EMERGENCY_HALT = 1
let CONST_RM_ROS_INTERFACES_MSG_MOVEJ_DEFAULT_SPEED_PCT = 20
let CONST_RM_ROS_INTERFACES_MSG_GRIPPERPICK_GRIPPER_DEFAULT_SPEED = 500
let CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_5 = 5
let CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_10 = 10
let CONST_RM_ROS_INTERFACES_MSG_STOP_SOFT_STOP = 0

let private officialRecordChunk (idx: int) : string =
    match idx with
    | 0 -> ",rm_ros_interfaces/Jointerrorcode,rm_ros_interfaces/msg/Jointerrorcode,rm_ros_interfaces/msg/Movej,rm_ros_interfaces/msg/Movel,rm_ros_interfaces/msg/Movec,rm_ros_interfaces/msg/Jointpos,rm_ros_interfaces/msg/Gripperpick,rm_ros_interfaces/msg/Gripperset,rm_ros_interfaces/msg/Handposture,rm_ros_interfaces/msg/Sixforce,rm_ros_interfaces/msg/Armcurrentstate,rm_ros_interfaces/msg/Setrealtimepush,rm_ros_interfaces/msg/Stop,rm_ros_interfaces/msg/Jointspeed,rm_ros_interfaces/msg/Cartepos,rm_ros_interfaces/msg/Liftstate,rm_ros_interfaces/srv/Getarmstate_Request,rm_ros_interfaces/srv/Getarmstate_Response,"
    | _ -> ""

let private routeChunk (idx: int) : string =
    match idx with
    | 0 -> ",/realman/read,/realman/call,/realman/publish,"
    | _ -> ""

let private feedbackRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/realman/read,"
    | _ -> ""

let private commandRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/realman/call,/realman/publish,"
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

[<DllImport("wros_platform", EntryPoint = "wros_plat_realman_version")>]
extern uint32 rawVersion()
[<DllImport("wros_platform", EntryPoint = "wros_plat_realman_profile")>]
extern uint32 rawProfile()
[<DllImport("wros_platform", EntryPoint = "wros_plat_realman_wire_decode")>]
extern uint32 rawDecode(uint64 typeId, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_realman_wire_encode")>]
extern uint32 rawEncode(uint64 sel, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_realman_feedback_submit")>]
extern uint32 rawFeedbackSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_realman_feedback_take")>]
extern uint32 rawFeedbackTake(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_realman_command_submit")>]
extern uint32 rawCommandSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_realman_command_result")>]
extern uint32 rawCommandResult(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)

let domainDof = 7
let domainControlHz = 500
let REALMAN_ARM_DISABLED = 0
let REALMAN_ARM_ENABLED = 1
let REALMAN_MOVE_JOINT = 1
let REALMAN_MOVE_CANFD = 2
let REALMAN_GRIPPER_RELEASE = 0
let REALMAN_GRIPPER_PICK = 1
let REALMAN_COLLISION_STAGE_2 = 2
let REALMAN_ERR_NONE = 0

let private readI32Le (b: byte array) (off: int) : int =
    int ((uint32 b.[off]) ||| ((uint32 b.[off + 1]) <<< 8) ||| ((uint32 b.[off + 2]) <<< 16) ||| ((uint32 b.[off + 3]) <<< 24))
let private writeI32Le (b: byte array) (off: int) (v: int) : unit =
    let u = uint32 v
    b.[off] <- byte (u &&& 0xffu); b.[off + 1] <- byte ((u >>> 8) &&& 0xffu)
    b.[off + 2] <- byte ((u >>> 16) &&& 0xffu); b.[off + 3] <- byte ((u >>> 24) &&& 0xffu)

type RealmanArmEnableCmd = {
    ArmEnableBit: int
    ClearErrBit: int
    CollisionStage: int
    WorkFrameIdx: int
    ToolFrameIdx: int
} with
    member this.Validate() : bool =
        this.ArmEnableBit >= 0 && this.ArmEnableBit <= 1 && this.ClearErrBit >= 0 && this.ClearErrBit <= 1 && this.CollisionStage >= 0 && this.CollisionStage <= 8 && this.WorkFrameIdx >= 0 && this.WorkFrameIdx <= 10 && this.ToolFrameIdx >= 0 && this.ToolFrameIdx <= 10
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464998145
        writeI32Le outBuf 4 this.ArmEnableBit
        writeI32Le outBuf 8 this.ClearErrBit
        writeI32Le outBuf 12 this.CollisionStage
        writeI32Le outBuf 16 this.WorkFrameIdx
        writeI32Le outBuf 20 this.ToolFrameIdx
        24
    static member Sample() : RealmanArmEnableCmd = {
        ArmEnableBit = 1
        ClearErrBit = 1
        CollisionStage = 3
        WorkFrameIdx = 0
        ToolFrameIdx = 1
    }
    static member Decode(data: byte array) : RealmanArmEnableCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464998145 then None else
        let r = {
            ArmEnableBit = readI32Le data 4
            ClearErrBit = readI32Le data 8
            CollisionStage = readI32Le data 12
            WorkFrameIdx = readI32Le data 16
            ToolFrameIdx = readI32Le data 20
        }
        if r.Validate() then Some r else None

type RealmanMoveJServoCmd = {
    CmdKindCode: int
    JointIdx: int
    AngleMdeg: int
    SpeedPct: int
    FollowFlagBit: int
} with
    member this.Validate() : bool =
        this.CmdKindCode >= 1 && this.CmdKindCode <= 3 && this.JointIdx >= 0 && this.JointIdx <= 6 && this.AngleMdeg >= -360000 && this.AngleMdeg <= 360000 && this.SpeedPct >= 1 && this.SpeedPct <= 100 && this.FollowFlagBit >= 0 && this.FollowFlagBit <= 1
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464998146
        writeI32Le outBuf 4 this.CmdKindCode
        writeI32Le outBuf 8 this.JointIdx
        writeI32Le outBuf 12 this.AngleMdeg
        writeI32Le outBuf 16 this.SpeedPct
        writeI32Le outBuf 20 this.FollowFlagBit
        24
    static member Sample() : RealmanMoveJServoCmd = {
        CmdKindCode = 2
        JointIdx = 2
        AngleMdeg = 45000
        SpeedPct = 40
        FollowFlagBit = 1
    }
    static member Decode(data: byte array) : RealmanMoveJServoCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464998146 then None else
        let r = {
            CmdKindCode = readI32Le data 4
            JointIdx = readI32Le data 8
            AngleMdeg = readI32Le data 12
            SpeedPct = readI32Le data 16
            FollowFlagBit = readI32Le data 20
        }
        if r.Validate() then Some r else None

type RealmanForceGripperCmd = {
    EffectorOpCode: int
    GripperSpeedU16: int
    GripperForceU16: int
    ForceZeroBit: int
    HandPostureIdx: int
} with
    member this.Validate() : bool =
        this.EffectorOpCode >= 0 && this.EffectorOpCode <= 3 && this.GripperSpeedU16 >= 1 && this.GripperSpeedU16 <= 1000 && this.GripperForceU16 >= 50 && this.GripperForceU16 <= 1000 && this.ForceZeroBit >= 0 && this.ForceZeroBit <= 1 && this.HandPostureIdx >= 0 && this.HandPostureIdx <= 40
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464998147
        writeI32Le outBuf 4 this.EffectorOpCode
        writeI32Le outBuf 8 this.GripperSpeedU16
        writeI32Le outBuf 12 this.GripperForceU16
        writeI32Le outBuf 16 this.ForceZeroBit
        writeI32Le outBuf 20 this.HandPostureIdx
        24
    static member Sample() : RealmanForceGripperCmd = {
        EffectorOpCode = 1
        GripperSpeedU16 = 500
        GripperForceU16 = 350
        ForceZeroBit = 1
        HandPostureIdx = 2
    }
    static member Decode(data: byte array) : RealmanForceGripperCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464998147 then None else
        let r = {
            EffectorOpCode = readI32Le data 4
            GripperSpeedU16 = readI32Le data 8
            GripperForceU16 = readI32Le data 12
            ForceZeroBit = readI32Le data 16
            HandPostureIdx = readI32Le data 20
        }
        if r.Validate() then Some r else None

type RealmanArmTelemetry = {
    ArmErrCode: int
    JointErrMask: int
    MeasAngleMdeg: int
    JointCurrentMa: int
    ForceFzMn: int
} with
    member this.Validate() : bool =
        this.ArmErrCode >= 0 && this.ArmErrCode <= 65535 && this.JointErrMask >= 0 && this.JointErrMask <= 255 && this.MeasAngleMdeg >= -360000 && this.MeasAngleMdeg <= 360000 && this.JointCurrentMa >= -20000 && this.JointCurrentMa <= 20000 && this.ForceFzMn >= -200000 && this.ForceFzMn <= 200000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464998148
        writeI32Le outBuf 4 this.ArmErrCode
        writeI32Le outBuf 8 this.JointErrMask
        writeI32Le outBuf 12 this.MeasAngleMdeg
        writeI32Le outBuf 16 this.JointCurrentMa
        writeI32Le outBuf 20 this.ForceFzMn
        24
    static member Sample() : RealmanArmTelemetry = {
        ArmErrCode = 0
        JointErrMask = 0
        MeasAngleMdeg = 44990
        JointCurrentMa = 1600
        ForceFzMn = 2400
    }
    static member Decode(data: byte array) : RealmanArmTelemetry option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464998148 then None else
        let r = {
            ArmErrCode = readI32Le data 4
            JointErrMask = readI32Le data 8
            MeasAngleMdeg = readI32Le data 12
            JointCurrentMa = readI32Le data 16
            ForceFzMn = readI32Le data 20
        }
        if r.Validate() then Some r else None

type ObservationRecord = {
    WireFrame: byte array
    Positions: int array
    JointError: uint16
    Dof: uint8
}

let sampleObservation () : ObservationRecord = {
    WireFrame = UwRosV2.PlatformObservation.sampleFrame
    Positions = [| 10; 12 |]
    JointError = uint16 (258)
    Dof = uint8 (2)
}

let decodeObservation (data: byte array) : ObservationRecord option =
    if isNull data then None else
    let data = Array.copy data
    match UwRosV2.PlatformObservation.projectAt data data.Length 1 0 1 with
    | None -> None
    | Some (b_joint_error, at_joint_error) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 1 1 0 with
    | None -> None
    | Some (b_dof, at_dof) ->
    Some {
        WireFrame = data
        Positions = [| at_joint_error; at_dof |]
        JointError = BitConverter.ToUInt16(BitConverter.GetBytes(b_joint_error), 0)
        Dof = byte (b_dof &&& 0xffUL)
    }

let encodeObservation (recVal: ObservationRecord) (dst: byte array) : int =
    let baseFrame = recVal.WireFrame
    if isNull dst || dst.Length < baseFrame.Length then -1 else
    Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length)
    let at0 = recVal.Positions.[0]
    let fb_joint_error = BitConverter.GetBytes(recVal.JointError)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_joint_error)
    Array.Copy(fb_joint_error, 0, dst, at0, 2)
    if baseFrame.[1] = 0uy then Array.Reverse(dst, at0, 2)
    let at1 = recVal.Positions.[1]
    dst.[at1] <- byte recVal.Dof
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

type RealmanArmStateClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.SetArmPowerAndCollision(cmd: RealmanArmEnableCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type RealmanCanfdMoveClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.SendMovejCanfd(cmd: RealmanMoveJServoCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type RealmanForceGripperClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.PickGripperAndZeroForce(cmd: RealmanForceGripperCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type RealmanRealtimeTelemetryClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.DecodeJointErrorAndState(cmd: RealmanArmTelemetry, dst: byte array) : (uint32 * int) =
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
let mujocoNu = 0
let mujocoDirectSteps = 128
let private nativeMethodChunks : string array = [|
    ",RM_Arm::rm_create_robot_arm,RM_Arm::rm_get_arm_software_info,RM_Arm::rm_movej,RM_Arm::rm_movel,RM_Arm::rm_movec,RM_Arm::rm_movej_canfd,RM_Arm::rm_movep_canfd,RM_Arm::rm_set_arm_stop,RM_Arm::rm_clear_system_err,RM_Arm::rm_set_gripper_pick,RM_Arm::rm_set_gripper_position,RM_Arm::rm_set_hand_posture,RM_Arm::rm_get_joint_err_flag,RM_Arm::rm_get_force_data,RM_Arm::rm_zero_force_data,RM_Arm::rm_set_collision_stage,"
|]
let private nativeGroupChunks : string array = [|
    ",rm_ros_interfaces,rm_driver,rm_control,"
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
