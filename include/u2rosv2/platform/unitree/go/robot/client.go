//go:build wasm

package robot

import (
    "math"
    "strings"
    "unsafe"
    "github.com/UlteSoft/uwvm2-ros-sdk-v2/unitree/observation"
)

const (
    ExtensionModule  = "uwvm_ros_v2.platform_extension.unitree.v1"
    DefaultVersion   = uint32(131072)
    DefaultProfileID = uint32(3146355910)
    HasProfile       = true
    HasRT            = false
    BigEndianCDRFlag = uint64(1) << 32
    RMWBufferFlag    = uint64(1) << 33
    ProfileCount          = 1
    WireTypeCount         = 3
    OfficialRecordCount   = 43
    OfficialConstantCount = 12
    RouteCount            = 3
    RouteSampleCount      = 3
    FeedbackRouteCount    = 1
    CommandRouteCount     = 2
    RtOpCount             = 0
    NativeMethodCount     = 16
    PROFILEUNITREEROS2200 = uint32(3146355910)
    WIRETYPEUNITREEGOBMSSTATE = uint32(1)
    WIRETYPEUNITREEGOIMUSTATE = uint32(2)
    WIRETYPEUNITREEGOAUXFLOAT32 = uint32(3)
    CONSTUNITREEGOMSGLOWSTATELOWSTATECDRBYTES = int32(1054)
    CONSTUNITREEGOMSGBMSSTATEBMSSTATEBODYBYTES = int32(44)
    CONSTUNITREEGOMSGMOTORSTATEMOTORCOUNT = int32(20)
    CONSTUNITREEHGMSGLOWSTATEHGLOWSTATECDRBYTES = int32(1987)
    CONSTUNITREEROBOTGO2SPORTCLIENTSPORTAPIDAMP = int32(1001)
    CONSTUNITREEROBOTGO2SPORTCLIENTSPORTAPIBALANCESTAND = int32(1002)
    CONSTUNITREEROBOTGO2SPORTCLIENTSPORTAPISTANDUP = int32(1004)
    CONSTUNITREEROBOTGO2SPORTCLIENTSPORTAPISTANDDOWN = int32(1005)
    CONSTUNITREEROBOTGO2SPORTCLIENTSPORTAPIMOVE = int32(1008)
    CONSTUNITREEROBOTGO2SPORTCLIENTSPORTAPISIT = int32(1009)
    CONSTUNITREEGOMSGLOWSTATEGO2MOTORCOUNT = int32(20)
    CONSTUNITREEGOMSGBMSSTATEBMSCELLCOUNT = int32(8)
)

var sampleFrameBytes = []byte{0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x55, 0x1e, 0xfb, 0xff, 0xff, 0x2a, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x8c, 0x0f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00}

func SampleFrame() []byte {
    cp := make([]byte, len(sampleFrameBytes))
    copy(cp, sampleFrameBytes)
    return cp
}

type ObservationRecord struct {
    wire []byte
    positions [4]int
    Soc uint8
    Current int32
    Cycle uint16
    CellVol uint16
}

func SampleObservation() ObservationRecord {
    return ObservationRecord{
        Soc: uint8(85),
        Current: int32(-1250),
        Cycle: uint16(42),
        CellVol: uint16(3980),
    }
}

var sampleObsReqs = [][2]int{{3, 0}, {4, 0}, {5, 0}, {8, 1}}

func DecodeObservation(data []byte) (ObservationRecord, bool) {
    var rec ObservationRecord
    var bits [4]uint64
    data = append([]byte(nil), data...)
    if !observation.ProjectBatchAt(data, 1, sampleObsReqs, bits[:], rec.positions[:]) { return rec, false }
    rec.wire = data
    rec.Soc = uint8(bits[0])
    rec.Current = int32(bits[1])
    rec.Cycle = uint16(bits[2])
    rec.CellVol = uint16(bits[3])
    return rec, true
}

func (rec ObservationRecord) Encode(out []byte) (int, bool) {
    wire := rec.wire
    if wire == nil { wire = sampleFrameBytes }
    if len(out) < len(wire) { return 0, false }
    copy(out, wire)
    at0 := 7
    if rec.wire != nil { at0 = rec.positions[0] }
    out[at0] = byte(rec.Soc)
    at1 := 8
    if rec.wire != nil { at1 = rec.positions[1] }
    { bw := uint64(rec.Current)
      out[at1+0] = byte(bw >> 0)
      out[at1+1] = byte(bw >> 8)
      out[at1+2] = byte(bw >> 16)
      out[at1+3] = byte(bw >> 24)
    }
    if wire[1] == 0 { for a, b := at1, at1+3; a < b; a, b = a+1, b-1 { out[a], out[b] = out[b], out[a] } }
    at2 := 12
    if rec.wire != nil { at2 = rec.positions[2] }
    { bw := uint64(rec.Cycle)
      out[at2+0] = byte(bw >> 0)
      out[at2+1] = byte(bw >> 8)
    }
    if wire[1] == 0 { for a, b := at2, at2+1; a < b; a, b = a+1, b-1 { out[a], out[b] = out[b], out[a] } }
    at3 := 20
    if rec.wire != nil { at3 = rec.positions[3] }
    { bw := uint64(rec.CellVol)
      out[at3+0] = byte(bw >> 0)
      out[at3+1] = byte(bw >> 8)
    }
    if wire[1] == 0 { for a, b := at3, at3+1; a < b; a, b = a+1, b-1 { out[a], out[b] = out[b], out[a] } }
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
    ",unitree_api/msg/Request,unitree_api/msg/RequestHeader,unitree_api/msg/RequestIdentity,unitree_api/msg/RequestLease,unitree_api/msg/RequestPolicy,unitree_api/msg/Response,unitree_api/msg/ResponseHeader,unitree_api/msg/ResponseStatus,unitree_go/msg/AudioData,unitree_go/msg/BmsCmd,unitree_go/msg/BmsState,unitree_go/msg/Error,unitree_go/msg/Go2FrontVideoData,unitree_go/msg/HeightMap,unitree_go/msg/IMUState,unitree_go/msg/InterfaceConfig,unitree_go/msg/LidarState,unitree_go/msg/LowCmd,unitree_go/msg/LowState,unitree_go/msg/MotorCmd,unitree_go/msg/MotorCmds,unitree_go/msg/MotorState,unitree_go/msg/MotorStates,unitree_go/msg/PathPoint,unitree_go/msg/Req,unitree_go/msg/Res,unitree_go/msg/SportModeCmd,unitree_go/msg/SportModeState,unitree_go/msg/TimeSpec,unitree_go/msg/UwbState,unitree_go/msg/UwbSwitch,unitree_go/msg/WirelessController,unitree_hg/msg/BmsCmd,unitree_hg/msg/BmsState,unitree_hg/msg/HandCmd,unitree_hg/msg/HandState,unitree_hg/msg/IMUState,unitree_hg/msg/LowCmd,unitree_hg/msg/LowState,unitree_hg/msg/MainBoardState,unitree_hg/msg/MotorCmd,unitree_hg/msg/MotorState,unitree_hg/msg/PressSensorState,",
}
var routeChunks = []string{
    ",/unitree/read,/unitree/call,/unitree/publish,",
}
var feedbackRouteChunks = []string{
    ",/unitree/read,",
}
var commandRouteChunks = []string{
    ",/unitree/call,/unitree/publish,",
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

const DomainDOF = 20
const DomainControlHz = 1000
const (
    UNITREE_SPORT_DAMP int32 = 1001
    UNITREE_SPORT_BALANCE_STAND int32 = 1002
    UNITREE_SPORT_STAND_UP int32 = 1004
    UNITREE_SPORT_SIT int32 = 1009
    UNITREE_SPORT_SPEED_LEVEL int32 = 1015
    UNITREE_MOTOR_POS_STOP int32 = 21460000
    UNITREE_VUI_GREEN int32 = 2
    UNITREE_BMS_ACTIVE int32 = 1
)

func wrosReadI32Le(b []byte, off int) int32 {
    u := uint32(b[off]) | (uint32(b[off+1]) << 8) | (uint32(b[off+2]) << 16) | (uint32(b[off+3]) << 24)
    return int32(u)
}
func wrosWriteI32Le(b []byte, off int, v int32) {
    u := uint32(v)
    b[off] = byte(u); b[off+1] = byte(u >> 8); b[off+2] = byte(u >> 16); b[off+3] = byte(u >> 24)
}

const UnitreeSportModeCmdMagic int32 = 1465000193
type UnitreeSportModeCmd struct {
    SportApiId int32
    SpeedLevel int32
    VxMmS int32
    VyMmS int32
    VyawMradS int32
}
func SampleUnitreeSportModeCmd() UnitreeSportModeCmd {
    return UnitreeSportModeCmd{ SportApiId: 1004, SpeedLevel: 1, VxMmS: 800, VyMmS: 0, VyawMradS: 500 }
}
func (r UnitreeSportModeCmd) Validate() bool {
    if r.SportApiId < 1001 || r.SportApiId > 1050 { return false }
    if r.SpeedLevel < -1 || r.SpeedLevel > 1 { return false }
    if r.VxMmS < -2500 || r.VxMmS > 3500 { return false }
    if r.VyMmS < -1500 || r.VyMmS > 1500 { return false }
    if r.VyawMradS < -4000 || r.VyawMradS > 4000 { return false }
    return true
}
func (r UnitreeSportModeCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, UnitreeSportModeCmdMagic)
    wrosWriteI32Le(out, 4, r.SportApiId)
    wrosWriteI32Le(out, 8, r.SpeedLevel)
    wrosWriteI32Le(out, 12, r.VxMmS)
    wrosWriteI32Le(out, 16, r.VyMmS)
    wrosWriteI32Le(out, 20, r.VyawMradS)
    return 24
}
func DecodeUnitreeSportModeCmd(data []byte) (UnitreeSportModeCmd, bool) {
    var r UnitreeSportModeCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != UnitreeSportModeCmdMagic { return r, false }
    r.SportApiId = wrosReadI32Le(data, 4)
    r.SpeedLevel = wrosReadI32Le(data, 8)
    r.VxMmS = wrosReadI32Le(data, 12)
    r.VyMmS = wrosReadI32Le(data, 16)
    r.VyawMradS = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const UnitreeLowMotorCmdMagic int32 = 1465000194
type UnitreeLowMotorCmd struct {
    MotorIndex int32
    QMrad int32
    DqMradS int32
    TauMnm int32
    KpMilli int32
}
func SampleUnitreeLowMotorCmd() UnitreeLowMotorCmd {
    return UnitreeLowMotorCmd{ MotorIndex: 0, QMrad: 125, DqMradS: 600, TauMnm: 3200, KpMilli: 20000 }
}
func (r UnitreeLowMotorCmd) Validate() bool {
    if r.MotorIndex < 0 || r.MotorIndex > 19 { return false }
    if r.QMrad < -3142 || r.QMrad > 3142 { return false }
    if r.DqMradS < -12000 || r.DqMradS > 12000 { return false }
    if r.TauMnm < -45000 || r.TauMnm > 45000 { return false }
    if r.KpMilli < 0 || r.KpMilli > 200000 { return false }
    return true
}
func (r UnitreeLowMotorCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, UnitreeLowMotorCmdMagic)
    wrosWriteI32Le(out, 4, r.MotorIndex)
    wrosWriteI32Le(out, 8, r.QMrad)
    wrosWriteI32Le(out, 12, r.DqMradS)
    wrosWriteI32Le(out, 16, r.TauMnm)
    wrosWriteI32Le(out, 20, r.KpMilli)
    return 24
}
func DecodeUnitreeLowMotorCmd(data []byte) (UnitreeLowMotorCmd, bool) {
    var r UnitreeLowMotorCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != UnitreeLowMotorCmdMagic { return r, false }
    r.MotorIndex = wrosReadI32Le(data, 4)
    r.QMrad = wrosReadI32Le(data, 8)
    r.DqMradS = wrosReadI32Le(data, 12)
    r.TauMnm = wrosReadI32Le(data, 16)
    r.KpMilli = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const UnitreeVuiAvoidCmdMagic int32 = 1465000195
type UnitreeVuiAvoidCmd struct {
    VuiVolumeLvl int32
    LedBrightness int32
    LedColorCode int32
    AvoidEnableBit int32
    RadarFreqHz int32
}
func SampleUnitreeVuiAvoidCmd() UnitreeVuiAvoidCmd {
    return UnitreeVuiAvoidCmd{ VuiVolumeLvl: 6, LedBrightness: 8, LedColorCode: 2, AvoidEnableBit: 1, RadarFreqHz: 15 }
}
func (r UnitreeVuiAvoidCmd) Validate() bool {
    if r.VuiVolumeLvl < 0 || r.VuiVolumeLvl > 10 { return false }
    if r.LedBrightness < 0 || r.LedBrightness > 10 { return false }
    if r.LedColorCode < 0 || r.LedColorCode > 6 { return false }
    if r.AvoidEnableBit < 0 || r.AvoidEnableBit > 1 { return false }
    if r.RadarFreqHz < 5 || r.RadarFreqHz > 30 { return false }
    return true
}
func (r UnitreeVuiAvoidCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, UnitreeVuiAvoidCmdMagic)
    wrosWriteI32Le(out, 4, r.VuiVolumeLvl)
    wrosWriteI32Le(out, 8, r.LedBrightness)
    wrosWriteI32Le(out, 12, r.LedColorCode)
    wrosWriteI32Le(out, 16, r.AvoidEnableBit)
    wrosWriteI32Le(out, 20, r.RadarFreqHz)
    return 24
}
func DecodeUnitreeVuiAvoidCmd(data []byte) (UnitreeVuiAvoidCmd, bool) {
    var r UnitreeVuiAvoidCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != UnitreeVuiAvoidCmdMagic { return r, false }
    r.VuiVolumeLvl = wrosReadI32Le(data, 4)
    r.LedBrightness = wrosReadI32Le(data, 8)
    r.LedColorCode = wrosReadI32Le(data, 12)
    r.AvoidEnableBit = wrosReadI32Le(data, 16)
    r.RadarFreqHz = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const UnitreeBmsSportTelemetryMagic int32 = 1465000196
type UnitreeBmsSportTelemetry struct {
    BmsSocPct int32
    BmsCurrentMa int32
    BmsCycleCnt int32
    CellTempC int32
    TickMs int32
}
func SampleUnitreeBmsSportTelemetry() UnitreeBmsSportTelemetry {
    return UnitreeBmsSportTelemetry{ BmsSocPct: 92, BmsCurrentMa: -4200, BmsCycleCnt: 38, CellTempC: 29, TickMs: 41347 }
}
func (r UnitreeBmsSportTelemetry) Validate() bool {
    if r.BmsSocPct < 0 || r.BmsSocPct > 100 { return false }
    if r.BmsCurrentMa < -60000 || r.BmsCurrentMa > 60000 { return false }
    if r.BmsCycleCnt < 0 || r.BmsCycleCnt > 5000 { return false }
    if r.CellTempC < -20 || r.CellTempC > 80 { return false }
    if r.TickMs < 0 || r.TickMs > 10000000 { return false }
    return true
}
func (r UnitreeBmsSportTelemetry) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, UnitreeBmsSportTelemetryMagic)
    wrosWriteI32Le(out, 4, r.BmsSocPct)
    wrosWriteI32Le(out, 8, r.BmsCurrentMa)
    wrosWriteI32Le(out, 12, r.BmsCycleCnt)
    wrosWriteI32Le(out, 16, r.CellTempC)
    wrosWriteI32Le(out, 20, r.TickMs)
    return 24
}
func DecodeUnitreeBmsSportTelemetry(data []byte) (UnitreeBmsSportTelemetry, bool) {
    var r UnitreeBmsSportTelemetry
    if len(data) != 24 || wrosReadI32Le(data, 0) != UnitreeBmsSportTelemetryMagic { return r, false }
    r.BmsSocPct = wrosReadI32Le(data, 4)
    r.BmsCurrentMa = wrosReadI32Le(data, 8)
    r.BmsCycleCnt = wrosReadI32Le(data, 12)
    r.CellTempC = wrosReadI32Le(data, 16)
    r.TickMs = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

type UnitreeSportClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewUnitreeSportClient(c RobotClient) *UnitreeSportClient {
    return &UnitreeSportClient{Client: c, NextSeq: 1}
}
func (s *UnitreeSportClient) CallSportApiCommand(cmd UnitreeSportModeCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type UnitreeLowLevelMotorClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewUnitreeLowLevelMotorClient(c RobotClient) *UnitreeLowLevelMotorClient {
    return &UnitreeLowLevelMotorClient{Client: c, NextSeq: 1}
}
func (s *UnitreeLowLevelMotorClient) PublishLowCmdMotor(cmd UnitreeLowMotorCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type UnitreeVuiObstacleClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewUnitreeVuiObstacleClient(c RobotClient) *UnitreeVuiObstacleClient {
    return &UnitreeVuiObstacleClient{Client: c, NextSeq: 1}
}
func (s *UnitreeVuiObstacleClient) ConfigureVuiAndAvoidance(cmd UnitreeVuiAvoidCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type UnitreeBmsTelemetryClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewUnitreeBmsTelemetryClient(c RobotClient) *UnitreeBmsTelemetryClient {
    return &UnitreeBmsTelemetryClient{Client: c, NextSeq: 1}
}
func (s *UnitreeBmsTelemetryClient) DecodeBmsAndSportState(cmd UnitreeBmsSportTelemetry, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitFeedbackSeq(seq, wire[:], dst)
}

var nativeMethodChunks = []string{
    ",SportClient::Init,SportClient::Damp,SportClient::BalanceStand,SportClient::StandUp,SportClient::StandDown,SportClient::Move,SportClient::Sit,SportClient::RecoveryStand,SportClient::SpeedLevel,VuiClient::SetBrightness,VuiClient::SetVolume,ObstaclesAvoidClient::SwitchSet,LowClient::PublishLowCmd,LowStateSubscriber::Read,BmsStateSubscriber::Read,ImuStateSubscriber::Read,",
}
var nativeGroupChunks = []string{
    ",unitree_api,unitree_go,unitree_hg,",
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
    MujocoJoint             = "FR_hip_joint"
    MujocoActuator          = "FR_hip"
    MujocoActuation         = "actuator"
    MujocoNq                = 19
    MujocoNv                = 18
    MujocoNu                = 12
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
