//go:build wasm

package robot

import (
    "math"
    "strings"
    "unsafe"
    "github.com/UlteSoft/uwvm2-ros-sdk-v2/trossen/observation"
)

const (
    ExtensionModule  = "uwvm_ros_v2.platform_extension.trossen.v1"
    DefaultVersion   = uint32(65536)
    DefaultProfileID = uint32(2513120984)
    HasProfile       = true
    HasRT            = false
    BigEndianCDRFlag = uint64(1) << 32
    RMWBufferFlag    = uint64(1) << 33
    ProfileCount          = 2
    WireTypeCount         = 1
    OfficialRecordCount   = 19
    OfficialConstantCount = 13
    RouteCount            = 6
    RouteSampleCount      = 6
    FeedbackRouteCount    = 2
    CommandRouteCount     = 4
    RtOpCount             = 0
    NativeMethodCount     = 16
    PROFILEINTERBOTIXROS2200 = uint32(3548952230)
    PROFILEINTERBOTIX100 = uint32(2513120984)
    WIRETYPEINTERBOTIXXSMSGSJOINTTEMPS = uint32(1)
    CONSTINTERBOTIXXSMSGSSRVOPERATINGMODESMODEPOSITION = int32(0)
    CONSTINTERBOTIXXSMSGSSRVOPERATINGMODESMODEEXTPOSITION = int32(1)
    CONSTINTERBOTIXXSMSGSSRVOPERATINGMODESMODEVELOCITY = int32(2)
    CONSTINTERBOTIXXSMSGSSRVOPERATINGMODESMODEPWM = int32(3)
    CONSTINTERBOTIXXSMSGSSRVTORQUEENABLECMDTYPEGROUP = int32(0)
    CONSTINTERBOTIXXSMSGSSRVTORQUEENABLECMDTYPESINGLE = int32(1)
    CONSTINTERBOTIXXSMSGSMSGJOINTTEMPSSHUTDOWNTEMPC = int32(80)
    CONSTINTERBOTIXXSMSGSMSGJOINTSINGLECOMMANDGRIPPERDEFAULTPWM = int32(250)
    CONSTINTERBOTIXXSMSGSSRVOPERATINGMODESMODECURRENT = int32(4)
    CONSTINTERBOTIXXSMSGSSRVOPERATINGMODESMODECURRENTPOS = int32(5)
    CONSTINTERBOTIXXSMSGSMSGJOINTTEMPSWARNTEMPC = int32(70)
    CONSTINTERBOTIXXSMSGSMSGJOINTSINGLECOMMANDGRIPPERMINPWM = int32(150)
    CONSTINTERBOTIXXSMSGSMSGJOINTSINGLECOMMANDGRIPPERMAXPWM = int32(350)
)

var sampleFrameBytes = []byte{0x02, 0x00, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00, 0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x30, 0x06, 0x00, 0x00, 0x00, 0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x31, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x29, 0x00, 0x00, 0x00}

func SampleFrame() []byte {
    cp := make([]byte, len(sampleFrameBytes))
    copy(cp, sampleFrameBytes)
    return cp
}

type ObservationRecord struct {
    wire []byte
    positions [1]int
    Temps int32
}

func SampleObservation() ObservationRecord {
    return ObservationRecord{
        Temps: int32(41),
    }
}

var sampleObsReqs = [][2]int{{1, 1}}

func DecodeObservation(data []byte) (ObservationRecord, bool) {
    var rec ObservationRecord
    var bits [1]uint64
    data = append([]byte(nil), data...)
    if !observation.ProjectBatchAt(data, 0, sampleObsReqs, bits[:], rec.positions[:]) { return rec, false }
    rec.wire = data
    rec.Temps = int32(bits[0])
    return rec, true
}

func (rec ObservationRecord) Encode(out []byte) (int, bool) {
    wire := rec.wire
    if wire == nil { wire = sampleFrameBytes }
    if len(out) < len(wire) { return 0, false }
    copy(out, wire)
    at0 := 32
    if rec.wire != nil { at0 = rec.positions[0] }
    { bw := uint64(rec.Temps)
      out[at0+0] = byte(bw >> 0)
      out[at0+1] = byte(bw >> 8)
      out[at0+2] = byte(bw >> 16)
      out[at0+3] = byte(bw >> 24)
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
    ",interbotix_xs_msgs/JointTemps,interbotix_xs_msgs/msg/JointTemps,interbotix_xs_msgs/msg/JointGroupCommand,interbotix_xs_msgs/msg/JointSingleCommand,interbotix_xs_msgs/msg/JointTrajectoryCommand,interbotix_xs_msgs/msg/ArmJoy,interbotix_xs_msgs/srv/OperatingModes_Request,interbotix_xs_msgs/srv/OperatingModes_Response,interbotix_xs_msgs/srv/TorqueEnable_Request,interbotix_xs_msgs/srv/TorqueEnable_Response,interbotix_xs_msgs/srv/RegisterValues_Request,interbotix_xs_msgs/srv/RegisterValues_Response,interbotix_xs_msgs/srv/RobotInfo_Request,interbotix_xs_msgs/srv/RobotInfo_Response,interbotix_xs_msgs/msg/TurretJoy,interbotix_xs_msgs/msg/LocobotJoy,interbotix_xs_msgs/msg/HexJoy,interbotix_xs_msgs/srv/Reboot_Request,interbotix_xs_msgs/srv/Reboot_Response,",
}
var routeChunks = []string{
    ",/trossen/read,/trossen/read,/trossen/publish,/trossen/call,/trossen/call,/trossen/publish,",
}
var feedbackRouteChunks = []string{
    ",/trossen/read,",
}
var commandRouteChunks = []string{
    ",/trossen/publish,/trossen/call,",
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
    INTERBOTIX_OP_POSITION int32 = 0
    INTERBOTIX_OP_EXT_POSITION int32 = 1
    INTERBOTIX_OP_VELOCITY int32 = 2
    INTERBOTIX_OP_PWM int32 = 3
    INTERBOTIX_TORQUE_ON int32 = 1
    INTERBOTIX_TORQUE_OFF int32 = 0
    INTERBOTIX_GRIPPER_RELEASE int32 = 0
    INTERBOTIX_GRIPPER_GRASP int32 = 1
)

func wrosReadI32Le(b []byte, off int) int32 {
    u := uint32(b[off]) | (uint32(b[off+1]) << 8) | (uint32(b[off+2]) << 16) | (uint32(b[off+3]) << 24)
    return int32(u)
}
func wrosWriteI32Le(b []byte, off int, v int32) {
    u := uint32(v)
    b[off] = byte(u); b[off+1] = byte(u >> 8); b[off+2] = byte(u >> 16); b[off+3] = byte(u >> 24)
}

const InterbotixOperatingModeCmdMagic int32 = 1464999425
type InterbotixOperatingModeCmd struct {
    CmdTargetType int32
    OperatingMode int32
    TorqueEnableBit int32
    ProfileVelMs int32
    ProfileAccMs int32
}
func SampleInterbotixOperatingModeCmd() InterbotixOperatingModeCmd {
    return InterbotixOperatingModeCmd{ CmdTargetType: 0, OperatingMode: 0, TorqueEnableBit: 1, ProfileVelMs: 1200, ProfileAccMs: 300 }
}
func (r InterbotixOperatingModeCmd) Validate() bool {
    if r.CmdTargetType < 0 || r.CmdTargetType > 2 { return false }
    if r.OperatingMode < 0 || r.OperatingMode > 5 { return false }
    if r.TorqueEnableBit < 0 || r.TorqueEnableBit > 1 { return false }
    if r.ProfileVelMs < 0 || r.ProfileVelMs > 10000 { return false }
    if r.ProfileAccMs < 0 || r.ProfileAccMs > 5000 { return false }
    return true
}
func (r InterbotixOperatingModeCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, InterbotixOperatingModeCmdMagic)
    wrosWriteI32Le(out, 4, r.CmdTargetType)
    wrosWriteI32Le(out, 8, r.OperatingMode)
    wrosWriteI32Le(out, 12, r.TorqueEnableBit)
    wrosWriteI32Le(out, 16, r.ProfileVelMs)
    wrosWriteI32Le(out, 20, r.ProfileAccMs)
    return 24
}
func DecodeInterbotixOperatingModeCmd(data []byte) (InterbotixOperatingModeCmd, bool) {
    var r InterbotixOperatingModeCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != InterbotixOperatingModeCmdMagic { return r, false }
    r.CmdTargetType = wrosReadI32Le(data, 4)
    r.OperatingMode = wrosReadI32Le(data, 8)
    r.TorqueEnableBit = wrosReadI32Le(data, 12)
    r.ProfileVelMs = wrosReadI32Le(data, 16)
    r.ProfileAccMs = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const InterbotixJointGroupCmdMagic int32 = 1464999426
type InterbotixJointGroupCmd struct {
    GroupIdx int32
    JointIdx int32
    AngleMrad int32
    MovingTimeMs int32
    AccelTimeMs int32
}
func SampleInterbotixJointGroupCmd() InterbotixJointGroupCmd {
    return InterbotixJointGroupCmd{ GroupIdx: 0, JointIdx: 1, AngleMrad: 520, MovingTimeMs: 1500, AccelTimeMs: 300 }
}
func (r InterbotixJointGroupCmd) Validate() bool {
    if r.GroupIdx < 0 || r.GroupIdx > 4 { return false }
    if r.JointIdx < 0 || r.JointIdx > 5 { return false }
    if r.AngleMrad < -3142 || r.AngleMrad > 3142 { return false }
    if r.MovingTimeMs < 10 || r.MovingTimeMs > 30000 { return false }
    if r.AccelTimeMs < 0 || r.AccelTimeMs > 10000 { return false }
    return true
}
func (r InterbotixJointGroupCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, InterbotixJointGroupCmdMagic)
    wrosWriteI32Le(out, 4, r.GroupIdx)
    wrosWriteI32Le(out, 8, r.JointIdx)
    wrosWriteI32Le(out, 12, r.AngleMrad)
    wrosWriteI32Le(out, 16, r.MovingTimeMs)
    wrosWriteI32Le(out, 20, r.AccelTimeMs)
    return 24
}
func DecodeInterbotixJointGroupCmd(data []byte) (InterbotixJointGroupCmd, bool) {
    var r InterbotixJointGroupCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != InterbotixJointGroupCmdMagic { return r, false }
    r.GroupIdx = wrosReadI32Le(data, 4)
    r.JointIdx = wrosReadI32Le(data, 8)
    r.AngleMrad = wrosReadI32Le(data, 12)
    r.MovingTimeMs = wrosReadI32Le(data, 16)
    r.AccelTimeMs = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const InterbotixGripperPwmCmdMagic int32 = 1464999427
type InterbotixGripperPwmCmd struct {
    GripperModeCode int32
    PwmCmdTicks int32
    DelayMs int32
    PressurePermille int32
    SleepPoseBit int32
}
func SampleInterbotixGripperPwmCmd() InterbotixGripperPwmCmd {
    return InterbotixGripperPwmCmd{ GripperModeCode: 1, PwmCmdTicks: 250, DelayMs: 400, PressurePermille: 550, SleepPoseBit: 0 }
}
func (r InterbotixGripperPwmCmd) Validate() bool {
    if r.GripperModeCode < 0 || r.GripperModeCode > 2 { return false }
    if r.PwmCmdTicks < -500 || r.PwmCmdTicks > 500 { return false }
    if r.DelayMs < 0 || r.DelayMs > 5000 { return false }
    if r.PressurePermille < 100 || r.PressurePermille > 1000 { return false }
    if r.SleepPoseBit < 0 || r.SleepPoseBit > 1 { return false }
    return true
}
func (r InterbotixGripperPwmCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, InterbotixGripperPwmCmdMagic)
    wrosWriteI32Le(out, 4, r.GripperModeCode)
    wrosWriteI32Le(out, 8, r.PwmCmdTicks)
    wrosWriteI32Le(out, 12, r.DelayMs)
    wrosWriteI32Le(out, 16, r.PressurePermille)
    wrosWriteI32Le(out, 20, r.SleepPoseBit)
    return 24
}
func DecodeInterbotixGripperPwmCmd(data []byte) (InterbotixGripperPwmCmd, bool) {
    var r InterbotixGripperPwmCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != InterbotixGripperPwmCmdMagic { return r, false }
    r.GripperModeCode = wrosReadI32Le(data, 4)
    r.PwmCmdTicks = wrosReadI32Le(data, 8)
    r.DelayMs = wrosReadI32Le(data, 12)
    r.PressurePermille = wrosReadI32Le(data, 16)
    r.SleepPoseBit = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const InterbotixArmTelemetryMagic int32 = 1464999428
type InterbotixArmTelemetry struct {
    JointCount int32
    WaistTempC int32
    ShoulderTempC int32
    MeasQMrad int32
    TorqueEnabledBit int32
}
func SampleInterbotixArmTelemetry() InterbotixArmTelemetry {
    return InterbotixArmTelemetry{ JointCount: 6, WaistTempC: 41, ShoulderTempC: 43, MeasQMrad: 518, TorqueEnabledBit: 1 }
}
func (r InterbotixArmTelemetry) Validate() bool {
    if r.JointCount < 1 || r.JointCount > 8 { return false }
    if r.WaistTempC < 0 || r.WaistTempC > 85 { return false }
    if r.ShoulderTempC < 0 || r.ShoulderTempC > 85 { return false }
    if r.MeasQMrad < -3142 || r.MeasQMrad > 3142 { return false }
    if r.TorqueEnabledBit < 0 || r.TorqueEnabledBit > 1 { return false }
    return true
}
func (r InterbotixArmTelemetry) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, InterbotixArmTelemetryMagic)
    wrosWriteI32Le(out, 4, r.JointCount)
    wrosWriteI32Le(out, 8, r.WaistTempC)
    wrosWriteI32Le(out, 12, r.ShoulderTempC)
    wrosWriteI32Le(out, 16, r.MeasQMrad)
    wrosWriteI32Le(out, 20, r.TorqueEnabledBit)
    return 24
}
func DecodeInterbotixArmTelemetry(data []byte) (InterbotixArmTelemetry, bool) {
    var r InterbotixArmTelemetry
    if len(data) != 24 || wrosReadI32Le(data, 0) != InterbotixArmTelemetryMagic { return r, false }
    r.JointCount = wrosReadI32Le(data, 4)
    r.WaistTempC = wrosReadI32Le(data, 8)
    r.ShoulderTempC = wrosReadI32Le(data, 12)
    r.MeasQMrad = wrosReadI32Le(data, 16)
    r.TorqueEnabledBit = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

type InterbotixModeConfigClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewInterbotixModeConfigClient(c RobotClient) *InterbotixModeConfigClient {
    return &InterbotixModeConfigClient{Client: c, NextSeq: 1}
}
func (s *InterbotixModeConfigClient) SetOperatingModeAndTorque(cmd InterbotixOperatingModeCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type InterbotixJointGroupClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewInterbotixJointGroupClient(c RobotClient) *InterbotixJointGroupClient {
    return &InterbotixJointGroupClient{Client: c, NextSeq: 1}
}
func (s *InterbotixJointGroupClient) PublishJointGroupCommand(cmd InterbotixJointGroupCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type InterbotixGripperPwmClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewInterbotixGripperPwmClient(c RobotClient) *InterbotixGripperPwmClient {
    return &InterbotixGripperPwmClient{Client: c, NextSeq: 1}
}
func (s *InterbotixGripperPwmClient) ActuateGripperPwm(cmd InterbotixGripperPwmCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type InterbotixArmTelemetryClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewInterbotixArmTelemetryClient(c RobotClient) *InterbotixArmTelemetryClient {
    return &InterbotixArmTelemetryClient{Client: c, NextSeq: 1}
}
func (s *InterbotixArmTelemetryClient) ReadJointTempsAndLoads(cmd InterbotixArmTelemetry, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitFeedbackSeq(seq, wire[:], dst)
}

var nativeMethodChunks = []string{
    ",InterbotixManipulatorXS::start_robot,InterbotixArmXSInterface::set_ee_pose_components,InterbotixArmXSInterface::set_joint_positions,InterbotixArmXSInterface::go_to_home_pose,InterbotixArmXSInterface::go_to_sleep_pose,InterbotixGripperXSInterface::grasp,InterbotixGripperXSInterface::release,InterbotixRobotXSCore::robot_set_operating_modes,InterbotixRobotXSCore::robot_torque_enable,InterbotixRobotXSCore::robot_set_motor_registers,InterbotixRobotXSCore::robot_get_motor_registers,InterbotixRobotXSCore::robot_write_commands,InterbotixManipulatorXS::stop_robot,InterbotixArmXSInterface::set_joint_velocities,InterbotixRobotXSCore::robot_reboot_motors,InterbotixGripperXSInterface::set_pressure,",
}
var nativeGroupChunks = []string{
    ",interbotix_xs_msgs,interbotix_xs_modules,",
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
    MujocoJoint             = "waist"
    MujocoActuator          = "waist"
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
