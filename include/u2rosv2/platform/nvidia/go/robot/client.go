//go:build wasm

package robot

import (
    "math"
    "strings"
    "unsafe"
    "github.com/UlteSoft/uwvm2-ros-sdk-v2/nvidia/observation"
)

const (
    ExtensionModule  = "uwvm_ros_v2.platform_extension.nvidia.v1"
    DefaultVersion   = uint32(196864)
    DefaultProfileID = uint32(4155559655)
    HasProfile       = true
    HasRT            = false
    BigEndianCDRFlag = uint64(1) << 32
    RMWBufferFlag    = uint64(1) << 33
    ProfileCount          = 1
    WireTypeCount         = 1
    OfficialRecordCount   = 19
    OfficialConstantCount = 13
    RouteCount            = 3
    RouteSampleCount      = 3
    FeedbackRouteCount    = 1
    CommandRouteCount     = 2
    RtOpCount             = 0
    NativeMethodCount     = 16
    PROFILEISAACNOVA310 = uint32(4155559655)
    WIRETYPEISAACROSNOVAINTERFACESENCODERTICKS = uint32(1)
    CONSTISAACROSNOVAINTERFACESMSGCORRELATEDTIMESTAMPSYNCPTPLOCKED = int32(1)
    CONSTISAACROSNOVAINTERFACESMSGCORRELATEDTIMESTAMPSYNCPHCREADY = int32(2)
    CONSTISAACROSNOVAINTERFACESMSGENCODERTICKSWHEELLEFT = int32(0)
    CONSTISAACROSNOVAINTERFACESMSGENCODERTICKSWHEELRIGHT = int32(1)
    CONSTISAACROSNOVAINTERFACESMSGNOVADIAGNOSTICSORINNOMINAL = int32(0)
    CONSTISAACROSNOVAINTERFACESMSGNOVADIAGNOSTICSORINTHERMALWARN = int32(1)
    CONSTNAV2CONTROLLERNAVCMDAUTONOMOUS = int32(2)
    CONSTISAACROSSEGWAYRMPRMPENABLEMOTORS = int32(1)
    CONSTISAACROSNOVAINTERFACESMSGNOVADIAGNOSTICSORINTHERMALCRIT = int32(2)
    CONSTISAACROSNOVAINTERFACESMSGCORRELATEDTIMESTAMPSYNCHOLDOVER = int32(3)
    CONSTISAACROSSEGWAYRMPRMPDISABLEMOTORS = int32(0)
    CONSTNAV2CONTROLLERNAVCMDTELEOP = int32(1)
    CONSTISAACROSNOVANOVACARTERDOF = int32(2)
)

var sampleFrameBytes = []byte{0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00, 0x78, 0x56, 0x34, 0x12, 0xb1, 0xcb, 0x74, 0x00, 0x00, 0x00, 0x00, 0x00, 0x05, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00}

func SampleFrame() []byte {
    cp := make([]byte, len(sampleFrameBytes))
    copy(cp, sampleFrameBytes)
    return cp
}

type ObservationRecord struct {
    wire []byte
    positions [3]int
    LeftTicks uint32
    RightTicks uint32
    EncoderTimestamp uint64
}

func SampleObservation() ObservationRecord {
    return ObservationRecord{
        LeftTicks: uint32(305419896),
        RightTicks: uint32(7654321),
        EncoderTimestamp: uint64(4294967301),
    }
}

var sampleObsReqs = [][2]int{{3, 0}, {4, 0}, {5, 0}}

func DecodeObservation(data []byte) (ObservationRecord, bool) {
    var rec ObservationRecord
    var bits [3]uint64
    data = append([]byte(nil), data...)
    if !observation.ProjectBatchAt(data, 1, sampleObsReqs, bits[:], rec.positions[:]) { return rec, false }
    rec.wire = data
    rec.LeftTicks = uint32(bits[0])
    rec.RightTicks = uint32(bits[1])
    rec.EncoderTimestamp = uint64(bits[2])
    return rec, true
}

func (rec ObservationRecord) Encode(out []byte) (int, bool) {
    wire := rec.wire
    if wire == nil { wire = sampleFrameBytes }
    if len(out) < len(wire) { return 0, false }
    copy(out, wire)
    at0 := 24
    if rec.wire != nil { at0 = rec.positions[0] }
    { bw := uint64(rec.LeftTicks)
      out[at0+0] = byte(bw >> 0)
      out[at0+1] = byte(bw >> 8)
      out[at0+2] = byte(bw >> 16)
      out[at0+3] = byte(bw >> 24)
    }
    if wire[1] == 0 { for a, b := at0, at0+3; a < b; a, b = a+1, b-1 { out[a], out[b] = out[b], out[a] } }
    at1 := 28
    if rec.wire != nil { at1 = rec.positions[1] }
    { bw := uint64(rec.RightTicks)
      out[at1+0] = byte(bw >> 0)
      out[at1+1] = byte(bw >> 8)
      out[at1+2] = byte(bw >> 16)
      out[at1+3] = byte(bw >> 24)
    }
    if wire[1] == 0 { for a, b := at1, at1+3; a < b; a, b = a+1, b-1 { out[a], out[b] = out[b], out[a] } }
    at2 := 36
    if rec.wire != nil { at2 = rec.positions[2] }
    { bw := uint64(rec.EncoderTimestamp)
      out[at2+0] = byte(bw >> 0)
      out[at2+1] = byte(bw >> 8)
      out[at2+2] = byte(bw >> 16)
      out[at2+3] = byte(bw >> 24)
      out[at2+4] = byte(bw >> 32)
      out[at2+5] = byte(bw >> 40)
      out[at2+6] = byte(bw >> 48)
      out[at2+7] = byte(bw >> 56)
    }
    if wire[1] == 0 { for a, b := at2, at2+7; a < b; a, b = a+1, b-1 { out[a], out[b] = out[b], out[a] } }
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
    ",isaac_ros_nova_interfaces/EncoderTicks,isaac_ros_nova_interfaces/msg/EncoderTicks,isaac_ros_nova_interfaces/msg/CorrelatedTimestamp,isaac_ros_nova_interfaces/msg/NovaDiagnostics,sensor_msgs/msg/JointState,sensor_msgs/msg/Imu,sensor_msgs/msg/BatteryState,nav_msgs/msg/Odometry,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistStamped,diagnostic_msgs/msg/DiagnosticArray,std_srvs/srv/SetBool_Request,std_srvs/srv/SetBool_Response,isaac_ros_nova_interfaces/msg/NovaStatus,isaac_ros_segway_rmp/msg/SegwayStatus,isaac_ros_segway_rmp/srv/ResetIntegrator_Request,isaac_ros_segway_rmp/srv/ResetIntegrator_Response,sensor_msgs/msg/LaserScan,nav_msgs/msg/Path,",
}
var routeChunks = []string{
    ",/nvidia/read,/nvidia/call,/nvidia/publish,",
}
var feedbackRouteChunks = []string{
    ",/nvidia/read,",
}
var commandRouteChunks = []string{
    ",/nvidia/call,/nvidia/publish,",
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

const DomainDOF = 4
const DomainControlHz = 100
const (
    NOVA_STATE_UNCONFIGURED int32 = 1
    NOVA_STATE_ACTIVE int32 = 3
    NOVA_NAV_TELEOP int32 = 1
    NOVA_NAV_AUTONOMOUS int32 = 2
    NOVA_HAWK_SYNC_ON int32 = 1
    NOVA_LIDAR_XT32 int32 = 2
    NOVA_CORRELATE_OK int32 = 0
    NOVA_FAULT_NONE int32 = 0
)

func wrosReadI32Le(b []byte, off int) int32 {
    u := uint32(b[off]) | (uint32(b[off+1]) << 8) | (uint32(b[off+2]) << 16) | (uint32(b[off+3]) << 24)
    return int32(u)
}
func wrosWriteI32Le(b []byte, off int, v int32) {
    u := uint32(v)
    b[off] = byte(u); b[off+1] = byte(u >> 8); b[off+2] = byte(u >> 16); b[off+3] = byte(u >> 24)
}

const NovaLifecycleModeCmdMagic int32 = 1464996865
type NovaLifecycleModeCmd struct {
    LifecycleReqCode int32
    NavModeCode int32
    RmpDriveEnable int32
    SensorRigMask int32
    WatchdogMs int32
}
func SampleNovaLifecycleModeCmd() NovaLifecycleModeCmd {
    return NovaLifecycleModeCmd{ LifecycleReqCode: 3, NavModeCode: 2, RmpDriveEnable: 1, SensorRigMask: 15, WatchdogMs: 200 }
}
func (r NovaLifecycleModeCmd) Validate() bool {
    if r.LifecycleReqCode < 1 || r.LifecycleReqCode > 4 { return false }
    if r.NavModeCode < 0 || r.NavModeCode > 3 { return false }
    if r.RmpDriveEnable < 0 || r.RmpDriveEnable > 1 { return false }
    if r.SensorRigMask < 0 || r.SensorRigMask > 63 { return false }
    if r.WatchdogMs < 20 || r.WatchdogMs > 5000 { return false }
    return true
}
func (r NovaLifecycleModeCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, NovaLifecycleModeCmdMagic)
    wrosWriteI32Le(out, 4, r.LifecycleReqCode)
    wrosWriteI32Le(out, 8, r.NavModeCode)
    wrosWriteI32Le(out, 12, r.RmpDriveEnable)
    wrosWriteI32Le(out, 16, r.SensorRigMask)
    wrosWriteI32Le(out, 20, r.WatchdogMs)
    return 24
}
func DecodeNovaLifecycleModeCmd(data []byte) (NovaLifecycleModeCmd, bool) {
    var r NovaLifecycleModeCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != NovaLifecycleModeCmdMagic { return r, false }
    r.LifecycleReqCode = wrosReadI32Le(data, 4)
    r.NavModeCode = wrosReadI32Le(data, 8)
    r.RmpDriveEnable = wrosReadI32Le(data, 12)
    r.SensorRigMask = wrosReadI32Le(data, 16)
    r.WatchdogMs = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const NovaChassisNavCmdMagic int32 = 1464996866
type NovaChassisNavCmd struct {
    CmdPriorityCode int32
    VxMmS int32
    VyMmS int32
    WzMradS int32
    WheelLimitRpm int32
}
func SampleNovaChassisNavCmd() NovaChassisNavCmd {
    return NovaChassisNavCmd{ CmdPriorityCode: 2, VxMmS: 1100, VyMmS: 0, WzMradS: 350, WheelLimitRpm: 180 }
}
func (r NovaChassisNavCmd) Validate() bool {
    if r.CmdPriorityCode < 0 || r.CmdPriorityCode > 4 { return false }
    if r.VxMmS < -2000 || r.VxMmS > 2000 { return false }
    if r.VyMmS < -500 || r.VyMmS > 500 { return false }
    if r.WzMradS < -2500 || r.WzMradS > 2500 { return false }
    if r.WheelLimitRpm < 10 || r.WheelLimitRpm > 400 { return false }
    return true
}
func (r NovaChassisNavCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, NovaChassisNavCmdMagic)
    wrosWriteI32Le(out, 4, r.CmdPriorityCode)
    wrosWriteI32Le(out, 8, r.VxMmS)
    wrosWriteI32Le(out, 12, r.VyMmS)
    wrosWriteI32Le(out, 16, r.WzMradS)
    wrosWriteI32Le(out, 20, r.WheelLimitRpm)
    return 24
}
func DecodeNovaChassisNavCmd(data []byte) (NovaChassisNavCmd, bool) {
    var r NovaChassisNavCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != NovaChassisNavCmdMagic { return r, false }
    r.CmdPriorityCode = wrosReadI32Le(data, 4)
    r.VxMmS = wrosReadI32Le(data, 8)
    r.VyMmS = wrosReadI32Le(data, 12)
    r.WzMradS = wrosReadI32Le(data, 16)
    r.WheelLimitRpm = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const NovaSensorSyncCmdMagic int32 = 1464996867
type NovaSensorSyncCmd struct {
    SyncEnableBit int32
    HawkFpsHz int32
    LidarHz int32
    PtpOffsetUs int32
    ExposureUs int32
}
func SampleNovaSensorSyncCmd() NovaSensorSyncCmd {
    return NovaSensorSyncCmd{ SyncEnableBit: 1, HawkFpsHz: 30, LidarHz: 10, PtpOffsetUs: 12, ExposureUs: 8500 }
}
func (r NovaSensorSyncCmd) Validate() bool {
    if r.SyncEnableBit < 0 || r.SyncEnableBit > 1 { return false }
    if r.HawkFpsHz < 10 || r.HawkFpsHz > 60 { return false }
    if r.LidarHz < 5 || r.LidarHz > 20 { return false }
    if r.PtpOffsetUs < -1000 || r.PtpOffsetUs > 1000 { return false }
    if r.ExposureUs < 100 || r.ExposureUs > 30000 { return false }
    return true
}
func (r NovaSensorSyncCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, NovaSensorSyncCmdMagic)
    wrosWriteI32Le(out, 4, r.SyncEnableBit)
    wrosWriteI32Le(out, 8, r.HawkFpsHz)
    wrosWriteI32Le(out, 12, r.LidarHz)
    wrosWriteI32Le(out, 16, r.PtpOffsetUs)
    wrosWriteI32Le(out, 20, r.ExposureUs)
    return 24
}
func DecodeNovaSensorSyncCmd(data []byte) (NovaSensorSyncCmd, bool) {
    var r NovaSensorSyncCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != NovaSensorSyncCmdMagic { return r, false }
    r.SyncEnableBit = wrosReadI32Le(data, 4)
    r.HawkFpsHz = wrosReadI32Le(data, 8)
    r.LidarHz = wrosReadI32Le(data, 12)
    r.PtpOffsetUs = wrosReadI32Le(data, 16)
    r.ExposureUs = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const NovaHealthTelemetryMagic int32 = 1464996868
type NovaHealthTelemetry struct {
    PlatformStateCode int32
    LeftTicksDelta int32
    RightTicksDelta int32
    CorrelateErrUs int32
    OrinTempMc int32
}
func SampleNovaHealthTelemetry() NovaHealthTelemetry {
    return NovaHealthTelemetry{ PlatformStateCode: 3, LeftTicksDelta: 2048, RightTicksDelta: 2052, CorrelateErrUs: 45, OrinTempMc: 54200 }
}
func (r NovaHealthTelemetry) Validate() bool {
    if r.PlatformStateCode < 1 || r.PlatformStateCode > 4 { return false }
    if r.LeftTicksDelta < -100000 || r.LeftTicksDelta > 100000 { return false }
    if r.RightTicksDelta < -100000 || r.RightTicksDelta > 100000 { return false }
    if r.CorrelateErrUs < 0 || r.CorrelateErrUs > 5000 { return false }
    if r.OrinTempMc < 0 || r.OrinTempMc > 95000 { return false }
    return true
}
func (r NovaHealthTelemetry) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, NovaHealthTelemetryMagic)
    wrosWriteI32Le(out, 4, r.PlatformStateCode)
    wrosWriteI32Le(out, 8, r.LeftTicksDelta)
    wrosWriteI32Le(out, 12, r.RightTicksDelta)
    wrosWriteI32Le(out, 16, r.CorrelateErrUs)
    wrosWriteI32Le(out, 20, r.OrinTempMc)
    return 24
}
func DecodeNovaHealthTelemetry(data []byte) (NovaHealthTelemetry, bool) {
    var r NovaHealthTelemetry
    if len(data) != 24 || wrosReadI32Le(data, 0) != NovaHealthTelemetryMagic { return r, false }
    r.PlatformStateCode = wrosReadI32Le(data, 4)
    r.LeftTicksDelta = wrosReadI32Le(data, 8)
    r.RightTicksDelta = wrosReadI32Le(data, 12)
    r.CorrelateErrUs = wrosReadI32Le(data, 16)
    r.OrinTempMc = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

type NovaSystemLifecycleClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewNovaSystemLifecycleClient(c RobotClient) *NovaSystemLifecycleClient {
    return &NovaSystemLifecycleClient{Client: c, NextSeq: 1}
}
func (s *NovaSystemLifecycleClient) ActivateNovaManager(cmd NovaLifecycleModeCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type NovaOdometryNavClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewNovaOdometryNavClient(c RobotClient) *NovaOdometryNavClient {
    return &NovaOdometryNavClient{Client: c, NextSeq: 1}
}
func (s *NovaOdometryNavClient) SendCarterTwistCommand(cmd NovaChassisNavCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type NovaHawkSensorSyncClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewNovaHawkSensorSyncClient(c RobotClient) *NovaHawkSensorSyncClient {
    return &NovaHawkSensorSyncClient{Client: c, NextSeq: 1}
}
func (s *NovaHawkSensorSyncClient) ConfigureHawkPtpSync(cmd NovaSensorSyncCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type NovaHealthTelemetryClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewNovaHealthTelemetryClient(c RobotClient) *NovaHealthTelemetryClient {
    return &NovaHealthTelemetryClient{Client: c, NextSeq: 1}
}
func (s *NovaHealthTelemetryClient) DecodeEncoderTicks(cmd NovaHealthTelemetry, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitFeedbackSeq(seq, wire[:], dst)
}

var nativeMethodChunks = []string{
    ",NovaNode::OnConfigure,NovaNode::OnActivate,CorrelatedTimestampDriver::Publish,EncoderTicksNode::PublishTicks,HawkDriverNode::StartStream,LidarDriverNode::StartScan,SegwayRmpNode::SendCmdVel,SegwayRmpNode::GetOdometry,SegwayRmpNode::GetBatteryState,NovaPreflightChecker::RunAll,NovaDiagAggregator::Collect,PtpClockSync::CheckOffset,NovaNode::OnDeactivate,SegwayRmpNode::ResetOdometry,CorrelatedTimestampDriver::Sync,PtpClockSync::GetClockState,",
}
var nativeGroupChunks = []string{
    ",isaac_ros_nova_interfaces,isaac_ros_nova,isaac_ros_segway_rmp,",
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
    MujocoModel             = "nv_ant.xml"
    MujocoJoint             = "hip_4"
    MujocoActuator          = ""
    MujocoActuation         = "actuator"
    MujocoNq                = 15
    MujocoNv                = 14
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
