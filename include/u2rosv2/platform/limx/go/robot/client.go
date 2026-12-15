//go:build wasm

package robot

import (
    "math"
    "strings"
    "unsafe"
    "github.com/UlteSoft/uwvm2-ros-sdk-v2/limx/observation"
)

const (
    ExtensionModule  = "uwvm_ros_v2.platform_extension.limx.v1"
    DefaultVersion   = uint32(65536)
    DefaultProfileID = uint32(1313700722)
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
    PROFILELIMXSDKROS2100 = uint32(3293243281)
    PROFILELIMXSDK100 = uint32(1313700722)
    WIRETYPELIMXSDKMSGPERCEPTIONMSGSHEIGHTESTIMATERESULT = uint32(1)
    CONSTLIMXSDKMSGROBOTCMDMODESETZERO = int32(0)
    CONSTLIMXSDKMSGROBOTCMDMODESTAND = int32(1)
    CONSTLIMXSDKMSGROBOTCMDMODEWALK = int32(2)
    CONSTLIMXSDKMSGROBOTCMDMODEDAMPING = int32(3)
    CONSTLIMXSDKMSGDIAGNOSTICVALUEDIAGOK = int32(0)
    CONSTLIMXSDKMSGDIAGNOSTICVALUEDIAGWARN = int32(1)
    CONSTLIMXSDKMSGDIAGNOSTICVALUEDIAGERROR = int32(2)
    CONSTLIMXSDKMSGROBOTSTATEPOINTFOOTDOF = int32(6)
    CONSTLIMXSDKMSGROBOTCMDMODECALIBRATION = int32(4)
    CONSTLIMXSDKMSGDIAGNOSTICVALUEDIAGFATAL = int32(3)
    CONSTLIMXSDKMSGROBOTSTATEHUMANOIDDOF = int32(31)
    CONSTLIMXSDKMSGROBOTSTATEWHEELEDBIPEDDOF = int32(8)
    CONSTLIMXSDKMSGSAFETYLIMITDEFAULTCONTROLHZ = int32(500)
)

var sampleFrameBytes = []byte{0x0c, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x05, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe4, 0x3f, 0x05, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d, 0x65}

func SampleFrame() []byte {
    cp := make([]byte, len(sampleFrameBytes))
    copy(cp, sampleFrameBytes)
    return cp
}

type ObservationRecord struct {
    wire []byte
    positions [2]int
    EstimateHeight float64
    HeaderSeq uint32
}

func SampleObservation() ObservationRecord {
    return ObservationRecord{
        EstimateHeight: float64(0.625),
        HeaderSeq: uint32(524),
    }
}

var sampleObsReqs = [][2]int{{4, 0}, {0, 0}}

func DecodeObservation(data []byte) (ObservationRecord, bool) {
    var rec ObservationRecord
    var bits [2]uint64
    data = append([]byte(nil), data...)
    if !observation.ProjectBatchAt(data, 0, sampleObsReqs, bits[:], rec.positions[:]) { return rec, false }
    rec.wire = data
    rec.EstimateHeight = math.Float64frombits(bits[0])
    rec.HeaderSeq = uint32(bits[1])
    return rec, true
}

func (rec ObservationRecord) Encode(out []byte) (int, bool) {
    wire := rec.wire
    if wire == nil { wire = sampleFrameBytes }
    if len(out) < len(wire) { return 0, false }
    copy(out, wire)
    at0 := 21
    if rec.wire != nil { at0 = rec.positions[0] }
    { bw := math.Float64bits(rec.EstimateHeight)
      out[at0+0] = byte(bw >> 0)
      out[at0+1] = byte(bw >> 8)
      out[at0+2] = byte(bw >> 16)
      out[at0+3] = byte(bw >> 24)
      out[at0+4] = byte(bw >> 32)
      out[at0+5] = byte(bw >> 40)
      out[at0+6] = byte(bw >> 48)
      out[at0+7] = byte(bw >> 56)
    }
    at1 := 0
    if rec.wire != nil { at1 = rec.positions[1] }
    { bw := uint64(rec.HeaderSeq)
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
    ",limxsdk::msg::perception_msgs::HeightEstimateResult,limxsdk::msg::RobotCmd,limxsdk::msg::RobotState,limxsdk::msg::ImuData,limxsdk::msg::SensorJoy,limxsdk::msg::DiagnosticValue,limxsdk::msg::TwistCmd,limxsdk::msg::WheelState,limxsdk::msg::MotorControlParam,limxsdk::msg::SafetyLimit,limxsdk::msg::CalibrationRequest,limxsdk::msg::CalibrationResponse,limxsdk::srv::SetModeRequest,limxsdk::srv::SetModeResponse,limxsdk::srv::CalibrateImuRequest,limxsdk::srv::CalibrateImuResponse,limxsdk::msg::FootContactState,limxsdk::msg::PowerMetrics,",
}
var routeChunks = []string{
    ",/limx/read,/limx/read,/limx/call,/limx/publish,/limx/publish,/limx/call,",
}
var feedbackRouteChunks = []string{
    ",/limx/read,",
}
var commandRouteChunks = []string{
    ",/limx/call,/limx/publish,",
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

const DomainDOF = 12
const DomainControlHz = 1000
const (
    LIMX_MODE_IDLE int32 = 0
    LIMX_MODE_STAND int32 = 1
    LIMX_MODE_WALK int32 = 2
    LIMX_MODE_DAMPING int32 = 3
    LIMX_MOTOR_KP_ACTIVE int32 = 1
    LIMX_PERCEPT_FLAT int32 = 0
    LIMX_PERCEPT_STAIRS int32 = 1
    LIMX_IMU_CALIB_OK int32 = 1
)

func wrosReadI32Le(b []byte, off int) int32 {
    u := uint32(b[off]) | (uint32(b[off+1]) << 8) | (uint32(b[off+2]) << 16) | (uint32(b[off+3]) << 24)
    return int32(u)
}
func wrosWriteI32Le(b []byte, off int, v int32) {
    u := uint32(v)
    b[off] = byte(u); b[off+1] = byte(u >> 8); b[off+2] = byte(u >> 16); b[off+3] = byte(u >> 24)
}

const LimxLocomotionModeCmdMagic int32 = 1464996609
type LimxLocomotionModeCmd struct {
    LocoModeCode int32
    PerceptModeCode int32
    MotorEnableBit int32
    StandHeightMm int32
    WatchdogMs int32
}
func SampleLimxLocomotionModeCmd() LimxLocomotionModeCmd {
    return LimxLocomotionModeCmd{ LocoModeCode: 2, PerceptModeCode: 1, MotorEnableBit: 1, StandHeightMm: 620, WatchdogMs: 50 }
}
func (r LimxLocomotionModeCmd) Validate() bool {
    if r.LocoModeCode < 0 || r.LocoModeCode > 5 { return false }
    if r.PerceptModeCode < 0 || r.PerceptModeCode > 3 { return false }
    if r.MotorEnableBit < 0 || r.MotorEnableBit > 1 { return false }
    if r.StandHeightMm < 350 || r.StandHeightMm > 850 { return false }
    if r.WatchdogMs < 5 || r.WatchdogMs > 2000 { return false }
    return true
}
func (r LimxLocomotionModeCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, LimxLocomotionModeCmdMagic)
    wrosWriteI32Le(out, 4, r.LocoModeCode)
    wrosWriteI32Le(out, 8, r.PerceptModeCode)
    wrosWriteI32Le(out, 12, r.MotorEnableBit)
    wrosWriteI32Le(out, 16, r.StandHeightMm)
    wrosWriteI32Le(out, 20, r.WatchdogMs)
    return 24
}
func DecodeLimxLocomotionModeCmd(data []byte) (LimxLocomotionModeCmd, bool) {
    var r LimxLocomotionModeCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != LimxLocomotionModeCmdMagic { return r, false }
    r.LocoModeCode = wrosReadI32Le(data, 4)
    r.PerceptModeCode = wrosReadI32Le(data, 8)
    r.MotorEnableBit = wrosReadI32Le(data, 12)
    r.StandHeightMm = wrosReadI32Le(data, 16)
    r.WatchdogMs = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const LimxPointFootMotorCmdMagic int32 = 1464996610
type LimxPointFootMotorCmd struct {
    LegSlotIdx int32
    MotorIdx int32
    QDesMrad int32
    DqDesMradS int32
    TauFfMnm int32
}
func SampleLimxPointFootMotorCmd() LimxPointFootMotorCmd {
    return LimxPointFootMotorCmd{ LegSlotIdx: 0, MotorIdx: 2, QDesMrad: -450, DqDesMradS: 800, TauFfMnm: 9500 }
}
func (r LimxPointFootMotorCmd) Validate() bool {
    if r.LegSlotIdx < 0 || r.LegSlotIdx > 1 { return false }
    if r.MotorIdx < 0 || r.MotorIdx > 11 { return false }
    if r.QDesMrad < -3142 || r.QDesMrad > 3142 { return false }
    if r.DqDesMradS < -12000 || r.DqDesMradS > 12000 { return false }
    if r.TauFfMnm < -80000 || r.TauFfMnm > 80000 { return false }
    return true
}
func (r LimxPointFootMotorCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, LimxPointFootMotorCmdMagic)
    wrosWriteI32Le(out, 4, r.LegSlotIdx)
    wrosWriteI32Le(out, 8, r.MotorIdx)
    wrosWriteI32Le(out, 12, r.QDesMrad)
    wrosWriteI32Le(out, 16, r.DqDesMradS)
    wrosWriteI32Le(out, 20, r.TauFfMnm)
    return 24
}
func DecodeLimxPointFootMotorCmd(data []byte) (LimxPointFootMotorCmd, bool) {
    var r LimxPointFootMotorCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != LimxPointFootMotorCmdMagic { return r, false }
    r.LegSlotIdx = wrosReadI32Le(data, 4)
    r.MotorIdx = wrosReadI32Le(data, 8)
    r.QDesMrad = wrosReadI32Le(data, 12)
    r.DqDesMradS = wrosReadI32Le(data, 16)
    r.TauFfMnm = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const LimxSensorCalibCmdMagic int32 = 1464996611
type LimxSensorCalibCmd struct {
    CalibActionCode int32
    HeightGridHz int32
    ImuRateHz int32
    FrameWidthCells int32
    DiagVerboseBit int32
}
func SampleLimxSensorCalibCmd() LimxSensorCalibCmd {
    return LimxSensorCalibCmd{ CalibActionCode: 1, HeightGridHz: 30, ImuRateHz: 500, FrameWidthCells: 64, DiagVerboseBit: 1 }
}
func (r LimxSensorCalibCmd) Validate() bool {
    if r.CalibActionCode < 0 || r.CalibActionCode > 3 { return false }
    if r.HeightGridHz < 5 || r.HeightGridHz > 100 { return false }
    if r.ImuRateHz < 100 || r.ImuRateHz > 1000 { return false }
    if r.FrameWidthCells < 8 || r.FrameWidthCells > 256 { return false }
    if r.DiagVerboseBit < 0 || r.DiagVerboseBit > 1 { return false }
    return true
}
func (r LimxSensorCalibCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, LimxSensorCalibCmdMagic)
    wrosWriteI32Le(out, 4, r.CalibActionCode)
    wrosWriteI32Le(out, 8, r.HeightGridHz)
    wrosWriteI32Le(out, 12, r.ImuRateHz)
    wrosWriteI32Le(out, 16, r.FrameWidthCells)
    wrosWriteI32Le(out, 20, r.DiagVerboseBit)
    return 24
}
func DecodeLimxSensorCalibCmd(data []byte) (LimxSensorCalibCmd, bool) {
    var r LimxSensorCalibCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != LimxSensorCalibCmdMagic { return r, false }
    r.CalibActionCode = wrosReadI32Le(data, 4)
    r.HeightGridHz = wrosReadI32Le(data, 8)
    r.ImuRateHz = wrosReadI32Le(data, 12)
    r.FrameWidthCells = wrosReadI32Le(data, 16)
    r.DiagVerboseBit = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const LimxDiagnosticTelemetryMagic int32 = 1464996612
type LimxDiagnosticTelemetry struct {
    LocoModeCode int32
    EstHeightMm int32
    ImuPitchMrad int32
    BattVoltageMv int32
    DiagFaultMask int32
}
func SampleLimxDiagnosticTelemetry() LimxDiagnosticTelemetry {
    return LimxDiagnosticTelemetry{ LocoModeCode: 2, EstHeightMm: 615, ImuPitchMrad: 10, BattVoltageMv: 50400, DiagFaultMask: 0 }
}
func (r LimxDiagnosticTelemetry) Validate() bool {
    if r.LocoModeCode < 0 || r.LocoModeCode > 5 { return false }
    if r.EstHeightMm < 0 || r.EstHeightMm > 1200 { return false }
    if r.ImuPitchMrad < -1570 || r.ImuPitchMrad > 1570 { return false }
    if r.BattVoltageMv < 36000 || r.BattVoltageMv > 58800 { return false }
    if r.DiagFaultMask < 0 || r.DiagFaultMask > 255 { return false }
    return true
}
func (r LimxDiagnosticTelemetry) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, LimxDiagnosticTelemetryMagic)
    wrosWriteI32Le(out, 4, r.LocoModeCode)
    wrosWriteI32Le(out, 8, r.EstHeightMm)
    wrosWriteI32Le(out, 12, r.ImuPitchMrad)
    wrosWriteI32Le(out, 16, r.BattVoltageMv)
    wrosWriteI32Le(out, 20, r.DiagFaultMask)
    return 24
}
func DecodeLimxDiagnosticTelemetry(data []byte) (LimxDiagnosticTelemetry, bool) {
    var r LimxDiagnosticTelemetry
    if len(data) != 24 || wrosReadI32Le(data, 0) != LimxDiagnosticTelemetryMagic { return r, false }
    r.LocoModeCode = wrosReadI32Le(data, 4)
    r.EstHeightMm = wrosReadI32Le(data, 8)
    r.ImuPitchMrad = wrosReadI32Le(data, 12)
    r.BattVoltageMv = wrosReadI32Le(data, 16)
    r.DiagFaultMask = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

type LimxStandLifecycleClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewLimxStandLifecycleClient(c RobotClient) *LimxStandLifecycleClient {
    return &LimxStandLifecycleClient{Client: c, NextSeq: 1}
}
func (s *LimxStandLifecycleClient) SwitchLocomotionMode(cmd LimxLocomotionModeCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type LimxLowLevelMotorClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewLimxLowLevelMotorClient(c RobotClient) *LimxLowLevelMotorClient {
    return &LimxLowLevelMotorClient{Client: c, NextSeq: 1}
}
func (s *LimxLowLevelMotorClient) PublishRobotCmd(cmd LimxPointFootMotorCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type LimxImuCalibrationClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewLimxImuCalibrationClient(c RobotClient) *LimxImuCalibrationClient {
    return &LimxImuCalibrationClient{Client: c, NextSeq: 1}
}
func (s *LimxImuCalibrationClient) TriggerPerceptionAndCalib(cmd LimxSensorCalibCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type LimxDiagnosticTelemetryClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewLimxDiagnosticTelemetryClient(c RobotClient) *LimxDiagnosticTelemetryClient {
    return &LimxDiagnosticTelemetryClient{Client: c, NextSeq: 1}
}
func (s *LimxDiagnosticTelemetryClient) DecodeHeightAndDiag(cmd LimxDiagnosticTelemetry, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitFeedbackSeq(seq, wire[:], dst)
}

var nativeMethodChunks = []string{
    ",PointFoot::getInstance,PointFoot::init,PointFoot::subscribeRobotState,PointFoot::publishRobotCmd,PointFoot::subscribeImuData,PointFoot::subscribeSensorJoy,PointFoot::subscribeDiagnosticValue,PointFoot::getMotorNumber,WheeledBiped::init,WheeledBiped::publishRobotCmd,WheeledBiped::subscribeRobotState,Humanoid::init,Humanoid::publishRobotCmd,Humanoid::subscribeRobotState,HeightEstimate::Subscribe,SafetyGuard::CheckLimits,",
}
var nativeGroupChunks = []string{
    ",limxsdk,limxsdk::msg::perception_msgs,",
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
    MujocoModel             = "xml/robot.xml"
    MujocoJoint             = "hip_L_Joint"
    MujocoActuator          = "hip_L_Joint"
    MujocoActuation         = "actuator"
    MujocoNq                = 13
    MujocoNv                = 12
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
