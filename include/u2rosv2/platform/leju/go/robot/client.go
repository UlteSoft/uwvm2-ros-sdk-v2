//go:build wasm

package robot

import (
    "math"
    "strings"
    "unsafe"
    "github.com/UlteSoft/uwvm2-ros-sdk-v2/leju/observation"
)

const (
    ExtensionModule  = "uwvm_ros_v2.platform_extension.leju.v1"
    DefaultVersion   = uint32(65536)
    DefaultProfileID = uint32(1738202912)
    HasProfile       = true
    HasRT            = false
    BigEndianCDRFlag = uint64(1) << 32
    RMWBufferFlag    = uint64(1) << 33
    ProfileCount          = 2
    WireTypeCount         = 1
    OfficialRecordCount   = 17
    OfficialConstantCount = 13
    RouteCount            = 6
    RouteSampleCount      = 6
    FeedbackRouteCount    = 2
    CommandRouteCount     = 4
    RtOpCount             = 0
    NativeMethodCount     = 16
    PROFILEKUAVOROS2100 = uint32(3019308907)
    PROFILEKUAVO100 = uint32(1738202912)
    WIRETYPEKUAVOMSGSBATTERYINFO = uint32(1)
    CONSTKUAVOMSGSMSGJOINTCMDARMCONTROLKEEP = int32(0)
    CONSTKUAVOMSGSMSGJOINTCMDARMCONTROLAUTO = int32(1)
    CONSTKUAVOMSGSMSGJOINTCMDARMCONTROLEXTERN = int32(2)
    CONSTKUAVOMSGSMSGBATTERYINFOBATTSTATUSDISCHARGING = int32(0)
    CONSTKUAVOMSGSMSGBATTERYINFOBATTSTATUSCHARGING = int32(1)
    CONSTKUAVOMSGSMSGROBOTHANDPOSITIONHANDLEFT = int32(0)
    CONSTKUAVOMSGSMSGROBOTHANDPOSITIONHANDRIGHT = int32(1)
    CONSTKUAVOMSGSMSGGAITTIMENAMEGAITTROT = int32(2)
    CONSTKUAVOMSGSMSGGAITTIMENAMEGAITSTANCE = int32(0)
    CONSTKUAVOMSGSMSGGAITTIMENAMEGAITWALK = int32(1)
    CONSTKUAVOMSGSMSGSENSORSDATAKUAVOCONTROLHZ = int32(500)
    CONSTKUAVOMSGSMSGJOINTCMDARMCONTROLRL = int32(3)
    CONSTKUAVOMSGSSRVCHANGEARMCTRLMODERESULTOK = int32(0)
)

var sampleFrameBytes = []byte{0x00, 0x6e, 0xbe, 0x00, 0x00, 0xcc, 0xf7, 0xff, 0xff, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x41, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xfd, 0xff, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00}

func SampleFrame() []byte {
    cp := make([]byte, len(sampleFrameBytes))
    copy(cp, sampleFrameBytes)
    return cp
}

type ObservationRecord struct {
    wire []byte
    positions [4]int
    Voltage uint32
    Current int32
    Percentage uint8
    Temperatures int16
}

func SampleObservation() ObservationRecord {
    return ObservationRecord{
        Voltage: uint32(48750),
        Current: int32(-2100),
        Percentage: uint8(65),
        Temperatures: int16(-3),
    }
}

var sampleObsReqs = [][2]int{{1, 0}, {2, 0}, {5, 0}, {8, 1}}

func DecodeObservation(data []byte) (ObservationRecord, bool) {
    var rec ObservationRecord
    var bits [4]uint64
    data = append([]byte(nil), data...)
    if !observation.ProjectBatchAt(data, 0, sampleObsReqs, bits[:], rec.positions[:]) { return rec, false }
    rec.wire = data
    rec.Voltage = uint32(bits[0])
    rec.Current = int32(bits[1])
    rec.Percentage = uint8(bits[2])
    rec.Temperatures = int16(bits[3])
    return rec, true
}

func (rec ObservationRecord) Encode(out []byte) (int, bool) {
    wire := rec.wire
    if wire == nil { wire = sampleFrameBytes }
    if len(out) < len(wire) { return 0, false }
    copy(out, wire)
    at0 := 1
    if rec.wire != nil { at0 = rec.positions[0] }
    { bw := uint64(rec.Voltage)
      out[at0+0] = byte(bw >> 0)
      out[at0+1] = byte(bw >> 8)
      out[at0+2] = byte(bw >> 16)
      out[at0+3] = byte(bw >> 24)
    }
    at1 := 5
    if rec.wire != nil { at1 = rec.positions[1] }
    { bw := uint64(rec.Current)
      out[at1+0] = byte(bw >> 0)
      out[at1+1] = byte(bw >> 8)
      out[at1+2] = byte(bw >> 16)
      out[at1+3] = byte(bw >> 24)
    }
    at2 := 17
    if rec.wire != nil { at2 = rec.positions[2] }
    out[at2] = byte(rec.Percentage)
    at3 := 26
    if rec.wire != nil { at3 = rec.positions[3] }
    { bw := uint64(rec.Temperatures)
      out[at3+0] = byte(bw >> 0)
      out[at3+1] = byte(bw >> 8)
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
    ",kuavo_msgs/BatteryInfo,kuavo_msgs/msg/BatteryInfo,kuavo_msgs/msg/sensorsData,kuavo_msgs/msg/jointCmd,kuavo_msgs/msg/jointData,kuavo_msgs/msg/imuData,kuavo_msgs/msg/endEffectorData,kuavo_msgs/msg/robotHandPosition,kuavo_msgs/msg/robotHeadMotionData,kuavo_msgs/msg/gaitTimeName,kuavo_msgs/msg/footPose,kuavo_msgs/srv/changeArmCtrlMode_Request,kuavo_msgs/srv/changeArmCtrlMode_Response,kuavo_msgs/srv/changeTorsoCtrlMode_Request,kuavo_msgs/srv/changeTorsoCtrlMode_Response,kuavo_msgs/srv/fkSrv_Request,kuavo_msgs/srv/fkSrv_Response,",
}
var routeChunks = []string{
    ",/leju/read,/leju/read,/leju/publish,/leju/call,/leju/call,/leju/publish,",
}
var feedbackRouteChunks = []string{
    ",/leju/read,",
}
var commandRouteChunks = []string{
    ",/leju/publish,/leju/call,",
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

const DomainDOF = 28
const DomainControlHz = 500
const (
    KUAVO_PHASE_PASSIVE int32 = 0
    KUAVO_PHASE_STAND int32 = 1
    KUAVO_PHASE_TROT_WALK int32 = 2
    KUAVO_PHASE_ARM_TRAJ int32 = 3
    KUAVO_ARM_MODE_AUTO int32 = 2
    KUAVO_HAND_SIDE_LEFT int32 = 0
    KUAVO_HAND_SIDE_RIGHT int32 = 1
    KUAVO_BMS_NORMAL int32 = 1
)

func wrosReadI32Le(b []byte, off int) int32 {
    u := uint32(b[off]) | (uint32(b[off+1]) << 8) | (uint32(b[off+2]) << 16) | (uint32(b[off+3]) << 24)
    return int32(u)
}
func wrosWriteI32Le(b []byte, off int, v int32) {
    u := uint32(v)
    b[off] = byte(u); b[off+1] = byte(u >> 8); b[off+2] = byte(u >> 16); b[off+3] = byte(u >> 24)
}

const KuavoPhaseModeCmdMagic int32 = 1464996353
type KuavoPhaseModeCmd struct {
    GaitPhaseCode int32
    ArmCtrlMode int32
    ChassisEnableBit int32
    CalibZeroBit int32
    WatchdogMs int32
}
func SampleKuavoPhaseModeCmd() KuavoPhaseModeCmd {
    return KuavoPhaseModeCmd{ GaitPhaseCode: 2, ArmCtrlMode: 2, ChassisEnableBit: 1, CalibZeroBit: 0, WatchdogMs: 100 }
}
func (r KuavoPhaseModeCmd) Validate() bool {
    if r.GaitPhaseCode < 0 || r.GaitPhaseCode > 6 { return false }
    if r.ArmCtrlMode < 0 || r.ArmCtrlMode > 3 { return false }
    if r.ChassisEnableBit < 0 || r.ChassisEnableBit > 1 { return false }
    if r.CalibZeroBit < 0 || r.CalibZeroBit > 1 { return false }
    if r.WatchdogMs < 10 || r.WatchdogMs > 5000 { return false }
    return true
}
func (r KuavoPhaseModeCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, KuavoPhaseModeCmdMagic)
    wrosWriteI32Le(out, 4, r.GaitPhaseCode)
    wrosWriteI32Le(out, 8, r.ArmCtrlMode)
    wrosWriteI32Le(out, 12, r.ChassisEnableBit)
    wrosWriteI32Le(out, 16, r.CalibZeroBit)
    wrosWriteI32Le(out, 20, r.WatchdogMs)
    return 24
}
func DecodeKuavoPhaseModeCmd(data []byte) (KuavoPhaseModeCmd, bool) {
    var r KuavoPhaseModeCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != KuavoPhaseModeCmdMagic { return r, false }
    r.GaitPhaseCode = wrosReadI32Le(data, 4)
    r.ArmCtrlMode = wrosReadI32Le(data, 8)
    r.ChassisEnableBit = wrosReadI32Le(data, 12)
    r.CalibZeroBit = wrosReadI32Le(data, 16)
    r.WatchdogMs = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const KuavoWholeBodyJointCmdMagic int32 = 1464996354
type KuavoWholeBodyJointCmd struct {
    JointSlotIdx int32
    QDesMrad int32
    DqDesMradS int32
    CmdVxMmS int32
    CmdWzMradS int32
}
func SampleKuavoWholeBodyJointCmd() KuavoWholeBodyJointCmd {
    return KuavoWholeBodyJointCmd{ JointSlotIdx: 4, QDesMrad: 320, DqDesMradS: 600, CmdVxMmS: 450, CmdWzMradS: 0 }
}
func (r KuavoWholeBodyJointCmd) Validate() bool {
    if r.JointSlotIdx < 0 || r.JointSlotIdx > 27 { return false }
    if r.QDesMrad < -3142 || r.QDesMrad > 3142 { return false }
    if r.DqDesMradS < -8000 || r.DqDesMradS > 8000 { return false }
    if r.CmdVxMmS < -1200 || r.CmdVxMmS > 1500 { return false }
    if r.CmdWzMradS < -1200 || r.CmdWzMradS > 1200 { return false }
    return true
}
func (r KuavoWholeBodyJointCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, KuavoWholeBodyJointCmdMagic)
    wrosWriteI32Le(out, 4, r.JointSlotIdx)
    wrosWriteI32Le(out, 8, r.QDesMrad)
    wrosWriteI32Le(out, 12, r.DqDesMradS)
    wrosWriteI32Le(out, 16, r.CmdVxMmS)
    wrosWriteI32Le(out, 20, r.CmdWzMradS)
    return 24
}
func DecodeKuavoWholeBodyJointCmd(data []byte) (KuavoWholeBodyJointCmd, bool) {
    var r KuavoWholeBodyJointCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != KuavoWholeBodyJointCmdMagic { return r, false }
    r.JointSlotIdx = wrosReadI32Le(data, 4)
    r.QDesMrad = wrosReadI32Le(data, 8)
    r.DqDesMradS = wrosReadI32Le(data, 12)
    r.CmdVxMmS = wrosReadI32Le(data, 16)
    r.CmdWzMradS = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const KuavoDexHandHeadCmdMagic int32 = 1464996355
type KuavoDexHandHeadCmd struct {
    HandSideCode int32
    FingerMask int32
    GraspPermille int32
    HeadYawMrad int32
    HeadPitchMrad int32
}
func SampleKuavoDexHandHeadCmd() KuavoDexHandHeadCmd {
    return KuavoDexHandHeadCmd{ HandSideCode: 1, FingerMask: 31, GraspPermille: 700, HeadYawMrad: 100, HeadPitchMrad: -150 }
}
func (r KuavoDexHandHeadCmd) Validate() bool {
    if r.HandSideCode < 0 || r.HandSideCode > 1 { return false }
    if r.FingerMask < 0 || r.FingerMask > 63 { return false }
    if r.GraspPermille < 0 || r.GraspPermille > 1000 { return false }
    if r.HeadYawMrad < -1200 || r.HeadYawMrad > 1200 { return false }
    if r.HeadPitchMrad < -600 || r.HeadPitchMrad > 600 { return false }
    return true
}
func (r KuavoDexHandHeadCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, KuavoDexHandHeadCmdMagic)
    wrosWriteI32Le(out, 4, r.HandSideCode)
    wrosWriteI32Le(out, 8, r.FingerMask)
    wrosWriteI32Le(out, 12, r.GraspPermille)
    wrosWriteI32Le(out, 16, r.HeadYawMrad)
    wrosWriteI32Le(out, 20, r.HeadPitchMrad)
    return 24
}
func DecodeKuavoDexHandHeadCmd(data []byte) (KuavoDexHandHeadCmd, bool) {
    var r KuavoDexHandHeadCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != KuavoDexHandHeadCmdMagic { return r, false }
    r.HandSideCode = wrosReadI32Le(data, 4)
    r.FingerMask = wrosReadI32Le(data, 8)
    r.GraspPermille = wrosReadI32Le(data, 12)
    r.HeadYawMrad = wrosReadI32Le(data, 16)
    r.HeadPitchMrad = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const KuavoHumanoidTelemetryMagic int32 = 1464996356
type KuavoHumanoidTelemetry struct {
    GaitPhaseCode int32
    PackVoltageMv int32
    BattSocPct int32
    JointQMrad int32
    TempMaxMc int32
}
func SampleKuavoHumanoidTelemetry() KuavoHumanoidTelemetry {
    return KuavoHumanoidTelemetry{ GaitPhaseCode: 2, PackVoltageMv: 51200, BattSocPct: 86, JointQMrad: 318, TempMaxMc: 38500 }
}
func (r KuavoHumanoidTelemetry) Validate() bool {
    if r.GaitPhaseCode < 0 || r.GaitPhaseCode > 6 { return false }
    if r.PackVoltageMv < 38000 || r.PackVoltageMv > 58800 { return false }
    if r.BattSocPct < 0 || r.BattSocPct > 100 { return false }
    if r.JointQMrad < -3142 || r.JointQMrad > 3142 { return false }
    if r.TempMaxMc < -10000 || r.TempMaxMc > 90000 { return false }
    return true
}
func (r KuavoHumanoidTelemetry) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, KuavoHumanoidTelemetryMagic)
    wrosWriteI32Le(out, 4, r.GaitPhaseCode)
    wrosWriteI32Le(out, 8, r.PackVoltageMv)
    wrosWriteI32Le(out, 12, r.BattSocPct)
    wrosWriteI32Le(out, 16, r.JointQMrad)
    wrosWriteI32Le(out, 20, r.TempMaxMc)
    return 24
}
func DecodeKuavoHumanoidTelemetry(data []byte) (KuavoHumanoidTelemetry, bool) {
    var r KuavoHumanoidTelemetry
    if len(data) != 24 || wrosReadI32Le(data, 0) != KuavoHumanoidTelemetryMagic { return r, false }
    r.GaitPhaseCode = wrosReadI32Le(data, 4)
    r.PackVoltageMv = wrosReadI32Le(data, 8)
    r.BattSocPct = wrosReadI32Le(data, 12)
    r.JointQMrad = wrosReadI32Le(data, 16)
    r.TempMaxMc = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

type KuavoPhaseLifecycleClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewKuavoPhaseLifecycleClient(c RobotClient) *KuavoPhaseLifecycleClient {
    return &KuavoPhaseLifecycleClient{Client: c, NextSeq: 1}
}
func (s *KuavoPhaseLifecycleClient) ChangeGaitPhaseAndArmMode(cmd KuavoPhaseModeCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type KuavoWholeBodyMotionClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewKuavoWholeBodyMotionClient(c RobotClient) *KuavoWholeBodyMotionClient {
    return &KuavoWholeBodyMotionClient{Client: c, NextSeq: 1}
}
func (s *KuavoWholeBodyMotionClient) PublishWholeBodyCmd(cmd KuavoWholeBodyJointCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type KuavoDexHandHeadClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewKuavoDexHandHeadClient(c RobotClient) *KuavoDexHandHeadClient {
    return &KuavoDexHandHeadClient{Client: c, NextSeq: 1}
}
func (s *KuavoDexHandHeadClient) ControlDexHandAndHead(cmd KuavoDexHandHeadCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type KuavoHumanoidTelemetryClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewKuavoHumanoidTelemetryClient(c RobotClient) *KuavoHumanoidTelemetryClient {
    return &KuavoHumanoidTelemetryClient{Client: c, NextSeq: 1}
}
func (s *KuavoHumanoidTelemetryClient) ReadBatteryAndSensors(cmd KuavoHumanoidTelemetry, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitFeedbackSeq(seq, wire[:], dst)
}

var nativeMethodChunks = []string{
    ",KuavoRobot::init,KuavoRobot::controlArm,KuavoRobot::controlHand,KuavoRobot::controlHead,KuavoRobot::walk,KuavoRobot::stance,KuavoRobot::trot,KuavoRobot::changeArmCtrlMode,KuavoRobot::changeTorsoCtrlMode,KuavoRobot::getRobotState,KuavoRobot::getBatteryInfo,KuavoRobot::getImuData,KuavoRobot::solveFK,KuavoRobot::solveIK,KuavoRobot::emergencyStop,KuavoRobot::resetFault,",
}
var nativeGroupChunks = []string{
    ",kuavo_msgs,kuavo_sdk,",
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
    MujocoModel             = "kuavo_solver/robot-descriptions/waists/biped_waist_7gen/mjcf/biped_waist.xml"
    MujocoJoint             = "waist_yaw_joint"
    MujocoActuator          = "waist_yaw_motor"
    MujocoActuation         = "actuator"
    MujocoNq                = 15
    MujocoNv                = 13
    MujocoNu                = 3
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
