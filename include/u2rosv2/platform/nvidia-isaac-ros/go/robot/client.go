//go:build wasm

package robot

import (
    "math"
    "strings"
    "unsafe"
    "github.com/UlteSoft/uwvm2-ros-sdk-v2/nvidia-isaac-ros/observation"
)

const (
    ExtensionModule  = "uwvm_ros_v2.platform_extension.nvidia-isaac-ros.v1"
    DefaultVersion   = uint32(196864)
    DefaultProfileID = uint32(3259767355)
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
    PROFILEISAACROS310 = uint32(3259767355)
    WIRETYPEISAACROSTENSORLISTINTERFACESTENSORSHAPE = uint32(1)
    CONSTISAACROSVISUALSLAMINTERFACESMSGVISUALSLAMSTATUSVOUNKNOWN = int32(0)
    CONSTISAACROSVISUALSLAMINTERFACESMSGVISUALSLAMSTATUSVOSUCCESS = int32(1)
    CONSTISAACROSVISUALSLAMINTERFACESMSGVISUALSLAMSTATUSVOFAILED = int32(2)
    CONSTISAACROSTENSORLISTINTERFACESMSGTENSORFLOAT32 = int32(9)
    CONSTISAACROSTENSORLISTINTERFACESMSGTENSORUINT8 = int32(2)
    CONSTNVBLOXMSGSMSGDISTANCEMAPSLICEUNKNOWNCOST = int32(1000)
    CONSTNVIDIAISAACROSNITROSNITROSRANKDEFAULT = int32(2)
    CONSTNVIDIAISAACROSNITROSNITROSZEROCOPYENABLED = int32(1)
    CONSTISAACROSVISUALSLAMINTERFACESMSGVISUALSLAMSTATUSVOTRACKINGLOST = int32(3)
    CONSTISAACROSTENSORLISTINTERFACESMSGTENSORFLOAT64 = int32(10)
    CONSTISAACROSTENSORLISTINTERFACESMSGTENSORINT32 = int32(5)
    CONSTNVIDIAISAACROSNITROSNITROSZEROCOPYDISABLED = int32(0)
    CONSTNVBLOXMSGSMSGDISTANCEMAPSLICEFREECOST = int32(0)
)

var sampleFrameBytes = []byte{0x00, 0x01, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x80, 0x02, 0x00, 0x00}

func SampleFrame() []byte {
    cp := make([]byte, len(sampleFrameBytes))
    copy(cp, sampleFrameBytes)
    return cp
}

type ObservationRecord struct {
    wire []byte
    positions [2]int
    Rank uint8
    Dims uint32
}

func SampleObservation() ObservationRecord {
    return ObservationRecord{
        Rank: uint8(2),
        Dims: uint32(640),
    }
}

var sampleObsReqs = [][2]int{{0, 0}, {1, 1}}

func DecodeObservation(data []byte) (ObservationRecord, bool) {
    var rec ObservationRecord
    var bits [2]uint64
    data = append([]byte(nil), data...)
    if !observation.ProjectBatchAt(data, 1, sampleObsReqs, bits[:], rec.positions[:]) { return rec, false }
    rec.wire = data
    rec.Rank = uint8(bits[0])
    rec.Dims = uint32(bits[1])
    return rec, true
}

func (rec ObservationRecord) Encode(out []byte) (int, bool) {
    wire := rec.wire
    if wire == nil { wire = sampleFrameBytes }
    if len(out) < len(wire) { return 0, false }
    copy(out, wire)
    at0 := 4
    if rec.wire != nil { at0 = rec.positions[0] }
    out[at0] = byte(rec.Rank)
    at1 := 16
    if rec.wire != nil { at1 = rec.positions[1] }
    { bw := uint64(rec.Dims)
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
    ",isaac_ros_tensor_list_interfaces/TensorShape,isaac_ros_tensor_list_interfaces/msg/TensorShape,isaac_ros_tensor_list_interfaces/msg/Tensor,isaac_ros_tensor_list_interfaces/msg/TensorList,isaac_ros_visual_slam_interfaces/msg/VisualSlamStatus,isaac_ros_visual_slam_interfaces/srv/Reset_Request,isaac_ros_visual_slam_interfaces/srv/Reset_Response,isaac_ros_visual_slam_interfaces/srv/SetOdometryPose_Request,isaac_ros_visual_slam_interfaces/srv/SetOdometryPose_Response,isaac_ros_apriltag_interfaces/msg/AprilTagDetection,isaac_ros_apriltag_interfaces/msg/AprilTagDetectionArray,nvblox_msgs/msg/DistanceMapSlice,nvblox_msgs/msg/Mesh,isaac_ros_visual_slam_interfaces/srv/GetAllPoses_Request,isaac_ros_visual_slam_interfaces/srv/GetAllPoses_Response,nvblox_msgs/srv/FilePath_Request,nvblox_msgs/srv/FilePath_Response,isaac_ros_apriltag_interfaces/msg/AprilTagInfo,",
}
var routeChunks = []string{
    ",/nvidia_isaac_ros/read,/nvidia_isaac_ros/call,/nvidia_isaac_ros/publish,",
}
var feedbackRouteChunks = []string{
    ",/nvidia_isaac_ros/read,",
}
var commandRouteChunks = []string{
    ",/nvidia_isaac_ros/call,/nvidia_isaac_ros/publish,",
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
const DomainControlHz = 120
const (
    NITROS_GRAPH_UNCONFIGURED int32 = 1
    NITROS_GRAPH_ACTIVE int32 = 3
    NITROS_GPU_ZERO_COPY int32 = 1
    VSLAM_TRACKING_OK int32 = 1
    VSLAM_TRACKING_LOST int32 = 2
    NVBLOX_ESDF_READY int32 = 1
    APRILTAG_DETECTOR_ON int32 = 1
    ISAAC_ROS_SUCCESS int32 = 0
)

func wrosReadI32Le(b []byte, off int) int32 {
    u := uint32(b[off]) | (uint32(b[off+1]) << 8) | (uint32(b[off+2]) << 16) | (uint32(b[off+3]) << 24)
    return int32(u)
}
func wrosWriteI32Le(b []byte, off int, v int32) {
    u := uint32(v)
    b[off] = byte(u); b[off+1] = byte(u >> 8); b[off+2] = byte(u >> 16); b[off+3] = byte(u >> 24)
}

const NitrosGraphConfigCmdMagic int32 = 1464997377
type NitrosGraphConfigCmd struct {
    GraphStateReq int32
    ZeroCopyGpuBit int32
    PoolSlotsCnt int32
    CudaDeviceIdx int32
    FpsTargetHz int32
}
func SampleNitrosGraphConfigCmd() NitrosGraphConfigCmd {
    return NitrosGraphConfigCmd{ GraphStateReq: 3, ZeroCopyGpuBit: 1, PoolSlotsCnt: 32, CudaDeviceIdx: 0, FpsTargetHz: 60 }
}
func (r NitrosGraphConfigCmd) Validate() bool {
    if r.GraphStateReq < 1 || r.GraphStateReq > 4 { return false }
    if r.ZeroCopyGpuBit < 0 || r.ZeroCopyGpuBit > 1 { return false }
    if r.PoolSlotsCnt < 4 || r.PoolSlotsCnt > 128 { return false }
    if r.CudaDeviceIdx < 0 || r.CudaDeviceIdx > 7 { return false }
    if r.FpsTargetHz < 10 || r.FpsTargetHz > 240 { return false }
    return true
}
func (r NitrosGraphConfigCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, NitrosGraphConfigCmdMagic)
    wrosWriteI32Le(out, 4, r.GraphStateReq)
    wrosWriteI32Le(out, 8, r.ZeroCopyGpuBit)
    wrosWriteI32Le(out, 12, r.PoolSlotsCnt)
    wrosWriteI32Le(out, 16, r.CudaDeviceIdx)
    wrosWriteI32Le(out, 20, r.FpsTargetHz)
    return 24
}
func DecodeNitrosGraphConfigCmd(data []byte) (NitrosGraphConfigCmd, bool) {
    var r NitrosGraphConfigCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != NitrosGraphConfigCmdMagic { return r, false }
    r.GraphStateReq = wrosReadI32Le(data, 4)
    r.ZeroCopyGpuBit = wrosReadI32Le(data, 8)
    r.PoolSlotsCnt = wrosReadI32Le(data, 12)
    r.CudaDeviceIdx = wrosReadI32Le(data, 16)
    r.FpsTargetHz = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const VisualSlamPoseQueryCmdMagic int32 = 1464997378
type VisualSlamPoseQueryCmd struct {
    TrackingOpCode int32
    ImuFusionBit int32
    InitXMm int32
    InitYMm int32
    InitYawMrad int32
}
func SampleVisualSlamPoseQueryCmd() VisualSlamPoseQueryCmd {
    return VisualSlamPoseQueryCmd{ TrackingOpCode: 1, ImuFusionBit: 1, InitXMm: 0, InitYMm: 0, InitYawMrad: 0 }
}
func (r VisualSlamPoseQueryCmd) Validate() bool {
    if r.TrackingOpCode < 0 || r.TrackingOpCode > 4 { return false }
    if r.ImuFusionBit < 0 || r.ImuFusionBit > 1 { return false }
    if r.InitXMm < -100000 || r.InitXMm > 100000 { return false }
    if r.InitYMm < -100000 || r.InitYMm > 100000 { return false }
    if r.InitYawMrad < -3142 || r.InitYawMrad > 3142 { return false }
    return true
}
func (r VisualSlamPoseQueryCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, VisualSlamPoseQueryCmdMagic)
    wrosWriteI32Le(out, 4, r.TrackingOpCode)
    wrosWriteI32Le(out, 8, r.ImuFusionBit)
    wrosWriteI32Le(out, 12, r.InitXMm)
    wrosWriteI32Le(out, 16, r.InitYMm)
    wrosWriteI32Le(out, 20, r.InitYawMrad)
    return 24
}
func DecodeVisualSlamPoseQueryCmd(data []byte) (VisualSlamPoseQueryCmd, bool) {
    var r VisualSlamPoseQueryCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != VisualSlamPoseQueryCmdMagic { return r, false }
    r.TrackingOpCode = wrosReadI32Le(data, 4)
    r.ImuFusionBit = wrosReadI32Le(data, 8)
    r.InitXMm = wrosReadI32Le(data, 12)
    r.InitYMm = wrosReadI32Le(data, 16)
    r.InitYawMrad = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const NvbloxMeshSliceCmdMagic int32 = 1464997379
type NvbloxMeshSliceCmd struct {
    EsdfSliceEnable int32
    VoxelSizeMm int32
    SliceHeightMm int32
    ClearRadiusMm int32
    MeshRateHz int32
}
func SampleNvbloxMeshSliceCmd() NvbloxMeshSliceCmd {
    return NvbloxMeshSliceCmd{ EsdfSliceEnable: 1, VoxelSizeMm: 50, SliceHeightMm: 450, ClearRadiusMm: 8000, MeshRateHz: 10 }
}
func (r NvbloxMeshSliceCmd) Validate() bool {
    if r.EsdfSliceEnable < 0 || r.EsdfSliceEnable > 1 { return false }
    if r.VoxelSizeMm < 10 || r.VoxelSizeMm > 500 { return false }
    if r.SliceHeightMm < -500 || r.SliceHeightMm > 3000 { return false }
    if r.ClearRadiusMm < 500 || r.ClearRadiusMm > 50000 { return false }
    if r.MeshRateHz < 1 || r.MeshRateHz > 60 { return false }
    return true
}
func (r NvbloxMeshSliceCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, NvbloxMeshSliceCmdMagic)
    wrosWriteI32Le(out, 4, r.EsdfSliceEnable)
    wrosWriteI32Le(out, 8, r.VoxelSizeMm)
    wrosWriteI32Le(out, 12, r.SliceHeightMm)
    wrosWriteI32Le(out, 16, r.ClearRadiusMm)
    wrosWriteI32Le(out, 20, r.MeshRateHz)
    return 24
}
func DecodeNvbloxMeshSliceCmd(data []byte) (NvbloxMeshSliceCmd, bool) {
    var r NvbloxMeshSliceCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != NvbloxMeshSliceCmdMagic { return r, false }
    r.EsdfSliceEnable = wrosReadI32Le(data, 4)
    r.VoxelSizeMm = wrosReadI32Le(data, 8)
    r.SliceHeightMm = wrosReadI32Le(data, 12)
    r.ClearRadiusMm = wrosReadI32Le(data, 16)
    r.MeshRateHz = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const NitrosPerfTelemetryMagic int32 = 1464997380
type NitrosPerfTelemetry struct {
    VslamStateCode int32
    TrackedFeatures int32
    TensorHeightPx int32
    TensorWidthPx int32
    PipelineLatUs int32
}
func SampleNitrosPerfTelemetry() NitrosPerfTelemetry {
    return NitrosPerfTelemetry{ VslamStateCode: 1, TrackedFeatures: 420, TensorHeightPx: 480, TensorWidthPx: 640, PipelineLatUs: 4800 }
}
func (r NitrosPerfTelemetry) Validate() bool {
    if r.VslamStateCode < 0 || r.VslamStateCode > 4 { return false }
    if r.TrackedFeatures < 0 || r.TrackedFeatures > 8192 { return false }
    if r.TensorHeightPx < 64 || r.TensorHeightPx > 4096 { return false }
    if r.TensorWidthPx < 64 || r.TensorWidthPx > 4096 { return false }
    if r.PipelineLatUs < 100 || r.PipelineLatUs > 100000 { return false }
    return true
}
func (r NitrosPerfTelemetry) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, NitrosPerfTelemetryMagic)
    wrosWriteI32Le(out, 4, r.VslamStateCode)
    wrosWriteI32Le(out, 8, r.TrackedFeatures)
    wrosWriteI32Le(out, 12, r.TensorHeightPx)
    wrosWriteI32Le(out, 16, r.TensorWidthPx)
    wrosWriteI32Le(out, 20, r.PipelineLatUs)
    return 24
}
func DecodeNitrosPerfTelemetry(data []byte) (NitrosPerfTelemetry, bool) {
    var r NitrosPerfTelemetry
    if len(data) != 24 || wrosReadI32Le(data, 0) != NitrosPerfTelemetryMagic { return r, false }
    r.VslamStateCode = wrosReadI32Le(data, 4)
    r.TrackedFeatures = wrosReadI32Le(data, 8)
    r.TensorHeightPx = wrosReadI32Le(data, 12)
    r.TensorWidthPx = wrosReadI32Le(data, 16)
    r.PipelineLatUs = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

type NitrosGraphLifecycleClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewNitrosGraphLifecycleClient(c RobotClient) *NitrosGraphLifecycleClient {
    return &NitrosGraphLifecycleClient{Client: c, NextSeq: 1}
}
func (s *NitrosGraphLifecycleClient) ActivateNitrosPipeline(cmd NitrosGraphConfigCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type VisualSlamTrackingClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewVisualSlamTrackingClient(c RobotClient) *VisualSlamTrackingClient {
    return &VisualSlamTrackingClient{Client: c, NextSeq: 1}
}
func (s *VisualSlamTrackingClient) RunVisualSlamReset(cmd VisualSlamPoseQueryCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type NvbloxReconstructionClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewNvbloxReconstructionClient(c RobotClient) *NvbloxReconstructionClient {
    return &NvbloxReconstructionClient{Client: c, NextSeq: 1}
}
func (s *NvbloxReconstructionClient) UpdateNvbloxEsdfSlice(cmd NvbloxMeshSliceCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type NitrosPerfTelemetryClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewNitrosPerfTelemetryClient(c RobotClient) *NitrosPerfTelemetryClient {
    return &NitrosPerfTelemetryClient{Client: c, NextSeq: 1}
}
func (s *NitrosPerfTelemetryClient) DecodeTensorAndSlamMetrics(cmd NitrosPerfTelemetry, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitFeedbackSeq(seq, wire[:], dst)
}

var nativeMethodChunks = []string{
    ",NitrosNode::onConfigure,NitrosNode::onActivate,NitrosNode::registerSupportedType,VisualSlamNode::RegisterImu,VisualSlamNode::SetOdometryPose,VisualSlamNode::CallbackStereoPair,VisualSlamNode::ResetTracker,NvbloxNode::ProcessDepthImage,NvbloxNode::PublishEsdfSlice,NvbloxNode::SavePlyMap,AprilTagNode::DetectTags,TensorRtNode::Infer,NitrosNode::onDeactivate,VisualSlamNode::GetAllPoses,NvbloxNode::ClearMap,AprilTagNode::GetDetections,",
}
var nativeGroupChunks = []string{
    ",isaac_ros_nitros,isaac_ros_visual_slam,nvblox_ros,isaac_ros_tensor_list_interfaces,",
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
    MujocoJoint             = "fr3_joint1"
    MujocoActuator          = "fr3_joint1"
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
