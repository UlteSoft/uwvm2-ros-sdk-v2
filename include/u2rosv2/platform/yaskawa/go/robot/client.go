//go:build wasm

package robot

import (
    "math"
    "strings"
    "unsafe"
    "github.com/UlteSoft/uwvm2-ros-sdk-v2/yaskawa/observation"
)

const (
    ExtensionModule  = "uwvm_ros_v2.platform_extension.yaskawa.v1"
    DefaultVersion   = uint32(512)
    DefaultProfileID = uint32(2733954916)
    HasProfile       = true
    HasRT            = false
    BigEndianCDRFlag = uint64(1) << 32
    RMWBufferFlag    = uint64(1) << 33
    ProfileCount          = 1
    WireTypeCount         = 1
    OfficialRecordCount   = 19
    OfficialConstantCount = 13
    RouteCount            = 3
    RouteSampleCount      = 3
    FeedbackRouteCount    = 1
    CommandRouteCount     = 2
    RtOpCount             = 0
    NativeMethodCount     = 16
    PROFILEMOTOROS2020 = uint32(2733954916)
    WIRETYPEMOTOROS2INTERFACESERRORINFO = uint32(1)
    CONSTMOTOROS2INTERFACESMSGMOTIONREADYREADY = int32(0)
    CONSTMOTOROS2INTERFACESMSGMOTIONREADYNOTREADYUNSPECIFIED = int32(1)
    CONSTMOTOROS2INTERFACESMSGMOTIONREADYNOTREADYALARM = int32(2)
    CONSTMOTOROS2INTERFACESMSGMOTIONREADYNOTREADYHOLD = int32(4)
    CONSTMOTOROS2INTERFACESMSGQUEUERESULTENUMQUEUESUCCESS = int32(0)
    CONSTMOTOROS2INTERFACESMSGQUEUERESULTENUMQUEUEBUSY = int32(1)
    CONSTMOTOROS2INTERFACESMSGERRORINFOERRNOTINREMOTE = int32(1027)
    CONSTMOTOROS2INTERFACESSRVSTARTTRAJMODERESULTOK = int32(0)
    CONSTMOTOROS2INTERFACESMSGMOTIONREADYNOTREADYESTOP = int32(8)
    CONSTMOTOROS2INTERFACESMSGMOTIONREADYNOTREADYSERVOOFF = int32(16)
    CONSTMOTOROS2INTERFACESMSGQUEUERESULTENUMQUEUEINVALIDDATA = int32(2)
    CONSTMOTOROS2INTERFACESMSGERRORINFOERRINVALIDFRAME = int32(1028)
    CONSTMOTOROS2INTERFACESSRVSTARTTRAJMODERESULTNOTREADY = int32(1)
)

var sampleFrameBytes = []byte{0x00, 0x01, 0x00, 0x00, 0x03, 0x04, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00, 0xfe, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xe8, 0x03, 0x00, 0x00}

func SampleFrame() []byte {
    cp := make([]byte, len(sampleFrameBytes))
    copy(cp, sampleFrameBytes)
    return cp
}

type ObservationRecord struct {
    wire []byte
    positions [4]int
    Number uint32
    SubCode int32
    DatetimeSec int32
    DatetimeNanosec uint32
}

func SampleObservation() ObservationRecord {
    return ObservationRecord{
        Number: uint32(1027),
        SubCode: int32(-2),
        DatetimeSec: int32(-1),
        DatetimeNanosec: uint32(1000),
    }
}

var sampleObsReqs = [][2]int{{0, 0}, {2, 0}, {3, 0}, {4, 0}}

func DecodeObservation(data []byte) (ObservationRecord, bool) {
    var rec ObservationRecord
    var bits [4]uint64
    data = append([]byte(nil), data...)
    if !observation.ProjectBatchAt(data, 1, sampleObsReqs, bits[:], rec.positions[:]) { return rec, false }
    rec.wire = data
    rec.Number = uint32(bits[0])
    rec.SubCode = int32(bits[1])
    rec.DatetimeSec = int32(bits[2])
    rec.DatetimeNanosec = uint32(bits[3])
    return rec, true
}

func (rec ObservationRecord) Encode(out []byte) (int, bool) {
    wire := rec.wire
    if wire == nil { wire = sampleFrameBytes }
    if len(out) < len(wire) { return 0, false }
    copy(out, wire)
    at0 := 4
    if rec.wire != nil { at0 = rec.positions[0] }
    { bw := uint64(rec.Number)
      out[at0+0] = byte(bw >> 0)
      out[at0+1] = byte(bw >> 8)
      out[at0+2] = byte(bw >> 16)
      out[at0+3] = byte(bw >> 24)
    }
    if wire[1] == 0 { for a, b := at0, at0+3; a < b; a, b = a+1, b-1 { out[a], out[b] = out[b], out[a] } }
    at1 := 20
    if rec.wire != nil { at1 = rec.positions[1] }
    { bw := uint64(rec.SubCode)
      out[at1+0] = byte(bw >> 0)
      out[at1+1] = byte(bw >> 8)
      out[at1+2] = byte(bw >> 16)
      out[at1+3] = byte(bw >> 24)
    }
    if wire[1] == 0 { for a, b := at1, at1+3; a < b; a, b = a+1, b-1 { out[a], out[b] = out[b], out[a] } }
    at2 := 24
    if rec.wire != nil { at2 = rec.positions[2] }
    { bw := uint64(rec.DatetimeSec)
      out[at2+0] = byte(bw >> 0)
      out[at2+1] = byte(bw >> 8)
      out[at2+2] = byte(bw >> 16)
      out[at2+3] = byte(bw >> 24)
    }
    if wire[1] == 0 { for a, b := at2, at2+3; a < b; a, b = a+1, b-1 { out[a], out[b] = out[b], out[a] } }
    at3 := 28
    if rec.wire != nil { at3 = rec.positions[3] }
    { bw := uint64(rec.DatetimeNanosec)
      out[at3+0] = byte(bw >> 0)
      out[at3+1] = byte(bw >> 8)
      out[at3+2] = byte(bw >> 16)
      out[at3+3] = byte(bw >> 24)
    }
    if wire[1] == 0 { for a, b := at3, at3+3; a < b; a, b = a+1, b-1 { out[a], out[b] = out[b], out[a] } }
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
    ",motoros2_interfaces/ErrorInfo,motoros2_interfaces/msg/ErrorInfo,motoros2_interfaces/msg/MotionReady,motoros2_interfaces/msg/QueueResultEnum,motoros2_interfaces/srv/StartTrajMode_Request,motoros2_interfaces/srv/StartTrajMode_Response,motoros2_interfaces/srv/StopTrajMode_Request,motoros2_interfaces/srv/StopTrajMode_Response,motoros2_interfaces/srv/ReadSingleIO_Request,motoros2_interfaces/srv/ReadSingleIO_Response,motoros2_interfaces/srv/WriteSingleIO_Request,motoros2_interfaces/srv/WriteSingleIO_Response,motoros2_interfaces/srv/ResetError_Request,motoros2_interfaces/srv/ResetError_Response,motoros2_interfaces/msg/LogItem,motoros2_interfaces/srv/StartPointQueueMode_Request,motoros2_interfaces/srv/StartPointQueueMode_Response,motoros2_interfaces/srv/SelectTool_Request,motoros2_interfaces/srv/SelectTool_Response,",
}
var routeChunks = []string{
    ",/yaskawa/read,/yaskawa/publish,/yaskawa/call,",
}
var feedbackRouteChunks = []string{
    ",/yaskawa/read,",
}
var commandRouteChunks = []string{
    ",/yaskawa/publish,/yaskawa/call,",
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

const DomainDOF = 6
const DomainControlHz = 250
const (
    MOTOROS2_READY_CODE int32 = 0
    MOTOROS2_SERVOS_ON int32 = 1
    MOTOROS2_TRAJ_ACTIVE int32 = 1
    MOTOROS2_TRAJ_ABORT int32 = 2
    MOTOROS2_ERR_NOT_READY int32 = 1027
    MOTOROS2_IO_INPUT int32 = 0
    MOTOROS2_IO_OUTPUT int32 = 1
    MOTOROS2_GROUP_R1 int32 = 0
)

func wrosReadI32Le(b []byte, off int) int32 {
    u := uint32(b[off]) | (uint32(b[off+1]) << 8) | (uint32(b[off+2]) << 16) | (uint32(b[off+3]) << 24)
    return int32(u)
}
func wrosWriteI32Le(b []byte, off int, v int32) {
    u := uint32(v)
    b[off] = byte(u); b[off+1] = byte(u >> 8); b[off+2] = byte(u >> 16); b[off+3] = byte(u >> 24)
}

const MotoRos2TrajModeCmdMagic int32 = 1465000961
type MotoRos2TrajModeCmd struct {
    TrajModeOp int32
    ServoEnableBit int32
    MotionGroupIdx int32
    ClearAlarmBit int32
    WatchdogMs int32
}
func SampleMotoRos2TrajModeCmd() MotoRos2TrajModeCmd {
    return MotoRos2TrajModeCmd{ TrajModeOp: 1, ServoEnableBit: 1, MotionGroupIdx: 0, ClearAlarmBit: 1, WatchdogMs: 100 }
}
func (r MotoRos2TrajModeCmd) Validate() bool {
    if r.TrajModeOp < 0 || r.TrajModeOp > 3 { return false }
    if r.ServoEnableBit < 0 || r.ServoEnableBit > 1 { return false }
    if r.MotionGroupIdx < 0 || r.MotionGroupIdx > 3 { return false }
    if r.ClearAlarmBit < 0 || r.ClearAlarmBit > 1 { return false }
    if r.WatchdogMs < 10 || r.WatchdogMs > 5000 { return false }
    return true
}
func (r MotoRos2TrajModeCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, MotoRos2TrajModeCmdMagic)
    wrosWriteI32Le(out, 4, r.TrajModeOp)
    wrosWriteI32Le(out, 8, r.ServoEnableBit)
    wrosWriteI32Le(out, 12, r.MotionGroupIdx)
    wrosWriteI32Le(out, 16, r.ClearAlarmBit)
    wrosWriteI32Le(out, 20, r.WatchdogMs)
    return 24
}
func DecodeMotoRos2TrajModeCmd(data []byte) (MotoRos2TrajModeCmd, bool) {
    var r MotoRos2TrajModeCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != MotoRos2TrajModeCmdMagic { return r, false }
    r.TrajModeOp = wrosReadI32Le(data, 4)
    r.ServoEnableBit = wrosReadI32Le(data, 8)
    r.MotionGroupIdx = wrosReadI32Le(data, 12)
    r.ClearAlarmBit = wrosReadI32Le(data, 16)
    r.WatchdogMs = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const MotoRos2JointTrajPtCmdMagic int32 = 1465000962
type MotoRos2JointTrajPtCmd struct {
    GroupIdx int32
    JointIdx int32
    PosMrad int32
    VelMradS int32
    TimeFromStartMs int32
}
func SampleMotoRos2JointTrajPtCmd() MotoRos2JointTrajPtCmd {
    return MotoRos2JointTrajPtCmd{ GroupIdx: 0, JointIdx: 2, PosMrad: 523, VelMradS: 800, TimeFromStartMs: 40 }
}
func (r MotoRos2JointTrajPtCmd) Validate() bool {
    if r.GroupIdx < 0 || r.GroupIdx > 3 { return false }
    if r.JointIdx < 0 || r.JointIdx > 5 { return false }
    if r.PosMrad < -3142 || r.PosMrad > 3142 { return false }
    if r.VelMradS < -4000 || r.VelMradS > 4000 { return false }
    if r.TimeFromStartMs < 4 || r.TimeFromStartMs > 30000 { return false }
    return true
}
func (r MotoRos2JointTrajPtCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, MotoRos2JointTrajPtCmdMagic)
    wrosWriteI32Le(out, 4, r.GroupIdx)
    wrosWriteI32Le(out, 8, r.JointIdx)
    wrosWriteI32Le(out, 12, r.PosMrad)
    wrosWriteI32Le(out, 16, r.VelMradS)
    wrosWriteI32Le(out, 20, r.TimeFromStartMs)
    return 24
}
func DecodeMotoRos2JointTrajPtCmd(data []byte) (MotoRos2JointTrajPtCmd, bool) {
    var r MotoRos2JointTrajPtCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != MotoRos2JointTrajPtCmdMagic { return r, false }
    r.GroupIdx = wrosReadI32Le(data, 4)
    r.JointIdx = wrosReadI32Le(data, 8)
    r.PosMrad = wrosReadI32Le(data, 12)
    r.VelMradS = wrosReadI32Le(data, 16)
    r.TimeFromStartMs = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const MotoRos2SingleIoCmdMagic int32 = 1465000963
type MotoRos2SingleIoCmd struct {
    IoWriteBit int32
    IoAddress int32
    IoByteVal int32
    GroupIoWidth int32
    RegisterVal int32
}
func SampleMotoRos2SingleIoCmd() MotoRos2SingleIoCmd {
    return MotoRos2SingleIoCmd{ IoWriteBit: 1, IoAddress: 1001, IoByteVal: 1, GroupIoWidth: 8, RegisterVal: 42 }
}
func (r MotoRos2SingleIoCmd) Validate() bool {
    if r.IoWriteBit < 0 || r.IoWriteBit > 1 { return false }
    if r.IoAddress < 1 || r.IoAddress > 4096 { return false }
    if r.IoByteVal < 0 || r.IoByteVal > 255 { return false }
    if r.GroupIoWidth < 1 || r.GroupIoWidth > 16 { return false }
    if r.RegisterVal < 0 || r.RegisterVal > 65535 { return false }
    return true
}
func (r MotoRos2SingleIoCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, MotoRos2SingleIoCmdMagic)
    wrosWriteI32Le(out, 4, r.IoWriteBit)
    wrosWriteI32Le(out, 8, r.IoAddress)
    wrosWriteI32Le(out, 12, r.IoByteVal)
    wrosWriteI32Le(out, 16, r.GroupIoWidth)
    wrosWriteI32Le(out, 20, r.RegisterVal)
    return 24
}
func DecodeMotoRos2SingleIoCmd(data []byte) (MotoRos2SingleIoCmd, bool) {
    var r MotoRos2SingleIoCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != MotoRos2SingleIoCmdMagic { return r, false }
    r.IoWriteBit = wrosReadI32Le(data, 4)
    r.IoAddress = wrosReadI32Le(data, 8)
    r.IoByteVal = wrosReadI32Le(data, 12)
    r.GroupIoWidth = wrosReadI32Le(data, 16)
    r.RegisterVal = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const MotoRos2ControllerTelemetryMagic int32 = 1465000964
type MotoRos2ControllerTelemetry struct {
    MotionReadyBit int32
    ErrorCode int32
    ServosOnBit int32
    MeasQMrad int32
    TeachPendantMode int32
}
func SampleMotoRos2ControllerTelemetry() MotoRos2ControllerTelemetry {
    return MotoRos2ControllerTelemetry{ MotionReadyBit: 1, ErrorCode: 1027, ServosOnBit: 1, MeasQMrad: 522, TeachPendantMode: 2 }
}
func (r MotoRos2ControllerTelemetry) Validate() bool {
    if r.MotionReadyBit < 0 || r.MotionReadyBit > 1 { return false }
    if r.ErrorCode < 0 || r.ErrorCode > 9999 { return false }
    if r.ServosOnBit < 0 || r.ServosOnBit > 1 { return false }
    if r.MeasQMrad < -3142 || r.MeasQMrad > 3142 { return false }
    if r.TeachPendantMode < 0 || r.TeachPendantMode > 2 { return false }
    return true
}
func (r MotoRos2ControllerTelemetry) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, MotoRos2ControllerTelemetryMagic)
    wrosWriteI32Le(out, 4, r.MotionReadyBit)
    wrosWriteI32Le(out, 8, r.ErrorCode)
    wrosWriteI32Le(out, 12, r.ServosOnBit)
    wrosWriteI32Le(out, 16, r.MeasQMrad)
    wrosWriteI32Le(out, 20, r.TeachPendantMode)
    return 24
}
func DecodeMotoRos2ControllerTelemetry(data []byte) (MotoRos2ControllerTelemetry, bool) {
    var r MotoRos2ControllerTelemetry
    if len(data) != 24 || wrosReadI32Le(data, 0) != MotoRos2ControllerTelemetryMagic { return r, false }
    r.MotionReadyBit = wrosReadI32Le(data, 4)
    r.ErrorCode = wrosReadI32Le(data, 8)
    r.ServosOnBit = wrosReadI32Le(data, 12)
    r.MeasQMrad = wrosReadI32Le(data, 16)
    r.TeachPendantMode = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

type MotoRos2ServoModeClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewMotoRos2ServoModeClient(c RobotClient) *MotoRos2ServoModeClient {
    return &MotoRos2ServoModeClient{Client: c, NextSeq: 1}
}
func (s *MotoRos2ServoModeClient) StartTrajectoryMode(cmd MotoRos2TrajModeCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type MotoRos2TrajQueueClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewMotoRos2TrajQueueClient(c RobotClient) *MotoRos2TrajQueueClient {
    return &MotoRos2TrajQueueClient{Client: c, NextSeq: 1}
}
func (s *MotoRos2TrajQueueClient) SendJointTrajectoryPoint(cmd MotoRos2JointTrajPtCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type MotoRos2IoRegisterClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewMotoRos2IoRegisterClient(c RobotClient) *MotoRos2IoRegisterClient {
    return &MotoRos2IoRegisterClient{Client: c, NextSeq: 1}
}
func (s *MotoRos2IoRegisterClient) WriteSingleIoAddress(cmd MotoRos2SingleIoCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type MotoRos2StatusTelemetryClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewMotoRos2StatusTelemetryClient(c RobotClient) *MotoRos2StatusTelemetryClient {
    return &MotoRos2StatusTelemetryClient{Client: c, NextSeq: 1}
}
func (s *MotoRos2StatusTelemetryClient) DecodeErrorInfoAndStatus(cmd MotoRos2ControllerTelemetry, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitFeedbackSeq(seq, wire[:], dst)
}

var nativeMethodChunks = []string{
    ",MotoRos2::Init,MotoRos2::StartTrajMode,MotoRos2::StopTrajMode,MotoRos2::ResetError,MotoRos2::StartPointQueueMode,MotoRos2::QueueTrajPoint,MotoRos2::ReadSingleIO,MotoRos2::WriteSingleIO,MotoRos2::ReadGroupIO,MotoRos2::WriteGroupIO,MotoRos2::ReadMRegister,MotoRos2::WriteMRegister,MotoRos2::GetMotionReady,MotoRos2::GetErrorInfo,MotoRos2::SelectTool,MotoRos2::StopPointQueueMode,",
}
var nativeGroupChunks = []string{
    ",motoros2_interfaces,motoros2_client_interface,",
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
    MujocoModel             = "urdf/sia10d.urdf"
    MujocoJoint             = "joint_s"
    MujocoActuator          = ""
    MujocoActuation         = "urdf-joint-effort"
    MujocoNq                = 7
    MujocoNv                = 7
    MujocoNu                = 0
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
