//go:build wasm

package robot

import (
    "math"
    "strings"
    "unsafe"
    "github.com/UlteSoft/uwvm2-ros-sdk-v2/wasi/observation"
)

const (
    ExtensionModule  = "uwvm_ros_v2.platform_extension.wasi.v1"
    DefaultVersion   = uint32(256)
    DefaultProfileID = uint32(127807053)
    HasProfile       = true
    HasRT            = false
    BigEndianCDRFlag = uint64(1) << 32
    RMWBufferFlag    = uint64(1) << 33
    ProfileCount          = 1
    WireTypeCount         = 1
    OfficialRecordCount   = 18
    OfficialConstantCount = 13
    RouteCount            = 3
    RouteSampleCount      = 3
    FeedbackRouteCount    = 1
    CommandRouteCount     = 2
    RtOpCount             = 0
    NativeMethodCount     = 18
    PROFILEWASIP1010 = uint32(127807053)
    WIRETYPEWASIFDSTATT = uint32(1)
    CONSTWASIFDSTATTFILETYPEUNKNOWN = int32(0)
    CONSTWASIFDSTATTFILETYPEBLOCKDEVICE = int32(1)
    CONSTWASIFDSTATTFILETYPECHARACTERDEVICE = int32(2)
    CONSTWASIFDSTATTFILETYPEDIRECTORY = int32(3)
    CONSTWASIFDSTATTFILETYPEREGULARFILE = int32(4)
    CONSTWASIFDSTATTFILETYPESOCKETDGRAM = int32(5)
    CONSTWASIFDSTATTFILETYPESOCKETSTREAM = int32(6)
    CONSTWASIFDSTATTFILETYPESYMBOLICLINK = int32(7)
    CONSTWASIFDSTATTFDFLAGAPPEND = int32(1)
    CONSTWASIFDSTATTFDFLAGDSYNC = int32(2)
    CONSTWASIFDSTATTFDFLAGNONBLOCK = int32(4)
    CONSTWASIFDSTATTFDFLAGRSYNC = int32(8)
    CONSTWASIFDSTATTFDFLAGSYNC = int32(16)
)

var sampleFrameBytes = []byte{0x04, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x42, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00}

func SampleFrame() []byte {
    cp := make([]byte, len(sampleFrameBytes))
    copy(cp, sampleFrameBytes)
    return cp
}

type ObservationRecord struct {
    wire []byte
    positions [4]int
    FsFiletype uint8
    FsFlags uint16
    FsRightsBase uint64
    FsRightsInheriting uint64
}

func SampleObservation() ObservationRecord {
    return ObservationRecord{
        FsFiletype: uint8(4),
        FsFlags: uint16(1),
        FsRightsBase: uint64(66),
        FsRightsInheriting: uint64(4294967297),
    }
}

var sampleObsReqs = [][2]int{{0, 0}, {2, 0}, {4, 0}, {5, 0}}

func DecodeObservation(data []byte) (ObservationRecord, bool) {
    var rec ObservationRecord
    var bits [4]uint64
    data = append([]byte(nil), data...)
    if !observation.ProjectBatchAt(data, 0, sampleObsReqs, bits[:], rec.positions[:]) { return rec, false }
    rec.wire = data
    rec.FsFiletype = uint8(bits[0])
    rec.FsFlags = uint16(bits[1])
    rec.FsRightsBase = uint64(bits[2])
    rec.FsRightsInheriting = uint64(bits[3])
    return rec, true
}

func (rec ObservationRecord) Encode(out []byte) (int, bool) {
    wire := rec.wire
    if wire == nil { wire = sampleFrameBytes }
    if len(out) < len(wire) { return 0, false }
    copy(out, wire)
    at0 := 0
    if rec.wire != nil { at0 = rec.positions[0] }
    out[at0] = byte(rec.FsFiletype)
    at1 := 2
    if rec.wire != nil { at1 = rec.positions[1] }
    { bw := uint64(rec.FsFlags)
      out[at1+0] = byte(bw >> 0)
      out[at1+1] = byte(bw >> 8)
    }
    at2 := 8
    if rec.wire != nil { at2 = rec.positions[2] }
    { bw := uint64(rec.FsRightsBase)
      out[at2+0] = byte(bw >> 0)
      out[at2+1] = byte(bw >> 8)
      out[at2+2] = byte(bw >> 16)
      out[at2+3] = byte(bw >> 24)
      out[at2+4] = byte(bw >> 32)
      out[at2+5] = byte(bw >> 40)
      out[at2+6] = byte(bw >> 48)
      out[at2+7] = byte(bw >> 56)
    }
    at3 := 16
    if rec.wire != nil { at3 = rec.positions[3] }
    { bw := uint64(rec.FsRightsInheriting)
      out[at3+0] = byte(bw >> 0)
      out[at3+1] = byte(bw >> 8)
      out[at3+2] = byte(bw >> 16)
      out[at3+3] = byte(bw >> 24)
      out[at3+4] = byte(bw >> 32)
      out[at3+5] = byte(bw >> 40)
      out[at3+6] = byte(bw >> 48)
      out[at3+7] = byte(bw >> 56)
    }
    return len(wire), true
}

func EncodeCommandEnvelope(seq uint64, payload, out []byte) (int, bool) {
    need := 8 + len(payload)
    if len(out) < need { return 0, false }
    out[0], out[1], out[2], out[3] = byte(seq), byte(seq>>8), byte(seq>>16), byte(seq>>24)
    out[4], out[5], out[6], out[7] = byte(seq>>32), byte(seq>>40), byte(seq>>48), byte(seq>>56)
    copy(out[8:need], payload)
    return need, true
}

func DecodeFeedbackEnvelope(frame []byte) (uint64, []byte, bool) {
    if len(frame) < 8 { return 0, nil, false }
    seq := uint64(frame[0]) | (uint64(frame[1]) << 8) | (uint64(frame[2]) << 16) | (uint64(frame[3]) << 24) |
        (uint64(frame[4]) << 32) | (uint64(frame[5]) << 40) | (uint64(frame[6]) << 48) | (uint64(frame[7]) << 56)
    cp := make([]byte, len(frame)-8)
    copy(cp, frame[8:])
    return seq, cp, true
}

type RobotClient struct {
    MemoryIndex uint32
    Capability  uint64
}

func NewClient(memoryIndex uint32, capability uint64) RobotClient {
    return RobotClient{MemoryIndex: memoryIndex, Capability: capability}
}

func (c RobotClient) Version() uint32 { return RawVersion() }
func (c RobotClient) Profile() uint32 { return Profile() }

var wrosKeepAliveSink any

//go:noinline
func wrosKeepAlive(v any) {
    wrosKeepAliveSink = v
    wrosKeepAliveSink = nil
}

func sliceAddr(b []byte, dummy *[1]byte) (uint64, uint64) {
    if len(b) == 0 {
        return uint64(uintptr(unsafe.Pointer(&dummy[0]))), 0
    }
    return uint64(uintptr(unsafe.Pointer(&b[0]))), uint64(len(b))
}

func (c RobotClient) EncodeWire(typeID uint32, bigEndian bool, src, dst []byte) (int, uint32) {
    var d1, d2 [1]byte
    var written uint64
    sp, sl := sliceAddr(src, &d1)
    dp, dl := sliceAddr(dst, &d2)
    sel := uint64(typeID)
    if bigEndian { sel |= BigEndianCDRFlag }
    if c.MemoryIndex != 0 { return 0, 22 }
    st := RawEncode(sel, c.MemoryIndex, sp, sl, dp, dl, uint64(uintptr(unsafe.Pointer(&written))))
    wrosKeepAlive(src); wrosKeepAlive(dst); wrosKeepAlive(&d1); wrosKeepAlive(&d2); wrosKeepAlive(&written)
    return int(written), st
}

func (c RobotClient) DecodeWire(typeID uint32, rmwBuffer bool, src, dst []byte) (int, uint32) {
    var d1, d2 [1]byte
    var written uint64
    sp, sl := sliceAddr(src, &d1)
    dp, dl := sliceAddr(dst, &d2)
    sel := uint64(typeID)
    if rmwBuffer { sel |= RMWBufferFlag }
    if c.MemoryIndex != 0 { return 0, 22 }
    st := RawDecode(sel, c.MemoryIndex, sp, sl, dp, dl, uint64(uintptr(unsafe.Pointer(&written))))
    wrosKeepAlive(src); wrosKeepAlive(dst); wrosKeepAlive(&d1); wrosKeepAlive(&d2); wrosKeepAlive(&written)
    return int(written), st
}

func (c RobotClient) FeedbackSubmit(req, dst []byte) (int, uint32) {
    var d1, d2 [1]byte
    var written uint64
    sp, sl := sliceAddr(req, &d1)
    dp, dl := sliceAddr(dst, &d2)
    if c.MemoryIndex != 0 { return 0, 22 }
    st := RawFeedbackSubmit(c.Capability, c.MemoryIndex, sp, sl, dp, dl, uint64(uintptr(unsafe.Pointer(&written))))
    wrosKeepAlive(req); wrosKeepAlive(dst); wrosKeepAlive(&d1); wrosKeepAlive(&d2); wrosKeepAlive(&written)
    return int(written), st
}

func (c RobotClient) FeedbackTake(req, dst []byte) (int, uint32) {
    var d1, d2 [1]byte
    var written uint64
    sp, sl := sliceAddr(req, &d1)
    dp, dl := sliceAddr(dst, &d2)
    if c.MemoryIndex != 0 { return 0, 22 }
    st := RawFeedbackTake(c.Capability, c.MemoryIndex, sp, sl, dp, dl, uint64(uintptr(unsafe.Pointer(&written))))
    wrosKeepAlive(req); wrosKeepAlive(dst); wrosKeepAlive(&d1); wrosKeepAlive(&d2); wrosKeepAlive(&written)
    return int(written), st
}

func (c RobotClient) CommandSubmit(req, dst []byte) (int, uint32) {
    var d1, d2 [1]byte
    var written uint64
    sp, sl := sliceAddr(req, &d1)
    dp, dl := sliceAddr(dst, &d2)
    if c.MemoryIndex != 0 { return 0, 22 }
    st := RawCommandSubmit(c.Capability, c.MemoryIndex, sp, sl, dp, dl, uint64(uintptr(unsafe.Pointer(&written))))
    wrosKeepAlive(req); wrosKeepAlive(dst); wrosKeepAlive(&d1); wrosKeepAlive(&d2); wrosKeepAlive(&written)
    return int(written), st
}

func (c RobotClient) CommandResult(req, dst []byte) (int, uint32) {
    var d1, d2 [1]byte
    var written uint64
    sp, sl := sliceAddr(req, &d1)
    dp, dl := sliceAddr(dst, &d2)
    if c.MemoryIndex != 0 { return 0, 22 }
    st := RawCommandResult(c.Capability, c.MemoryIndex, sp, sl, dp, dl, uint64(uintptr(unsafe.Pointer(&written))))
    wrosKeepAlive(req); wrosKeepAlive(dst); wrosKeepAlive(&d1); wrosKeepAlive(&d2); wrosKeepAlive(&written)
    return int(written), st
}

var officialRecordChunks = []string{
    ",__wasi_fdstat_t,__wasi_filestat_t,__wasi_prestat_t,__wasi_iovec_t,__wasi_ciovec_t,__wasi_subscription_t,__wasi_event_t,__wasi_subscription_clock_t,__wasi_subscription_fd_readwrite_t,__wasi_dirent_t,__wasi_fdstat_set_flags_arg,__wasi_path_open_arg,__wasi_clockid_t,__wasi_errno_t,__wasi_rights_t,__wasi_whence_t,__wasi_prestat_dir_t,__wasi_exitcode_t,",
}
var routeChunks = []string{
    ",/wasi/read,/wasi/publish,/wasi/call,",
}
var feedbackRouteChunks = []string{
    ",/wasi/read,",
}
var commandRouteChunks = []string{
    ",/wasi/publish,/wasi/call,",
}

func buildChunkSet(chunks []string) map[string]struct{} {
    m := make(map[string]struct{})
    for _, ch := range chunks {
        for _, part := range strings.Split(ch, ",") {
            if part != "" { m[part] = struct{}{} }
        }
    }
    return m
}

var officialRecordSet = buildChunkSet(officialRecordChunks)
var routeSet = buildChunkSet(routeChunks)
var feedbackRouteSet = buildChunkSet(feedbackRouteChunks)
var commandRouteSet = buildChunkSet(commandRouteChunks)

func HasOfficialRecord(name string) bool { _, ok := officialRecordSet[name]; return ok }
func HasRoute(endpoint string) bool { _, ok := routeSet[endpoint]; return ok }
func RouteRole(endpoint string) string {
    if _, ok := feedbackRouteSet[endpoint]; ok { return "feedback" }
    if _, ok := commandRouteSet[endpoint]; ok { return "command" }
    return ""
}
func AgpPageCount(totalLen uint64, pageCap uint32) uint64 {
    if totalLen == 0 || pageCap == 0 { return 0 }
    c := uint64(pageCap)
    return (totalLen - 1) / c + 1
}

func RtOpName(typeID uint32) (string, bool) {
    return "", false
}

type AgpPage struct {
    Flags      uint32
    TotalLen   uint64
    PageOffset uint32
    PageLen    uint32
    Payload    []byte
}

func EncodeAgpPage(flags uint32, totalLen uint64, pageOffset uint32, payload, out []byte) (int, bool) {
    if uint64(len(payload)) > 0xffffffff { return 0, false }
    if uint64(pageOffset)+uint64(len(payload)) > totalLen { return 0, false }
    need := 24 + len(payload)
    if len(out) < need { return 0, false }
    out[0], out[1], out[2], out[3] = 0x41, 0x47, 0x50, 0x01
    out[4], out[5], out[6], out[7] = byte(flags), byte(flags>>8), byte(flags>>16), byte(flags>>24)
    out[8], out[9], out[10], out[11] = byte(totalLen), byte(totalLen>>8), byte(totalLen>>16), byte(totalLen>>24)
    out[12], out[13], out[14], out[15] = byte(totalLen>>32), byte(totalLen>>40), byte(totalLen>>48), byte(totalLen>>56)
    out[16], out[17], out[18], out[19] = byte(pageOffset), byte(pageOffset>>8), byte(pageOffset>>16), byte(pageOffset>>24)
    plen := uint32(len(payload))
    out[20], out[21], out[22], out[23] = byte(plen), byte(plen>>8), byte(plen>>16), byte(plen>>24)
    copy(out[24:need], payload)
    return need, true
}

func DecodeAgpPage(frame []byte) (AgpPage, bool) {
    var res AgpPage
    if len(frame) < 24 || frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01 {
        return res, false
    }
    flags := uint32(frame[4]) | (uint32(frame[5]) << 8) | (uint32(frame[6]) << 16) | (uint32(frame[7]) << 24)
    totalLen := uint64(frame[8]) | (uint64(frame[9]) << 8) | (uint64(frame[10]) << 16) | (uint64(frame[11]) << 24) |
        (uint64(frame[12]) << 32) | (uint64(frame[13]) << 40) | (uint64(frame[14]) << 48) | (uint64(frame[15]) << 56)
    off := uint32(frame[16]) | (uint32(frame[17]) << 8) | (uint32(frame[18]) << 16) | (uint32(frame[19]) << 24)
    plen := uint32(frame[20]) | (uint32(frame[21]) << 8) | (uint32(frame[22]) << 16) | (uint32(frame[23]) << 24)
    if 24+uint64(plen) != uint64(len(frame)) { return res, false }
    if uint64(off)+uint64(plen) > totalLen { return res, false }
    cp := make([]byte, plen)
    copy(cp, frame[24:])
    return AgpPage{Flags: flags, TotalLen: totalLen, PageOffset: off, PageLen: plen, Payload: cp}, true
}

func (c RobotClient) DecodeObservation(data []byte) (ObservationRecord, bool) { return DecodeObservation(data) }
func (c RobotClient) EncodeObservation(rec ObservationRecord, out []byte) (int, bool) { return rec.Encode(out) }
func (c RobotClient) SubmitCommandSeq(seq uint64, payload, dst []byte) (int, uint32) {
    env := make([]byte, 8+len(payload))
    n, ok := EncodeCommandEnvelope(seq, payload, env)
    if !ok { return 0, 22 }
    return c.CommandSubmit(env[:n], dst)
}
func (c RobotClient) SubmitFeedbackSeq(seq uint64, payload, dst []byte) (int, uint32) {
    env := make([]byte, 8+len(payload))
    n, ok := EncodeCommandEnvelope(seq, payload, env)
    if !ok { return 0, 22 }
    return c.FeedbackSubmit(env[:n], dst)
}
func (c RobotClient) EncodeObservationWire(rec ObservationRecord, typeID uint32, bigEndian bool, dst []byte) (int, uint32) {
    size := len(sampleFrameBytes)
    if rec.wire != nil { size = len(rec.wire) }
    raw := make([]byte, size)
    n, ok := rec.Encode(raw)
    if !ok { return 0, 22 }
    return c.EncodeWire(typeID, bigEndian, raw[:n], dst)
}

const DomainDOF = 8
const DomainControlHz = 1000
const (
    WASI_RIGHT_FD_READ int32 = 2
    WASI_RIGHT_FD_SEEK int32 = 4
    WASI_RIGHT_FD_WRITE int32 = 64
    WASI_RIGHT_PATH_OPEN int32 = 8192
    WASI_CLOCK_REALTIME int32 = 0
    WASI_CLOCK_MONOTONIC int32 = 1
    WASI_EVENT_CLOCK int32 = 0
    WASI_ERRNO_SUCCESS int32 = 0
)

func wrosReadI32Le(b []byte, off int) int32 {
    u := uint32(b[off]) | (uint32(b[off+1]) << 8) | (uint32(b[off+2]) << 16) | (uint32(b[off+3]) << 24)
    return int32(u)
}
func wrosWriteI32Le(b []byte, off int, v int32) {
    u := uint32(v)
    b[off] = byte(u); b[off+1] = byte(u >> 8); b[off+2] = byte(u >> 16); b[off+3] = byte(u >> 24)
}

const WasiRightsModeCmdMagic int32 = 1465000705
type WasiRightsModeCmd struct {
    FdNum int32
    FiletypeCode int32
    FdflagsMask int32
    RightsBaseMask int32
    NoinheritEnvBit int32
}
func SampleWasiRightsModeCmd() WasiRightsModeCmd {
    return WasiRightsModeCmd{ FdNum: 3, FiletypeCode: 3, FdflagsMask: 4, RightsBaseMask: 8198, NoinheritEnvBit: 1 }
}
func (r WasiRightsModeCmd) Validate() bool {
    if r.FdNum < 0 || r.FdNum > 1024 { return false }
    if r.FiletypeCode < 0 || r.FiletypeCode > 7 { return false }
    if r.FdflagsMask < 0 || r.FdflagsMask > 31 { return false }
    if r.RightsBaseMask < 0 || r.RightsBaseMask > 65535 { return false }
    if r.NoinheritEnvBit < 0 || r.NoinheritEnvBit > 1 { return false }
    return true
}
func (r WasiRightsModeCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, WasiRightsModeCmdMagic)
    wrosWriteI32Le(out, 4, r.FdNum)
    wrosWriteI32Le(out, 8, r.FiletypeCode)
    wrosWriteI32Le(out, 12, r.FdflagsMask)
    wrosWriteI32Le(out, 16, r.RightsBaseMask)
    wrosWriteI32Le(out, 20, r.NoinheritEnvBit)
    return 24
}
func DecodeWasiRightsModeCmd(data []byte) (WasiRightsModeCmd, bool) {
    var r WasiRightsModeCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != WasiRightsModeCmdMagic { return r, false }
    r.FdNum = wrosReadI32Le(data, 4)
    r.FiletypeCode = wrosReadI32Le(data, 8)
    r.FdflagsMask = wrosReadI32Le(data, 12)
    r.RightsBaseMask = wrosReadI32Le(data, 16)
    r.NoinheritEnvBit = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const WasiFdReadWriteCmdMagic int32 = 1465000706
type WasiFdReadWriteCmd struct {
    FdNum int32
    IoOpCode int32
    IovLenBytes int32
    SeekWhenceCode int32
    SeekOffset int32
}
func SampleWasiFdReadWriteCmd() WasiFdReadWriteCmd {
    return WasiFdReadWriteCmd{ FdNum: 1, IoOpCode: 1, IovLenBytes: 4096, SeekWhenceCode: 0, SeekOffset: 0 }
}
func (r WasiFdReadWriteCmd) Validate() bool {
    if r.FdNum < 0 || r.FdNum > 1024 { return false }
    if r.IoOpCode < 0 || r.IoOpCode > 3 { return false }
    if r.IovLenBytes < 0 || r.IovLenBytes > 1048576 { return false }
    if r.SeekWhenceCode < 0 || r.SeekWhenceCode > 2 { return false }
    if r.SeekOffset < -1048576 || r.SeekOffset > 1048576 { return false }
    return true
}
func (r WasiFdReadWriteCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, WasiFdReadWriteCmdMagic)
    wrosWriteI32Le(out, 4, r.FdNum)
    wrosWriteI32Le(out, 8, r.IoOpCode)
    wrosWriteI32Le(out, 12, r.IovLenBytes)
    wrosWriteI32Le(out, 16, r.SeekWhenceCode)
    wrosWriteI32Le(out, 20, r.SeekOffset)
    return 24
}
func DecodeWasiFdReadWriteCmd(data []byte) (WasiFdReadWriteCmd, bool) {
    var r WasiFdReadWriteCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != WasiFdReadWriteCmdMagic { return r, false }
    r.FdNum = wrosReadI32Le(data, 4)
    r.IoOpCode = wrosReadI32Le(data, 8)
    r.IovLenBytes = wrosReadI32Le(data, 12)
    r.SeekWhenceCode = wrosReadI32Le(data, 16)
    r.SeekOffset = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const WasiClockPollSubCmdMagic int32 = 1465000707
type WasiClockPollSubCmd struct {
    ClockId int32
    TimeoutUs int32
    PrecisionUs int32
    AbsTimeBit int32
    SubTagId int32
}
func SampleWasiClockPollSubCmd() WasiClockPollSubCmd {
    return WasiClockPollSubCmd{ ClockId: 1, TimeoutUs: 10000, PrecisionUs: 100, AbsTimeBit: 0, SubTagId: 42 }
}
func (r WasiClockPollSubCmd) Validate() bool {
    if r.ClockId < 0 || r.ClockId > 3 { return false }
    if r.TimeoutUs < 1 || r.TimeoutUs > 10000000 { return false }
    if r.PrecisionUs < 0 || r.PrecisionUs > 100000 { return false }
    if r.AbsTimeBit < 0 || r.AbsTimeBit > 1 { return false }
    if r.SubTagId < 1 || r.SubTagId > 99999 { return false }
    return true
}
func (r WasiClockPollSubCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, WasiClockPollSubCmdMagic)
    wrosWriteI32Le(out, 4, r.ClockId)
    wrosWriteI32Le(out, 8, r.TimeoutUs)
    wrosWriteI32Le(out, 12, r.PrecisionUs)
    wrosWriteI32Le(out, 16, r.AbsTimeBit)
    wrosWriteI32Le(out, 20, r.SubTagId)
    return 24
}
func DecodeWasiClockPollSubCmd(data []byte) (WasiClockPollSubCmd, bool) {
    var r WasiClockPollSubCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != WasiClockPollSubCmdMagic { return r, false }
    r.ClockId = wrosReadI32Le(data, 4)
    r.TimeoutUs = wrosReadI32Le(data, 8)
    r.PrecisionUs = wrosReadI32Le(data, 12)
    r.AbsTimeBit = wrosReadI32Le(data, 16)
    r.SubTagId = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const WasiFdStatTelemetryMagic int32 = 1465000708
type WasiFdStatTelemetry struct {
    FsFiletypeCode int32
    FsFlagsMask int32
    BytesXferred int32
    ErrnoCode int32
    MonotonicTicksUs int32
}
func SampleWasiFdStatTelemetry() WasiFdStatTelemetry {
    return WasiFdStatTelemetry{ FsFiletypeCode: 4, FsFlagsMask: 4, BytesXferred: 4096, ErrnoCode: 0, MonotonicTicksUs: 12500 }
}
func (r WasiFdStatTelemetry) Validate() bool {
    if r.FsFiletypeCode < 0 || r.FsFiletypeCode > 7 { return false }
    if r.FsFlagsMask < 0 || r.FsFlagsMask > 31 { return false }
    if r.BytesXferred < 0 || r.BytesXferred > 10485760 { return false }
    if r.ErrnoCode < 0 || r.ErrnoCode > 76 { return false }
    if r.MonotonicTicksUs < 0 || r.MonotonicTicksUs > 10000000 { return false }
    return true
}
func (r WasiFdStatTelemetry) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, WasiFdStatTelemetryMagic)
    wrosWriteI32Le(out, 4, r.FsFiletypeCode)
    wrosWriteI32Le(out, 8, r.FsFlagsMask)
    wrosWriteI32Le(out, 12, r.BytesXferred)
    wrosWriteI32Le(out, 16, r.ErrnoCode)
    wrosWriteI32Le(out, 20, r.MonotonicTicksUs)
    return 24
}
func DecodeWasiFdStatTelemetry(data []byte) (WasiFdStatTelemetry, bool) {
    var r WasiFdStatTelemetry
    if len(data) != 24 || wrosReadI32Le(data, 0) != WasiFdStatTelemetryMagic { return r, false }
    r.FsFiletypeCode = wrosReadI32Le(data, 4)
    r.FsFlagsMask = wrosReadI32Le(data, 8)
    r.BytesXferred = wrosReadI32Le(data, 12)
    r.ErrnoCode = wrosReadI32Le(data, 16)
    r.MonotonicTicksUs = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

type WasiCapabilityGrantClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewWasiCapabilityGrantClient(c RobotClient) *WasiCapabilityGrantClient {
    return &WasiCapabilityGrantClient{Client: c, NextSeq: 1}
}
func (s *WasiCapabilityGrantClient) VerifyPreopenFdStat(cmd WasiRightsModeCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type WasiDescriptorIoClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewWasiDescriptorIoClient(c RobotClient) *WasiDescriptorIoClient {
    return &WasiDescriptorIoClient{Client: c, NextSeq: 1}
}
func (s *WasiDescriptorIoClient) ExecuteBoundedFdIo(cmd WasiFdReadWriteCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type WasiClockPollClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewWasiClockPollClient(c RobotClient) *WasiClockPollClient {
    return &WasiClockPollClient{Client: c, NextSeq: 1}
}
func (s *WasiClockPollClient) SampleClockAndPoll(cmd WasiClockPollSubCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type WasiFdStatTelemetryClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewWasiFdStatTelemetryClient(c RobotClient) *WasiFdStatTelemetryClient {
    return &WasiFdStatTelemetryClient{Client: c, NextSeq: 1}
}
func (s *WasiFdStatTelemetryClient) DecodeFdStatStruct(cmd WasiFdStatTelemetry, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitFeedbackSeq(seq, wire[:], dst)
}

var nativeMethodChunks = []string{
    ",wasi::args_get,wasi::args_sizes_get,wasi::environ_get,wasi::clock_time_get,wasi::clock_res_get,wasi::fd_close,wasi::fd_fdstat_get,wasi::fd_fdstat_set_flags,wasi::fd_prestat_get,wasi::fd_prestat_dir_name,wasi::fd_read,wasi::fd_readdir,wasi::fd_seek,wasi::fd_write,wasi::path_open,wasi::poll_oneoff,wasi::random_get,wasi::proc_exit,",
}
var nativeGroupChunks = []string{
    ",wasi_snapshot_preview1,",
}
func chunkContains(chunks []string, name string) bool {
    if len(name) == 0 || strings.IndexByte(name, ',') >= 0 { return false }
    needle := "," + name + ","
    for _, ch := range chunks { if strings.Contains(ch, needle) { return true } }
    return false
}
func HasNativeMethod(name string) bool { return chunkContains(nativeMethodChunks, name) }
func HasNativeGroup(name string) bool { return chunkContains(nativeGroupChunks, name) }

const (
    MujocoSubmitBytes       = 288
    MujocoResultBytes       = 40
    MujocoStatusOutOfRange  = uint64(13)
    MujocoModel             = "humanoid.xml"
    MujocoJoint             = "abdomen_z"
    MujocoActuator          = "abdomen_z"
    MujocoActuation         = "actuator"
    MujocoNq                = 28
    MujocoNv                = 27
    MujocoNu                = 21
    MujocoDirectSteps       = 128
)

var mujocoSubmitTemplate288 = [288]byte{
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x08, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x13, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x73, 0x69, 0x6d, 0x75, 0x6c, 0x61, 0x74, 0x69, 0x6f, 0x6e, 0x2e, 0x70, 0x6f, 0x73, 0x69, 0x74,
    0x69, 0x6f, 0x6e, 0x20, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x24, 0xae, 0x95, 0x88, 0x42,
    0x51, 0x20, 0xe8, 0xf9, 0x80, 0x6a, 0x7c, 0xb1, 0x67, 0x77, 0x99, 0xb1, 0x4c, 0xe7, 0xd9, 0x15,
    0xe8, 0x2f, 0xc3, 0x3b, 0x7e, 0xf6, 0xb1, 0x69, 0x7e, 0xbc, 0xc4, 0x19, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x73, 0x69, 0x6d, 0x75, 0x6c, 0x61, 0x74, 0x69, 0x6f, 0x6e, 0x2e, 0x72, 0x61,
    0x64, 0x69, 0x61, 0x6e, 0x2e, 0x6c, 0x6f, 0x67, 0x69, 0x63, 0x61, 0x6c, 0x20, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0xdd, 0x64, 0x8e, 0xc1, 0xe0, 0x0b, 0xb0, 0xac, 0x63, 0x44, 0x0e, 0x21,
    0x22, 0xc9, 0xe3, 0xdc, 0x9b, 0xe9, 0xe6, 0x35, 0xff, 0x3b, 0xb2, 0xf7, 0x7c, 0x8a, 0x45, 0x3a,
    0x20, 0x04, 0xaa, 0x24, 0x10, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x73, 0x69, 0x6d, 0x75,
    0x6c, 0x61, 0x74, 0x69, 0x6f, 0x6e, 0x2e, 0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x04, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x6c, 0x65, 0x36, 0x34, 0x08, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
}

func wrosWriteU64Le(b []byte, off int, v uint64) {
    for i := 0; i < 8; i++ { b[off+i] = byte(v >> uint(i*8)) }
}
func wrosReadU64Le(b []byte, off int) uint64 {
    var v uint64
    for i := 0; i < 8; i++ { v |= uint64(b[off+i]) << uint(i*8) }
    return v
}
func MujocoAdmitTargetMrad(angleMrad int32) bool {
    return angleMrad >= -1000 && angleMrad <= 1000
}
func MujocoComputePdMilli(targetMrad, qposMrad, qvelMradS int32) int32 {
    diff := int64(targetMrad) - int64(qposMrad)
    num := int64(2000)*diff - int64(100)*int64(qvelMradS)
    q := num / 1000
    if q > 1000 { return 1000 }
    if q < -1000 { return -1000 }
    return int32(q)
}
func MujocoEncodeDriverSubmit(seq, deadlineNs uint64, angleMrad int32, out []byte) (int, bool) {
    if len(out) < 288 || !MujocoAdmitTargetMrad(angleMrad) { return 0, false }
    copy(out[:288], mujocoSubmitTemplate288[:])
    wrosWriteU64Le(out, 0, seq)
    wrosWriteU64Le(out, 8, deadlineNs)
    wrosWriteU64Le(out, 32, seq)
    abits := math.Float64bits(float64(angleMrad) / 1000.0)
    wrosWriteU64Le(out, 256, abits)
    wrosWriteU64Le(out, 280, deadlineNs)
    return 288, true
}
type MujocoDriverResult struct {
    RemoteStatus uint64
    BodyLen      uint64
    EchoedSeq    uint64
}
func MujocoDecodeDriverResult(frame []byte) (MujocoDriverResult, bool) {
    var res MujocoDriverResult
    if len(frame) < 24 { return res, false }
    res.RemoteStatus = wrosReadU64Le(frame, 0)
    res.BodyLen = wrosReadU64Le(frame, 8)
    res.EchoedSeq = wrosReadU64Le(frame, 16)
    return res, true
}
