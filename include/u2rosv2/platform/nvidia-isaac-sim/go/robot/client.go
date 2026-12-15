//go:build wasm

package robot

import (
    "math"
    "strings"
    "unsafe"
    "github.com/UlteSoft/uwvm2-ros-sdk-v2/nvidia-isaac-sim/observation"
)

const (
    ExtensionModule  = "uwvm_ros_v2.platform_extension.nvidia-isaac-sim.v1"
    DefaultVersion   = uint32(262656)
    DefaultProfileID = uint32(3884460128)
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
    PROFILEISAACSIM420 = uint32(3884460128)
    WIRETYPEROSGRAPHMSGSCLOCK = uint32(1)
    CONSTSIMULATIONINTERFACESMSGSIMULATIONSTATESTATESTOPPED = int32(0)
    CONSTSIMULATIONINTERFACESMSGSIMULATIONSTATESTATEPLAYING = int32(1)
    CONSTSIMULATIONINTERFACESMSGSIMULATIONSTATESTATEPAUSED = int32(2)
    CONSTSIMULATIONINTERFACESMSGSIMULATIONSTATESTATEQUITTING = int32(3)
    CONSTOMNIISAACROS2BRIDGEPHYSXGPUPIPELINE = int32(1)
    CONSTOMNIISAACROS2BRIDGEDEFAULTPHYSICSHZ = int32(240)
    CONSTOMNIISAACROS2BRIDGERTXLIDARENABLED = int32(1)
    CONSTROSGRAPHMSGSMSGCLOCKCLOCKSECWIDTH = int32(4)
    CONSTSIMULATIONINTERFACESMSGSIMULATIONSTATESTATESTEPPING = int32(4)
    CONSTOMNIISAACROS2BRIDGEDEFAULTRENDERHZ = int32(60)
    CONSTOMNIISAACROS2BRIDGERTXCAMERAENABLED = int32(1)
    CONSTOMNIISAACROS2BRIDGEISAACHUMANOIDDOF = int32(21)
    CONSTROSGRAPHMSGSMSGCLOCKCLOCKNSECWIDTH = int32(4)
)

var sampleFrameBytes = []byte{0x00, 0x01, 0x00, 0x00, 0x05, 0x00, 0x00, 0x00, 0xa0, 0xac, 0xb9, 0x03}

func SampleFrame() []byte {
    cp := make([]byte, len(sampleFrameBytes))
    copy(cp, sampleFrameBytes)
    return cp
}

type ObservationRecord struct {
    wire []byte
    positions [2]int
    ClockSec int32
    ClockNanosec uint32
}

func SampleObservation() ObservationRecord {
    return ObservationRecord{
        ClockSec: int32(5),
        ClockNanosec: uint32(62500000),
    }
}

var sampleObsReqs = [][2]int{{0, 0}, {1, 0}}

func DecodeObservation(data []byte) (ObservationRecord, bool) {
    var rec ObservationRecord
    var bits [2]uint64
    data = append([]byte(nil), data...)
    if !observation.ProjectBatchAt(data, 1, sampleObsReqs, bits[:], rec.positions[:]) { return rec, false }
    rec.wire = data
    rec.ClockSec = int32(bits[0])
    rec.ClockNanosec = uint32(bits[1])
    return rec, true
}

func (rec ObservationRecord) Encode(out []byte) (int, bool) {
    wire := rec.wire
    if wire == nil { wire = sampleFrameBytes }
    if len(out) < len(wire) { return 0, false }
    copy(out, wire)
    at0 := 4
    if rec.wire != nil { at0 = rec.positions[0] }
    { bw := uint64(rec.ClockSec)
      out[at0+0] = byte(bw >> 0)
      out[at0+1] = byte(bw >> 8)
      out[at0+2] = byte(bw >> 16)
      out[at0+3] = byte(bw >> 24)
    }
    if wire[1] == 0 { for a, b := at0, at0+3; a < b; a, b = a+1, b-1 { out[a], out[b] = out[b], out[a] } }
    at1 := 8
    if rec.wire != nil { at1 = rec.positions[1] }
    { bw := uint64(rec.ClockNanosec)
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
    ",rosgraph_msgs/Clock,Isaac Sim ROS2 Publish Clock / rosgraph_msgs/Clock,rosgraph_msgs/msg/Clock,builtin_interfaces/msg/Time,simulation_interfaces/msg/SimulationState,simulation_interfaces/srv/SetSimulationState_Request,simulation_interfaces/srv/SetSimulationState_Response,simulation_interfaces/srv/StepSimulation_Request,simulation_interfaces/srv/StepSimulation_Response,simulation_interfaces/srv/GetEntityState_Request,simulation_interfaces/srv/GetEntityState_Response,sensor_msgs/msg/JointState,sensor_msgs/msg/Image,sensor_msgs/msg/PointCloud2,simulation_interfaces/srv/GetSimulationState_Request,simulation_interfaces/srv/GetSimulationState_Response,simulation_interfaces/srv/ResetSimulation_Request,simulation_interfaces/srv/ResetSimulation_Response,rosgraph_msgs/msg/TopicStatistics,",
}
var routeChunks = []string{
    ",/nvidia_isaac_sim/read,/nvidia_isaac_sim/call,/nvidia_isaac_sim/publish,",
}
var feedbackRouteChunks = []string{
    ",/nvidia_isaac_sim/read,",
}
var commandRouteChunks = []string{
    ",/nvidia_isaac_sim/call,/nvidia_isaac_sim/publish,",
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
const DomainControlHz = 240
const (
    ISAAC_SIM_TIMELINE_STOP int32 = 0
    ISAAC_SIM_TIMELINE_PLAY int32 = 1
    ISAAC_SIM_TIMELINE_PAUSE int32 = 2
    ISAAC_SIM_CTRL_POSITION int32 = 1
    ISAAC_SIM_CTRL_VELOCITY int32 = 2
    ISAAC_SIM_SENSOR_RGBD int32 = 1
    ISAAC_SIM_PHYSX_GPU int32 = 1
    ISAAC_SIM_STEP_OK int32 = 0
)

func wrosReadI32Le(b []byte, off int) int32 {
    u := uint32(b[off]) | (uint32(b[off+1]) << 8) | (uint32(b[off+2]) << 16) | (uint32(b[off+3]) << 24)
    return int32(u)
}
func wrosWriteI32Le(b []byte, off int, v int32) {
    u := uint32(v)
    b[off] = byte(u); b[off+1] = byte(u >> 8); b[off+2] = byte(u >> 16); b[off+3] = byte(u >> 24)
}

const IsaacSimStepModeCmdMagic int32 = 1464997633
type IsaacSimStepModeCmd struct {
    TimelineStateCode int32
    PhysxGpuBit int32
    PhysicsDtUs int32
    SubstepsCnt int32
    StepFramesCnt int32
}
func SampleIsaacSimStepModeCmd() IsaacSimStepModeCmd {
    return IsaacSimStepModeCmd{ TimelineStateCode: 1, PhysxGpuBit: 1, PhysicsDtUs: 4166, SubstepsCnt: 2, StepFramesCnt: 1 }
}
func (r IsaacSimStepModeCmd) Validate() bool {
    if r.TimelineStateCode < 0 || r.TimelineStateCode > 3 { return false }
    if r.PhysxGpuBit < 0 || r.PhysxGpuBit > 1 { return false }
    if r.PhysicsDtUs < 1000 || r.PhysicsDtUs > 50000 { return false }
    if r.SubstepsCnt < 1 || r.SubstepsCnt > 32 { return false }
    if r.StepFramesCnt < 0 || r.StepFramesCnt > 1000 { return false }
    return true
}
func (r IsaacSimStepModeCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, IsaacSimStepModeCmdMagic)
    wrosWriteI32Le(out, 4, r.TimelineStateCode)
    wrosWriteI32Le(out, 8, r.PhysxGpuBit)
    wrosWriteI32Le(out, 12, r.PhysicsDtUs)
    wrosWriteI32Le(out, 16, r.SubstepsCnt)
    wrosWriteI32Le(out, 20, r.StepFramesCnt)
    return 24
}
func DecodeIsaacSimStepModeCmd(data []byte) (IsaacSimStepModeCmd, bool) {
    var r IsaacSimStepModeCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != IsaacSimStepModeCmdMagic { return r, false }
    r.TimelineStateCode = wrosReadI32Le(data, 4)
    r.PhysxGpuBit = wrosReadI32Le(data, 8)
    r.PhysicsDtUs = wrosReadI32Le(data, 12)
    r.SubstepsCnt = wrosReadI32Le(data, 16)
    r.StepFramesCnt = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const IsaacSimArticulationCmdMagic int32 = 1464997634
type IsaacSimArticulationCmd struct {
    DriveModeCode int32
    JointIndex int32
    TargetPosMrad int32
    TargetVelMradS int32
    MaxEffortMnm int32
}
func SampleIsaacSimArticulationCmd() IsaacSimArticulationCmd {
    return IsaacSimArticulationCmd{ DriveModeCode: 1, JointIndex: 3, TargetPosMrad: 785, TargetVelMradS: 1200, MaxEffortMnm: 25000 }
}
func (r IsaacSimArticulationCmd) Validate() bool {
    if r.DriveModeCode < 1 || r.DriveModeCode > 3 { return false }
    if r.JointIndex < 0 || r.JointIndex > 31 { return false }
    if r.TargetPosMrad < -3142 || r.TargetPosMrad > 3142 { return false }
    if r.TargetVelMradS < -8000 || r.TargetVelMradS > 8000 { return false }
    if r.MaxEffortMnm < 0 || r.MaxEffortMnm > 200000 { return false }
    return true
}
func (r IsaacSimArticulationCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, IsaacSimArticulationCmdMagic)
    wrosWriteI32Le(out, 4, r.DriveModeCode)
    wrosWriteI32Le(out, 8, r.JointIndex)
    wrosWriteI32Le(out, 12, r.TargetPosMrad)
    wrosWriteI32Le(out, 16, r.TargetVelMradS)
    wrosWriteI32Le(out, 20, r.MaxEffortMnm)
    return 24
}
func DecodeIsaacSimArticulationCmd(data []byte) (IsaacSimArticulationCmd, bool) {
    var r IsaacSimArticulationCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != IsaacSimArticulationCmdMagic { return r, false }
    r.DriveModeCode = wrosReadI32Le(data, 4)
    r.JointIndex = wrosReadI32Le(data, 8)
    r.TargetPosMrad = wrosReadI32Le(data, 12)
    r.TargetVelMradS = wrosReadI32Le(data, 16)
    r.MaxEffortMnm = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const IsaacSimSensorRigCmdMagic int32 = 1464997635
type IsaacSimSensorRigCmd struct {
    RtxLidarEnable int32
    RgbdCameraEnable int32
    RenderWidthPx int32
    RenderHeightPx int32
    PublishFpsHz int32
}
func SampleIsaacSimSensorRigCmd() IsaacSimSensorRigCmd {
    return IsaacSimSensorRigCmd{ RtxLidarEnable: 1, RgbdCameraEnable: 1, RenderWidthPx: 640, RenderHeightPx: 480, PublishFpsHz: 30 }
}
func (r IsaacSimSensorRigCmd) Validate() bool {
    if r.RtxLidarEnable < 0 || r.RtxLidarEnable > 1 { return false }
    if r.RgbdCameraEnable < 0 || r.RgbdCameraEnable > 1 { return false }
    if r.RenderWidthPx < 64 || r.RenderWidthPx > 1920 { return false }
    if r.RenderHeightPx < 64 || r.RenderHeightPx > 1080 { return false }
    if r.PublishFpsHz < 5 || r.PublishFpsHz > 120 { return false }
    return true
}
func (r IsaacSimSensorRigCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, IsaacSimSensorRigCmdMagic)
    wrosWriteI32Le(out, 4, r.RtxLidarEnable)
    wrosWriteI32Le(out, 8, r.RgbdCameraEnable)
    wrosWriteI32Le(out, 12, r.RenderWidthPx)
    wrosWriteI32Le(out, 16, r.RenderHeightPx)
    wrosWriteI32Le(out, 20, r.PublishFpsHz)
    return 24
}
func DecodeIsaacSimSensorRigCmd(data []byte) (IsaacSimSensorRigCmd, bool) {
    var r IsaacSimSensorRigCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != IsaacSimSensorRigCmdMagic { return r, false }
    r.RtxLidarEnable = wrosReadI32Le(data, 4)
    r.RgbdCameraEnable = wrosReadI32Le(data, 8)
    r.RenderWidthPx = wrosReadI32Le(data, 12)
    r.RenderHeightPx = wrosReadI32Le(data, 16)
    r.PublishFpsHz = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const IsaacSimPhysicsTelemetryMagic int32 = 1464997636
type IsaacSimPhysicsTelemetry struct {
    TimelineStateCode int32
    SimSec int32
    SimSubsecUs int32
    PhysxStepUs int32
    ActiveContacts int32
}
func SampleIsaacSimPhysicsTelemetry() IsaacSimPhysicsTelemetry {
    return IsaacSimPhysicsTelemetry{ TimelineStateCode: 1, SimSec: 42, SimSubsecUs: 50000, PhysxStepUs: 1250, ActiveContacts: 4 }
}
func (r IsaacSimPhysicsTelemetry) Validate() bool {
    if r.TimelineStateCode < 0 || r.TimelineStateCode > 3 { return false }
    if r.SimSec < 0 || r.SimSec > 8640000 { return false }
    if r.SimSubsecUs < 0 || r.SimSubsecUs > 999999 { return false }
    if r.PhysxStepUs < 10 || r.PhysxStepUs > 50000 { return false }
    if r.ActiveContacts < 0 || r.ActiveContacts > 10000 { return false }
    return true
}
func (r IsaacSimPhysicsTelemetry) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, IsaacSimPhysicsTelemetryMagic)
    wrosWriteI32Le(out, 4, r.TimelineStateCode)
    wrosWriteI32Le(out, 8, r.SimSec)
    wrosWriteI32Le(out, 12, r.SimSubsecUs)
    wrosWriteI32Le(out, 16, r.PhysxStepUs)
    wrosWriteI32Le(out, 20, r.ActiveContacts)
    return 24
}
func DecodeIsaacSimPhysicsTelemetry(data []byte) (IsaacSimPhysicsTelemetry, bool) {
    var r IsaacSimPhysicsTelemetry
    if len(data) != 24 || wrosReadI32Le(data, 0) != IsaacSimPhysicsTelemetryMagic { return r, false }
    r.TimelineStateCode = wrosReadI32Le(data, 4)
    r.SimSec = wrosReadI32Le(data, 8)
    r.SimSubsecUs = wrosReadI32Le(data, 12)
    r.PhysxStepUs = wrosReadI32Le(data, 16)
    r.ActiveContacts = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

type IsaacSimTimelineClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewIsaacSimTimelineClient(c RobotClient) *IsaacSimTimelineClient {
    return &IsaacSimTimelineClient{Client: c, NextSeq: 1}
}
func (s *IsaacSimTimelineClient) SetSimulationTimeline(cmd IsaacSimStepModeCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type IsaacSimArticulationClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewIsaacSimArticulationClient(c RobotClient) *IsaacSimArticulationClient {
    return &IsaacSimArticulationClient{Client: c, NextSeq: 1}
}
func (s *IsaacSimArticulationClient) CommandArticulationJoints(cmd IsaacSimArticulationCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type IsaacSimSensorCaptureClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewIsaacSimSensorCaptureClient(c RobotClient) *IsaacSimSensorCaptureClient {
    return &IsaacSimSensorCaptureClient{Client: c, NextSeq: 1}
}
func (s *IsaacSimSensorCaptureClient) ConfigureRtxSensorRig(cmd IsaacSimSensorRigCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type IsaacSimPhysicsTelemetryClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewIsaacSimPhysicsTelemetryClient(c RobotClient) *IsaacSimPhysicsTelemetryClient {
    return &IsaacSimPhysicsTelemetryClient{Client: c, NextSeq: 1}
}
func (s *IsaacSimPhysicsTelemetryClient) DecodeSimClockTelemetry(cmd IsaacSimPhysicsTelemetry, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitFeedbackSeq(seq, wire[:], dst)
}

var nativeMethodChunks = []string{
    ",SimulationContext::play,SimulationContext::pause,SimulationContext::step,SimulationContext::reset,Articulation::apply_action,Articulation::get_joint_positions,Articulation::get_joint_velocities,Articulation::set_joint_gains,RtxLidar::initialize,RtxLidar::attach_ros2_publisher,Camera::initialize,OmniGraphRos2Clock::publish_sim_time,SimulationContext::stop,Articulation::get_applied_actions,Articulation::set_joint_positions,OmniGraphRos2Clock::reset,",
}
var nativeGroupChunks = []string{
    ",simulation_interfaces,rosgraph_msgs,omni.isaac.ros2_bridge,",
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
    MujocoModel             = "nv_humanoid.xml"
    MujocoJoint             = "left_elbow"
    MujocoActuator          = "left_elbow"
    MujocoActuation         = "actuator"
    MujocoNq                = 28
    MujocoNv                = 27
    MujocoNu                = 21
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
