//go:build wasm

package robot

import (
    "math"
    "strings"
    "unsafe"
    "github.com/UlteSoft/uwvm2-ros-sdk-v2/nvidia-groot/observation"
)

const (
    ExtensionModule  = "uwvm_ros_v2.platform_extension.nvidia-groot.v1"
    DefaultVersion   = uint32(65536)
    DefaultProfileID = uint32(3366076661)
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
    PROFILEGROOT100 = uint32(3366076661)
    WIRETYPEDROIDOBSERVATIONSTATE = uint32(1)
    CONSTGR00TEMBODIMENTTAGGR1 = int32(1)
    CONSTGR00TEMBODIMENTTAGOXEDROID = int32(2)
    CONSTGR00TEMBODIMENTTAGNEWEMBODIMENT = int32(31)
    CONSTGR00TPOLICYMETADATADEFAULTHORIZON = int32(16)
    CONSTGR00TPOLICYMETADATADENOISINGSTEPSFAST = int32(4)
    CONSTGR00TPOLICYMETADATADROIDOBSBYTES = int32(68)
    CONSTGR00TSAFETYACTIONCLAMPCLAMPACTIVE = int32(1)
    CONSTGR00TACTIONCHUNKMAXDOF = int32(32)
    CONSTGR00TEMBODIMENTTAGB1KHUMANOID = int32(24)
    CONSTGR00TEMBODIMENTTAGUNITREEG1 = int32(28)
    CONSTGR00TACTIONCHUNKDEFAULTCHUNKSTEPS = int32(16)
    CONSTGR00TPOLICYMETADATAINFERENCEHZ = int32(50)
    CONSTGR00TSAFETYACTIONCLAMPCLAMPNONE = int32(0)
)

var sampleFrameBytes = []byte{0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3e, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x40, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x80, 0xbe, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00}

func SampleFrame() []byte {
    cp := make([]byte, len(sampleFrameBytes))
    copy(cp, sampleFrameBytes)
    return cp
}

type ObservationRecord struct {
    wire []byte
    positions [3]int
    Eef9d float32
    GripperPosition float32
    JointPosition float32
}

func SampleObservation() ObservationRecord {
    return ObservationRecord{
        Eef9d: float32(0.125),
        GripperPosition: float32(0.75),
        JointPosition: float32(-0.25),
    }
}

var sampleObsReqs = [][2]int{{0, 1}, {1, 0}, {2, 1}}

func DecodeObservation(data []byte) (ObservationRecord, bool) {
    var rec ObservationRecord
    var bits [3]uint64
    data = append([]byte(nil), data...)
    if !observation.ProjectBatchAt(data, 0, sampleObsReqs, bits[:], rec.positions[:]) { return rec, false }
    rec.wire = data
    rec.Eef9d = math.Float32frombits(uint32(bits[0]))
    rec.GripperPosition = math.Float32frombits(uint32(bits[1]))
    rec.JointPosition = math.Float32frombits(uint32(bits[2]))
    return rec, true
}

func (rec ObservationRecord) Encode(out []byte) (int, bool) {
    wire := rec.wire
    if wire == nil { wire = sampleFrameBytes }
    if len(out) < len(wire) { return 0, false }
    copy(out, wire)
    at0 := 4
    if rec.wire != nil { at0 = rec.positions[0] }
    { bw := uint64(math.Float32bits(rec.Eef9d))
      out[at0+0] = byte(bw >> 0)
      out[at0+1] = byte(bw >> 8)
      out[at0+2] = byte(bw >> 16)
      out[at0+3] = byte(bw >> 24)
    }
    at1 := 36
    if rec.wire != nil { at1 = rec.positions[1] }
    { bw := uint64(math.Float32bits(rec.GripperPosition))
      out[at1+0] = byte(bw >> 0)
      out[at1+1] = byte(bw >> 8)
      out[at1+2] = byte(bw >> 16)
      out[at1+3] = byte(bw >> 24)
    }
    at2 := 44
    if rec.wire != nil { at2 = rec.positions[2] }
    { bw := uint64(math.Float32bits(rec.JointPosition))
      out[at2+0] = byte(bw >> 0)
      out[at2+1] = byte(bw >> 8)
      out[at2+2] = byte(bw >> 16)
      out[at2+3] = byte(bw >> 24)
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
    ",DROID observation.state,gr00t/ObservationBatch,gr00t/ActionChunk,gr00t/PolicyMetadata,gr00t/EmbodimentTag,gr00t/VideoFrameToken,gr00t/LanguageInstruction,gr00t/ProprioState32,gr00t/ActionHorizon16,gr00t/SafetyActionClamp,gr00t/GetActionRequest,gr00t/GetActionResponse,gr00t/EmbodimentStats,gr00t/ModalityConfig,gr00t/JointStateFrame,gr00t/DenoisingSchedule,gr00t/ResetPolicyRequest,gr00t/ResetPolicyResponse,",
}
var routeChunks = []string{
    ",/nvidia_groot/read,/nvidia_groot/publish,/nvidia_groot/call,",
}
var feedbackRouteChunks = []string{
    ",/nvidia_groot/read,",
}
var commandRouteChunks = []string{
    ",/nvidia_groot/publish,/nvidia_groot/call,",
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

const DomainDOF = 16
const DomainControlHz = 100
const (
    GROOT_POLICY_IDLE int32 = 0
    GROOT_POLICY_WARMUP int32 = 1
    GROOT_POLICY_INFER int32 = 2
    GROOT_EMBODIMENT_GR1 int32 = 1
    GROOT_EMBODIMENT_FRANKA int32 = 2
    GROOT_DIFFUSION_STEPS_4 int32 = 4
    GROOT_CHUNK_READY int32 = 1
    GROOT_SAFETY_CLAMP_ON int32 = 1
)

func wrosReadI32Le(b []byte, off int) int32 {
    u := uint32(b[off]) | (uint32(b[off+1]) << 8) | (uint32(b[off+2]) << 16) | (uint32(b[off+3]) << 24)
    return int32(u)
}
func wrosWriteI32Le(b []byte, off int, v int32) {
    u := uint32(v)
    b[off] = byte(u); b[off+1] = byte(u >> 8); b[off+2] = byte(u >> 16); b[off+3] = byte(u >> 24)
}

const GrootPolicyConfigCmdMagic int32 = 1464997121
type GrootPolicyConfigCmd struct {
    PolicyModeCode int32
    EmbodimentId int32
    DenoisingSteps int32
    ActionHorizon int32
    SafetyClampBit int32
}
func SampleGrootPolicyConfigCmd() GrootPolicyConfigCmd {
    return GrootPolicyConfigCmd{ PolicyModeCode: 2, EmbodimentId: 1, DenoisingSteps: 4, ActionHorizon: 16, SafetyClampBit: 1 }
}
func (r GrootPolicyConfigCmd) Validate() bool {
    if r.PolicyModeCode < 0 || r.PolicyModeCode > 3 { return false }
    if r.EmbodimentId < 1 || r.EmbodimentId > 16 { return false }
    if r.DenoisingSteps < 1 || r.DenoisingSteps > 16 { return false }
    if r.ActionHorizon < 1 || r.ActionHorizon > 32 { return false }
    if r.SafetyClampBit < 0 || r.SafetyClampBit > 1 { return false }
    return true
}
func (r GrootPolicyConfigCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, GrootPolicyConfigCmdMagic)
    wrosWriteI32Le(out, 4, r.PolicyModeCode)
    wrosWriteI32Le(out, 8, r.EmbodimentId)
    wrosWriteI32Le(out, 12, r.DenoisingSteps)
    wrosWriteI32Le(out, 16, r.ActionHorizon)
    wrosWriteI32Le(out, 20, r.SafetyClampBit)
    return 24
}
func DecodeGrootPolicyConfigCmd(data []byte) (GrootPolicyConfigCmd, bool) {
    var r GrootPolicyConfigCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != GrootPolicyConfigCmdMagic { return r, false }
    r.PolicyModeCode = wrosReadI32Le(data, 4)
    r.EmbodimentId = wrosReadI32Le(data, 8)
    r.DenoisingSteps = wrosReadI32Le(data, 12)
    r.ActionHorizon = wrosReadI32Le(data, 16)
    r.SafetyClampBit = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const GrootActionChunkCmdMagic int32 = 1464997122
type GrootActionChunkCmd struct {
    HorizonStepIdx int32
    DofChannelIdx int32
    DeltaQMrad int32
    EefVelMmS int32
    ConfidencePermille int32
}
func SampleGrootActionChunkCmd() GrootActionChunkCmd {
    return GrootActionChunkCmd{ HorizonStepIdx: 0, DofChannelIdx: 2, DeltaQMrad: 85, EefVelMmS: 220, ConfidencePermille: 940 }
}
func (r GrootActionChunkCmd) Validate() bool {
    if r.HorizonStepIdx < 0 || r.HorizonStepIdx > 15 { return false }
    if r.DofChannelIdx < 0 || r.DofChannelIdx > 15 { return false }
    if r.DeltaQMrad < -500 || r.DeltaQMrad > 500 { return false }
    if r.EefVelMmS < -800 || r.EefVelMmS > 800 { return false }
    if r.ConfidencePermille < 100 || r.ConfidencePermille > 1000 { return false }
    return true
}
func (r GrootActionChunkCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, GrootActionChunkCmdMagic)
    wrosWriteI32Le(out, 4, r.HorizonStepIdx)
    wrosWriteI32Le(out, 8, r.DofChannelIdx)
    wrosWriteI32Le(out, 12, r.DeltaQMrad)
    wrosWriteI32Le(out, 16, r.EefVelMmS)
    wrosWriteI32Le(out, 20, r.ConfidencePermille)
    return 24
}
func DecodeGrootActionChunkCmd(data []byte) (GrootActionChunkCmd, bool) {
    var r GrootActionChunkCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != GrootActionChunkCmdMagic { return r, false }
    r.HorizonStepIdx = wrosReadI32Le(data, 4)
    r.DofChannelIdx = wrosReadI32Le(data, 8)
    r.DeltaQMrad = wrosReadI32Le(data, 12)
    r.EefVelMmS = wrosReadI32Le(data, 16)
    r.ConfidencePermille = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const GrootObservationTokenCmdMagic int32 = 1464997123
type GrootObservationTokenCmd struct {
    CameraRigMask int32
    ImgWidthPx int32
    ImgHeightPx int32
    ProprioDim int32
    PromptHashId int32
}
func SampleGrootObservationTokenCmd() GrootObservationTokenCmd {
    return GrootObservationTokenCmd{ CameraRigMask: 3, ImgWidthPx: 224, ImgHeightPx: 224, ProprioDim: 17, PromptHashId: 4201 }
}
func (r GrootObservationTokenCmd) Validate() bool {
    if r.CameraRigMask < 1 || r.CameraRigMask > 15 { return false }
    if r.ImgWidthPx < 64 || r.ImgWidthPx > 1280 { return false }
    if r.ImgHeightPx < 64 || r.ImgHeightPx > 720 { return false }
    if r.ProprioDim < 7 || r.ProprioDim > 64 { return false }
    if r.PromptHashId < 1 || r.PromptHashId > 999999 { return false }
    return true
}
func (r GrootObservationTokenCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, GrootObservationTokenCmdMagic)
    wrosWriteI32Le(out, 4, r.CameraRigMask)
    wrosWriteI32Le(out, 8, r.ImgWidthPx)
    wrosWriteI32Le(out, 12, r.ImgHeightPx)
    wrosWriteI32Le(out, 16, r.ProprioDim)
    wrosWriteI32Le(out, 20, r.PromptHashId)
    return 24
}
func DecodeGrootObservationTokenCmd(data []byte) (GrootObservationTokenCmd, bool) {
    var r GrootObservationTokenCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != GrootObservationTokenCmdMagic { return r, false }
    r.CameraRigMask = wrosReadI32Le(data, 4)
    r.ImgWidthPx = wrosReadI32Le(data, 8)
    r.ImgHeightPx = wrosReadI32Le(data, 12)
    r.ProprioDim = wrosReadI32Le(data, 16)
    r.PromptHashId = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const GrootInferenceTelemetryMagic int32 = 1464997124
type GrootInferenceTelemetry struct {
    PolicyStateCode int32
    InferLatencyUs int32
    ActiveHorizonLen int32
    ProprioQMrad int32
    ClampTriggeredBit int32
}
func SampleGrootInferenceTelemetry() GrootInferenceTelemetry {
    return GrootInferenceTelemetry{ PolicyStateCode: 2, InferLatencyUs: 14500, ActiveHorizonLen: 16, ProprioQMrad: 410, ClampTriggeredBit: 0 }
}
func (r GrootInferenceTelemetry) Validate() bool {
    if r.PolicyStateCode < 0 || r.PolicyStateCode > 3 { return false }
    if r.InferLatencyUs < 100 || r.InferLatencyUs > 100000 { return false }
    if r.ActiveHorizonLen < 1 || r.ActiveHorizonLen > 32 { return false }
    if r.ProprioQMrad < -3142 || r.ProprioQMrad > 3142 { return false }
    if r.ClampTriggeredBit < 0 || r.ClampTriggeredBit > 1 { return false }
    return true
}
func (r GrootInferenceTelemetry) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, GrootInferenceTelemetryMagic)
    wrosWriteI32Le(out, 4, r.PolicyStateCode)
    wrosWriteI32Le(out, 8, r.InferLatencyUs)
    wrosWriteI32Le(out, 12, r.ActiveHorizonLen)
    wrosWriteI32Le(out, 16, r.ProprioQMrad)
    wrosWriteI32Le(out, 20, r.ClampTriggeredBit)
    return 24
}
func DecodeGrootInferenceTelemetry(data []byte) (GrootInferenceTelemetry, bool) {
    var r GrootInferenceTelemetry
    if len(data) != 24 || wrosReadI32Le(data, 0) != GrootInferenceTelemetryMagic { return r, false }
    r.PolicyStateCode = wrosReadI32Le(data, 4)
    r.InferLatencyUs = wrosReadI32Le(data, 8)
    r.ActiveHorizonLen = wrosReadI32Le(data, 12)
    r.ProprioQMrad = wrosReadI32Le(data, 16)
    r.ClampTriggeredBit = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

type GrootPolicyLifecycleClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewGrootPolicyLifecycleClient(c RobotClient) *GrootPolicyLifecycleClient {
    return &GrootPolicyLifecycleClient{Client: c, NextSeq: 1}
}
func (s *GrootPolicyLifecycleClient) LoadAndWarmupPolicy(cmd GrootPolicyConfigCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type GrootActionChunkClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewGrootActionChunkClient(c RobotClient) *GrootActionChunkClient {
    return &GrootActionChunkClient{Client: c, NextSeq: 1}
}
func (s *GrootActionChunkClient) ValidateAndDispatchActionChunk(cmd GrootActionChunkCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type GrootObservationTokenClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewGrootObservationTokenClient(c RobotClient) *GrootObservationTokenClient {
    return &GrootObservationTokenClient{Client: c, NextSeq: 1}
}
func (s *GrootObservationTokenClient) EncodeMultiModalObservation(cmd GrootObservationTokenCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type GrootInferenceTelemetryClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewGrootInferenceTelemetryClient(c RobotClient) *GrootInferenceTelemetryClient {
    return &GrootInferenceTelemetryClient{Client: c, NextSeq: 1}
}
func (s *GrootInferenceTelemetryClient) MonitorPolicyLatency(cmd GrootInferenceTelemetry, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitFeedbackSeq(seq, wire[:], dst)
}

var nativeMethodChunks = []string{
    ",Gr00tPolicy::load_from_pretrained,Gr00tPolicy::get_action,Gr00tPolicy::reset,Gr00tPolicy::get_modality_config,RobotInferenceServer::start,RobotInferenceClient::get_action,ObservationEncoder::encode_video,ObservationEncoder::encode_state,ObservationEncoder::encode_language,ActionHead::denoise_step,ActionHead::unnormalize_action,SafetyFilter::clamp_joint_deltas,Gr00tPolicy::eval_action,RobotInferenceClient::ping,RobotInferenceServer::stop,ActionHead::sample_action,",
}
var nativeGroupChunks = []string{
    ",gr00t.model.policy,gr00t.eval.service,DROID,",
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
    MujocoJoint             = "left_hip_pitch_joint"
    MujocoActuator          = "left_hip_pitch_joint"
    MujocoActuation         = "actuator"
    MujocoNq                = 36
    MujocoNv                = 35
    MujocoNu                = 29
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
