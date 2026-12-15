//go:build wasm

package robot

import (
    "math"
    "strings"
    "unsafe"
    "github.com/UlteSoft/uwvm2-ros-sdk-v2/agilex/observation"
)

const (
    ExtensionModule  = "uwvm_ros_v2.platform_extension.agilex.v1"
    DefaultVersion   = uint32(771)
    DefaultProfileID = uint32(3566125322)
    HasProfile       = true
    HasRT            = false
    BigEndianCDRFlag = uint64(1) << 32
    RMWBufferFlag    = uint64(1) << 33
    ProfileCount          = 14
    WireTypeCount         = 20
    OfficialRecordCount   = 20
    OfficialConstantCount = 14
    RouteCount            = 89
    RouteSampleCount      = 16
    FeedbackRouteCount    = 66
    CommandRouteCount     = 23
    RtOpCount             = 0
    NativeMethodCount     = 16
    PROFILEBUNKERROS2010 = uint32(4088204024)
    PROFILEBUNKERROS033 = uint32(1158266563)
    PROFILEHUNTERROS2000 = uint32(602953770)
    PROFILEHUNTERROS000 = uint32(2556491372)
    PROFILELIMOROS2001 = uint32(1803409470)
    PROFILELIMOROS000 = uint32(2011160489)
    PROFILERANGERROS2001 = uint32(3843848140)
    PROFILERANGERROS010 = uint32(1994716960)
    PROFILESCOUTMINIOMNIROS033 = uint32(3115481864)
    PROFILESCOUTROS2010 = uint32(2966649747)
    PROFILESCOUTROS033 = uint32(3566125322)
    PROFILETITANROS010 = uint32(371417601)
    PROFILETRACERROS2010 = uint32(3984242740)
    PROFILETRACERROS000 = uint32(1704217659)
    WIRETYPEGEOMETRYMSGSMSGVECTOR3 = uint32(330273489)
    WIRETYPESCOUTMSGSMSGSCOUTBMSSTATUS = uint32(756478153)
    WIRETYPESTDMSGSMSGHEADER = uint32(1051438685)
    WIRETYPEGEOMETRYMSGSMSGPOSE = uint32(1403995258)
    WIRETYPESCOUTMSGSMSGSCOUTSTATUS = uint32(1545351409)
    WIRETYPEGEOMETRYMSGSMSGPOINT = uint32(1571244019)
    WIRETYPETF2MSGSMSGTFMESSAGE = uint32(1872740098)
    WIRETYPESCOUTMSGSMSGSCOUTLIGHTSTATE = uint32(1904982770)
    WIRETYPENAVMSGSMSGODOMETRY = uint32(1939916691)
    WIRETYPEGEOMETRYMSGSMSGTWISTWITHCOVARIANCE = uint32(2430634955)
    WIRETYPEGEOMETRYMSGSMSGTWIST = uint32(2728878210)
    WIRETYPEBUILTININTERFACESMSGTIME = uint32(2749373673)
    WIRETYPESCOUTMSGSMSGSCOUTMOTORSTATE = uint32(3246500489)
    WIRETYPESCOUTMSGSMSGSCOUTLIGHTCMD = uint32(3284720527)
    WIRETYPEGEOMETRYMSGSMSGQUATERNION = uint32(3542516987)
    WIRETYPEGEOMETRYMSGSMSGPOSEWITHCOVARIANCE = uint32(3617021779)
    WIRETYPEGEOMETRYMSGSMSGTRANSFORM = uint32(3634546013)
    WIRETYPEGEOMETRYMSGSMSGTRANSFORMSTAMPED = uint32(3741478445)
    WIRETYPESCOUTMSGSMSGSCOUTDRIVERSTATE = uint32(3772078606)
    WIRETYPESCOUTMSGSMSGSCOUTRSSTATUS = uint32(4263365726)
    CONSTSCOUTMSGSMSGSCOUTLIGHTCMDLIGHTBREATH = int32(2)
    CONSTSCOUTMSGSMSGSCOUTLIGHTCMDLIGHTCONSTOFF = int32(0)
    CONSTSCOUTMSGSMSGSCOUTLIGHTCMDLIGHTCONSTON = int32(1)
    CONSTSCOUTMSGSMSGSCOUTLIGHTCMDLIGHTCUSTOM = int32(3)
    CONSTSCOUTMSGSMSGSCOUTSTATUSLIGHTIDFRONT = int32(0)
    CONSTSCOUTMSGSMSGSCOUTSTATUSLIGHTIDREAR = int32(1)
    CONSTSCOUTMSGSMSGSCOUTSTATUSMOTORIDFRONTLEFT = int32(1)
    CONSTSCOUTMSGSMSGSCOUTSTATUSMOTORIDFRONTRIGHT = int32(0)
    CONSTSCOUTMSGSMSGSCOUTSTATUSMOTORIDREARLEFT = int32(3)
    CONSTSCOUTMSGSMSGSCOUTSTATUSMOTORIDREARRIGHT = int32(2)
    CONSTSCOUTMSGSMSGSCOUTSTATUSBASESTATENORMAL = int32(0)
    CONSTSCOUTMSGSMSGSCOUTSTATUSBASESTATEESTOP = int32(1)
    CONSTSCOUTMSGSMSGSCOUTSTATUSCONTROLMODERC = int32(0)
    CONSTSCOUTMSGSMSGSCOUTSTATUSCONTROLMODECAN = int32(1)
)

var sampleFrameBytes = []byte{0x00, 0x00, 0x00, 0x00, 0x00, 0x60, 0x52, 0x40, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x20, 0x48, 0x40, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf8, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00}

func SampleFrame() []byte {
    cp := make([]byte, len(sampleFrameBytes))
    copy(cp, sampleFrameBytes)
    return cp
}

type ObservationRecord struct {
    wire []byte
    positions [4]int
    Soc float64
    BatteryVoltage float64
    BatteryCurrent float64
    AlarmStatus1 uint8
}

func SampleObservation() ObservationRecord {
    return ObservationRecord{
        Soc: float64(73.5),
        BatteryVoltage: float64(48.25),
        BatteryCurrent: float64(-1.5),
        AlarmStatus1: uint8(2),
    }
}

var sampleObsReqs = [][2]int{{0, 0}, {2, 0}, {3, 0}, {5, 0}}

func DecodeObservation(data []byte) (ObservationRecord, bool) {
    var rec ObservationRecord
    var bits [4]uint64
    data = append([]byte(nil), data...)
    if !observation.ProjectBatchAt(data, 0, sampleObsReqs, bits[:], rec.positions[:]) { return rec, false }
    rec.wire = data
    rec.Soc = math.Float64frombits(bits[0])
    rec.BatteryVoltage = math.Float64frombits(bits[1])
    rec.BatteryCurrent = math.Float64frombits(bits[2])
    rec.AlarmStatus1 = uint8(bits[3])
    return rec, true
}

func (rec ObservationRecord) Encode(out []byte) (int, bool) {
    wire := rec.wire
    if wire == nil { wire = sampleFrameBytes }
    if len(out) < len(wire) { return 0, false }
    copy(out, wire)
    at0 := 0
    if rec.wire != nil { at0 = rec.positions[0] }
    { bw := math.Float64bits(rec.Soc)
      out[at0+0] = byte(bw >> 0)
      out[at0+1] = byte(bw >> 8)
      out[at0+2] = byte(bw >> 16)
      out[at0+3] = byte(bw >> 24)
      out[at0+4] = byte(bw >> 32)
      out[at0+5] = byte(bw >> 40)
      out[at0+6] = byte(bw >> 48)
      out[at0+7] = byte(bw >> 56)
    }
    at1 := 16
    if rec.wire != nil { at1 = rec.positions[1] }
    { bw := math.Float64bits(rec.BatteryVoltage)
      out[at1+0] = byte(bw >> 0)
      out[at1+1] = byte(bw >> 8)
      out[at1+2] = byte(bw >> 16)
      out[at1+3] = byte(bw >> 24)
      out[at1+4] = byte(bw >> 32)
      out[at1+5] = byte(bw >> 40)
      out[at1+6] = byte(bw >> 48)
      out[at1+7] = byte(bw >> 56)
    }
    at2 := 24
    if rec.wire != nil { at2 = rec.positions[2] }
    { bw := math.Float64bits(rec.BatteryCurrent)
      out[at2+0] = byte(bw >> 0)
      out[at2+1] = byte(bw >> 8)
      out[at2+2] = byte(bw >> 16)
      out[at2+3] = byte(bw >> 24)
      out[at2+4] = byte(bw >> 32)
      out[at2+5] = byte(bw >> 40)
      out[at2+6] = byte(bw >> 48)
      out[at2+7] = byte(bw >> 56)
    }
    at3 := 40
    if rec.wire != nil { at3 = rec.positions[3] }
    out[at3] = byte(rec.AlarmStatus1)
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
    ",builtin_interfaces/msg/Time,geometry_msgs/msg/Point,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistWithCovariance,geometry_msgs/msg/Vector3,nav_msgs/msg/Odometry,scout_msgs/msg/ScoutBmsStatus,scout_msgs/msg/ScoutDriverState,scout_msgs/msg/ScoutLightCmd,scout_msgs/msg/ScoutLightState,scout_msgs/msg/ScoutMotorState,scout_msgs/msg/ScoutRsStatus,scout_msgs/msg/ScoutStatus,std_msgs/msg/Header,tf2_msgs/msg/TFMessage,",
}
var routeChunks = []string{
    ",/bunker_rc_state,/bunker_status,/odom,/tf,/bms_status_msg,/bunker_status,/reset_odom_integrator,/ranger_light_control,/scout_light_control,/light_control,/scout_light_control,/cmd_vel,/cmd_vel,/cmd_vel,/cmd_vel,/cmd_vel,",
}
var feedbackRouteChunks = []string{
    ",/bunker_rc_state,/bunker_status,/odom,/tf,/bms_status_msg,",
}
var commandRouteChunks = []string{
    ",/reset_odom_integrator,/ranger_light_control,/scout_light_control,/light_control,/cmd_vel,",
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
const DomainControlHz = 200
const (
    AGILEX_CTRL_IDLE int32 = 0
    AGILEX_CTRL_CAN int32 = 1
    AGILEX_CTRL_RC int32 = 2
    AGILEX_LIGHT_CONST_ON int32 = 1
    AGILEX_LIGHT_BREATH int32 = 2
    AGILEX_PARK_OFF int32 = 0
    AGILEX_PARK_ON int32 = 1
    AGILEX_GRIPPER_ENABLE int32 = 1
)

func wrosReadI32Le(b []byte, off int) int32 {
    u := uint32(b[off]) | (uint32(b[off+1]) << 8) | (uint32(b[off+2]) << 16) | (uint32(b[off+3]) << 24)
    return int32(u)
}
func wrosWriteI32Le(b []byte, off int, v int32) {
    u := uint32(v)
    b[off] = byte(u); b[off+1] = byte(u >> 8); b[off+2] = byte(u >> 16); b[off+3] = byte(u >> 24)
}

const AgilexChassisModeCmdMagic int32 = 1464992513
type AgilexChassisModeCmd struct {
    CtrlModeCode int32
    ParkBrakeFlag int32
    CanBusIdx int32
    BaseStateReq int32
    WatchdogMs int32
}
func SampleAgilexChassisModeCmd() AgilexChassisModeCmd {
    return AgilexChassisModeCmd{ CtrlModeCode: 1, ParkBrakeFlag: 0, CanBusIdx: 0, BaseStateReq: 1, WatchdogMs: 100 }
}
func (r AgilexChassisModeCmd) Validate() bool {
    if r.CtrlModeCode < 0 || r.CtrlModeCode > 3 { return false }
    if r.ParkBrakeFlag < 0 || r.ParkBrakeFlag > 1 { return false }
    if r.CanBusIdx < 0 || r.CanBusIdx > 3 { return false }
    if r.BaseStateReq < 0 || r.BaseStateReq > 4 { return false }
    if r.WatchdogMs < 20 || r.WatchdogMs > 2000 { return false }
    return true
}
func (r AgilexChassisModeCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, AgilexChassisModeCmdMagic)
    wrosWriteI32Le(out, 4, r.CtrlModeCode)
    wrosWriteI32Le(out, 8, r.ParkBrakeFlag)
    wrosWriteI32Le(out, 12, r.CanBusIdx)
    wrosWriteI32Le(out, 16, r.BaseStateReq)
    wrosWriteI32Le(out, 20, r.WatchdogMs)
    return 24
}
func DecodeAgilexChassisModeCmd(data []byte) (AgilexChassisModeCmd, bool) {
    var r AgilexChassisModeCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != AgilexChassisModeCmdMagic { return r, false }
    r.CtrlModeCode = wrosReadI32Le(data, 4)
    r.ParkBrakeFlag = wrosReadI32Le(data, 8)
    r.CanBusIdx = wrosReadI32Le(data, 12)
    r.BaseStateReq = wrosReadI32Le(data, 16)
    r.WatchdogMs = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const AgilexTwistArmCmdMagic int32 = 1464992514
type AgilexTwistArmCmd struct {
    DriveModeCode int32
    ArmJointIdx int32
    LinearXMmS int32
    AngularZMradS int32
    JointPosMrad int32
}
func SampleAgilexTwistArmCmd() AgilexTwistArmCmd {
    return AgilexTwistArmCmd{ DriveModeCode: 1, ArmJointIdx: 0, LinearXMmS: 600, AngularZMradS: 300, JointPosMrad: 420 }
}
func (r AgilexTwistArmCmd) Validate() bool {
    if r.DriveModeCode < 0 || r.DriveModeCode > 3 { return false }
    if r.ArmJointIdx < 0 || r.ArmJointIdx > 5 { return false }
    if r.LinearXMmS < -3000 || r.LinearXMmS > 3000 { return false }
    if r.AngularZMradS < -2500 || r.AngularZMradS > 2500 { return false }
    if r.JointPosMrad < -3142 || r.JointPosMrad > 3142 { return false }
    return true
}
func (r AgilexTwistArmCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, AgilexTwistArmCmdMagic)
    wrosWriteI32Le(out, 4, r.DriveModeCode)
    wrosWriteI32Le(out, 8, r.ArmJointIdx)
    wrosWriteI32Le(out, 12, r.LinearXMmS)
    wrosWriteI32Le(out, 16, r.AngularZMradS)
    wrosWriteI32Le(out, 20, r.JointPosMrad)
    return 24
}
func DecodeAgilexTwistArmCmd(data []byte) (AgilexTwistArmCmd, bool) {
    var r AgilexTwistArmCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != AgilexTwistArmCmdMagic { return r, false }
    r.DriveModeCode = wrosReadI32Le(data, 4)
    r.ArmJointIdx = wrosReadI32Le(data, 8)
    r.LinearXMmS = wrosReadI32Le(data, 12)
    r.AngularZMradS = wrosReadI32Le(data, 16)
    r.JointPosMrad = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const AgilexPiperGripperCmdMagic int32 = 1464992515
type AgilexPiperGripperCmd struct {
    GripperEnableFlag int32
    StrokeUm int32
    EffortMn int32
    LightModeCode int32
    LightPct int32
}
func SampleAgilexPiperGripperCmd() AgilexPiperGripperCmd {
    return AgilexPiperGripperCmd{ GripperEnableFlag: 1, StrokeUm: 35000, EffortMn: 15000, LightModeCode: 1, LightPct: 80 }
}
func (r AgilexPiperGripperCmd) Validate() bool {
    if r.GripperEnableFlag < 0 || r.GripperEnableFlag > 1 { return false }
    if r.StrokeUm < 0 || r.StrokeUm > 70000 { return false }
    if r.EffortMn < 500 || r.EffortMn > 50000 { return false }
    if r.LightModeCode < 0 || r.LightModeCode > 3 { return false }
    if r.LightPct < 0 || r.LightPct > 100 { return false }
    return true
}
func (r AgilexPiperGripperCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, AgilexPiperGripperCmdMagic)
    wrosWriteI32Le(out, 4, r.GripperEnableFlag)
    wrosWriteI32Le(out, 8, r.StrokeUm)
    wrosWriteI32Le(out, 12, r.EffortMn)
    wrosWriteI32Le(out, 16, r.LightModeCode)
    wrosWriteI32Le(out, 20, r.LightPct)
    return 24
}
func DecodeAgilexPiperGripperCmd(data []byte) (AgilexPiperGripperCmd, bool) {
    var r AgilexPiperGripperCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != AgilexPiperGripperCmdMagic { return r, false }
    r.GripperEnableFlag = wrosReadI32Le(data, 4)
    r.StrokeUm = wrosReadI32Le(data, 8)
    r.EffortMn = wrosReadI32Le(data, 12)
    r.LightModeCode = wrosReadI32Le(data, 16)
    r.LightPct = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const AgilexPlatformTelemetryMagic int32 = 1464992516
type AgilexPlatformTelemetry struct {
    CtrlModeCode int32
    BmsVoltageMv int32
    BmsCurrentMa int32
    MeasVelMmS int32
    FaultCodeWord int32
}
func SampleAgilexPlatformTelemetry() AgilexPlatformTelemetry {
    return AgilexPlatformTelemetry{ CtrlModeCode: 1, BmsVoltageMv: 26400, BmsCurrentMa: 3200, MeasVelMmS: 595, FaultCodeWord: 0 }
}
func (r AgilexPlatformTelemetry) Validate() bool {
    if r.CtrlModeCode < 0 || r.CtrlModeCode > 3 { return false }
    if r.BmsVoltageMv < 20000 || r.BmsVoltageMv > 30500 { return false }
    if r.BmsCurrentMa < -50000 || r.BmsCurrentMa > 50000 { return false }
    if r.MeasVelMmS < -3000 || r.MeasVelMmS > 3000 { return false }
    if r.FaultCodeWord < 0 || r.FaultCodeWord > 65535 { return false }
    return true
}
func (r AgilexPlatformTelemetry) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, AgilexPlatformTelemetryMagic)
    wrosWriteI32Le(out, 4, r.CtrlModeCode)
    wrosWriteI32Le(out, 8, r.BmsVoltageMv)
    wrosWriteI32Le(out, 12, r.BmsCurrentMa)
    wrosWriteI32Le(out, 16, r.MeasVelMmS)
    wrosWriteI32Le(out, 20, r.FaultCodeWord)
    return 24
}
func DecodeAgilexPlatformTelemetry(data []byte) (AgilexPlatformTelemetry, bool) {
    var r AgilexPlatformTelemetry
    if len(data) != 24 || wrosReadI32Le(data, 0) != AgilexPlatformTelemetryMagic { return r, false }
    r.CtrlModeCode = wrosReadI32Le(data, 4)
    r.BmsVoltageMv = wrosReadI32Le(data, 8)
    r.BmsCurrentMa = wrosReadI32Le(data, 12)
    r.MeasVelMmS = wrosReadI32Le(data, 16)
    r.FaultCodeWord = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

type AgilexChassisModeClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewAgilexChassisModeClient(c RobotClient) *AgilexChassisModeClient {
    return &AgilexChassisModeClient{Client: c, NextSeq: 1}
}
func (s *AgilexChassisModeClient) EnableCanControlMode(cmd AgilexChassisModeCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type AgilexMobilityArmClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewAgilexMobilityArmClient(c RobotClient) *AgilexMobilityArmClient {
    return &AgilexMobilityArmClient{Client: c, NextSeq: 1}
}
func (s *AgilexMobilityArmClient) SendMotionTwistOrJoint(cmd AgilexTwistArmCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type AgilexPiperGripperClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewAgilexPiperGripperClient(c RobotClient) *AgilexPiperGripperClient {
    return &AgilexPiperGripperClient{Client: c, NextSeq: 1}
}
func (s *AgilexPiperGripperClient) SetGripperAndLights(cmd AgilexPiperGripperCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type AgilexPlatformTelemetryClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewAgilexPlatformTelemetryClient(c RobotClient) *AgilexPlatformTelemetryClient {
    return &AgilexPlatformTelemetryClient{Client: c, NextSeq: 1}
}
func (s *AgilexPlatformTelemetryClient) DecodeBmsAndMotion(cmd AgilexPlatformTelemetry, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitFeedbackSeq(seq, wire[:], dst)
}

var nativeMethodChunks = []string{
    ",ScoutBase::Connect,ScoutBase::EnableCommandedMode,ScoutBase::SetMotionCommand,ScoutBase::SetLightCommand,ScoutBase::GetRobotState,ScoutBase::GetActuatorState,ScoutBase::GetBmsStatus,ScoutBase::ResetErrorStatus,PiperInterface::EnableArm,PiperInterface::DisableArm,PiperInterface::JointCtrl,PiperInterface::EndPoseCtrl,PiperInterface::GripperCtrl,PiperInterface::EmergencyStop,PiperInterface::GetArmStatus,PiperInterface::GetJointFeedback,",
}
var nativeGroupChunks = []string{
    ",scout_msgs,piper_msgs,ugv_sdk,",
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
    MujocoActuator          = "joint1"
    MujocoActuation         = "actuator"
    MujocoNq                = 8
    MujocoNv                = 8
    MujocoNu                = 7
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
