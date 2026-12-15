//go:build wasm

package robot

import (
    "math"
    "strings"
    "unsafe"
    "github.com/UlteSoft/uwvm2-ros-sdk-v2/ubtech/observation"
)

const (
    ExtensionModule  = "uwvm_ros_v2.platform_extension.ubtech.v1"
    DefaultVersion   = uint32(65536)
    DefaultProfileID = uint32(4288009472)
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
    NativeMethodCount     = 16
    PROFILETKSDK100 = uint32(4288009472)
    WIRETYPEGRABDEMOMSGSGRASPCANDIDATE = uint32(1)
    CONSTWALKERMSGSMSGWALKCOMMANDGAITSTAND = int32(0)
    CONSTWALKERMSGSMSGWALKCOMMANDGAITWALK = int32(1)
    CONSTWALKERMSGSMSGWALKCOMMANDGAITCROUCH = int32(2)
    CONSTGRABDEMOMSGSMSGGRASPCANDIDATEHANDLEFT = int32(0)
    CONSTGRABDEMOMSGSMSGGRASPCANDIDATEHANDRIGHT = int32(1)
    CONSTWALKERMSGSMSGJOINTCOMMANDMODEPOSITION = int32(1)
    CONSTWALKERMSGSMSGPOWERSTATESERVOPOWERON = int32(1)
    CONSTWALKERMSGSMSGHANDSTATUSGRASPCONFIRMED = int32(1)
    CONSTWALKERMSGSMSGWALKCOMMANDGAITSTOP = int32(3)
    CONSTWALKERMSGSMSGJOINTCOMMANDMODEVELOCITY = int32(2)
    CONSTWALKERMSGSMSGJOINTCOMMANDMODETORQUE = int32(3)
    CONSTWALKERMSGSMSGPOWERSTATESERVOPOWEROFF = int32(0)
    CONSTWALKERMSGSMSGHANDSTATUSGRASPIDLE = int32(0)
)

var sampleFrameBytes = []byte{0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xc0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00, 0x00, 0x00, 0x40, 0x3f, 0x06, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00}

func SampleFrame() []byte {
    cp := make([]byte, len(sampleFrameBytes))
    copy(cp, sampleFrameBytes)
    return cp
}

type ObservationRecord struct {
    wire []byte
    positions [2]int
    Confidence float32
    PosePosePositionZ float64
}

func SampleObservation() ObservationRecord {
    return ObservationRecord{
        Confidence: float32(0.75),
        PosePosePositionZ: float64(0.125),
    }
}

var sampleObsReqs = [][2]int{{14, 0}, {8, 0}}

func DecodeObservation(data []byte) (ObservationRecord, bool) {
    var rec ObservationRecord
    var bits [2]uint64
    data = append([]byte(nil), data...)
    if !observation.ProjectBatchAt(data, 1, sampleObsReqs, bits[:], rec.positions[:]) { return rec, false }
    rec.wire = data
    rec.Confidence = math.Float32frombits(uint32(bits[0]))
    rec.PosePosePositionZ = math.Float64frombits(bits[1])
    return rec, true
}

func (rec ObservationRecord) Encode(out []byte) (int, bool) {
    wire := rec.wire
    if wire == nil { wire = sampleFrameBytes }
    if len(out) < len(wire) { return 0, false }
    copy(out, wire)
    at0 := 112
    if rec.wire != nil { at0 = rec.positions[0] }
    { bw := uint64(math.Float32bits(rec.Confidence))
      out[at0+0] = byte(bw >> 0)
      out[at0+1] = byte(bw >> 8)
      out[at0+2] = byte(bw >> 16)
      out[at0+3] = byte(bw >> 24)
    }
    if wire[1] == 0 { for a, b := at0, at0+3; a < b; a, b = a+1, b-1 { out[a], out[b] = out[b], out[a] } }
    at1 := 60
    if rec.wire != nil { at1 = rec.positions[1] }
    { bw := math.Float64bits(rec.PosePosePositionZ)
      out[at1+0] = byte(bw >> 0)
      out[at1+1] = byte(bw >> 8)
      out[at1+2] = byte(bw >> 16)
      out[at1+3] = byte(bw >> 24)
      out[at1+4] = byte(bw >> 32)
      out[at1+5] = byte(bw >> 40)
      out[at1+6] = byte(bw >> 48)
      out[at1+7] = byte(bw >> 56)
    }
    if wire[1] == 0 { for a, b := at1, at1+7; a < b; a, b = a+1, b-1 { out[a], out[b] = out[b], out[a] } }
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
    ",grab_demo_msgs/GraspCandidate,grab_demo_msgs/msg/GraspCandidate,walker_msgs/msg/JointState,walker_msgs/msg/JointCommand,walker_msgs/msg/WalkCommand,walker_msgs/msg/HandStatus,walker_msgs/msg/PowerState,walker_msgs/srv/TaskCall_Request,walker_msgs/srv/TaskCall_Response,walker_msgs/srv/GetGaitState_Request,walker_msgs/srv/GetGaitState_Response,walker_msgs/msg/BimanualPose,walker_msgs/msg/ImuFeedback,walker_msgs/srv/SetControlMode_Request,walker_msgs/srv/SetControlMode_Response,walker_msgs/msg/WalkStatus,walker_msgs/msg/DualArmTrajectory,walker_msgs/msg/GripperStatus,",
}
var routeChunks = []string{
    ",/ubtech/read,/ubtech/call,/ubtech/publish,",
}
var feedbackRouteChunks = []string{
    ",/ubtech/read,",
}
var commandRouteChunks = []string{
    ",/ubtech/call,/ubtech/publish,",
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

const DomainDOF = 32
const DomainControlHz = 500
const (
    WALKER_GAIT_STAND int32 = 0
    WALKER_GAIT_WALK int32 = 1
    WALKER_GAIT_CROUCH int32 = 2
    WALKER_LIMB_UPPER int32 = 1
    WALKER_LIMB_LOWER int32 = 2
    WALKER_HAND_LEFT int32 = 0
    WALKER_HAND_RIGHT int32 = 1
    WALKER_SERVO_ENABLED int32 = 1
)

func wrosReadI32Le(b []byte, off int) int32 {
    u := uint32(b[off]) | (uint32(b[off+1]) << 8) | (uint32(b[off+2]) << 16) | (uint32(b[off+3]) << 24)
    return int32(u)
}
func wrosWriteI32Le(b []byte, off int, v int32) {
    u := uint32(v)
    b[off] = byte(u); b[off+1] = byte(u >> 8); b[off+2] = byte(u >> 16); b[off+3] = byte(u >> 24)
}

const WalkerGaitModeCmdMagic int32 = 1464999681
type WalkerGaitModeCmd struct {
    GaitModeCode int32
    ServoPowerBit int32
    WalkStepHzX10 int32
    StepLengthMm int32
    WatchdogMs int32
}
func SampleWalkerGaitModeCmd() WalkerGaitModeCmd {
    return WalkerGaitModeCmd{ GaitModeCode: 1, ServoPowerBit: 1, WalkStepHzX10: 15, StepLengthMm: 220, WatchdogMs: 100 }
}
func (r WalkerGaitModeCmd) Validate() bool {
    if r.GaitModeCode < 0 || r.GaitModeCode > 5 { return false }
    if r.ServoPowerBit < 0 || r.ServoPowerBit > 1 { return false }
    if r.WalkStepHzX10 < 5 || r.WalkStepHzX10 > 30 { return false }
    if r.StepLengthMm < 0 || r.StepLengthMm > 450 { return false }
    if r.WatchdogMs < 10 || r.WatchdogMs > 5000 { return false }
    return true
}
func (r WalkerGaitModeCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, WalkerGaitModeCmdMagic)
    wrosWriteI32Le(out, 4, r.GaitModeCode)
    wrosWriteI32Le(out, 8, r.ServoPowerBit)
    wrosWriteI32Le(out, 12, r.WalkStepHzX10)
    wrosWriteI32Le(out, 16, r.StepLengthMm)
    wrosWriteI32Le(out, 20, r.WatchdogMs)
    return 24
}
func DecodeWalkerGaitModeCmd(data []byte) (WalkerGaitModeCmd, bool) {
    var r WalkerGaitModeCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != WalkerGaitModeCmdMagic { return r, false }
    r.GaitModeCode = wrosReadI32Le(data, 4)
    r.ServoPowerBit = wrosReadI32Le(data, 8)
    r.WalkStepHzX10 = wrosReadI32Le(data, 12)
    r.StepLengthMm = wrosReadI32Le(data, 16)
    r.WatchdogMs = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const WalkerLimbJointCmdMagic int32 = 1464999682
type WalkerLimbJointCmd struct {
    LimbGroupCode int32
    JointIndex int32
    PosQMrad int32
    VelDqMradS int32
    StiffnessPermille int32
}
func SampleWalkerLimbJointCmd() WalkerLimbJointCmd {
    return WalkerLimbJointCmd{ LimbGroupCode: 1, JointIndex: 6, PosQMrad: 480, VelDqMradS: 950, StiffnessPermille: 750 }
}
func (r WalkerLimbJointCmd) Validate() bool {
    if r.LimbGroupCode < 1 || r.LimbGroupCode > 2 { return false }
    if r.JointIndex < 0 || r.JointIndex > 31 { return false }
    if r.PosQMrad < -3142 || r.PosQMrad > 3142 { return false }
    if r.VelDqMradS < -6000 || r.VelDqMradS > 6000 { return false }
    if r.StiffnessPermille < 0 || r.StiffnessPermille > 1000 { return false }
    return true
}
func (r WalkerLimbJointCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, WalkerLimbJointCmdMagic)
    wrosWriteI32Le(out, 4, r.LimbGroupCode)
    wrosWriteI32Le(out, 8, r.JointIndex)
    wrosWriteI32Le(out, 12, r.PosQMrad)
    wrosWriteI32Le(out, 16, r.VelDqMradS)
    wrosWriteI32Le(out, 20, r.StiffnessPermille)
    return 24
}
func DecodeWalkerLimbJointCmd(data []byte) (WalkerLimbJointCmd, bool) {
    var r WalkerLimbJointCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != WalkerLimbJointCmdMagic { return r, false }
    r.LimbGroupCode = wrosReadI32Le(data, 4)
    r.JointIndex = wrosReadI32Le(data, 8)
    r.PosQMrad = wrosReadI32Le(data, 12)
    r.VelDqMradS = wrosReadI32Le(data, 16)
    r.StiffnessPermille = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const WalkerHandGraspCmdMagic int32 = 1464999683
type WalkerHandGraspCmd struct {
    HandSideCode int32
    CandidateScorePermille int32
    GraspWidthUm int32
    GraspForceMn int32
    ObjectClassId int32
}
func SampleWalkerHandGraspCmd() WalkerHandGraspCmd {
    return WalkerHandGraspCmd{ HandSideCode: 1, CandidateScorePermille: 880, GraspWidthUm: 48000, GraspForceMn: 12000, ObjectClassId: 12 }
}
func (r WalkerHandGraspCmd) Validate() bool {
    if r.HandSideCode < 0 || r.HandSideCode > 1 { return false }
    if r.CandidateScorePermille < 0 || r.CandidateScorePermille > 1000 { return false }
    if r.GraspWidthUm < 0 || r.GraspWidthUm > 95000 { return false }
    if r.GraspForceMn < 500 || r.GraspForceMn > 30000 { return false }
    if r.ObjectClassId < 0 || r.ObjectClassId > 10000 { return false }
    return true
}
func (r WalkerHandGraspCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, WalkerHandGraspCmdMagic)
    wrosWriteI32Le(out, 4, r.HandSideCode)
    wrosWriteI32Le(out, 8, r.CandidateScorePermille)
    wrosWriteI32Le(out, 12, r.GraspWidthUm)
    wrosWriteI32Le(out, 16, r.GraspForceMn)
    wrosWriteI32Le(out, 20, r.ObjectClassId)
    return 24
}
func DecodeWalkerHandGraspCmd(data []byte) (WalkerHandGraspCmd, bool) {
    var r WalkerHandGraspCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != WalkerHandGraspCmdMagic { return r, false }
    r.HandSideCode = wrosReadI32Le(data, 4)
    r.CandidateScorePermille = wrosReadI32Le(data, 8)
    r.GraspWidthUm = wrosReadI32Le(data, 12)
    r.GraspForceMn = wrosReadI32Le(data, 16)
    r.ObjectClassId = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const WalkerHumanoidTelemetryMagic int32 = 1464999684
type WalkerHumanoidTelemetry struct {
    GaitModeCode int32
    BattSocPct int32
    JointQMrad int32
    ServoTempMc int32
    GraspContactBit int32
}
func SampleWalkerHumanoidTelemetry() WalkerHumanoidTelemetry {
    return WalkerHumanoidTelemetry{ GaitModeCode: 1, BattSocPct: 84, JointQMrad: 479, ServoTempMc: 39500, GraspContactBit: 1 }
}
func (r WalkerHumanoidTelemetry) Validate() bool {
    if r.GaitModeCode < 0 || r.GaitModeCode > 5 { return false }
    if r.BattSocPct < 0 || r.BattSocPct > 100 { return false }
    if r.JointQMrad < -3142 || r.JointQMrad > 3142 { return false }
    if r.ServoTempMc < 0 || r.ServoTempMc > 90000 { return false }
    if r.GraspContactBit < 0 || r.GraspContactBit > 1 { return false }
    return true
}
func (r WalkerHumanoidTelemetry) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, WalkerHumanoidTelemetryMagic)
    wrosWriteI32Le(out, 4, r.GaitModeCode)
    wrosWriteI32Le(out, 8, r.BattSocPct)
    wrosWriteI32Le(out, 12, r.JointQMrad)
    wrosWriteI32Le(out, 16, r.ServoTempMc)
    wrosWriteI32Le(out, 20, r.GraspContactBit)
    return 24
}
func DecodeWalkerHumanoidTelemetry(data []byte) (WalkerHumanoidTelemetry, bool) {
    var r WalkerHumanoidTelemetry
    if len(data) != 24 || wrosReadI32Le(data, 0) != WalkerHumanoidTelemetryMagic { return r, false }
    r.GaitModeCode = wrosReadI32Le(data, 4)
    r.BattSocPct = wrosReadI32Le(data, 8)
    r.JointQMrad = wrosReadI32Le(data, 12)
    r.ServoTempMc = wrosReadI32Le(data, 16)
    r.GraspContactBit = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

type WalkerGaitLifecycleClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewWalkerGaitLifecycleClient(c RobotClient) *WalkerGaitLifecycleClient {
    return &WalkerGaitLifecycleClient{Client: c, NextSeq: 1}
}
func (s *WalkerGaitLifecycleClient) SwitchWalkerGaitMode(cmd WalkerGaitModeCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type WalkerLimbMotionClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewWalkerLimbMotionClient(c RobotClient) *WalkerLimbMotionClient {
    return &WalkerLimbMotionClient{Client: c, NextSeq: 1}
}
func (s *WalkerLimbMotionClient) PublishLimbJointTarget(cmd WalkerLimbJointCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type WalkerHandGraspClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewWalkerHandGraspClient(c RobotClient) *WalkerHandGraspClient {
    return &WalkerHandGraspClient{Client: c, NextSeq: 1}
}
func (s *WalkerHandGraspClient) ExecuteGraspCandidate(cmd WalkerHandGraspCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type WalkerHumanoidTelemetryClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewWalkerHumanoidTelemetryClient(c RobotClient) *WalkerHumanoidTelemetryClient {
    return &WalkerHumanoidTelemetryClient{Client: c, NextSeq: 1}
}
func (s *WalkerHumanoidTelemetryClient) DecodeWalkerTelemetry(cmd WalkerHumanoidTelemetry, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitFeedbackSeq(seq, wire[:], dst)
}

var nativeMethodChunks = []string{
    ",WalkerSdk::Connect,WalkerSdk::EnableServos,WalkerSdk::SwitchGaitMode,WalkerSdk::SendWalkVelocity,WalkerSdk::SendUpperLimbCmd,WalkerSdk::SendLowerLimbCmd,WalkerSdk::ExecuteGraspCandidate,WalkerSdk::OpenHand,WalkerSdk::CloseHand,WalkerSdk::GetJointState,WalkerSdk::GetImuFeedback,WalkerSdk::GetPowerState,WalkerSdk::Disconnect,WalkerSdk::GetGaitState,WalkerSdk::StopWalk,WalkerSdk::ResetEmergency,",
}
var nativeGroupChunks = []string{
    ",grab_demo_msgs,walker_msgs,tk_sdk,",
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
    MujocoModel             = "mjcf/tienkung.xml"
    MujocoJoint             = "hip_roll_l_joint"
    MujocoActuator          = "hip_roll_l_joint1"
    MujocoActuation         = "actuator"
    MujocoNq                = 27
    MujocoNv                = 26
    MujocoNu                = 20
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
