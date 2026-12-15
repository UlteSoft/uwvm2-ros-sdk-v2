//go:build wasm

package robot

import (
    "math"
    "strings"
    "unsafe"
    "github.com/UlteSoft/uwvm2-ros-sdk-v2/ros2/observation"
)

const (
    ExtensionModule  = "uwvm_ros_v2.platform_extension.ros2.v1"
    DefaultVersion   = uint32(131072)
    DefaultProfileID = uint32(1436092777)
    HasProfile       = true
    HasRT            = false
    BigEndianCDRFlag = uint64(1) << 32
    RMWBufferFlag    = uint64(1) << 33
    ProfileCount          = 4
    WireTypeCount         = 6
    OfficialRecordCount   = 21
    OfficialConstantCount = 13
    RouteCount            = 17
    RouteSampleCount      = 12
    FeedbackRouteCount    = 13
    CommandRouteCount     = 4
    RtOpCount             = 0
    NativeMethodCount     = 16
    PROFILEHUMBLE200 = uint32(3154917560)
    PROFILEJAZZY200 = uint32(1436092777)
    PROFILEKHIROS2100 = uint32(2383469745)
    PROFILEMELFAROS2100 = uint32(1090713434)
    WIRETYPEBUILTININTERFACESDURATION = uint32(1)
    WIRETYPEKHIMSGSMSGACTUALCURRENT = uint32(391925530)
    WIRETYPEKHIMSGSMSGERRORINFO = uint32(1673698667)
    WIRETYPEMELFAMSGSMSGCONTROLMODE = uint32(3875915072)
    WIRETYPEMELFAMSGSMSGCONTROLLERTYPE = uint32(3450438218)
    WIRETYPEMELFAMSGSMSGGPIOSTATE = uint32(1865653082)
    CONSTLIFECYCLEMSGSMSGSTATEPRIMARYSTATEUNCONFIGURED = int32(1)
    CONSTLIFECYCLEMSGSMSGSTATEPRIMARYSTATEINACTIVE = int32(2)
    CONSTLIFECYCLEMSGSMSGSTATEPRIMARYSTATEACTIVE = int32(3)
    CONSTLIFECYCLEMSGSMSGSTATEPRIMARYSTATEFINALIZED = int32(4)
    CONSTLIFECYCLEMSGSMSGTRANSITIONTRANSITIONCONFIGURE = int32(1)
    CONSTLIFECYCLEMSGSMSGTRANSITIONTRANSITIONACTIVATE = int32(3)
    CONSTACTIONMSGSMSGGOALSTATUSSTATUSEXECUTING = int32(2)
    CONSTACTIONMSGSMSGGOALSTATUSSTATUSSUCCEEDED = int32(4)
    CONSTLIFECYCLEMSGSMSGTRANSITIONTRANSITIONDEACTIVATE = int32(4)
    CONSTLIFECYCLEMSGSMSGTRANSITIONTRANSITIONCLEANUP = int32(2)
    CONSTLIFECYCLEMSGSMSGTRANSITIONTRANSITIONUNCONFIGUREDSHUTDOWN = int32(5)
    CONSTACTIONMSGSMSGGOALSTATUSSTATUSUNKNOWN = int32(0)
    CONSTACTIONMSGSMSGGOALSTATUSSTATUSABORTED = int32(6)
)

var sampleFrameBytes = []byte{0x00, 0x01, 0x00, 0x00, 0xfe, 0xff, 0xff, 0xff, 0x00, 0xa3, 0xe1, 0x11}

func SampleFrame() []byte {
    cp := make([]byte, len(sampleFrameBytes))
    copy(cp, sampleFrameBytes)
    return cp
}

type ObservationRecord struct {
    wire []byte
    positions [2]int
    Sec int32
    Nanosec uint32
}

func SampleObservation() ObservationRecord {
    return ObservationRecord{
        Sec: int32(-2),
        Nanosec: uint32(300000000),
    }
}

var sampleObsReqs = [][2]int{{0, 0}, {1, 0}}

func DecodeObservation(data []byte) (ObservationRecord, bool) {
    var rec ObservationRecord
    var bits [2]uint64
    data = append([]byte(nil), data...)
    if !observation.ProjectBatchAt(data, 1, sampleObsReqs, bits[:], rec.positions[:]) { return rec, false }
    rec.wire = data
    rec.Sec = int32(bits[0])
    rec.Nanosec = uint32(bits[1])
    return rec, true
}

func (rec ObservationRecord) Encode(out []byte) (int, bool) {
    wire := rec.wire
    if wire == nil { wire = sampleFrameBytes }
    if len(out) < len(wire) { return 0, false }
    copy(out, wire)
    at0 := 4
    if rec.wire != nil { at0 = rec.positions[0] }
    { bw := uint64(rec.Sec)
      out[at0+0] = byte(bw >> 0)
      out[at0+1] = byte(bw >> 8)
      out[at0+2] = byte(bw >> 16)
      out[at0+3] = byte(bw >> 24)
    }
    if wire[1] == 0 { for a, b := at0, at0+3; a < b; a, b = a+1, b-1 { out[a], out[b] = out[b], out[a] } }
    at1 := 8
    if rec.wire != nil { at1 = rec.positions[1] }
    { bw := uint64(rec.Nanosec)
      out[at1+0] = byte(bw >> 0)
      out[at1+1] = byte(bw >> 8)
      out[at1+2] = byte(bw >> 16)
      out[at1+3] = byte(bw >> 24)
    }
    if wire[1] == 0 { for a, b := at1, at1+3; a < b; a, b = a+1, b-1 { out[a], out[b] = out[b], out[a] } }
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
    ",builtin_interfaces/Duration,khi_msgs/msg/ActualCurrent,khi_msgs/msg/ErrorInfo,melfa_msgs/msg/ControlMode,melfa_msgs/msg/ControllerType,melfa_msgs/msg/GpioState,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,rcl_interfaces/msg/Parameter,rcl_interfaces/msg/ParameterValue,rcl_interfaces/srv/SetParameters_Request,rcl_interfaces/srv/SetParameters_Response,lifecycle_msgs/msg/State,lifecycle_msgs/msg/Transition,lifecycle_msgs/srv/ChangeState_Request,lifecycle_msgs/srv/ChangeState_Response,action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,unique_identifier_msgs/msg/UUID,",
}
var routeChunks = []string{
    ",/ros2/read,/ros2/read,/ros2/publish,/ros2/publish,/ros2/call,/ros2/call,/khi_controller0/khi_publisher/actual_current,/khi_controller0/khi_publisher/error_info,/gpio_controller/controller_type,/gpio_controller/hand_io_state,/gpio_controller/io_control_mode,/gpio_controller/io_unit_state,",
}
var feedbackRouteChunks = []string{
    ",/ros2/read,/khi_controller0/khi_publisher/actual_current,/khi_controller0/khi_publisher/error_info,/gpio_controller/controller_type,/gpio_controller/hand_io_state,/gpio_controller/io_control_mode,/gpio_controller/io_unit_state,",
}
var commandRouteChunks = []string{
    ",/ros2/publish,/ros2/call,",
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

const DomainDOF = 8
const DomainControlHz = 500
const (
    ROS2_LC_UNCONFIGURED int32 = 1
    ROS2_LC_INACTIVE int32 = 2
    ROS2_LC_ACTIVE int32 = 3
    ROS2_LC_FINALIZED int32 = 4
    ROS2_QOS_SYSTEM_DEFAULT int32 = 0
    ROS2_QOS_SENSOR_DATA int32 = 1
    ROS2_QOS_RELIABLE int32 = 1
    ROS2_ACTION_EXECUTING int32 = 2
)

func wrosReadI32Le(b []byte, off int) int32 {
    u := uint32(b[off]) | (uint32(b[off+1]) << 8) | (uint32(b[off+2]) << 16) | (uint32(b[off+3]) << 24)
    return int32(u)
}
func wrosWriteI32Le(b []byte, off int, v int32) {
    u := uint32(v)
    b[off] = byte(u); b[off+1] = byte(u >> 8); b[off+2] = byte(u >> 16); b[off+3] = byte(u >> 24)
}

const Ros2LifecycleTransitionCmdMagic int32 = 1464999169
type Ros2LifecycleTransitionCmd struct {
    TransitionId int32
    TargetStateId int32
    IntraProcessBit int32
    ExecutorThreads int32
    LivelinessMs int32
}
func SampleRos2LifecycleTransitionCmd() Ros2LifecycleTransitionCmd {
    return Ros2LifecycleTransitionCmd{ TransitionId: 3, TargetStateId: 3, IntraProcessBit: 1, ExecutorThreads: 1, LivelinessMs: 500 }
}
func (r Ros2LifecycleTransitionCmd) Validate() bool {
    if r.TransitionId < 1 || r.TransitionId > 7 { return false }
    if r.TargetStateId < 1 || r.TargetStateId > 4 { return false }
    if r.IntraProcessBit < 0 || r.IntraProcessBit > 1 { return false }
    if r.ExecutorThreads < 1 || r.ExecutorThreads > 16 { return false }
    if r.LivelinessMs < 10 || r.LivelinessMs > 10000 { return false }
    return true
}
func (r Ros2LifecycleTransitionCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, Ros2LifecycleTransitionCmdMagic)
    wrosWriteI32Le(out, 4, r.TransitionId)
    wrosWriteI32Le(out, 8, r.TargetStateId)
    wrosWriteI32Le(out, 12, r.IntraProcessBit)
    wrosWriteI32Le(out, 16, r.ExecutorThreads)
    wrosWriteI32Le(out, 20, r.LivelinessMs)
    return 24
}
func DecodeRos2LifecycleTransitionCmd(data []byte) (Ros2LifecycleTransitionCmd, bool) {
    var r Ros2LifecycleTransitionCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != Ros2LifecycleTransitionCmdMagic { return r, false }
    r.TransitionId = wrosReadI32Le(data, 4)
    r.TargetStateId = wrosReadI32Le(data, 8)
    r.IntraProcessBit = wrosReadI32Le(data, 12)
    r.ExecutorThreads = wrosReadI32Le(data, 16)
    r.LivelinessMs = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const Ros2QosPublishCmdMagic int32 = 1464999170
type Ros2QosPublishCmd struct {
    ReliabilityCode int32
    DurabilityCode int32
    HistoryDepth int32
    DeadlineMs int32
    DurationSec int32
}
func SampleRos2QosPublishCmd() Ros2QosPublishCmd {
    return Ros2QosPublishCmd{ ReliabilityCode: 1, DurabilityCode: 1, HistoryDepth: 10, DeadlineMs: 20, DurationSec: 2 }
}
func (r Ros2QosPublishCmd) Validate() bool {
    if r.ReliabilityCode < 0 || r.ReliabilityCode > 2 { return false }
    if r.DurabilityCode < 0 || r.DurabilityCode > 2 { return false }
    if r.HistoryDepth < 1 || r.HistoryDepth > 1024 { return false }
    if r.DeadlineMs < 1 || r.DeadlineMs > 10000 { return false }
    if r.DurationSec < 0 || r.DurationSec > 86400 { return false }
    return true
}
func (r Ros2QosPublishCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, Ros2QosPublishCmdMagic)
    wrosWriteI32Le(out, 4, r.ReliabilityCode)
    wrosWriteI32Le(out, 8, r.DurabilityCode)
    wrosWriteI32Le(out, 12, r.HistoryDepth)
    wrosWriteI32Le(out, 16, r.DeadlineMs)
    wrosWriteI32Le(out, 20, r.DurationSec)
    return 24
}
func DecodeRos2QosPublishCmd(data []byte) (Ros2QosPublishCmd, bool) {
    var r Ros2QosPublishCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != Ros2QosPublishCmdMagic { return r, false }
    r.ReliabilityCode = wrosReadI32Le(data, 4)
    r.DurabilityCode = wrosReadI32Le(data, 8)
    r.HistoryDepth = wrosReadI32Le(data, 12)
    r.DeadlineMs = wrosReadI32Le(data, 16)
    r.DurationSec = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const Ros2ActionGoalCmdMagic int32 = 1464999171
type Ros2ActionGoalCmd struct {
    GoalOpCode int32
    UuidTagHi int32
    FeedbackRateHz int32
    TimeoutMs int32
    CancelAllBit int32
}
func SampleRos2ActionGoalCmd() Ros2ActionGoalCmd {
    return Ros2ActionGoalCmd{ GoalOpCode: 1, UuidTagHi: 2048, FeedbackRateHz: 50, TimeoutMs: 5000, CancelAllBit: 0 }
}
func (r Ros2ActionGoalCmd) Validate() bool {
    if r.GoalOpCode < 1 || r.GoalOpCode > 4 { return false }
    if r.UuidTagHi < 1 || r.UuidTagHi > 999999 { return false }
    if r.FeedbackRateHz < 1 || r.FeedbackRateHz > 500 { return false }
    if r.TimeoutMs < 10 || r.TimeoutMs > 60000 { return false }
    if r.CancelAllBit < 0 || r.CancelAllBit > 1 { return false }
    return true
}
func (r Ros2ActionGoalCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, Ros2ActionGoalCmdMagic)
    wrosWriteI32Le(out, 4, r.GoalOpCode)
    wrosWriteI32Le(out, 8, r.UuidTagHi)
    wrosWriteI32Le(out, 12, r.FeedbackRateHz)
    wrosWriteI32Le(out, 16, r.TimeoutMs)
    wrosWriteI32Le(out, 20, r.CancelAllBit)
    return 24
}
func DecodeRos2ActionGoalCmd(data []byte) (Ros2ActionGoalCmd, bool) {
    var r Ros2ActionGoalCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != Ros2ActionGoalCmdMagic { return r, false }
    r.GoalOpCode = wrosReadI32Le(data, 4)
    r.UuidTagHi = wrosReadI32Le(data, 8)
    r.FeedbackRateHz = wrosReadI32Le(data, 12)
    r.TimeoutMs = wrosReadI32Le(data, 16)
    r.CancelAllBit = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const Ros2ExecutorTelemetryMagic int32 = 1464999172
type Ros2ExecutorTelemetry struct {
    LifecycleStateId int32
    DurSec int32
    DurSubsecUs int32
    QosDeadlineMissed int32
    ExecutorJitterUs int32
}
func SampleRos2ExecutorTelemetry() Ros2ExecutorTelemetry {
    return Ros2ExecutorTelemetry{ LifecycleStateId: 3, DurSec: 4, DurSubsecUs: 50000, QosDeadlineMissed: 0, ExecutorJitterUs: 42 }
}
func (r Ros2ExecutorTelemetry) Validate() bool {
    if r.LifecycleStateId < 1 || r.LifecycleStateId > 4 { return false }
    if r.DurSec < -1000000 || r.DurSec > 1000000 { return false }
    if r.DurSubsecUs < 0 || r.DurSubsecUs > 999999 { return false }
    if r.QosDeadlineMissed < 0 || r.QosDeadlineMissed > 10000 { return false }
    if r.ExecutorJitterUs < 0 || r.ExecutorJitterUs > 50000 { return false }
    return true
}
func (r Ros2ExecutorTelemetry) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, Ros2ExecutorTelemetryMagic)
    wrosWriteI32Le(out, 4, r.LifecycleStateId)
    wrosWriteI32Le(out, 8, r.DurSec)
    wrosWriteI32Le(out, 12, r.DurSubsecUs)
    wrosWriteI32Le(out, 16, r.QosDeadlineMissed)
    wrosWriteI32Le(out, 20, r.ExecutorJitterUs)
    return 24
}
func DecodeRos2ExecutorTelemetry(data []byte) (Ros2ExecutorTelemetry, bool) {
    var r Ros2ExecutorTelemetry
    if len(data) != 24 || wrosReadI32Le(data, 0) != Ros2ExecutorTelemetryMagic { return r, false }
    r.LifecycleStateId = wrosReadI32Le(data, 4)
    r.DurSec = wrosReadI32Le(data, 8)
    r.DurSubsecUs = wrosReadI32Le(data, 12)
    r.QosDeadlineMissed = wrosReadI32Le(data, 16)
    r.ExecutorJitterUs = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

type Ros2LifecycleNodeClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewRos2LifecycleNodeClient(c RobotClient) *Ros2LifecycleNodeClient {
    return &Ros2LifecycleNodeClient{Client: c, NextSeq: 1}
}
func (s *Ros2LifecycleNodeClient) TriggerLifecycleTransition(cmd Ros2LifecycleTransitionCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type Ros2QosPublisherClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewRos2QosPublisherClient(c RobotClient) *Ros2QosPublisherClient {
    return &Ros2QosPublisherClient{Client: c, NextSeq: 1}
}
func (s *Ros2QosPublisherClient) PublishWithQosProfile(cmd Ros2QosPublishCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type Ros2ActionServiceClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewRos2ActionServiceClient(c RobotClient) *Ros2ActionServiceClient {
    return &Ros2ActionServiceClient{Client: c, NextSeq: 1}
}
func (s *Ros2ActionServiceClient) SendGoalOrCancelAction(cmd Ros2ActionGoalCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type Ros2ExecutorTelemetryClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewRos2ExecutorTelemetryClient(c RobotClient) *Ros2ExecutorTelemetryClient {
    return &Ros2ExecutorTelemetryClient{Client: c, NextSeq: 1}
}
func (s *Ros2ExecutorTelemetryClient) ReadDurationAndQosMetrics(cmd Ros2ExecutorTelemetry, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitFeedbackSeq(seq, wire[:], dst)
}

var nativeMethodChunks = []string{
    ",rclcpp::Node::create_publisher,rclcpp::Node::create_subscription,rclcpp::Node::create_client,rclcpp::Node::create_service,rclcpp::Node::create_wall_timer,rclcpp::Node::declare_parameter,LifecycleNode::on_configure,LifecycleNode::on_activate,LifecycleNode::trigger_transition,rclcpp_action::Client::async_send_goal,rclcpp_action::Client::async_cancel_goal,SingleThreadedExecutor::spin,rclcpp::init,rclcpp::shutdown,LifecycleNode::on_deactivate,LifecycleNode::on_cleanup,",
}
var nativeGroupChunks = []string{
    ",rclcpp,rclcpp_lifecycle,rclcpp_action,builtin_interfaces,",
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
    MujocoActuator          = "act1"
    MujocoActuation         = "actuator"
    MujocoNq                = 13
    MujocoNv                = 13
    MujocoNu                = 8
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
