//go:build wasm

package robot

import (
    "math"
    "strings"
    "unsafe"
    "github.com/UlteSoft/uwvm2-ros-sdk-v2/pal/observation"
)

const (
    ExtensionModule  = "uwvm_ros_v2.platform_extension.pal.v1"
    DefaultVersion   = uint32(3840)
    DefaultProfileID = uint32(3372065317)
    HasProfile       = true
    HasRT            = false
    BigEndianCDRFlag = uint64(1) << 32
    RMWBufferFlag    = uint64(1) << 33
    ProfileCount          = 2
    WireTypeCount         = 1
    OfficialRecordCount   = 18
    OfficialConstantCount = 13
    RouteCount            = 6
    RouteSampleCount      = 6
    FeedbackRouteCount    = 2
    CommandRouteCount     = 4
    RtOpCount             = 0
    NativeMethodCount     = 16
    PROFILEPALMSGS0150 = uint32(3372065317)
    PROFILEPALMSGSROS2200 = uint32(3179888030)
    WIRETYPEPALDEVICEMSGSBATTERYSTATE = uint32(1)
    CONSTPALDEVICEMSGSBATTERYSTATEFULL = int32(5)
    CONSTPALDEVICEMSGSBATTERYSTATEHIGH = int32(4)
    CONSTPALDEVICEMSGSBATTERYSTATEMEDIUM = int32(3)
    CONSTPALDEVICEMSGSBATTERYSTATELOW = int32(2)
    CONSTPALDEVICEMSGSBATTERYSTATECRITICALLOW = int32(1)
    CONSTPLAYMOTIONMSGSACTIONPLAYMOTIONRESULTSUCCEEDED = int32(1)
    CONSTPLAYMOTIONMSGSACTIONPLAYMOTIONRESULTMOTIONNOTFOUND = int32(-1)
    CONSTPALINTERACTIONMSGSACTIONTTSGOALMAXRATE = int32(100)
    CONSTPALDEVICEMSGSBATTERYSTATEUNKNOWN = int32(0)
    CONSTPLAYMOTIONMSGSACTIONPLAYMOTIONRESULTTIMEDOUT = int32(-2)
    CONSTPLAYMOTIONMSGSACTIONPLAYMOTIONRESULTINCOLLISION = int32(-3)
    CONSTPALINTERACTIONMSGSACTIONTTSGOALMINRATE = int32(10)
    CONSTPALCONTROLMSGSMSGACTUATORCURRENTLIMITTIAGOARMDOF = int32(7)
)

var sampleFrameBytes = []byte{0x03, 0x00, 0x00, 0x87, 0x42}

func SampleFrame() []byte {
    cp := make([]byte, len(sampleFrameBytes))
    copy(cp, sampleFrameBytes)
    return cp
}

type ObservationRecord struct {
    wire []byte
    positions [2]int
    ChargeState int8
    BatteryPercentage float32
}

func SampleObservation() ObservationRecord {
    return ObservationRecord{
        ChargeState: int8(3),
        BatteryPercentage: float32(67.5),
    }
}

var sampleObsReqs = [][2]int{{0, 0}, {1, 0}}

func DecodeObservation(data []byte) (ObservationRecord, bool) {
    var rec ObservationRecord
    var bits [2]uint64
    data = append([]byte(nil), data...)
    if !observation.ProjectBatchAt(data, 0, sampleObsReqs, bits[:], rec.positions[:]) { return rec, false }
    rec.wire = data
    rec.ChargeState = int8(bits[0])
    rec.BatteryPercentage = math.Float32frombits(uint32(bits[1]))
    return rec, true
}

func (rec ObservationRecord) Encode(out []byte) (int, bool) {
    wire := rec.wire
    if wire == nil { wire = sampleFrameBytes }
    if len(out) < len(wire) { return 0, false }
    copy(out, wire)
    at0 := 0
    if rec.wire != nil { at0 = rec.positions[0] }
    out[at0] = byte(rec.ChargeState)
    at1 := 1
    if rec.wire != nil { at1 = rec.positions[1] }
    { bw := uint64(math.Float32bits(rec.BatteryPercentage))
      out[at1+0] = byte(bw >> 0)
      out[at1+1] = byte(bw >> 8)
      out[at1+2] = byte(bw >> 16)
      out[at1+3] = byte(bw >> 24)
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
    ",pal_device_msgs/BatteryState,pal_device_msgs/msg/BatteryState,pal_device_msgs/msg/LedBlinkParams,pal_device_msgs/msg/LedDataArrayParams,pal_device_msgs/srv/TimedColourEffect_Request,pal_device_msgs/srv/TimedColourEffect_Response,play_motion_msgs/action/PlayMotion_Goal,play_motion_msgs/action/PlayMotion_Result,play_motion_msgs/action/PlayMotion_Feedback,pal_interaction_msgs/msg/TtsMark,pal_interaction_msgs/action/Tts_Goal,pal_interaction_msgs/action/Tts_Result,pal_control_msgs/msg/ActuatorCurrentLimit,pal_device_msgs/msg/BumperState,pal_device_msgs/msg/ShutdownAndWakeUpParams,pal_control_msgs/msg/MotionCurrentLimit,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,",
}
var routeChunks = []string{
    ",/pal/read,/pal/read,/pal/call,/pal/publish,/pal/call,/pal/publish,",
}
var feedbackRouteChunks = []string{
    ",/pal/read,",
}
var commandRouteChunks = []string{
    ",/pal/call,/pal/publish,",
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

const DomainDOF = 14
const DomainControlHz = 200
const (
    PAL_CHARGE_FULL int32 = 5
    PAL_CHARGE_HIGH int32 = 4
    PAL_CHARGE_MEDIUM int32 = 3
    PAL_CHARGE_LOW int32 = 2
    PAL_MOTION_STOPPED int32 = 0
    PAL_MOTION_ACTIVE int32 = 2
    PAL_GRIPPER_OPEN int32 = 1
    PAL_TTS_EN int32 = 1
)

func wrosReadI32Le(b []byte, off int) int32 {
    u := uint32(b[off]) | (uint32(b[off+1]) << 8) | (uint32(b[off+2]) << 16) | (uint32(b[off+3]) << 24)
    return int32(u)
}
func wrosWriteI32Le(b []byte, off int, v int32) {
    u := uint32(v)
    b[off] = byte(u); b[off+1] = byte(u >> 8); b[off+2] = byte(u >> 16); b[off+3] = byte(u >> 24)
}

const PalPlayMotionModeCmdMagic int32 = 1464997889
type PalPlayMotionModeCmd struct {
    MotionPresetCode int32
    SkipPlanningBit int32
    ControllerSlotIdx int32
    ActivateCtrlBit int32
    WatchdogMs int32
}
func SamplePalPlayMotionModeCmd() PalPlayMotionModeCmd {
    return PalPlayMotionModeCmd{ MotionPresetCode: 2, SkipPlanningBit: 0, ControllerSlotIdx: 1, ActivateCtrlBit: 1, WatchdogMs: 250 }
}
func (r PalPlayMotionModeCmd) Validate() bool {
    if r.MotionPresetCode < 0 || r.MotionPresetCode > 12 { return false }
    if r.SkipPlanningBit < 0 || r.SkipPlanningBit > 1 { return false }
    if r.ControllerSlotIdx < 0 || r.ControllerSlotIdx > 7 { return false }
    if r.ActivateCtrlBit < 0 || r.ActivateCtrlBit > 1 { return false }
    if r.WatchdogMs < 20 || r.WatchdogMs > 5000 { return false }
    return true
}
func (r PalPlayMotionModeCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, PalPlayMotionModeCmdMagic)
    wrosWriteI32Le(out, 4, r.MotionPresetCode)
    wrosWriteI32Le(out, 8, r.SkipPlanningBit)
    wrosWriteI32Le(out, 12, r.ControllerSlotIdx)
    wrosWriteI32Le(out, 16, r.ActivateCtrlBit)
    wrosWriteI32Le(out, 20, r.WatchdogMs)
    return 24
}
func DecodePalPlayMotionModeCmd(data []byte) (PalPlayMotionModeCmd, bool) {
    var r PalPlayMotionModeCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != PalPlayMotionModeCmdMagic { return r, false }
    r.MotionPresetCode = wrosReadI32Le(data, 4)
    r.SkipPlanningBit = wrosReadI32Le(data, 8)
    r.ControllerSlotIdx = wrosReadI32Le(data, 12)
    r.ActivateCtrlBit = wrosReadI32Le(data, 16)
    r.WatchdogMs = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const PalWholeBodyJointCmdMagic int32 = 1464997890
type PalWholeBodyJointCmd struct {
    GroupIdx int32
    JointIdx int32
    TorsoLiftMm int32
    ArmQMrad int32
    BaseVxMmS int32
}
func SamplePalWholeBodyJointCmd() PalWholeBodyJointCmd {
    return PalWholeBodyJointCmd{ GroupIdx: 1, JointIdx: 3, TorsoLiftMm: 200, ArmQMrad: 650, BaseVxMmS: 300 }
}
func (r PalWholeBodyJointCmd) Validate() bool {
    if r.GroupIdx < 0 || r.GroupIdx > 3 { return false }
    if r.JointIdx < 0 || r.JointIdx > 13 { return false }
    if r.TorsoLiftMm < 0 || r.TorsoLiftMm > 350 { return false }
    if r.ArmQMrad < -2749 || r.ArmQMrad > 2749 { return false }
    if r.BaseVxMmS < -1000 || r.BaseVxMmS > 1000 { return false }
    return true
}
func (r PalWholeBodyJointCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, PalWholeBodyJointCmdMagic)
    wrosWriteI32Le(out, 4, r.GroupIdx)
    wrosWriteI32Le(out, 8, r.JointIdx)
    wrosWriteI32Le(out, 12, r.TorsoLiftMm)
    wrosWriteI32Le(out, 16, r.ArmQMrad)
    wrosWriteI32Le(out, 20, r.BaseVxMmS)
    return 24
}
func DecodePalWholeBodyJointCmd(data []byte) (PalWholeBodyJointCmd, bool) {
    var r PalWholeBodyJointCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != PalWholeBodyJointCmdMagic { return r, false }
    r.GroupIdx = wrosReadI32Le(data, 4)
    r.JointIdx = wrosReadI32Le(data, 8)
    r.TorsoLiftMm = wrosReadI32Le(data, 12)
    r.ArmQMrad = wrosReadI32Le(data, 16)
    r.BaseVxMmS = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const PalGripperSpeechCmdMagic int32 = 1464997891
type PalGripperSpeechCmd struct {
    GripperOpCode int32
    FingerGapUm int32
    EffortMn int32
    TtsPhraseId int32
    HeadTiltMrad int32
}
func SamplePalGripperSpeechCmd() PalGripperSpeechCmd {
    return PalGripperSpeechCmd{ GripperOpCode: 1, FingerGapUm: 45000, EffortMn: 18000, TtsPhraseId: 12, HeadTiltMrad: -200 }
}
func (r PalGripperSpeechCmd) Validate() bool {
    if r.GripperOpCode < 0 || r.GripperOpCode > 2 { return false }
    if r.FingerGapUm < 0 || r.FingerGapUm > 90000 { return false }
    if r.EffortMn < 500 || r.EffortMn > 45000 { return false }
    if r.TtsPhraseId < 0 || r.TtsPhraseId > 1024 { return false }
    if r.HeadTiltMrad < -980 || r.HeadTiltMrad > 790 { return false }
    return true
}
func (r PalGripperSpeechCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, PalGripperSpeechCmdMagic)
    wrosWriteI32Le(out, 4, r.GripperOpCode)
    wrosWriteI32Le(out, 8, r.FingerGapUm)
    wrosWriteI32Le(out, 12, r.EffortMn)
    wrosWriteI32Le(out, 16, r.TtsPhraseId)
    wrosWriteI32Le(out, 20, r.HeadTiltMrad)
    return 24
}
func DecodePalGripperSpeechCmd(data []byte) (PalGripperSpeechCmd, bool) {
    var r PalGripperSpeechCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != PalGripperSpeechCmdMagic { return r, false }
    r.GripperOpCode = wrosReadI32Le(data, 4)
    r.FingerGapUm = wrosReadI32Le(data, 8)
    r.EffortMn = wrosReadI32Le(data, 12)
    r.TtsPhraseId = wrosReadI32Le(data, 16)
    r.HeadTiltMrad = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const PalControllerTelemetryMagic int32 = 1464997892
type PalControllerTelemetry struct {
    ChargeLevelCode int32
    BattVoltageMv int32
    TorsoMeasMm int32
    ArmMeasMrad int32
    EstopActiveBit int32
}
func SamplePalControllerTelemetry() PalControllerTelemetry {
    return PalControllerTelemetry{ ChargeLevelCode: 4, BattVoltageMv: 25200, TorsoMeasMm: 199, ArmMeasMrad: 648, EstopActiveBit: 0 }
}
func (r PalControllerTelemetry) Validate() bool {
    if r.ChargeLevelCode < 0 || r.ChargeLevelCode > 5 { return false }
    if r.BattVoltageMv < 21000 || r.BattVoltageMv > 29400 { return false }
    if r.TorsoMeasMm < 0 || r.TorsoMeasMm > 350 { return false }
    if r.ArmMeasMrad < -2749 || r.ArmMeasMrad > 2749 { return false }
    if r.EstopActiveBit < 0 || r.EstopActiveBit > 1 { return false }
    return true
}
func (r PalControllerTelemetry) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, PalControllerTelemetryMagic)
    wrosWriteI32Le(out, 4, r.ChargeLevelCode)
    wrosWriteI32Le(out, 8, r.BattVoltageMv)
    wrosWriteI32Le(out, 12, r.TorsoMeasMm)
    wrosWriteI32Le(out, 16, r.ArmMeasMrad)
    wrosWriteI32Le(out, 20, r.EstopActiveBit)
    return 24
}
func DecodePalControllerTelemetry(data []byte) (PalControllerTelemetry, bool) {
    var r PalControllerTelemetry
    if len(data) != 24 || wrosReadI32Le(data, 0) != PalControllerTelemetryMagic { return r, false }
    r.ChargeLevelCode = wrosReadI32Le(data, 4)
    r.BattVoltageMv = wrosReadI32Le(data, 8)
    r.TorsoMeasMm = wrosReadI32Le(data, 12)
    r.ArmMeasMrad = wrosReadI32Le(data, 16)
    r.EstopActiveBit = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

type PalMotionManagerClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewPalMotionManagerClient(c RobotClient) *PalMotionManagerClient {
    return &PalMotionManagerClient{Client: c, NextSeq: 1}
}
func (s *PalMotionManagerClient) ExecutePlayMotionPreset(cmd PalPlayMotionModeCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type PalWholeBodyTrajClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewPalWholeBodyTrajClient(c RobotClient) *PalWholeBodyTrajClient {
    return &PalWholeBodyTrajClient{Client: c, NextSeq: 1}
}
func (s *PalWholeBodyTrajClient) SendTorsoAndArmGoal(cmd PalWholeBodyJointCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type PalGripperTtsClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewPalGripperTtsClient(c RobotClient) *PalGripperTtsClient {
    return &PalGripperTtsClient{Client: c, NextSeq: 1}
}
func (s *PalGripperTtsClient) CommandGripperAndTts(cmd PalGripperSpeechCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type PalDiagnosticsClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewPalDiagnosticsClient(c RobotClient) *PalDiagnosticsClient {
    return &PalDiagnosticsClient{Client: c, NextSeq: 1}
}
func (s *PalDiagnosticsClient) ReadBatteryAndDiagnostics(cmd PalControllerTelemetry, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitFeedbackSeq(seq, wire[:], dst)
}

var nativeMethodChunks = []string{
    ",PlayMotionClient::sendGoal,PlayMotionClient::cancelMotion,PlayMotionClient::isMotionAvailable,ControllerManager::switchControllers,TorsoController::sendPositionGoal,ArmController::followJointTrajectory,GripperController::setGapWidth,HeadController::pointHeadAt,TtsActionClient::speakText,BatteryMonitor::getBatteryLevel,LedManager::setColourEffect,SafetyMonitor::getEmergencyStop,PlayMotionClient::listMotions,HeadController::getHeadPosition,GripperController::getGapWidth,BatteryMonitor::getPowerSource,",
}
var nativeGroupChunks = []string{
    ",pal_device_msgs,play_motion_msgs,pal_interaction_msgs,",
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
    MujocoModel             = "scene_motor.xml"
    MujocoJoint             = "arm_1_joint"
    MujocoActuator          = "arm_1_joint_motor"
    MujocoActuation         = "actuator"
    MujocoNq                = 29
    MujocoNv                = 28
    MujocoNu                = 14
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
