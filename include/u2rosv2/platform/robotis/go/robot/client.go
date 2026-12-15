//go:build wasm

package robot

import (
    "math"
    "strings"
    "unsafe"
    "github.com/UlteSoft/uwvm2-ros-sdk-v2/robotis/observation"
)

const (
    ExtensionModule  = "uwvm_ros_v2.platform_extension.robotis.v1"
    DefaultVersion   = uint32(66054)
    DefaultProfileID = uint32(169880558)
    HasProfile       = true
    HasRT            = false
    BigEndianCDRFlag = uint64(1) << 32
    RMWBufferFlag    = uint64(1) << 33
    ProfileCount          = 2
    WireTypeCount         = 1
    OfficialRecordCount   = 18
    OfficialConstantCount = 16
    RouteCount            = 6
    RouteSampleCount      = 6
    FeedbackRouteCount    = 2
    CommandRouteCount     = 4
    RtOpCount             = 0
    NativeMethodCount     = 16
    PROFILETURTLEBOT3ROS2226 = uint32(2017983292)
    PROFILETURTLEBOT3126 = uint32(169880558)
    WIRETYPETURTLEBOT3MSGSSENSORSTATE = uint32(1)
    CONSTTURTLEBOT3MSGSSENSORSTATEBUMPERFORWARD = int32(1)
    CONSTTURTLEBOT3MSGSSENSORSTATEBUMPERBACKWARD = int32(2)
    CONSTTURTLEBOT3MSGSSENSORSTATECLIFF = int32(1)
    CONSTTURTLEBOT3MSGSSENSORSTATESONAR = int32(1)
    CONSTTURTLEBOT3MSGSSENSORSTATEILLUMINATION = int32(1)
    CONSTTURTLEBOT3MSGSSENSORSTATEBUTTON0 = int32(1)
    CONSTTURTLEBOT3MSGSSENSORSTATEBUTTON1 = int32(2)
    CONSTTURTLEBOT3MSGSSENSORSTATEERRORLEFTMOTOR = int32(1)
    CONSTTURTLEBOT3MSGSSENSORSTATEERRORRIGHTMOTOR = int32(2)
    CONSTTURTLEBOT3MSGSSENSORSTATETORQUEON = int32(1)
    CONSTTURTLEBOT3MSGSSENSORSTATETORQUEOFF = int32(2)
    CONSTTURTLEBOT3MSGSSENSORSTATETORQUEDISABLE = int32(0)
    CONSTTURTLEBOT3MSGSSENSORSTATETORQUEENABLE = int32(1)
    CONSTDYNAMIXELSDKPROTOCOLVERSION20 = int32(2)
    CONSTDYNAMIXELSDKCOMMSUCCESS = int32(0)
    CONSTDYNAMIXELSDKCOMMTXFAIL = int32(-1001)
)

var sampleFrameBytes = []byte{0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x05, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x03, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x97, 0xff, 0xff, 0xff, 0x2c, 0x01, 0x00, 0x00, 0x00, 0x00, 0x44, 0x41}

func SampleFrame() []byte {
    cp := make([]byte, len(sampleFrameBytes))
    copy(cp, sampleFrameBytes)
    return cp
}

type ObservationRecord struct {
    wire []byte
    positions [4]int
    Bumper uint8
    LeftEncoder int32
    RightEncoder int32
    Battery float32
}

func SampleObservation() ObservationRecord {
    return ObservationRecord{
        Bumper: uint8(3),
        LeftEncoder: int32(-105),
        RightEncoder: int32(300),
        Battery: float32(12.25),
    }
}

var sampleObsReqs = [][2]int{{4, 0}, {11, 0}, {12, 0}, {13, 0}}

func DecodeObservation(data []byte) (ObservationRecord, bool) {
    var rec ObservationRecord
    var bits [4]uint64
    data = append([]byte(nil), data...)
    if !observation.ProjectBatchAt(data, 0, sampleObsReqs, bits[:], rec.positions[:]) { return rec, false }
    rec.wire = data
    rec.Bumper = uint8(bits[0])
    rec.LeftEncoder = int32(bits[1])
    rec.RightEncoder = int32(bits[2])
    rec.Battery = math.Float32frombits(uint32(bits[3]))
    return rec, true
}

func (rec ObservationRecord) Encode(out []byte) (int, bool) {
    wire := rec.wire
    if wire == nil { wire = sampleFrameBytes }
    if len(out) < len(wire) { return 0, false }
    copy(out, wire)
    at0 := 21
    if rec.wire != nil { at0 = rec.positions[0] }
    out[at0] = byte(rec.Bumper)
    at1 := 37
    if rec.wire != nil { at1 = rec.positions[1] }
    { bw := uint64(rec.LeftEncoder)
      out[at1+0] = byte(bw >> 0)
      out[at1+1] = byte(bw >> 8)
      out[at1+2] = byte(bw >> 16)
      out[at1+3] = byte(bw >> 24)
    }
    at2 := 41
    if rec.wire != nil { at2 = rec.positions[2] }
    { bw := uint64(rec.RightEncoder)
      out[at2+0] = byte(bw >> 0)
      out[at2+1] = byte(bw >> 8)
      out[at2+2] = byte(bw >> 16)
      out[at2+3] = byte(bw >> 24)
    }
    at3 := 45
    if rec.wire != nil { at3 = rec.positions[3] }
    { bw := uint64(math.Float32bits(rec.Battery))
      out[at3+0] = byte(bw >> 0)
      out[at3+1] = byte(bw >> 8)
      out[at3+2] = byte(bw >> 16)
      out[at3+3] = byte(bw >> 24)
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
    ",turtlebot3_msgs/SensorState,turtlebot3_msgs/msg/SensorState,turtlebot3_msgs/msg/Sound,turtlebot3_msgs/msg/VersionInfo,turtlebot3_msgs/srv/Sound_Request,turtlebot3_msgs/srv/Sound_Response,dynamixel_sdk_custom_interfaces/msg/SetPosition,dynamixel_sdk_custom_interfaces/srv/GetPosition_Request,dynamixel_sdk_custom_interfaces/srv/GetPosition_Response,dynamixel_workbench_msgs/msg/DynamixelState,dynamixel_workbench_msgs/msg/DynamixelStateList,dynamixel_workbench_msgs/srv/DynamixelCommand_Request,dynamixel_workbench_msgs/srv/DynamixelCommand_Response,dynamixel_workbench_msgs/msg/XM,dynamixel_workbench_msgs/srv/GetDynamixelInfo_Request,dynamixel_workbench_msgs/srv/GetDynamixelInfo_Response,turtlebot3_msgs/srv/TakePanorama_Request,turtlebot3_msgs/srv/TakePanorama_Response,",
}
var routeChunks = []string{
    ",/robotis/read,/robotis/read,/robotis/call,/robotis/call,/robotis/publish,/robotis/publish,",
}
var feedbackRouteChunks = []string{
    ",/robotis/read,",
}
var commandRouteChunks = []string{
    ",/robotis/call,/robotis/publish,",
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

const DomainDOF = 6
const DomainControlHz = 250
const (
    DXL_TORQUE_DISABLE int32 = 0
    DXL_TORQUE_ENABLE int32 = 1
    DXL_MODE_CURRENT int32 = 0
    DXL_MODE_VELOCITY int32 = 1
    DXL_MODE_POSITION int32 = 3
    DXL_MODE_EXT_POSITION int32 = 4
    TB3_BUMPER_NONE int32 = 0
    DXL_COMM_SUCCESS int32 = 0
)

func wrosReadI32Le(b []byte, off int) int32 {
    u := uint32(b[off]) | (uint32(b[off+1]) << 8) | (uint32(b[off+2]) << 16) | (uint32(b[off+3]) << 24)
    return int32(u)
}
func wrosWriteI32Le(b []byte, off int, v int32) {
    u := uint32(v)
    b[off] = byte(u); b[off+1] = byte(u >> 8); b[off+2] = byte(u >> 16); b[off+3] = byte(u >> 24)
}

const DynamixelOperatingModeCmdMagic int32 = 1464998401
type DynamixelOperatingModeCmd struct {
    DxlMotorId int32
    OperatingMode int32
    TorqueEnableBit int32
    ProtocolVer int32
    BaudrateCode int32
}
func SampleDynamixelOperatingModeCmd() DynamixelOperatingModeCmd {
    return DynamixelOperatingModeCmd{ DxlMotorId: 1, OperatingMode: 3, TorqueEnableBit: 1, ProtocolVer: 2, BaudrateCode: 3 }
}
func (r DynamixelOperatingModeCmd) Validate() bool {
    if r.DxlMotorId < 1 || r.DxlMotorId > 252 { return false }
    if r.OperatingMode < 0 || r.OperatingMode > 16 { return false }
    if r.TorqueEnableBit < 0 || r.TorqueEnableBit > 1 { return false }
    if r.ProtocolVer < 1 || r.ProtocolVer > 2 { return false }
    if r.BaudrateCode < 0 || r.BaudrateCode > 7 { return false }
    return true
}
func (r DynamixelOperatingModeCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, DynamixelOperatingModeCmdMagic)
    wrosWriteI32Le(out, 4, r.DxlMotorId)
    wrosWriteI32Le(out, 8, r.OperatingMode)
    wrosWriteI32Le(out, 12, r.TorqueEnableBit)
    wrosWriteI32Le(out, 16, r.ProtocolVer)
    wrosWriteI32Le(out, 20, r.BaudrateCode)
    return 24
}
func DecodeDynamixelOperatingModeCmd(data []byte) (DynamixelOperatingModeCmd, bool) {
    var r DynamixelOperatingModeCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != DynamixelOperatingModeCmdMagic { return r, false }
    r.DxlMotorId = wrosReadI32Le(data, 4)
    r.OperatingMode = wrosReadI32Le(data, 8)
    r.TorqueEnableBit = wrosReadI32Le(data, 12)
    r.ProtocolVer = wrosReadI32Le(data, 16)
    r.BaudrateCode = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const DynamixelSyncGoalCmdMagic int32 = 1464998402
type DynamixelSyncGoalCmd struct {
    ServoCount int32
    TargetMotorId int32
    GoalTickPos int32
    ProfileVelTicks int32
    GoalCurrentMa int32
}
func SampleDynamixelSyncGoalCmd() DynamixelSyncGoalCmd {
    return DynamixelSyncGoalCmd{ ServoCount: 4, TargetMotorId: 2, GoalTickPos: 2048, ProfileVelTicks: 150, GoalCurrentMa: 600 }
}
func (r DynamixelSyncGoalCmd) Validate() bool {
    if r.ServoCount < 1 || r.ServoCount > 12 { return false }
    if r.TargetMotorId < 1 || r.TargetMotorId > 252 { return false }
    if r.GoalTickPos < -1048575 || r.GoalTickPos > 1048575 { return false }
    if r.ProfileVelTicks < 0 || r.ProfileVelTicks > 32767 { return false }
    if r.GoalCurrentMa < -5000 || r.GoalCurrentMa > 5000 { return false }
    return true
}
func (r DynamixelSyncGoalCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, DynamixelSyncGoalCmdMagic)
    wrosWriteI32Le(out, 4, r.ServoCount)
    wrosWriteI32Le(out, 8, r.TargetMotorId)
    wrosWriteI32Le(out, 12, r.GoalTickPos)
    wrosWriteI32Le(out, 16, r.ProfileVelTicks)
    wrosWriteI32Le(out, 20, r.GoalCurrentMa)
    return 24
}
func DecodeDynamixelSyncGoalCmd(data []byte) (DynamixelSyncGoalCmd, bool) {
    var r DynamixelSyncGoalCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != DynamixelSyncGoalCmdMagic { return r, false }
    r.ServoCount = wrosReadI32Le(data, 4)
    r.TargetMotorId = wrosReadI32Le(data, 8)
    r.GoalTickPos = wrosReadI32Le(data, 12)
    r.ProfileVelTicks = wrosReadI32Le(data, 16)
    r.GoalCurrentMa = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const DynamixelRegisterIoCmdMagic int32 = 1464998403
type DynamixelRegisterIoCmd struct {
    RegAddr int32
    RegWidthBytes int32
    RegVal int32
    Tb3SoundId int32
    LedStatusBit int32
}
func SampleDynamixelRegisterIoCmd() DynamixelRegisterIoCmd {
    return DynamixelRegisterIoCmd{ RegAddr: 116, RegWidthBytes: 4, RegVal: 2048, Tb3SoundId: 1, LedStatusBit: 1 }
}
func (r DynamixelRegisterIoCmd) Validate() bool {
    if r.RegAddr < 0 || r.RegAddr > 650 { return false }
    if r.RegWidthBytes < 1 || r.RegWidthBytes > 4 { return false }
    if r.RegVal < -1000000 || r.RegVal > 1000000 { return false }
    if r.Tb3SoundId < 0 || r.Tb3SoundId > 6 { return false }
    if r.LedStatusBit < 0 || r.LedStatusBit > 1 { return false }
    return true
}
func (r DynamixelRegisterIoCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, DynamixelRegisterIoCmdMagic)
    wrosWriteI32Le(out, 4, r.RegAddr)
    wrosWriteI32Le(out, 8, r.RegWidthBytes)
    wrosWriteI32Le(out, 12, r.RegVal)
    wrosWriteI32Le(out, 16, r.Tb3SoundId)
    wrosWriteI32Le(out, 20, r.LedStatusBit)
    return 24
}
func DecodeDynamixelRegisterIoCmd(data []byte) (DynamixelRegisterIoCmd, bool) {
    var r DynamixelRegisterIoCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != DynamixelRegisterIoCmdMagic { return r, false }
    r.RegAddr = wrosReadI32Le(data, 4)
    r.RegWidthBytes = wrosReadI32Le(data, 8)
    r.RegVal = wrosReadI32Le(data, 12)
    r.Tb3SoundId = wrosReadI32Le(data, 16)
    r.LedStatusBit = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const DynamixelBusTelemetryMagic int32 = 1464998404
type DynamixelBusTelemetry struct {
    BumperStateMask int32
    BattVoltageMv int32
    LeftEncTicks int32
    RightEncTicks int32
    HwErrStatus int32
}
func SampleDynamixelBusTelemetry() DynamixelBusTelemetry {
    return DynamixelBusTelemetry{ BumperStateMask: 0, BattVoltageMv: 11800, LeftEncTicks: 4096, RightEncTicks: 4100, HwErrStatus: 0 }
}
func (r DynamixelBusTelemetry) Validate() bool {
    if r.BumperStateMask < 0 || r.BumperStateMask > 15 { return false }
    if r.BattVoltageMv < 9500 || r.BattVoltageMv > 13200 { return false }
    if r.LeftEncTicks < -10000000 || r.LeftEncTicks > 10000000 { return false }
    if r.RightEncTicks < -10000000 || r.RightEncTicks > 10000000 { return false }
    if r.HwErrStatus < 0 || r.HwErrStatus > 255 { return false }
    return true
}
func (r DynamixelBusTelemetry) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, DynamixelBusTelemetryMagic)
    wrosWriteI32Le(out, 4, r.BumperStateMask)
    wrosWriteI32Le(out, 8, r.BattVoltageMv)
    wrosWriteI32Le(out, 12, r.LeftEncTicks)
    wrosWriteI32Le(out, 16, r.RightEncTicks)
    wrosWriteI32Le(out, 20, r.HwErrStatus)
    return 24
}
func DecodeDynamixelBusTelemetry(data []byte) (DynamixelBusTelemetry, bool) {
    var r DynamixelBusTelemetry
    if len(data) != 24 || wrosReadI32Le(data, 0) != DynamixelBusTelemetryMagic { return r, false }
    r.BumperStateMask = wrosReadI32Le(data, 4)
    r.BattVoltageMv = wrosReadI32Le(data, 8)
    r.LeftEncTicks = wrosReadI32Le(data, 12)
    r.RightEncTicks = wrosReadI32Le(data, 16)
    r.HwErrStatus = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

type DynamixelTorqueModeClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewDynamixelTorqueModeClient(c RobotClient) *DynamixelTorqueModeClient {
    return &DynamixelTorqueModeClient{Client: c, NextSeq: 1}
}
func (s *DynamixelTorqueModeClient) SetOperatingModeAndTorque(cmd DynamixelOperatingModeCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type DynamixelSyncWriteClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewDynamixelSyncWriteClient(c RobotClient) *DynamixelSyncWriteClient {
    return &DynamixelSyncWriteClient{Client: c, NextSeq: 1}
}
func (s *DynamixelSyncWriteClient) GroupSyncWriteGoalPositions(cmd DynamixelSyncGoalCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type DynamixelControlTableClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewDynamixelControlTableClient(c RobotClient) *DynamixelControlTableClient {
    return &DynamixelControlTableClient{Client: c, NextSeq: 1}
}
func (s *DynamixelControlTableClient) WriteControlTableRegister(cmd DynamixelRegisterIoCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type DynamixelBusTelemetryClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewDynamixelBusTelemetryClient(c RobotClient) *DynamixelBusTelemetryClient {
    return &DynamixelBusTelemetryClient{Client: c, NextSeq: 1}
}
func (s *DynamixelBusTelemetryClient) DecodeTurtleBot3SensorState(cmd DynamixelBusTelemetry, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitFeedbackSeq(seq, wire[:], dst)
}

var nativeMethodChunks = []string{
    ",PortHandler::openPort,PortHandler::setBaudRate,PacketHandler::ping,PacketHandler::write1ByteTxRx,PacketHandler::write4ByteTxRx,PacketHandler::read4ByteTxRx,GroupSyncWrite::addParam,GroupSyncWrite::txPacket,GroupSyncRead::txRxPacket,GroupBulkWrite::txPacket,GroupBulkRead::txRxPacket,TurtleBot3::drive,TurtleBot3::setSound,TurtleBot3::getSensorState,PortHandler::closePort,PacketHandler::getRxPacketError,",
}
var nativeGroupChunks = []string{
    ",dynamixel_sdk,turtlebot3_msgs,dynamixel_workbench_msgs,",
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
    MujocoJoint             = "head_pan"
    MujocoActuator          = "head_pan_act"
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
