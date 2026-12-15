//go:build wasm

package robot

import (
    "math"
    "strings"
    "unsafe"
    "github.com/UlteSoft/uwvm2-ros-sdk-v2/ros/observation"
)

const (
    ExtensionModule  = "uwvm_ros_v2.platform_extension.ros.v1"
    DefaultVersion   = uint32(131072)
    DefaultProfileID = uint32(2483816442)
    HasProfile       = true
    HasRT            = false
    BigEndianCDRFlag = uint64(1) << 32
    RMWBufferFlag    = uint64(1) << 33
    ProfileCount          = 2
    WireTypeCount         = 1
    OfficialRecordCount   = 16
    OfficialConstantCount = 13
    RouteCount            = 6
    RouteSampleCount      = 6
    FeedbackRouteCount    = 2
    CommandRouteCount     = 4
    RtOpCount             = 0
    NativeMethodCount     = 16
    PROFILECOMMON200 = uint32(2483816442)
    PROFILEROS11150 = uint32(3097326217)
    WIRETYPEGEOMETRYMSGSQUATERNION = uint32(1)
    CONSTROS1BRIDGEBRIDGEROS1TOROS2 = int32(1)
    CONSTROS1BRIDGEBRIDGEROS2TOROS1 = int32(2)
    CONSTROS1BRIDGEBRIDGEBIDIRECTIONAL = int32(3)
    CONSTGEOMETRYMSGSMSGQUATERNIONQUATERNIONBYTES = int32(32)
    CONSTTF2ROSTFSTATICTRUE = int32(1)
    CONSTTF2ROSTFSTATICFALSE = int32(0)
    CONSTSENSORMSGSMSGBATTERYSTATEPOWERSUPPLYSTATUSCHARGING = int32(1)
    CONSTSTDSRVSSRVSETBOOLSUCCESSTRUE = int32(1)
    CONSTGEOMETRYMSGSMSGPOSEPOSEBYTES = int32(56)
    CONSTGEOMETRYMSGSMSGTRANSFORMTRANSFORMBYTES = int32(56)
    CONSTSENSORMSGSMSGBATTERYSTATEPOWERSUPPLYSTATUSDISCHARGING = int32(2)
    CONSTSENSORMSGSMSGBATTERYSTATEPOWERSUPPLYSTATUSFULL = int32(4)
    CONSTSTDSRVSSRVSETBOOLSUCCESSFALSE = int32(0)
)

var sampleFrameBytes = []byte{0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe0, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe0, 0x3f}

func SampleFrame() []byte {
    cp := make([]byte, len(sampleFrameBytes))
    copy(cp, sampleFrameBytes)
    return cp
}

type ObservationRecord struct {
    wire []byte
    positions [4]int
    X float64
    Y float64
    Z float64
    W float64
}

func SampleObservation() ObservationRecord {
    return ObservationRecord{
        X: float64(0.5),
        Y: float64(-0.5),
        Z: float64(0.5),
        W: float64(0.5),
    }
}

var sampleObsReqs = [][2]int{{0, 0}, {1, 0}, {2, 0}, {3, 0}}

func DecodeObservation(data []byte) (ObservationRecord, bool) {
    var rec ObservationRecord
    var bits [4]uint64
    data = append([]byte(nil), data...)
    if !observation.ProjectBatchAt(data, 3, sampleObsReqs, bits[:], rec.positions[:]) { return rec, false }
    rec.wire = data
    rec.X = math.Float64frombits(bits[0])
    rec.Y = math.Float64frombits(bits[1])
    rec.Z = math.Float64frombits(bits[2])
    rec.W = math.Float64frombits(bits[3])
    return rec, true
}

func (rec ObservationRecord) Encode(out []byte) (int, bool) {
    wire := rec.wire
    if wire == nil { wire = sampleFrameBytes }
    if len(out) < len(wire) { return 0, false }
    copy(out, wire)
    at0 := 4
    if rec.wire != nil { at0 = rec.positions[0] }
    { bw := math.Float64bits(rec.X)
      out[at0+0] = byte(bw >> 0)
      out[at0+1] = byte(bw >> 8)
      out[at0+2] = byte(bw >> 16)
      out[at0+3] = byte(bw >> 24)
      out[at0+4] = byte(bw >> 32)
      out[at0+5] = byte(bw >> 40)
      out[at0+6] = byte(bw >> 48)
      out[at0+7] = byte(bw >> 56)
    }
    if len(wire) != 32 && wire[1] == 0 { for a, b := at0, at0+7; a < b; a, b = a+1, b-1 { out[a], out[b] = out[b], out[a] } }
    at1 := 12
    if rec.wire != nil { at1 = rec.positions[1] }
    { bw := math.Float64bits(rec.Y)
      out[at1+0] = byte(bw >> 0)
      out[at1+1] = byte(bw >> 8)
      out[at1+2] = byte(bw >> 16)
      out[at1+3] = byte(bw >> 24)
      out[at1+4] = byte(bw >> 32)
      out[at1+5] = byte(bw >> 40)
      out[at1+6] = byte(bw >> 48)
      out[at1+7] = byte(bw >> 56)
    }
    if len(wire) != 32 && wire[1] == 0 { for a, b := at1, at1+7; a < b; a, b = a+1, b-1 { out[a], out[b] = out[b], out[a] } }
    at2 := 20
    if rec.wire != nil { at2 = rec.positions[2] }
    { bw := math.Float64bits(rec.Z)
      out[at2+0] = byte(bw >> 0)
      out[at2+1] = byte(bw >> 8)
      out[at2+2] = byte(bw >> 16)
      out[at2+3] = byte(bw >> 24)
      out[at2+4] = byte(bw >> 32)
      out[at2+5] = byte(bw >> 40)
      out[at2+6] = byte(bw >> 48)
      out[at2+7] = byte(bw >> 56)
    }
    if len(wire) != 32 && wire[1] == 0 { for a, b := at2, at2+7; a < b; a, b = a+1, b-1 { out[a], out[b] = out[b], out[a] } }
    at3 := 28
    if rec.wire != nil { at3 = rec.positions[3] }
    { bw := math.Float64bits(rec.W)
      out[at3+0] = byte(bw >> 0)
      out[at3+1] = byte(bw >> 8)
      out[at3+2] = byte(bw >> 16)
      out[at3+3] = byte(bw >> 24)
      out[at3+4] = byte(bw >> 32)
      out[at3+5] = byte(bw >> 40)
      out[at3+6] = byte(bw >> 48)
      out[at3+7] = byte(bw >> 56)
    }
    if len(wire) != 32 && wire[1] == 0 { for a, b := at3, at3+7; a < b; a, b = a+1, b-1 { out[a], out[b] = out[b], out[a] } }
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
    ",geometry_msgs/Quaternion,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Vector3,geometry_msgs/msg/Point,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/WrenchStamped,tf2_msgs/msg/TFMessage,tf2_msgs/srv/FrameGraph_Request,tf2_msgs/srv/FrameGraph_Response,sensor_msgs/msg/JointState,nav_msgs/msg/Odometry,std_msgs/msg/Header,",
}
var routeChunks = []string{
    ",/ros/read,/ros/read,/ros/publish,/ros/call,/ros/publish,/ros/call,",
}
var feedbackRouteChunks = []string{
    ",/ros/read,",
}
var commandRouteChunks = []string{
    ",/ros/publish,/ros/call,",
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
const DomainControlHz = 200
const (
    ROS_BRIDGE_INACTIVE int32 = 0
    ROS_BRIDGE_ROS1_TO_ROS2 int32 = 1
    ROS_BRIDGE_ROS2_TO_ROS1 int32 = 2
    ROS_BRIDGE_BIDIRECTIONAL int32 = 3
    ROS_QOS_RELIABLE int32 = 1
    ROS_QOS_BEST_EFFORT int32 = 2
    ROS_TF_STATIC int32 = 1
    ROS_TF_DYNAMIC int32 = 0
)

func wrosReadI32Le(b []byte, off int) int32 {
    u := uint32(b[off]) | (uint32(b[off+1]) << 8) | (uint32(b[off+2]) << 16) | (uint32(b[off+3]) << 24)
    return int32(u)
}
func wrosWriteI32Le(b []byte, off int, v int32) {
    u := uint32(v)
    b[off] = byte(u); b[off+1] = byte(u >> 8); b[off+2] = byte(u >> 16); b[off+3] = byte(u >> 24)
}

const RosBridgeRouteModeCmdMagic int32 = 1464998657
type RosBridgeRouteModeCmd struct {
    BridgeDirCode int32
    QosReliability int32
    LatchDurability int32
    QueueDepth int32
    BridgeChannelId int32
}
func SampleRosBridgeRouteModeCmd() RosBridgeRouteModeCmd {
    return RosBridgeRouteModeCmd{ BridgeDirCode: 3, QosReliability: 1, LatchDurability: 1, QueueDepth: 16, BridgeChannelId: 1 }
}
func (r RosBridgeRouteModeCmd) Validate() bool {
    if r.BridgeDirCode < 0 || r.BridgeDirCode > 3 { return false }
    if r.QosReliability < 1 || r.QosReliability > 2 { return false }
    if r.LatchDurability < 0 || r.LatchDurability > 2 { return false }
    if r.QueueDepth < 1 || r.QueueDepth > 1024 { return false }
    if r.BridgeChannelId < 1 || r.BridgeChannelId > 4096 { return false }
    return true
}
func (r RosBridgeRouteModeCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, RosBridgeRouteModeCmdMagic)
    wrosWriteI32Le(out, 4, r.BridgeDirCode)
    wrosWriteI32Le(out, 8, r.QosReliability)
    wrosWriteI32Le(out, 12, r.LatchDurability)
    wrosWriteI32Le(out, 16, r.QueueDepth)
    wrosWriteI32Le(out, 20, r.BridgeChannelId)
    return 24
}
func DecodeRosBridgeRouteModeCmd(data []byte) (RosBridgeRouteModeCmd, bool) {
    var r RosBridgeRouteModeCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != RosBridgeRouteModeCmdMagic { return r, false }
    r.BridgeDirCode = wrosReadI32Le(data, 4)
    r.QosReliability = wrosReadI32Le(data, 8)
    r.LatchDurability = wrosReadI32Le(data, 12)
    r.QueueDepth = wrosReadI32Le(data, 16)
    r.BridgeChannelId = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const RosTf2TransformFrameCmdMagic int32 = 1464998658
type RosTf2TransformFrameCmd struct {
    TfStaticBit int32
    QuatXMilli int32
    QuatYMilli int32
    QuatZMilli int32
    QuatWMilli int32
}
func SampleRosTf2TransformFrameCmd() RosTf2TransformFrameCmd {
    return RosTf2TransformFrameCmd{ TfStaticBit: 0, QuatXMilli: 0, QuatYMilli: 0, QuatZMilli: 707, QuatWMilli: 707 }
}
func (r RosTf2TransformFrameCmd) Validate() bool {
    if r.TfStaticBit < 0 || r.TfStaticBit > 1 { return false }
    if r.QuatXMilli < -1000 || r.QuatXMilli > 1000 { return false }
    if r.QuatYMilli < -1000 || r.QuatYMilli > 1000 { return false }
    if r.QuatZMilli < -1000 || r.QuatZMilli > 1000 { return false }
    if r.QuatWMilli < -1000 || r.QuatWMilli > 1000 { return false }
    return true
}
func (r RosTf2TransformFrameCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, RosTf2TransformFrameCmdMagic)
    wrosWriteI32Le(out, 4, r.TfStaticBit)
    wrosWriteI32Le(out, 8, r.QuatXMilli)
    wrosWriteI32Le(out, 12, r.QuatYMilli)
    wrosWriteI32Le(out, 16, r.QuatZMilli)
    wrosWriteI32Le(out, 20, r.QuatWMilli)
    return 24
}
func DecodeRosTf2TransformFrameCmd(data []byte) (RosTf2TransformFrameCmd, bool) {
    var r RosTf2TransformFrameCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != RosTf2TransformFrameCmdMagic { return r, false }
    r.TfStaticBit = wrosReadI32Le(data, 4)
    r.QuatXMilli = wrosReadI32Le(data, 8)
    r.QuatYMilli = wrosReadI32Le(data, 12)
    r.QuatZMilli = wrosReadI32Le(data, 16)
    r.QuatWMilli = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const RosRelayTopicCmdMagic int32 = 1464998659
type RosRelayTopicCmd struct {
    TopicHashMod int32
    PayloadCapBytes int32
    BigEndianBit int32
    RmwWrapBit int32
    ThrottleHz int32
}
func SampleRosRelayTopicCmd() RosRelayTopicCmd {
    return RosRelayTopicCmd{ TopicHashMod: 1042, PayloadCapBytes: 512, BigEndianBit: 0, RmwWrapBit: 1, ThrottleHz: 50 }
}
func (r RosRelayTopicCmd) Validate() bool {
    if r.TopicHashMod < 1 || r.TopicHashMod > 999999 { return false }
    if r.PayloadCapBytes < 8 || r.PayloadCapBytes > 65536 { return false }
    if r.BigEndianBit < 0 || r.BigEndianBit > 1 { return false }
    if r.RmwWrapBit < 0 || r.RmwWrapBit > 1 { return false }
    if r.ThrottleHz < 1 || r.ThrottleHz > 1000 { return false }
    return true
}
func (r RosRelayTopicCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, RosRelayTopicCmdMagic)
    wrosWriteI32Le(out, 4, r.TopicHashMod)
    wrosWriteI32Le(out, 8, r.PayloadCapBytes)
    wrosWriteI32Le(out, 12, r.BigEndianBit)
    wrosWriteI32Le(out, 16, r.RmwWrapBit)
    wrosWriteI32Le(out, 20, r.ThrottleHz)
    return 24
}
func DecodeRosRelayTopicCmd(data []byte) (RosRelayTopicCmd, bool) {
    var r RosRelayTopicCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != RosRelayTopicCmdMagic { return r, false }
    r.TopicHashMod = wrosReadI32Le(data, 4)
    r.PayloadCapBytes = wrosReadI32Le(data, 8)
    r.BigEndianBit = wrosReadI32Le(data, 12)
    r.RmwWrapBit = wrosReadI32Le(data, 16)
    r.ThrottleHz = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const RosBridgeTelemetryMagic int32 = 1464998660
type RosBridgeTelemetry struct {
    BridgeDirCode int32
    TxMsgCount int32
    DropCount int32
    TranscodeLatUs int32
    ClockSkewUs int32
}
func SampleRosBridgeTelemetry() RosBridgeTelemetry {
    return RosBridgeTelemetry{ BridgeDirCode: 3, TxMsgCount: 1024, DropCount: 0, TranscodeLatUs: 18, ClockSkewUs: 4 }
}
func (r RosBridgeTelemetry) Validate() bool {
    if r.BridgeDirCode < 0 || r.BridgeDirCode > 3 { return false }
    if r.TxMsgCount < 0 || r.TxMsgCount > 10000000 { return false }
    if r.DropCount < 0 || r.DropCount > 100000 { return false }
    if r.TranscodeLatUs < 1 || r.TranscodeLatUs > 50000 { return false }
    if r.ClockSkewUs < -100000 || r.ClockSkewUs > 100000 { return false }
    return true
}
func (r RosBridgeTelemetry) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, RosBridgeTelemetryMagic)
    wrosWriteI32Le(out, 4, r.BridgeDirCode)
    wrosWriteI32Le(out, 8, r.TxMsgCount)
    wrosWriteI32Le(out, 12, r.DropCount)
    wrosWriteI32Le(out, 16, r.TranscodeLatUs)
    wrosWriteI32Le(out, 20, r.ClockSkewUs)
    return 24
}
func DecodeRosBridgeTelemetry(data []byte) (RosBridgeTelemetry, bool) {
    var r RosBridgeTelemetry
    if len(data) != 24 || wrosReadI32Le(data, 0) != RosBridgeTelemetryMagic { return r, false }
    r.BridgeDirCode = wrosReadI32Le(data, 4)
    r.TxMsgCount = wrosReadI32Le(data, 8)
    r.DropCount = wrosReadI32Le(data, 12)
    r.TranscodeLatUs = wrosReadI32Le(data, 16)
    r.ClockSkewUs = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

type RosBridgeLifecycleClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewRosBridgeLifecycleClient(c RobotClient) *RosBridgeLifecycleClient {
    return &RosBridgeLifecycleClient{Client: c, NextSeq: 1}
}
func (s *RosBridgeLifecycleClient) ConfigureBridgeDirection(cmd RosBridgeRouteModeCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type RosTf2TransformClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewRosTf2TransformClient(c RobotClient) *RosTf2TransformClient {
    return &RosTf2TransformClient{Client: c, NextSeq: 1}
}
func (s *RosTf2TransformClient) BroadcastTransformQuaternion(cmd RosTf2TransformFrameCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type RosRelayChannelClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewRosRelayChannelClient(c RobotClient) *RosRelayChannelClient {
    return &RosRelayChannelClient{Client: c, NextSeq: 1}
}
func (s *RosRelayChannelClient) TranscodeAndRelayTopic(cmd RosRelayTopicCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type RosBridgeTelemetryClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewRosBridgeTelemetryClient(c RobotClient) *RosBridgeTelemetryClient {
    return &RosBridgeTelemetryClient{Client: c, NextSeq: 1}
}
func (s *RosBridgeTelemetryClient) DecodeBridgeHealth(cmd RosBridgeTelemetry, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitFeedbackSeq(seq, wire[:], dst)
}

var nativeMethodChunks = []string{
    ",BridgeFactory::create_bridge,BridgeFactory::convert_ros1_to_ros2,BridgeFactory::convert_ros2_to_ros1,TransformBroadcaster::sendTransform,StaticTransformBroadcaster::sendTransform,BufferCore::lookupTransform,Quaternion::normalize,Quaternion::toMatrix,Header::stampNow,Header::setFrameId,Odometry::getPose,BridgeStats::getDroppedCount,BufferCore::canTransform,TransformBroadcaster::sendTransforms,Quaternion::fromRPY,BridgeFactory::destroy_bridge,",
}
var nativeGroupChunks = []string{
    ",geometry_msgs,tf2_msgs,sensor_msgs,ros1_bridge,",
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
    MujocoJoint             = "right_j0"
    MujocoActuator          = "a0"
    MujocoActuation         = "actuator"
    MujocoNq                = 7
    MujocoNv                = 7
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
