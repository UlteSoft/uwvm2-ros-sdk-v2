module UwRosV2.PlatformRobot
open System
open System.Runtime.InteropServices

let extensionModule = "uwvm_ros_v2.platform_extension.nvidia-isaac-sim.v1"
let defaultVersion = 262656u
let defaultProfileId = 3884460128u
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
let PROFILE_ISAAC_SIM_4_2_0 = 3884460128u
let WIRE_TYPE_ROSGRAPH_MSGS_CLOCK = 1u
let CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_STOPPED = 0
let CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_PLAYING = 1
let CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_PAUSED = 2
let CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_QUITTING = 3
let CONST_OMNI_ISAAC_ROS2_BRIDGE_PHYSX_GPU_PIPELINE = 1
let CONST_OMNI_ISAAC_ROS2_BRIDGE_DEFAULT_PHYSICS_HZ = 240
let CONST_OMNI_ISAAC_ROS2_BRIDGE_RTX_LIDAR_ENABLED = 1
let CONST_ROSGRAPH_MSGS_MSG_CLOCK_CLOCK_SEC_WIDTH = 4
let CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_STEPPING = 4
let CONST_OMNI_ISAAC_ROS2_BRIDGE_DEFAULT_RENDER_HZ = 60
let CONST_OMNI_ISAAC_ROS2_BRIDGE_RTX_CAMERA_ENABLED = 1
let CONST_OMNI_ISAAC_ROS2_BRIDGE_ISAAC_HUMANOID_DOF = 21
let CONST_ROSGRAPH_MSGS_MSG_CLOCK_CLOCK_NSEC_WIDTH = 4

let private officialRecordChunk (idx: int) : string =
    match idx with
    | 0 -> ",rosgraph_msgs/Clock,Isaac Sim ROS2 Publish Clock / rosgraph_msgs/Clock,rosgraph_msgs/msg/Clock,builtin_interfaces/msg/Time,simulation_interfaces/msg/SimulationState,simulation_interfaces/srv/SetSimulationState_Request,simulation_interfaces/srv/SetSimulationState_Response,simulation_interfaces/srv/StepSimulation_Request,simulation_interfaces/srv/StepSimulation_Response,simulation_interfaces/srv/GetEntityState_Request,simulation_interfaces/srv/GetEntityState_Response,sensor_msgs/msg/JointState,sensor_msgs/msg/Image,sensor_msgs/msg/PointCloud2,simulation_interfaces/srv/GetSimulationState_Request,simulation_interfaces/srv/GetSimulationState_Response,simulation_interfaces/srv/ResetSimulation_Request,simulation_interfaces/srv/ResetSimulation_Response,rosgraph_msgs/msg/TopicStatistics,"
    | _ -> ""

let private routeChunk (idx: int) : string =
    match idx with
    | 0 -> ",/nvidia_isaac_sim/read,/nvidia_isaac_sim/call,/nvidia_isaac_sim/publish,"
    | _ -> ""

let private feedbackRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/nvidia_isaac_sim/read,"
    | _ -> ""

let private commandRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/nvidia_isaac_sim/call,/nvidia_isaac_sim/publish,"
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

[<DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_isaac_sim_version")>]
extern uint32 rawVersion()
[<DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_isaac_sim_profile")>]
extern uint32 rawProfile()
[<DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_isaac_sim_wire_decode")>]
extern uint32 rawDecode(uint64 typeId, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_isaac_sim_wire_encode")>]
extern uint32 rawEncode(uint64 sel, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_isaac_sim_feedback_submit")>]
extern uint32 rawFeedbackSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_isaac_sim_feedback_take")>]
extern uint32 rawFeedbackTake(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_isaac_sim_command_submit")>]
extern uint32 rawCommandSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_isaac_sim_command_result")>]
extern uint32 rawCommandResult(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)

let domainDof = 8
let domainControlHz = 240
let ISAAC_SIM_TIMELINE_STOP = 0
let ISAAC_SIM_TIMELINE_PLAY = 1
let ISAAC_SIM_TIMELINE_PAUSE = 2
let ISAAC_SIM_CTRL_POSITION = 1
let ISAAC_SIM_CTRL_VELOCITY = 2
let ISAAC_SIM_SENSOR_RGBD = 1
let ISAAC_SIM_PHYSX_GPU = 1
let ISAAC_SIM_STEP_OK = 0

let private readI32Le (b: byte array) (off: int) : int =
    int ((uint32 b.[off]) ||| ((uint32 b.[off + 1]) <<< 8) ||| ((uint32 b.[off + 2]) <<< 16) ||| ((uint32 b.[off + 3]) <<< 24))
let private writeI32Le (b: byte array) (off: int) (v: int) : unit =
    let u = uint32 v
    b.[off] <- byte (u &&& 0xffu); b.[off + 1] <- byte ((u >>> 8) &&& 0xffu)
    b.[off + 2] <- byte ((u >>> 16) &&& 0xffu); b.[off + 3] <- byte ((u >>> 24) &&& 0xffu)

type IsaacSimStepModeCmd = {
    TimelineStateCode: int
    PhysxGpuBit: int
    PhysicsDtUs: int
    SubstepsCnt: int
    StepFramesCnt: int
} with
    member this.Validate() : bool =
        this.TimelineStateCode >= 0 && this.TimelineStateCode <= 3 && this.PhysxGpuBit >= 0 && this.PhysxGpuBit <= 1 && this.PhysicsDtUs >= 1000 && this.PhysicsDtUs <= 50000 && this.SubstepsCnt >= 1 && this.SubstepsCnt <= 32 && this.StepFramesCnt >= 0 && this.StepFramesCnt <= 1000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464997633
        writeI32Le outBuf 4 this.TimelineStateCode
        writeI32Le outBuf 8 this.PhysxGpuBit
        writeI32Le outBuf 12 this.PhysicsDtUs
        writeI32Le outBuf 16 this.SubstepsCnt
        writeI32Le outBuf 20 this.StepFramesCnt
        24
    static member Sample() : IsaacSimStepModeCmd = {
        TimelineStateCode = 1
        PhysxGpuBit = 1
        PhysicsDtUs = 4166
        SubstepsCnt = 2
        StepFramesCnt = 1
    }
    static member Decode(data: byte array) : IsaacSimStepModeCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464997633 then None else
        let r = {
            TimelineStateCode = readI32Le data 4
            PhysxGpuBit = readI32Le data 8
            PhysicsDtUs = readI32Le data 12
            SubstepsCnt = readI32Le data 16
            StepFramesCnt = readI32Le data 20
        }
        if r.Validate() then Some r else None

type IsaacSimArticulationCmd = {
    DriveModeCode: int
    JointIndex: int
    TargetPosMrad: int
    TargetVelMradS: int
    MaxEffortMnm: int
} with
    member this.Validate() : bool =
        this.DriveModeCode >= 1 && this.DriveModeCode <= 3 && this.JointIndex >= 0 && this.JointIndex <= 31 && this.TargetPosMrad >= -3142 && this.TargetPosMrad <= 3142 && this.TargetVelMradS >= -8000 && this.TargetVelMradS <= 8000 && this.MaxEffortMnm >= 0 && this.MaxEffortMnm <= 200000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464997634
        writeI32Le outBuf 4 this.DriveModeCode
        writeI32Le outBuf 8 this.JointIndex
        writeI32Le outBuf 12 this.TargetPosMrad
        writeI32Le outBuf 16 this.TargetVelMradS
        writeI32Le outBuf 20 this.MaxEffortMnm
        24
    static member Sample() : IsaacSimArticulationCmd = {
        DriveModeCode = 1
        JointIndex = 3
        TargetPosMrad = 785
        TargetVelMradS = 1200
        MaxEffortMnm = 25000
    }
    static member Decode(data: byte array) : IsaacSimArticulationCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464997634 then None else
        let r = {
            DriveModeCode = readI32Le data 4
            JointIndex = readI32Le data 8
            TargetPosMrad = readI32Le data 12
            TargetVelMradS = readI32Le data 16
            MaxEffortMnm = readI32Le data 20
        }
        if r.Validate() then Some r else None

type IsaacSimSensorRigCmd = {
    RtxLidarEnable: int
    RgbdCameraEnable: int
    RenderWidthPx: int
    RenderHeightPx: int
    PublishFpsHz: int
} with
    member this.Validate() : bool =
        this.RtxLidarEnable >= 0 && this.RtxLidarEnable <= 1 && this.RgbdCameraEnable >= 0 && this.RgbdCameraEnable <= 1 && this.RenderWidthPx >= 64 && this.RenderWidthPx <= 1920 && this.RenderHeightPx >= 64 && this.RenderHeightPx <= 1080 && this.PublishFpsHz >= 5 && this.PublishFpsHz <= 120
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464997635
        writeI32Le outBuf 4 this.RtxLidarEnable
        writeI32Le outBuf 8 this.RgbdCameraEnable
        writeI32Le outBuf 12 this.RenderWidthPx
        writeI32Le outBuf 16 this.RenderHeightPx
        writeI32Le outBuf 20 this.PublishFpsHz
        24
    static member Sample() : IsaacSimSensorRigCmd = {
        RtxLidarEnable = 1
        RgbdCameraEnable = 1
        RenderWidthPx = 640
        RenderHeightPx = 480
        PublishFpsHz = 30
    }
    static member Decode(data: byte array) : IsaacSimSensorRigCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464997635 then None else
        let r = {
            RtxLidarEnable = readI32Le data 4
            RgbdCameraEnable = readI32Le data 8
            RenderWidthPx = readI32Le data 12
            RenderHeightPx = readI32Le data 16
            PublishFpsHz = readI32Le data 20
        }
        if r.Validate() then Some r else None

type IsaacSimPhysicsTelemetry = {
    TimelineStateCode: int
    SimSec: int
    SimSubsecUs: int
    PhysxStepUs: int
    ActiveContacts: int
} with
    member this.Validate() : bool =
        this.TimelineStateCode >= 0 && this.TimelineStateCode <= 3 && this.SimSec >= 0 && this.SimSec <= 8640000 && this.SimSubsecUs >= 0 && this.SimSubsecUs <= 999999 && this.PhysxStepUs >= 10 && this.PhysxStepUs <= 50000 && this.ActiveContacts >= 0 && this.ActiveContacts <= 10000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464997636
        writeI32Le outBuf 4 this.TimelineStateCode
        writeI32Le outBuf 8 this.SimSec
        writeI32Le outBuf 12 this.SimSubsecUs
        writeI32Le outBuf 16 this.PhysxStepUs
        writeI32Le outBuf 20 this.ActiveContacts
        24
    static member Sample() : IsaacSimPhysicsTelemetry = {
        TimelineStateCode = 1
        SimSec = 42
        SimSubsecUs = 50000
        PhysxStepUs = 1250
        ActiveContacts = 4
    }
    static member Decode(data: byte array) : IsaacSimPhysicsTelemetry option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464997636 then None else
        let r = {
            TimelineStateCode = readI32Le data 4
            SimSec = readI32Le data 8
            SimSubsecUs = readI32Le data 12
            PhysxStepUs = readI32Le data 16
            ActiveContacts = readI32Le data 20
        }
        if r.Validate() then Some r else None

type ObservationRecord = {
    WireFrame: byte array
    Positions: int array
    ClockSec: int32
    ClockNanosec: uint32
}

let sampleObservation () : ObservationRecord = {
    WireFrame = UwRosV2.PlatformObservation.sampleFrame
    Positions = [| 4; 8 |]
    ClockSec = int32 (5)
    ClockNanosec = 62500000u
}

let decodeObservation (data: byte array) : ObservationRecord option =
    if isNull data then None else
    let data = Array.copy data
    match UwRosV2.PlatformObservation.projectAt data data.Length 1 0 0 with
    | None -> None
    | Some (b_clock_sec, at_clock_sec) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 1 1 0 with
    | None -> None
    | Some (b_clock_nanosec, at_clock_nanosec) ->
    Some {
        WireFrame = data
        Positions = [| at_clock_sec; at_clock_nanosec |]
        ClockSec = BitConverter.ToInt32(BitConverter.GetBytes(b_clock_sec), 0)
        ClockNanosec = BitConverter.ToUInt32(BitConverter.GetBytes(b_clock_nanosec), 0)
    }

let encodeObservation (recVal: ObservationRecord) (dst: byte array) : int =
    let baseFrame = recVal.WireFrame
    if isNull dst || dst.Length < baseFrame.Length then -1 else
    Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length)
    let at0 = recVal.Positions.[0]
    let fb_clock_sec = BitConverter.GetBytes(recVal.ClockSec)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_clock_sec)
    Array.Copy(fb_clock_sec, 0, dst, at0, 4)
    if baseFrame.[1] = 0uy then Array.Reverse(dst, at0, 4)
    let at1 = recVal.Positions.[1]
    let fb_clock_nanosec = BitConverter.GetBytes(recVal.ClockNanosec)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_clock_nanosec)
    Array.Copy(fb_clock_nanosec, 0, dst, at1, 4)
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

type IsaacSimTimelineClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.SetSimulationTimeline(cmd: IsaacSimStepModeCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type IsaacSimArticulationClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.CommandArticulationJoints(cmd: IsaacSimArticulationCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type IsaacSimSensorCaptureClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.ConfigureRtxSensorRig(cmd: IsaacSimSensorRigCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type IsaacSimPhysicsTelemetryClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.DecodeSimClockTelemetry(cmd: IsaacSimPhysicsTelemetry, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitFeedbackSeq(seq, wire, dst)

let mujocoSubmitBytes = 288
let mujocoResultBytes = 40
let mujocoStatusOutOfRange = 13UL
let mujocoNq = 28
let mujocoNv = 27
let mujocoNu = 21
let mujocoDirectSteps = 128
let private nativeMethodChunks : string array = [|
    ",SimulationContext::play,SimulationContext::pause,SimulationContext::step,SimulationContext::reset,Articulation::apply_action,Articulation::get_joint_positions,Articulation::get_joint_velocities,Articulation::set_joint_gains,RtxLidar::initialize,RtxLidar::attach_ros2_publisher,Camera::initialize,OmniGraphRos2Clock::publish_sim_time,SimulationContext::stop,Articulation::get_applied_actions,Articulation::set_joint_positions,OmniGraphRos2Clock::reset,"
|]
let private nativeGroupChunks : string array = [|
    ",simulation_interfaces,rosgraph_msgs,omni.isaac.ros2_bridge,"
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
