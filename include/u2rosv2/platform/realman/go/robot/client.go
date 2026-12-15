//go:build wasm

package robot

import (
    "math"
    "strings"
    "unsafe"
    "github.com/UlteSoft/uwvm2-ros-sdk-v2/realman/observation"
)

const (
    ExtensionModule  = "uwvm_ros_v2.platform_extension.realman.v1"
    DefaultVersion   = uint32(131584)
    DefaultProfileID = uint32(1788676199)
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
    PROFILERMROS2220 = uint32(1788676199)
    WIRETYPERMROSINTERFACESJOINTERRORCODE = uint32(1)
    CONSTRMROSINTERFACESMSGJOINTERRORCODEDOFRM65 = int32(6)
    CONSTRMROSINTERFACESMSGJOINTERRORCODEDOFRM75 = int32(7)
    CONSTRMROSINTERFACESMSGMOVEJMAXSPEEDPCT = int32(100)
    CONSTRMROSINTERFACESMSGGRIPPERPICKGRIPPERPICKFORCE = int32(350)
    CONSTRMROSINTERFACESMSGHANDPOSTUREPOSTUREOPEN = int32(1)
    CONSTRMROSINTERFACESMSGHANDPOSTUREPOSTUREGRASP = int32(2)
    CONSTRMROSINTERFACESMSGSETREALTIMEPUSHUDPCYCLEMS2 = int32(2)
    CONSTRMROSINTERFACESMSGSTOPEMERGENCYHALT = int32(1)
    CONSTRMROSINTERFACESMSGMOVEJDEFAULTSPEEDPCT = int32(20)
    CONSTRMROSINTERFACESMSGGRIPPERPICKGRIPPERDEFAULTSPEED = int32(500)
    CONSTRMROSINTERFACESMSGSETREALTIMEPUSHUDPCYCLEMS5 = int32(5)
    CONSTRMROSINTERFACESMSGSETREALTIMEPUSHUDPCYCLEMS10 = int32(10)
    CONSTRMROSINTERFACESMSGSTOPSOFTSTOP = int32(0)
)

var sampleFrameBytes = []byte{0x00, 0x01, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02, 0x01, 0x02}

func SampleFrame() []byte {
    cp := make([]byte, len(sampleFrameBytes))
    copy(cp, sampleFrameBytes)
    return cp
}

type ObservationRecord struct {
    wire []byte
    positions [2]int
    JointError uint16
    Dof uint8
}

func SampleObservation() ObservationRecord {
    return ObservationRecord{
        JointError: uint16(258),
        Dof: uint8(2),
    }
}

var sampleObsReqs = [][2]int{{0, 1}, {1, 0}}

func DecodeObservation(data []byte) (ObservationRecord, bool) {
    var rec ObservationRecord
    var bits [2]uint64
    data = append([]byte(nil), data...)
    if !observation.ProjectBatchAt(data, 1, sampleObsReqs, bits[:], rec.positions[:]) { return rec, false }
    rec.wire = data
    rec.JointError = uint16(bits[0])
    rec.Dof = uint8(bits[1])
    return rec, true
}

func (rec ObservationRecord) Encode(out []byte) (int, bool) {
    wire := rec.wire
    if wire == nil { wire = sampleFrameBytes }
    if len(out) < len(wire) { return 0, false }
    copy(out, wire)
    at0 := 10
    if rec.wire != nil { at0 = rec.positions[0] }
    { bw := uint64(rec.JointError)
      out[at0+0] = byte(bw >> 0)
      out[at0+1] = byte(bw >> 8)
    }
    if wire[1] == 0 { for a, b := at0, at0+1; a < b; a, b = a+1, b-1 { out[a], out[b] = out[b], out[a] } }
    at1 := 12
    if rec.wire != nil { at1 = rec.positions[1] }
    out[at1] = byte(rec.Dof)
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
    ",rm_ros_interfaces/Jointerrorcode,rm_ros_interfaces/msg/Jointerrorcode,rm_ros_interfaces/msg/Movej,rm_ros_interfaces/msg/Movel,rm_ros_interfaces/msg/Movec,rm_ros_interfaces/msg/Jointpos,rm_ros_interfaces/msg/Gripperpick,rm_ros_interfaces/msg/Gripperset,rm_ros_interfaces/msg/Handposture,rm_ros_interfaces/msg/Sixforce,rm_ros_interfaces/msg/Armcurrentstate,rm_ros_interfaces/msg/Setrealtimepush,rm_ros_interfaces/msg/Stop,rm_ros_interfaces/msg/Jointspeed,rm_ros_interfaces/msg/Cartepos,rm_ros_interfaces/msg/Liftstate,rm_ros_interfaces/srv/Getarmstate_Request,rm_ros_interfaces/srv/Getarmstate_Response,",
}
var routeChunks = []string{
    ",/realman/read,/realman/call,/realman/publish,",
}
var feedbackRouteChunks = []string{
    ",/realman/read,",
}
var commandRouteChunks = []string{
    ",/realman/call,/realman/publish,",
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
const DomainControlHz = 500
const (
    REALMAN_ARM_DISABLED int32 = 0
    REALMAN_ARM_ENABLED int32 = 1
    REALMAN_MOVE_JOINT int32 = 1
    REALMAN_MOVE_CANFD int32 = 2
    REALMAN_GRIPPER_RELEASE int32 = 0
    REALMAN_GRIPPER_PICK int32 = 1
    REALMAN_COLLISION_STAGE_2 int32 = 2
    REALMAN_ERR_NONE int32 = 0
)

func wrosReadI32Le(b []byte, off int) int32 {
    u := uint32(b[off]) | (uint32(b[off+1]) << 8) | (uint32(b[off+2]) << 16) | (uint32(b[off+3]) << 24)
    return int32(u)
}
func wrosWriteI32Le(b []byte, off int, v int32) {
    u := uint32(v)
    b[off] = byte(u); b[off+1] = byte(u >> 8); b[off+2] = byte(u >> 16); b[off+3] = byte(u >> 24)
}

const RealmanArmEnableCmdMagic int32 = 1464998145
type RealmanArmEnableCmd struct {
    ArmEnableBit int32
    ClearErrBit int32
    CollisionStage int32
    WorkFrameIdx int32
    ToolFrameIdx int32
}
func SampleRealmanArmEnableCmd() RealmanArmEnableCmd {
    return RealmanArmEnableCmd{ ArmEnableBit: 1, ClearErrBit: 1, CollisionStage: 3, WorkFrameIdx: 0, ToolFrameIdx: 1 }
}
func (r RealmanArmEnableCmd) Validate() bool {
    if r.ArmEnableBit < 0 || r.ArmEnableBit > 1 { return false }
    if r.ClearErrBit < 0 || r.ClearErrBit > 1 { return false }
    if r.CollisionStage < 0 || r.CollisionStage > 8 { return false }
    if r.WorkFrameIdx < 0 || r.WorkFrameIdx > 10 { return false }
    if r.ToolFrameIdx < 0 || r.ToolFrameIdx > 10 { return false }
    return true
}
func (r RealmanArmEnableCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, RealmanArmEnableCmdMagic)
    wrosWriteI32Le(out, 4, r.ArmEnableBit)
    wrosWriteI32Le(out, 8, r.ClearErrBit)
    wrosWriteI32Le(out, 12, r.CollisionStage)
    wrosWriteI32Le(out, 16, r.WorkFrameIdx)
    wrosWriteI32Le(out, 20, r.ToolFrameIdx)
    return 24
}
func DecodeRealmanArmEnableCmd(data []byte) (RealmanArmEnableCmd, bool) {
    var r RealmanArmEnableCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != RealmanArmEnableCmdMagic { return r, false }
    r.ArmEnableBit = wrosReadI32Le(data, 4)
    r.ClearErrBit = wrosReadI32Le(data, 8)
    r.CollisionStage = wrosReadI32Le(data, 12)
    r.WorkFrameIdx = wrosReadI32Le(data, 16)
    r.ToolFrameIdx = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const RealmanMoveJServoCmdMagic int32 = 1464998146
type RealmanMoveJServoCmd struct {
    CmdKindCode int32
    JointIdx int32
    AngleMdeg int32
    SpeedPct int32
    FollowFlagBit int32
}
func SampleRealmanMoveJServoCmd() RealmanMoveJServoCmd {
    return RealmanMoveJServoCmd{ CmdKindCode: 2, JointIdx: 2, AngleMdeg: 45000, SpeedPct: 40, FollowFlagBit: 1 }
}
func (r RealmanMoveJServoCmd) Validate() bool {
    if r.CmdKindCode < 1 || r.CmdKindCode > 3 { return false }
    if r.JointIdx < 0 || r.JointIdx > 6 { return false }
    if r.AngleMdeg < -360000 || r.AngleMdeg > 360000 { return false }
    if r.SpeedPct < 1 || r.SpeedPct > 100 { return false }
    if r.FollowFlagBit < 0 || r.FollowFlagBit > 1 { return false }
    return true
}
func (r RealmanMoveJServoCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, RealmanMoveJServoCmdMagic)
    wrosWriteI32Le(out, 4, r.CmdKindCode)
    wrosWriteI32Le(out, 8, r.JointIdx)
    wrosWriteI32Le(out, 12, r.AngleMdeg)
    wrosWriteI32Le(out, 16, r.SpeedPct)
    wrosWriteI32Le(out, 20, r.FollowFlagBit)
    return 24
}
func DecodeRealmanMoveJServoCmd(data []byte) (RealmanMoveJServoCmd, bool) {
    var r RealmanMoveJServoCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != RealmanMoveJServoCmdMagic { return r, false }
    r.CmdKindCode = wrosReadI32Le(data, 4)
    r.JointIdx = wrosReadI32Le(data, 8)
    r.AngleMdeg = wrosReadI32Le(data, 12)
    r.SpeedPct = wrosReadI32Le(data, 16)
    r.FollowFlagBit = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const RealmanForceGripperCmdMagic int32 = 1464998147
type RealmanForceGripperCmd struct {
    EffectorOpCode int32
    GripperSpeedU16 int32
    GripperForceU16 int32
    ForceZeroBit int32
    HandPostureIdx int32
}
func SampleRealmanForceGripperCmd() RealmanForceGripperCmd {
    return RealmanForceGripperCmd{ EffectorOpCode: 1, GripperSpeedU16: 500, GripperForceU16: 350, ForceZeroBit: 1, HandPostureIdx: 2 }
}
func (r RealmanForceGripperCmd) Validate() bool {
    if r.EffectorOpCode < 0 || r.EffectorOpCode > 3 { return false }
    if r.GripperSpeedU16 < 1 || r.GripperSpeedU16 > 1000 { return false }
    if r.GripperForceU16 < 50 || r.GripperForceU16 > 1000 { return false }
    if r.ForceZeroBit < 0 || r.ForceZeroBit > 1 { return false }
    if r.HandPostureIdx < 0 || r.HandPostureIdx > 40 { return false }
    return true
}
func (r RealmanForceGripperCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, RealmanForceGripperCmdMagic)
    wrosWriteI32Le(out, 4, r.EffectorOpCode)
    wrosWriteI32Le(out, 8, r.GripperSpeedU16)
    wrosWriteI32Le(out, 12, r.GripperForceU16)
    wrosWriteI32Le(out, 16, r.ForceZeroBit)
    wrosWriteI32Le(out, 20, r.HandPostureIdx)
    return 24
}
func DecodeRealmanForceGripperCmd(data []byte) (RealmanForceGripperCmd, bool) {
    var r RealmanForceGripperCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != RealmanForceGripperCmdMagic { return r, false }
    r.EffectorOpCode = wrosReadI32Le(data, 4)
    r.GripperSpeedU16 = wrosReadI32Le(data, 8)
    r.GripperForceU16 = wrosReadI32Le(data, 12)
    r.ForceZeroBit = wrosReadI32Le(data, 16)
    r.HandPostureIdx = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const RealmanArmTelemetryMagic int32 = 1464998148
type RealmanArmTelemetry struct {
    ArmErrCode int32
    JointErrMask int32
    MeasAngleMdeg int32
    JointCurrentMa int32
    ForceFzMn int32
}
func SampleRealmanArmTelemetry() RealmanArmTelemetry {
    return RealmanArmTelemetry{ ArmErrCode: 0, JointErrMask: 0, MeasAngleMdeg: 44990, JointCurrentMa: 1600, ForceFzMn: 2400 }
}
func (r RealmanArmTelemetry) Validate() bool {
    if r.ArmErrCode < 0 || r.ArmErrCode > 65535 { return false }
    if r.JointErrMask < 0 || r.JointErrMask > 255 { return false }
    if r.MeasAngleMdeg < -360000 || r.MeasAngleMdeg > 360000 { return false }
    if r.JointCurrentMa < -20000 || r.JointCurrentMa > 20000 { return false }
    if r.ForceFzMn < -200000 || r.ForceFzMn > 200000 { return false }
    return true
}
func (r RealmanArmTelemetry) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, RealmanArmTelemetryMagic)
    wrosWriteI32Le(out, 4, r.ArmErrCode)
    wrosWriteI32Le(out, 8, r.JointErrMask)
    wrosWriteI32Le(out, 12, r.MeasAngleMdeg)
    wrosWriteI32Le(out, 16, r.JointCurrentMa)
    wrosWriteI32Le(out, 20, r.ForceFzMn)
    return 24
}
func DecodeRealmanArmTelemetry(data []byte) (RealmanArmTelemetry, bool) {
    var r RealmanArmTelemetry
    if len(data) != 24 || wrosReadI32Le(data, 0) != RealmanArmTelemetryMagic { return r, false }
    r.ArmErrCode = wrosReadI32Le(data, 4)
    r.JointErrMask = wrosReadI32Le(data, 8)
    r.MeasAngleMdeg = wrosReadI32Le(data, 12)
    r.JointCurrentMa = wrosReadI32Le(data, 16)
    r.ForceFzMn = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

type RealmanArmStateClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewRealmanArmStateClient(c RobotClient) *RealmanArmStateClient {
    return &RealmanArmStateClient{Client: c, NextSeq: 1}
}
func (s *RealmanArmStateClient) SetArmPowerAndCollision(cmd RealmanArmEnableCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type RealmanCanfdMoveClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewRealmanCanfdMoveClient(c RobotClient) *RealmanCanfdMoveClient {
    return &RealmanCanfdMoveClient{Client: c, NextSeq: 1}
}
func (s *RealmanCanfdMoveClient) SendMovejCanfd(cmd RealmanMoveJServoCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type RealmanForceGripperClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewRealmanForceGripperClient(c RobotClient) *RealmanForceGripperClient {
    return &RealmanForceGripperClient{Client: c, NextSeq: 1}
}
func (s *RealmanForceGripperClient) PickGripperAndZeroForce(cmd RealmanForceGripperCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type RealmanRealtimeTelemetryClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewRealmanRealtimeTelemetryClient(c RobotClient) *RealmanRealtimeTelemetryClient {
    return &RealmanRealtimeTelemetryClient{Client: c, NextSeq: 1}
}
func (s *RealmanRealtimeTelemetryClient) DecodeJointErrorAndState(cmd RealmanArmTelemetry, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitFeedbackSeq(seq, wire[:], dst)
}

var nativeMethodChunks = []string{
    ",RM_Arm::rm_create_robot_arm,RM_Arm::rm_get_arm_software_info,RM_Arm::rm_movej,RM_Arm::rm_movel,RM_Arm::rm_movec,RM_Arm::rm_movej_canfd,RM_Arm::rm_movep_canfd,RM_Arm::rm_set_arm_stop,RM_Arm::rm_clear_system_err,RM_Arm::rm_set_gripper_pick,RM_Arm::rm_set_gripper_position,RM_Arm::rm_set_hand_posture,RM_Arm::rm_get_joint_err_flag,RM_Arm::rm_get_force_data,RM_Arm::rm_zero_force_data,RM_Arm::rm_set_collision_stage,",
}
var nativeGroupChunks = []string{
    ",rm_ros_interfaces,rm_driver,rm_control,",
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
    MujocoModel             = "urdf/rm_65.urdf"
    MujocoJoint             = "joint1"
    MujocoActuator          = ""
    MujocoActuation         = "urdf-joint-effort"
    MujocoNq                = 6
    MujocoNv                = 6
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
