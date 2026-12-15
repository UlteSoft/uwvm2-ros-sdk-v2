module UwRosV2.PlatformRobot
open System
open System.Runtime.InteropServices

let extensionModule = "uwvm_ros_v2.platform_extension.wasi.v1"
let defaultVersion = 256u
let defaultProfileId = 127807053u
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
let nativeMethodCount = 18
let PROFILE_WASIP1_0_1_0 = 127807053u
let WIRE_TYPE_WASI_FDSTAT_T = 1u
let CONST_WASI_FDSTAT_T_FILETYPE_UNKNOWN = 0
let CONST_WASI_FDSTAT_T_FILETYPE_BLOCK_DEVICE = 1
let CONST_WASI_FDSTAT_T_FILETYPE_CHARACTER_DEVICE = 2
let CONST_WASI_FDSTAT_T_FILETYPE_DIRECTORY = 3
let CONST_WASI_FDSTAT_T_FILETYPE_REGULAR_FILE = 4
let CONST_WASI_FDSTAT_T_FILETYPE_SOCKET_DGRAM = 5
let CONST_WASI_FDSTAT_T_FILETYPE_SOCKET_STREAM = 6
let CONST_WASI_FDSTAT_T_FILETYPE_SYMBOLIC_LINK = 7
let CONST_WASI_FDSTAT_T_FDFLAG_APPEND = 1
let CONST_WASI_FDSTAT_T_FDFLAG_DSYNC = 2
let CONST_WASI_FDSTAT_T_FDFLAG_NONBLOCK = 4
let CONST_WASI_FDSTAT_T_FDFLAG_RSYNC = 8
let CONST_WASI_FDSTAT_T_FDFLAG_SYNC = 16

let private officialRecordChunk (idx: int) : string =
    match idx with
    | 0 -> ",__wasi_fdstat_t,__wasi_filestat_t,__wasi_prestat_t,__wasi_iovec_t,__wasi_ciovec_t,__wasi_subscription_t,__wasi_event_t,__wasi_subscription_clock_t,__wasi_subscription_fd_readwrite_t,__wasi_dirent_t,__wasi_fdstat_set_flags_arg,__wasi_path_open_arg,__wasi_clockid_t,__wasi_errno_t,__wasi_rights_t,__wasi_whence_t,__wasi_prestat_dir_t,__wasi_exitcode_t,"
    | _ -> ""

let private routeChunk (idx: int) : string =
    match idx with
    | 0 -> ",/wasi/read,/wasi/publish,/wasi/call,"
    | _ -> ""

let private feedbackRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/wasi/read,"
    | _ -> ""

let private commandRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/wasi/publish,/wasi/call,"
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

[<DllImport("wros_platform", EntryPoint = "wros_plat_wasi_version")>]
extern uint32 rawVersion()
[<DllImport("wros_platform", EntryPoint = "wros_plat_wasi_profile")>]
extern uint32 rawProfile()
[<DllImport("wros_platform", EntryPoint = "wros_plat_wasi_wire_decode")>]
extern uint32 rawDecode(uint64 typeId, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_wasi_wire_encode")>]
extern uint32 rawEncode(uint64 sel, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_wasi_feedback_submit")>]
extern uint32 rawFeedbackSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_wasi_feedback_take")>]
extern uint32 rawFeedbackTake(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_wasi_command_submit")>]
extern uint32 rawCommandSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_wasi_command_result")>]
extern uint32 rawCommandResult(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)

let domainDof = 8
let domainControlHz = 1000
let WASI_RIGHT_FD_READ = 2
let WASI_RIGHT_FD_SEEK = 4
let WASI_RIGHT_FD_WRITE = 64
let WASI_RIGHT_PATH_OPEN = 8192
let WASI_CLOCK_REALTIME = 0
let WASI_CLOCK_MONOTONIC = 1
let WASI_EVENT_CLOCK = 0
let WASI_ERRNO_SUCCESS = 0

let private readI32Le (b: byte array) (off: int) : int =
    int ((uint32 b.[off]) ||| ((uint32 b.[off + 1]) <<< 8) ||| ((uint32 b.[off + 2]) <<< 16) ||| ((uint32 b.[off + 3]) <<< 24))
let private writeI32Le (b: byte array) (off: int) (v: int) : unit =
    let u = uint32 v
    b.[off] <- byte (u &&& 0xffu); b.[off + 1] <- byte ((u >>> 8) &&& 0xffu)
    b.[off + 2] <- byte ((u >>> 16) &&& 0xffu); b.[off + 3] <- byte ((u >>> 24) &&& 0xffu)

type WasiRightsModeCmd = {
    FdNum: int
    FiletypeCode: int
    FdflagsMask: int
    RightsBaseMask: int
    NoinheritEnvBit: int
} with
    member this.Validate() : bool =
        this.FdNum >= 0 && this.FdNum <= 1024 && this.FiletypeCode >= 0 && this.FiletypeCode <= 7 && this.FdflagsMask >= 0 && this.FdflagsMask <= 31 && this.RightsBaseMask >= 0 && this.RightsBaseMask <= 65535 && this.NoinheritEnvBit >= 0 && this.NoinheritEnvBit <= 1
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1465000705
        writeI32Le outBuf 4 this.FdNum
        writeI32Le outBuf 8 this.FiletypeCode
        writeI32Le outBuf 12 this.FdflagsMask
        writeI32Le outBuf 16 this.RightsBaseMask
        writeI32Le outBuf 20 this.NoinheritEnvBit
        24
    static member Sample() : WasiRightsModeCmd = {
        FdNum = 3
        FiletypeCode = 3
        FdflagsMask = 4
        RightsBaseMask = 8198
        NoinheritEnvBit = 1
    }
    static member Decode(data: byte array) : WasiRightsModeCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1465000705 then None else
        let r = {
            FdNum = readI32Le data 4
            FiletypeCode = readI32Le data 8
            FdflagsMask = readI32Le data 12
            RightsBaseMask = readI32Le data 16
            NoinheritEnvBit = readI32Le data 20
        }
        if r.Validate() then Some r else None

type WasiFdReadWriteCmd = {
    FdNum: int
    IoOpCode: int
    IovLenBytes: int
    SeekWhenceCode: int
    SeekOffset: int
} with
    member this.Validate() : bool =
        this.FdNum >= 0 && this.FdNum <= 1024 && this.IoOpCode >= 0 && this.IoOpCode <= 3 && this.IovLenBytes >= 0 && this.IovLenBytes <= 1048576 && this.SeekWhenceCode >= 0 && this.SeekWhenceCode <= 2 && this.SeekOffset >= -1048576 && this.SeekOffset <= 1048576
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1465000706
        writeI32Le outBuf 4 this.FdNum
        writeI32Le outBuf 8 this.IoOpCode
        writeI32Le outBuf 12 this.IovLenBytes
        writeI32Le outBuf 16 this.SeekWhenceCode
        writeI32Le outBuf 20 this.SeekOffset
        24
    static member Sample() : WasiFdReadWriteCmd = {
        FdNum = 1
        IoOpCode = 1
        IovLenBytes = 4096
        SeekWhenceCode = 0
        SeekOffset = 0
    }
    static member Decode(data: byte array) : WasiFdReadWriteCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1465000706 then None else
        let r = {
            FdNum = readI32Le data 4
            IoOpCode = readI32Le data 8
            IovLenBytes = readI32Le data 12
            SeekWhenceCode = readI32Le data 16
            SeekOffset = readI32Le data 20
        }
        if r.Validate() then Some r else None

type WasiClockPollSubCmd = {
    ClockId: int
    TimeoutUs: int
    PrecisionUs: int
    AbsTimeBit: int
    SubTagId: int
} with
    member this.Validate() : bool =
        this.ClockId >= 0 && this.ClockId <= 3 && this.TimeoutUs >= 1 && this.TimeoutUs <= 10000000 && this.PrecisionUs >= 0 && this.PrecisionUs <= 100000 && this.AbsTimeBit >= 0 && this.AbsTimeBit <= 1 && this.SubTagId >= 1 && this.SubTagId <= 99999
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1465000707
        writeI32Le outBuf 4 this.ClockId
        writeI32Le outBuf 8 this.TimeoutUs
        writeI32Le outBuf 12 this.PrecisionUs
        writeI32Le outBuf 16 this.AbsTimeBit
        writeI32Le outBuf 20 this.SubTagId
        24
    static member Sample() : WasiClockPollSubCmd = {
        ClockId = 1
        TimeoutUs = 10000
        PrecisionUs = 100
        AbsTimeBit = 0
        SubTagId = 42
    }
    static member Decode(data: byte array) : WasiClockPollSubCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1465000707 then None else
        let r = {
            ClockId = readI32Le data 4
            TimeoutUs = readI32Le data 8
            PrecisionUs = readI32Le data 12
            AbsTimeBit = readI32Le data 16
            SubTagId = readI32Le data 20
        }
        if r.Validate() then Some r else None

type WasiFdStatTelemetry = {
    FsFiletypeCode: int
    FsFlagsMask: int
    BytesXferred: int
    ErrnoCode: int
    MonotonicTicksUs: int
} with
    member this.Validate() : bool =
        this.FsFiletypeCode >= 0 && this.FsFiletypeCode <= 7 && this.FsFlagsMask >= 0 && this.FsFlagsMask <= 31 && this.BytesXferred >= 0 && this.BytesXferred <= 10485760 && this.ErrnoCode >= 0 && this.ErrnoCode <= 76 && this.MonotonicTicksUs >= 0 && this.MonotonicTicksUs <= 10000000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1465000708
        writeI32Le outBuf 4 this.FsFiletypeCode
        writeI32Le outBuf 8 this.FsFlagsMask
        writeI32Le outBuf 12 this.BytesXferred
        writeI32Le outBuf 16 this.ErrnoCode
        writeI32Le outBuf 20 this.MonotonicTicksUs
        24
    static member Sample() : WasiFdStatTelemetry = {
        FsFiletypeCode = 4
        FsFlagsMask = 4
        BytesXferred = 4096
        ErrnoCode = 0
        MonotonicTicksUs = 12500
    }
    static member Decode(data: byte array) : WasiFdStatTelemetry option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1465000708 then None else
        let r = {
            FsFiletypeCode = readI32Le data 4
            FsFlagsMask = readI32Le data 8
            BytesXferred = readI32Le data 12
            ErrnoCode = readI32Le data 16
            MonotonicTicksUs = readI32Le data 20
        }
        if r.Validate() then Some r else None

type ObservationRecord = {
    WireFrame: byte array
    Positions: int array
    FsFiletype: uint8
    FsFlags: uint16
    FsRightsBase: uint64
    FsRightsInheriting: uint64
}

let sampleObservation () : ObservationRecord = {
    WireFrame = UwRosV2.PlatformObservation.sampleFrame
    Positions = [| 0; 2; 8; 16 |]
    FsFiletype = uint8 (4)
    FsFlags = uint16 (1)
    FsRightsBase = 66UL
    FsRightsInheriting = 4294967297UL
}

let decodeObservation (data: byte array) : ObservationRecord option =
    if isNull data then None else
    let data = Array.copy data
    match UwRosV2.PlatformObservation.projectAt data data.Length 0 0 0 with
    | None -> None
    | Some (b_fs_filetype, at_fs_filetype) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 0 2 0 with
    | None -> None
    | Some (b_fs_flags, at_fs_flags) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 0 4 0 with
    | None -> None
    | Some (b_fs_rights_base, at_fs_rights_base) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 0 5 0 with
    | None -> None
    | Some (b_fs_rights_inheriting, at_fs_rights_inheriting) ->
    Some {
        WireFrame = data
        Positions = [| at_fs_filetype; at_fs_flags; at_fs_rights_base; at_fs_rights_inheriting |]
        FsFiletype = byte (b_fs_filetype &&& 0xffUL)
        FsFlags = BitConverter.ToUInt16(BitConverter.GetBytes(b_fs_flags), 0)
        FsRightsBase = b_fs_rights_base
        FsRightsInheriting = b_fs_rights_inheriting
    }

let encodeObservation (recVal: ObservationRecord) (dst: byte array) : int =
    let baseFrame = recVal.WireFrame
    if isNull dst || dst.Length < baseFrame.Length then -1 else
    Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length)
    let at0 = recVal.Positions.[0]
    dst.[at0] <- byte recVal.FsFiletype
    let at1 = recVal.Positions.[1]
    let fb_fs_flags = BitConverter.GetBytes(recVal.FsFlags)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_fs_flags)
    Array.Copy(fb_fs_flags, 0, dst, at1, 2)
    let at2 = recVal.Positions.[2]
    let fb_fs_rights_base = BitConverter.GetBytes(recVal.FsRightsBase)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_fs_rights_base)
    Array.Copy(fb_fs_rights_base, 0, dst, at2, 8)
    let at3 = recVal.Positions.[3]
    let fb_fs_rights_inheriting = BitConverter.GetBytes(recVal.FsRightsInheriting)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_fs_rights_inheriting)
    Array.Copy(fb_fs_rights_inheriting, 0, dst, at3, 8)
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

type WasiCapabilityGrantClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.VerifyPreopenFdStat(cmd: WasiRightsModeCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type WasiDescriptorIoClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.ExecuteBoundedFdIo(cmd: WasiFdReadWriteCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type WasiClockPollClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.SampleClockAndPoll(cmd: WasiClockPollSubCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type WasiFdStatTelemetryClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.DecodeFdStatStruct(cmd: WasiFdStatTelemetry, dst: byte array) : (uint32 * int) =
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
    ",wasi::args_get,wasi::args_sizes_get,wasi::environ_get,wasi::clock_time_get,wasi::clock_res_get,wasi::fd_close,wasi::fd_fdstat_get,wasi::fd_fdstat_set_flags,wasi::fd_prestat_get,wasi::fd_prestat_dir_name,wasi::fd_read,wasi::fd_readdir,wasi::fd_seek,wasi::fd_write,wasi::path_open,wasi::poll_oneoff,wasi::random_get,wasi::proc_exit,"
|]
let private nativeGroupChunks : string array = [|
    ",wasi_snapshot_preview1,"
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
