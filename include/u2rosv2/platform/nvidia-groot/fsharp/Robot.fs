module UwRosV2.PlatformRobot
open System
open System.Runtime.InteropServices

let extensionModule = "uwvm_ros_v2.platform_extension.nvidia-groot.v1"
let defaultVersion = 65536u
let defaultProfileId = 3366076661u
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
let PROFILE_GROOT_1_0_0 = 3366076661u
let WIRE_TYPE_DROID_OBSERVATION_STATE = 1u
let CONST_GR00T_EMBODIMENTTAG_GR1 = 1
let CONST_GR00T_EMBODIMENTTAG_OXE_DROID = 2
let CONST_GR00T_EMBODIMENTTAG_NEW_EMBODIMENT = 31
let CONST_GR00T_POLICYMETADATA_DEFAULT_HORIZON = 16
let CONST_GR00T_POLICYMETADATA_DENOISING_STEPS_FAST = 4
let CONST_GR00T_POLICYMETADATA_DROID_OBS_BYTES = 68
let CONST_GR00T_SAFETYACTIONCLAMP_CLAMP_ACTIVE = 1
let CONST_GR00T_ACTIONCHUNK_MAX_DOF = 32
let CONST_GR00T_EMBODIMENTTAG_B1K_HUMANOID = 24
let CONST_GR00T_EMBODIMENTTAG_UNITREE_G1 = 28
let CONST_GR00T_ACTIONCHUNK_DEFAULT_CHUNK_STEPS = 16
let CONST_GR00T_POLICYMETADATA_INFERENCE_HZ = 50
let CONST_GR00T_SAFETYACTIONCLAMP_CLAMP_NONE = 0

let private officialRecordChunk (idx: int) : string =
    match idx with
    | 0 -> ",DROID observation.state,gr00t/ObservationBatch,gr00t/ActionChunk,gr00t/PolicyMetadata,gr00t/EmbodimentTag,gr00t/VideoFrameToken,gr00t/LanguageInstruction,gr00t/ProprioState32,gr00t/ActionHorizon16,gr00t/SafetyActionClamp,gr00t/GetActionRequest,gr00t/GetActionResponse,gr00t/EmbodimentStats,gr00t/ModalityConfig,gr00t/JointStateFrame,gr00t/DenoisingSchedule,gr00t/ResetPolicyRequest,gr00t/ResetPolicyResponse,"
    | _ -> ""

let private routeChunk (idx: int) : string =
    match idx with
    | 0 -> ",/nvidia_groot/read,/nvidia_groot/publish,/nvidia_groot/call,"
    | _ -> ""

let private feedbackRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/nvidia_groot/read,"
    | _ -> ""

let private commandRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/nvidia_groot/publish,/nvidia_groot/call,"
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

[<DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_groot_version")>]
extern uint32 rawVersion()
[<DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_groot_profile")>]
extern uint32 rawProfile()
[<DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_groot_wire_decode")>]
extern uint32 rawDecode(uint64 typeId, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_groot_wire_encode")>]
extern uint32 rawEncode(uint64 sel, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_groot_feedback_submit")>]
extern uint32 rawFeedbackSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_groot_feedback_take")>]
extern uint32 rawFeedbackTake(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_groot_command_submit")>]
extern uint32 rawCommandSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_groot_command_result")>]
extern uint32 rawCommandResult(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)

let domainDof = 16
let domainControlHz = 100
let GROOT_POLICY_IDLE = 0
let GROOT_POLICY_WARMUP = 1
let GROOT_POLICY_INFER = 2
let GROOT_EMBODIMENT_GR1 = 1
let GROOT_EMBODIMENT_FRANKA = 2
let GROOT_DIFFUSION_STEPS_4 = 4
let GROOT_CHUNK_READY = 1
let GROOT_SAFETY_CLAMP_ON = 1

let private readI32Le (b: byte array) (off: int) : int =
    int ((uint32 b.[off]) ||| ((uint32 b.[off + 1]) <<< 8) ||| ((uint32 b.[off + 2]) <<< 16) ||| ((uint32 b.[off + 3]) <<< 24))
let private writeI32Le (b: byte array) (off: int) (v: int) : unit =
    let u = uint32 v
    b.[off] <- byte (u &&& 0xffu); b.[off + 1] <- byte ((u >>> 8) &&& 0xffu)
    b.[off + 2] <- byte ((u >>> 16) &&& 0xffu); b.[off + 3] <- byte ((u >>> 24) &&& 0xffu)

type GrootPolicyConfigCmd = {
    PolicyModeCode: int
    EmbodimentId: int
    DenoisingSteps: int
    ActionHorizon: int
    SafetyClampBit: int
} with
    member this.Validate() : bool =
        this.PolicyModeCode >= 0 && this.PolicyModeCode <= 3 && this.EmbodimentId >= 1 && this.EmbodimentId <= 16 && this.DenoisingSteps >= 1 && this.DenoisingSteps <= 16 && this.ActionHorizon >= 1 && this.ActionHorizon <= 32 && this.SafetyClampBit >= 0 && this.SafetyClampBit <= 1
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464997121
        writeI32Le outBuf 4 this.PolicyModeCode
        writeI32Le outBuf 8 this.EmbodimentId
        writeI32Le outBuf 12 this.DenoisingSteps
        writeI32Le outBuf 16 this.ActionHorizon
        writeI32Le outBuf 20 this.SafetyClampBit
        24
    static member Sample() : GrootPolicyConfigCmd = {
        PolicyModeCode = 2
        EmbodimentId = 1
        DenoisingSteps = 4
        ActionHorizon = 16
        SafetyClampBit = 1
    }
    static member Decode(data: byte array) : GrootPolicyConfigCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464997121 then None else
        let r = {
            PolicyModeCode = readI32Le data 4
            EmbodimentId = readI32Le data 8
            DenoisingSteps = readI32Le data 12
            ActionHorizon = readI32Le data 16
            SafetyClampBit = readI32Le data 20
        }
        if r.Validate() then Some r else None

type GrootActionChunkCmd = {
    HorizonStepIdx: int
    DofChannelIdx: int
    DeltaQMrad: int
    EefVelMmS: int
    ConfidencePermille: int
} with
    member this.Validate() : bool =
        this.HorizonStepIdx >= 0 && this.HorizonStepIdx <= 15 && this.DofChannelIdx >= 0 && this.DofChannelIdx <= 15 && this.DeltaQMrad >= -500 && this.DeltaQMrad <= 500 && this.EefVelMmS >= -800 && this.EefVelMmS <= 800 && this.ConfidencePermille >= 100 && this.ConfidencePermille <= 1000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464997122
        writeI32Le outBuf 4 this.HorizonStepIdx
        writeI32Le outBuf 8 this.DofChannelIdx
        writeI32Le outBuf 12 this.DeltaQMrad
        writeI32Le outBuf 16 this.EefVelMmS
        writeI32Le outBuf 20 this.ConfidencePermille
        24
    static member Sample() : GrootActionChunkCmd = {
        HorizonStepIdx = 0
        DofChannelIdx = 2
        DeltaQMrad = 85
        EefVelMmS = 220
        ConfidencePermille = 940
    }
    static member Decode(data: byte array) : GrootActionChunkCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464997122 then None else
        let r = {
            HorizonStepIdx = readI32Le data 4
            DofChannelIdx = readI32Le data 8
            DeltaQMrad = readI32Le data 12
            EefVelMmS = readI32Le data 16
            ConfidencePermille = readI32Le data 20
        }
        if r.Validate() then Some r else None

type GrootObservationTokenCmd = {
    CameraRigMask: int
    ImgWidthPx: int
    ImgHeightPx: int
    ProprioDim: int
    PromptHashId: int
} with
    member this.Validate() : bool =
        this.CameraRigMask >= 1 && this.CameraRigMask <= 15 && this.ImgWidthPx >= 64 && this.ImgWidthPx <= 1280 && this.ImgHeightPx >= 64 && this.ImgHeightPx <= 720 && this.ProprioDim >= 7 && this.ProprioDim <= 64 && this.PromptHashId >= 1 && this.PromptHashId <= 999999
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464997123
        writeI32Le outBuf 4 this.CameraRigMask
        writeI32Le outBuf 8 this.ImgWidthPx
        writeI32Le outBuf 12 this.ImgHeightPx
        writeI32Le outBuf 16 this.ProprioDim
        writeI32Le outBuf 20 this.PromptHashId
        24
    static member Sample() : GrootObservationTokenCmd = {
        CameraRigMask = 3
        ImgWidthPx = 224
        ImgHeightPx = 224
        ProprioDim = 17
        PromptHashId = 4201
    }
    static member Decode(data: byte array) : GrootObservationTokenCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464997123 then None else
        let r = {
            CameraRigMask = readI32Le data 4
            ImgWidthPx = readI32Le data 8
            ImgHeightPx = readI32Le data 12
            ProprioDim = readI32Le data 16
            PromptHashId = readI32Le data 20
        }
        if r.Validate() then Some r else None

type GrootInferenceTelemetry = {
    PolicyStateCode: int
    InferLatencyUs: int
    ActiveHorizonLen: int
    ProprioQMrad: int
    ClampTriggeredBit: int
} with
    member this.Validate() : bool =
        this.PolicyStateCode >= 0 && this.PolicyStateCode <= 3 && this.InferLatencyUs >= 100 && this.InferLatencyUs <= 100000 && this.ActiveHorizonLen >= 1 && this.ActiveHorizonLen <= 32 && this.ProprioQMrad >= -3142 && this.ProprioQMrad <= 3142 && this.ClampTriggeredBit >= 0 && this.ClampTriggeredBit <= 1
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464997124
        writeI32Le outBuf 4 this.PolicyStateCode
        writeI32Le outBuf 8 this.InferLatencyUs
        writeI32Le outBuf 12 this.ActiveHorizonLen
        writeI32Le outBuf 16 this.ProprioQMrad
        writeI32Le outBuf 20 this.ClampTriggeredBit
        24
    static member Sample() : GrootInferenceTelemetry = {
        PolicyStateCode = 2
        InferLatencyUs = 14500
        ActiveHorizonLen = 16
        ProprioQMrad = 410
        ClampTriggeredBit = 0
    }
    static member Decode(data: byte array) : GrootInferenceTelemetry option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464997124 then None else
        let r = {
            PolicyStateCode = readI32Le data 4
            InferLatencyUs = readI32Le data 8
            ActiveHorizonLen = readI32Le data 12
            ProprioQMrad = readI32Le data 16
            ClampTriggeredBit = readI32Le data 20
        }
        if r.Validate() then Some r else None

type ObservationRecord = {
    WireFrame: byte array
    Positions: int array
    Eef9d: float32
    GripperPosition: float32
    JointPosition: float32
}

let sampleObservation () : ObservationRecord = {
    WireFrame = UwRosV2.PlatformObservation.sampleFrame
    Positions = [| 4; 36; 44 |]
    Eef9d = 0.125f
    GripperPosition = 0.75f
    JointPosition = -0.25f
}

let decodeObservation (data: byte array) : ObservationRecord option =
    if isNull data then None else
    let data = Array.copy data
    match UwRosV2.PlatformObservation.projectAt data data.Length 0 0 1 with
    | None -> None
    | Some (b_eef_9d, at_eef_9d) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 0 1 0 with
    | None -> None
    | Some (b_gripper_position, at_gripper_position) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 0 2 1 with
    | None -> None
    | Some (b_joint_position, at_joint_position) ->
    Some {
        WireFrame = data
        Positions = [| at_eef_9d; at_gripper_position; at_joint_position |]
        Eef9d = BitConverter.ToSingle(BitConverter.GetBytes(b_eef_9d), 0)
        GripperPosition = BitConverter.ToSingle(BitConverter.GetBytes(b_gripper_position), 0)
        JointPosition = BitConverter.ToSingle(BitConverter.GetBytes(b_joint_position), 0)
    }

let encodeObservation (recVal: ObservationRecord) (dst: byte array) : int =
    let baseFrame = recVal.WireFrame
    if isNull dst || dst.Length < baseFrame.Length then -1 else
    Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length)
    let at0 = recVal.Positions.[0]
    let fb_eef_9d = BitConverter.GetBytes(recVal.Eef9d)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_eef_9d)
    Array.Copy(fb_eef_9d, 0, dst, at0, 4)
    let at1 = recVal.Positions.[1]
    let fb_gripper_position = BitConverter.GetBytes(recVal.GripperPosition)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_gripper_position)
    Array.Copy(fb_gripper_position, 0, dst, at1, 4)
    let at2 = recVal.Positions.[2]
    let fb_joint_position = BitConverter.GetBytes(recVal.JointPosition)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_joint_position)
    Array.Copy(fb_joint_position, 0, dst, at2, 4)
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

type GrootPolicyLifecycleClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.LoadAndWarmupPolicy(cmd: GrootPolicyConfigCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type GrootActionChunkClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.ValidateAndDispatchActionChunk(cmd: GrootActionChunkCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type GrootObservationTokenClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.EncodeMultiModalObservation(cmd: GrootObservationTokenCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type GrootInferenceTelemetryClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.MonitorPolicyLatency(cmd: GrootInferenceTelemetry, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitFeedbackSeq(seq, wire, dst)

let mujocoSubmitBytes = 288
let mujocoResultBytes = 40
let mujocoStatusOutOfRange = 13UL
let mujocoNq = 36
let mujocoNv = 35
let mujocoNu = 29
let mujocoDirectSteps = 128
let private nativeMethodChunks : string array = [|
    ",Gr00tPolicy::load_from_pretrained,Gr00tPolicy::get_action,Gr00tPolicy::reset,Gr00tPolicy::get_modality_config,RobotInferenceServer::start,RobotInferenceClient::get_action,ObservationEncoder::encode_video,ObservationEncoder::encode_state,ObservationEncoder::encode_language,ActionHead::denoise_step,ActionHead::unnormalize_action,SafetyFilter::clamp_joint_deltas,Gr00tPolicy::eval_action,RobotInferenceClient::ping,RobotInferenceServer::stop,ActionHead::sample_action,"
|]
let private nativeGroupChunks : string array = [|
    ",gr00t.model.policy,gr00t.eval.service,DROID,"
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
