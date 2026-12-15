//go:build wasm

package robot

import (
    "math"
    "strings"
    "unsafe"
    "github.com/UlteSoft/uwvm2-ros-sdk-v2/ufactory/observation"
)

const (
    ExtensionModule  = "uwvm_ros_v2.platform_extension.ufactory.v1"
    DefaultVersion   = uint32(65536)
    DefaultProfileID = uint32(740312003)
    HasProfile       = true
    HasRT            = false
    BigEndianCDRFlag = uint64(1) << 32
    RMWBufferFlag    = uint64(1) << 33
    ProfileCount          = 2
    WireTypeCount         = 1
    OfficialRecordCount   = 20
    OfficialConstantCount = 13
    RouteCount            = 6
    RouteSampleCount      = 6
    FeedbackRouteCount    = 2
    CommandRouteCount     = 4
    RtOpCount             = 0
    NativeMethodCount     = 16
    PROFILEXARMROS2200 = uint32(2924500240)
    PROFILEXARMROS100 = uint32(740312003)
    WIRETYPEXARMMSGSIOSTATE = uint32(1)
    CONSTXARMMSGSMSGROBOTMSGMODEPOSTRAJ = int32(0)
    CONSTXARMMSGSMSGROBOTMSGMODESERVOJ = int32(1)
    CONSTXARMMSGSMSGROBOTMSGMODETEACHJ = int32(2)
    CONSTXARMMSGSMSGROBOTMSGMODECARTVEL = int32(5)
    CONSTXARMMSGSMSGROBOTMSGSTATESPORT = int32(1)
    CONSTXARMMSGSMSGROBOTMSGSTATEREADY = int32(2)
    CONSTXARMMSGSMSGROBOTMSGSTATESTOP = int32(4)
    CONSTXARMMSGSMSGIOSTATEDIGITALPORTCOUNT = int32(8)
    CONSTXARMMSGSMSGROBOTMSGSTATEPAUSE = int32(3)
    CONSTXARMMSGSMSGROBOTMSGSTATESYSERROR = int32(5)
    CONSTXARMMSGSMSGROBOTMSGMODECARTLINEAR = int32(4)
    CONSTXARMMSGSMSGROBOTMSGMODEJOG = int32(6)
    CONSTXARMMSGSMSGIOSTATECGPIOINPUTCOUNT = int32(16)
)

var sampleFrameBytes = []byte{0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xa0, 0x3f, 0x00, 0x00, 0x60, 0x40}

func SampleFrame() []byte {
    cp := make([]byte, len(sampleFrameBytes))
    copy(cp, sampleFrameBytes)
    return cp
}

type ObservationRecord struct {
    wire []byte
    positions [4]int
    Digital1 int32
    Digital2 int32
    Analog1 float32
    Analog2 float32
}

func SampleObservation() ObservationRecord {
    return ObservationRecord{
        Digital1: int32(1),
        Digital2: int32(0),
        Analog1: float32(1.25),
        Analog2: float32(3.5),
    }
}

var sampleObsReqs = [][2]int{{0, 0}, {1, 0}, {2, 0}, {3, 0}}

func DecodeObservation(data []byte) (ObservationRecord, bool) {
    var rec ObservationRecord
    var bits [4]uint64
    data = append([]byte(nil), data...)
    if !observation.ProjectBatchAt(data, 0, sampleObsReqs, bits[:], rec.positions[:]) { return rec, false }
    rec.wire = data
    rec.Digital1 = int32(bits[0])
    rec.Digital2 = int32(bits[1])
    rec.Analog1 = math.Float32frombits(uint32(bits[2]))
    rec.Analog2 = math.Float32frombits(uint32(bits[3]))
    return rec, true
}

func (rec ObservationRecord) Encode(out []byte) (int, bool) {
    wire := rec.wire
    if wire == nil { wire = sampleFrameBytes }
    if len(out) < len(wire) { return 0, false }
    copy(out, wire)
    at0 := 0
    if rec.wire != nil { at0 = rec.positions[0] }
    { bw := uint64(rec.Digital1)
      out[at0+0] = byte(bw >> 0)
      out[at0+1] = byte(bw >> 8)
      out[at0+2] = byte(bw >> 16)
      out[at0+3] = byte(bw >> 24)
    }
    at1 := 4
    if rec.wire != nil { at1 = rec.positions[1] }
    { bw := uint64(rec.Digital2)
      out[at1+0] = byte(bw >> 0)
      out[at1+1] = byte(bw >> 8)
      out[at1+2] = byte(bw >> 16)
      out[at1+3] = byte(bw >> 24)
    }
    at2 := 8
    if rec.wire != nil { at2 = rec.positions[2] }
    { bw := uint64(math.Float32bits(rec.Analog1))
      out[at2+0] = byte(bw >> 0)
      out[at2+1] = byte(bw >> 8)
      out[at2+2] = byte(bw >> 16)
      out[at2+3] = byte(bw >> 24)
    }
    at3 := 12
    if rec.wire != nil { at3 = rec.positions[3] }
    { bw := uint64(math.Float32bits(rec.Analog2))
      out[at3+0] = byte(bw >> 0)
      out[at3+1] = byte(bw >> 8)
      out[at3+2] = byte(bw >> 16)
      out[at3+3] = byte(bw >> 24)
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
    ",xarm_msgs/IOState,xarm_msgs/msg/IOState,xarm_msgs/msg/RobotMsg,xarm_msgs/msg/CIOState,xarm_msgs/msg/MoveVelocity,xarm_msgs/srv/MoveJoint_Request,xarm_msgs/srv/MoveJoint_Response,xarm_msgs/srv/MoveCartesian_Request,xarm_msgs/srv/MoveCartesian_Response,xarm_msgs/srv/SetInt16_Request,xarm_msgs/srv/SetInt16_Response,xarm_msgs/srv/GripperMove_Request,xarm_msgs/srv/GripperMove_Response,xarm_msgs/srv/SetDigitalIO_Request,xarm_msgs/srv/SetDigitalIO_Response,xarm_msgs/msg/FtcSnapshot,xarm_msgs/srv/SetFloat32_Request,xarm_msgs/srv/SetFloat32_Response,xarm_msgs/srv/Call_Request,xarm_msgs/srv/Call_Response,",
}
var routeChunks = []string{
    ",/ufactory/read,/ufactory/read,/ufactory/call,/ufactory/publish,/ufactory/call,/ufactory/publish,",
}
var feedbackRouteChunks = []string{
    ",/ufactory/read,",
}
var commandRouteChunks = []string{
    ",/ufactory/call,/ufactory/publish,",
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

const DomainDOF = 7
const DomainControlHz = 250
const (
    XARM_MODE_POS_TRAJ int32 = 0
    XARM_MODE_SERVO_J int32 = 1
    XARM_MODE_JOINT_TEACH int32 = 2
    XARM_MODE_CART_VEL int32 = 5
    XARM_STATE_SPORT int32 = 1
    XARM_STATE_READY int32 = 2
    XARM_STATE_STOP int32 = 4
    XARM_ERR_NONE int32 = 0
)

func wrosReadI32Le(b []byte, off int) int32 {
    u := uint32(b[off]) | (uint32(b[off+1]) << 8) | (uint32(b[off+2]) << 16) | (uint32(b[off+3]) << 24)
    return int32(u)
}
func wrosWriteI32Le(b []byte, off int, v int32) {
    u := uint32(v)
    b[off] = byte(u); b[off+1] = byte(u >> 8); b[off+2] = byte(u >> 16); b[off+3] = byte(u >> 24)
}

const XArmAxisStateModeCmdMagic int32 = 1464999937
type XArmAxisStateModeCmd struct {
    MotionEnableBit int32
    CtrlModeCode int32
    RobotStateReq int32
    CleanErrorBit int32
    AxisDofCnt int32
}
func SampleXArmAxisStateModeCmd() XArmAxisStateModeCmd {
    return XArmAxisStateModeCmd{ MotionEnableBit: 1, CtrlModeCode: 1, RobotStateReq: 0, CleanErrorBit: 1, AxisDofCnt: 7 }
}
func (r XArmAxisStateModeCmd) Validate() bool {
    if r.MotionEnableBit < 0 || r.MotionEnableBit > 1 { return false }
    if r.CtrlModeCode < 0 || r.CtrlModeCode > 7 { return false }
    if r.RobotStateReq < 0 || r.RobotStateReq > 5 { return false }
    if r.CleanErrorBit < 0 || r.CleanErrorBit > 1 { return false }
    if r.AxisDofCnt < 5 || r.AxisDofCnt > 7 { return false }
    return true
}
func (r XArmAxisStateModeCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, XArmAxisStateModeCmdMagic)
    wrosWriteI32Le(out, 4, r.MotionEnableBit)
    wrosWriteI32Le(out, 8, r.CtrlModeCode)
    wrosWriteI32Le(out, 12, r.RobotStateReq)
    wrosWriteI32Le(out, 16, r.CleanErrorBit)
    wrosWriteI32Le(out, 20, r.AxisDofCnt)
    return 24
}
func DecodeXArmAxisStateModeCmd(data []byte) (XArmAxisStateModeCmd, bool) {
    var r XArmAxisStateModeCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != XArmAxisStateModeCmdMagic { return r, false }
    r.MotionEnableBit = wrosReadI32Le(data, 4)
    r.CtrlModeCode = wrosReadI32Le(data, 8)
    r.RobotStateReq = wrosReadI32Le(data, 12)
    r.CleanErrorBit = wrosReadI32Le(data, 16)
    r.AxisDofCnt = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const XArmServoJointCmdMagic int32 = 1464999938
type XArmServoJointCmd struct {
    ServoStreamBit int32
    AxisIndex int32
    AngleMdeg int32
    SpeedMdegS int32
    AccMdegS2 int32
}
func SampleXArmServoJointCmd() XArmServoJointCmd {
    return XArmServoJointCmd{ ServoStreamBit: 1, AxisIndex: 2, AngleMdeg: 45000, SpeedMdegS: 30000, AccMdegS2: 60000 }
}
func (r XArmServoJointCmd) Validate() bool {
    if r.ServoStreamBit < 0 || r.ServoStreamBit > 1 { return false }
    if r.AxisIndex < 0 || r.AxisIndex > 6 { return false }
    if r.AngleMdeg < -360000 || r.AngleMdeg > 360000 { return false }
    if r.SpeedMdegS < 100 || r.SpeedMdegS > 180000 { return false }
    if r.AccMdegS2 < 100 || r.AccMdegS2 > 500000 { return false }
    return true
}
func (r XArmServoJointCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, XArmServoJointCmdMagic)
    wrosWriteI32Le(out, 4, r.ServoStreamBit)
    wrosWriteI32Le(out, 8, r.AxisIndex)
    wrosWriteI32Le(out, 12, r.AngleMdeg)
    wrosWriteI32Le(out, 16, r.SpeedMdegS)
    wrosWriteI32Le(out, 20, r.AccMdegS2)
    return 24
}
func DecodeXArmServoJointCmd(data []byte) (XArmServoJointCmd, bool) {
    var r XArmServoJointCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != XArmServoJointCmdMagic { return r, false }
    r.ServoStreamBit = wrosReadI32Le(data, 4)
    r.AxisIndex = wrosReadI32Le(data, 8)
    r.AngleMdeg = wrosReadI32Le(data, 12)
    r.SpeedMdegS = wrosReadI32Le(data, 16)
    r.AccMdegS2 = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const XArmGripperIoCmdMagic int32 = 1464999939
type XArmGripperIoCmd struct {
    GripperEnableBit int32
    GripperPosTicks int32
    GripperSpeedTicks int32
    TgpioDoMask int32
    CgpioDoMask int32
}
func SampleXArmGripperIoCmd() XArmGripperIoCmd {
    return XArmGripperIoCmd{ GripperEnableBit: 1, GripperPosTicks: 450, GripperSpeedTicks: 1500, TgpioDoMask: 1, CgpioDoMask: 2 }
}
func (r XArmGripperIoCmd) Validate() bool {
    if r.GripperEnableBit < 0 || r.GripperEnableBit > 1 { return false }
    if r.GripperPosTicks < 0 || r.GripperPosTicks > 850 { return false }
    if r.GripperSpeedTicks < 100 || r.GripperSpeedTicks > 5000 { return false }
    if r.TgpioDoMask < 0 || r.TgpioDoMask > 3 { return false }
    if r.CgpioDoMask < 0 || r.CgpioDoMask > 255 { return false }
    return true
}
func (r XArmGripperIoCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, XArmGripperIoCmdMagic)
    wrosWriteI32Le(out, 4, r.GripperEnableBit)
    wrosWriteI32Le(out, 8, r.GripperPosTicks)
    wrosWriteI32Le(out, 12, r.GripperSpeedTicks)
    wrosWriteI32Le(out, 16, r.TgpioDoMask)
    wrosWriteI32Le(out, 20, r.CgpioDoMask)
    return 24
}
func DecodeXArmGripperIoCmd(data []byte) (XArmGripperIoCmd, bool) {
    var r XArmGripperIoCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != XArmGripperIoCmdMagic { return r, false }
    r.GripperEnableBit = wrosReadI32Le(data, 4)
    r.GripperPosTicks = wrosReadI32Le(data, 8)
    r.GripperSpeedTicks = wrosReadI32Le(data, 12)
    r.TgpioDoMask = wrosReadI32Le(data, 16)
    r.CgpioDoMask = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const XArmRealtimeTelemetryMagic int32 = 1464999940
type XArmRealtimeTelemetry struct {
    ErrCode int32
    WarnCode int32
    DigitalIoWord int32
    MeasQMdeg int32
    CollisionSens int32
}
func SampleXArmRealtimeTelemetry() XArmRealtimeTelemetry {
    return XArmRealtimeTelemetry{ ErrCode: 0, WarnCode: 0, DigitalIoWord: 1, MeasQMdeg: 44990, CollisionSens: 3 }
}
func (r XArmRealtimeTelemetry) Validate() bool {
    if r.ErrCode < 0 || r.ErrCode > 255 { return false }
    if r.WarnCode < 0 || r.WarnCode > 255 { return false }
    if r.DigitalIoWord < 0 || r.DigitalIoWord > 65535 { return false }
    if r.MeasQMdeg < -360000 || r.MeasQMdeg > 360000 { return false }
    if r.CollisionSens < 0 || r.CollisionSens > 5 { return false }
    return true
}
func (r XArmRealtimeTelemetry) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, XArmRealtimeTelemetryMagic)
    wrosWriteI32Le(out, 4, r.ErrCode)
    wrosWriteI32Le(out, 8, r.WarnCode)
    wrosWriteI32Le(out, 12, r.DigitalIoWord)
    wrosWriteI32Le(out, 16, r.MeasQMdeg)
    wrosWriteI32Le(out, 20, r.CollisionSens)
    return 24
}
func DecodeXArmRealtimeTelemetry(data []byte) (XArmRealtimeTelemetry, bool) {
    var r XArmRealtimeTelemetry
    if len(data) != 24 || wrosReadI32Le(data, 0) != XArmRealtimeTelemetryMagic { return r, false }
    r.ErrCode = wrosReadI32Le(data, 4)
    r.WarnCode = wrosReadI32Le(data, 8)
    r.DigitalIoWord = wrosReadI32Le(data, 12)
    r.MeasQMdeg = wrosReadI32Le(data, 16)
    r.CollisionSens = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

type XArmMotionStateClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewXArmMotionStateClient(c RobotClient) *XArmMotionStateClient {
    return &XArmMotionStateClient{Client: c, NextSeq: 1}
}
func (s *XArmMotionStateClient) EnableAndConfigureMode(cmd XArmAxisStateModeCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type XArmServoMotionClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewXArmServoMotionClient(c RobotClient) *XArmServoMotionClient {
    return &XArmServoMotionClient{Client: c, NextSeq: 1}
}
func (s *XArmServoMotionClient) SendServoJointSetpoint(cmd XArmServoJointCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type XArmGripperCioClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewXArmGripperCioClient(c RobotClient) *XArmGripperCioClient {
    return &XArmGripperCioClient{Client: c, NextSeq: 1}
}
func (s *XArmGripperCioClient) ControlGripperAndGpio(cmd XArmGripperIoCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type XArmRealtimeTelemetryClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewXArmRealtimeTelemetryClient(c RobotClient) *XArmRealtimeTelemetryClient {
    return &XArmRealtimeTelemetryClient{Client: c, NextSeq: 1}
}
func (s *XArmRealtimeTelemetryClient) DecodeIoAndErrorState(cmd XArmRealtimeTelemetry, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitFeedbackSeq(seq, wire[:], dst)
}

var nativeMethodChunks = []string{
    ",XArmAPI::motion_enable,XArmAPI::set_mode,XArmAPI::set_state,XArmAPI::clean_error,XArmAPI::clean_warn,XArmAPI::set_servo_angle,XArmAPI::set_servo_angle_j,XArmAPI::set_position,XArmAPI::set_servo_cartesian,XArmAPI::set_gripper_enable,XArmAPI::set_gripper_position,XArmAPI::set_tgpio_digital,XArmAPI::set_cgpio_digital,XArmAPI::get_state,XArmAPI::get_err_warn_code,XArmAPI::emergency_stop,",
}
var nativeGroupChunks = []string{
    ",xarm_msgs,xarm_api,XArmAPI,",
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
    MujocoModel             = "scene.xml"
    MujocoJoint             = "joint1"
    MujocoActuator          = ""
    MujocoActuation         = "actuator"
    MujocoNq                = 6
    MujocoNv                = 6
    MujocoNu                = 6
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
