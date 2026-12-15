//go:build wasm

package robot

import (
    "math"
    "strings"
    "unsafe"
    "github.com/UlteSoft/uwvm2-ros-sdk-v2/booster/observation"
)

const (
    ExtensionModule  = "uwvm_ros_v2.platform_extension.booster.v1"
    DefaultVersion   = uint32(0)
    DefaultProfileID = uint32(1381128135)
    HasProfile       = true
    HasRT            = false
    BigEndianCDRFlag = uint64(1) << 32
    RMWBufferFlag    = uint64(1) << 33
    ProfileCount          = 3
    WireTypeCount         = 44
    OfficialRecordCount   = 44
    OfficialConstantCount = 22
    RouteCount            = 256
    RouteSampleCount      = 16
    FeedbackRouteCount    = 77
    CommandRouteCount     = 179
    RtOpCount             = 0
    NativeMethodCount     = 16
    PROFILEDDS010 = uint32(2156572553)
    PROFILEROBOCUP000 = uint32(3719475107)
    PROFILEROS2000 = uint32(1381128135)
    WIRETYPEBOOSTERINTERFACEMSGODOMETER = uint32(133884411)
    WIRETYPESENSORMSGSMSGIMAGE = uint32(232456162)
    WIRETYPEGEOMETRYMSGSMSGVECTOR3 = uint32(330273489)
    WIRETYPEBOOSTERINTERFACEMSGROBOTSTATESMSG = uint32(921379441)
    WIRETYPESTDMSGSMSGHEADER = uint32(1051438685)
    WIRETYPEBOOSTERINTERFACESRVAGENTSERVICERESPONSE = uint32(1212298560)
    WIRETYPESENSORMSGSMSGCAMERAINFO = uint32(1264000006)
    WIRETYPEBOOSTERINTERFACEMSGHANDCOMMAND = uint32(1328383740)
    WIRETYPEGEOMETRYMSGSMSGPOSE = uint32(1403995258)
    WIRETYPESENSORMSGSMSGPOINTCLOUD2 = uint32(1505041768)
    WIRETYPEBOOSTERINTERFACEMSGBUTTONEVENTMSG = uint32(1539807115)
    WIRETYPEBOOSTERINTERFACEMSGMOTORSTATE = uint32(1566055396)
    WIRETYPEGEOMETRYMSGSMSGPOINT = uint32(1571244019)
    WIRETYPEBOOSTERINTERFACEMSGLOWCMD = uint32(1574650312)
    WIRETYPEBOOSTERINTERFACEMSGFALLDOWNSTATE = uint32(1590628540)
    WIRETYPESENSORMSGSMSGIMU = uint32(1719955074)
    WIRETYPEBOOSTERINTERFACEMSGMOTORCMD = uint32(1741710169)
    WIRETYPEBOOSTERINTERFACEMSGBOOSTERAPIRESPMSG = uint32(1759816953)
    WIRETYPEBOOSTERINTERFACEMSGROBOTREPLAYTRAJID = uint32(1794595277)
    WIRETYPETF2MSGSMSGTFMESSAGE = uint32(1872740098)
    WIRETYPEBOOSTERINTERFACEMSGHANDACTIONSTATUS = uint32(1896550415)
    WIRETYPEBOOSTERINTERFACEMSGREMOTECONTROLLERSTATE = uint32(1912194301)
    WIRETYPENAVMSGSMSGODOMETRY = uint32(1939916691)
    WIRETYPEBOOSTERINTERFACEMSGPRONEBODYCONTROLSTATUS = uint32(2035415419)
    WIRETYPESENSORMSGSMSGREGIONOFINTEREST = uint32(2356305858)
    WIRETYPEBOOSTERINTERFACESRVAGENTSERVICEREQUEST = uint32(2423911084)
    WIRETYPEGEOMETRYMSGSMSGTWISTWITHCOVARIANCE = uint32(2430634955)
    WIRETYPEBOOSTERINTERFACEMSGBOOSTERAPIREQMSG = uint32(2625770875)
    WIRETYPEGEOMETRYMSGSMSGTWIST = uint32(2728878210)
    WIRETYPEBUILTININTERFACESMSGTIME = uint32(2749373673)
    WIRETYPESENSORMSGSMSGJOINTSTATE = uint32(2818941008)
    WIRETYPEBOOSTERINTERFACESRVRPCSERVICEREQUEST = uint32(2949663358)
    WIRETYPEBOOSTERINTERFACEMSGHANDDDSMSG = uint32(3202059037)
    WIRETYPEBOOSTERINTERFACEMSGIMUSTATE = uint32(3345205692)
    WIRETYPEBOOSTERINTERFACEMSGHANDPARAM = uint32(3398891788)
    WIRETYPESENSORMSGSMSGPOINTFIELD = uint32(3512663715)
    WIRETYPEGEOMETRYMSGSMSGQUATERNION = uint32(3542516987)
    WIRETYPEGEOMETRYMSGSMSGPOSEWITHCOVARIANCE = uint32(3617021779)
    WIRETYPEGEOMETRYMSGSMSGTRANSFORM = uint32(3634546013)
    WIRETYPEBOOSTERINTERFACEMSGLOWSTATE = uint32(3714408117)
    WIRETYPEGEOMETRYMSGSMSGTRANSFORMSTAMPED = uint32(3741478445)
    WIRETYPEBOOSTERINTERFACEMSGSUBTITLE = uint32(3785134926)
    WIRETYPEBOOSTERINTERFACESRVRPCSERVICERESPONSE = uint32(3951959874)
    WIRETYPEBOOSTERINTERFACEMSGRAWBYTESMSG = uint32(4207518768)
    CONSTBOOSTERINTERFACEMSGBUTTONEVENTMSGDOUBLECLICK = int32(1)
    CONSTBOOSTERINTERFACEMSGBUTTONEVENTMSGLONGPRESSEND = int32(1)
    CONSTBOOSTERINTERFACEMSGBUTTONEVENTMSGLONGPRESSHOLD = int32(0)
    CONSTBOOSTERINTERFACEMSGBUTTONEVENTMSGLONGPRESSSTART = int32(1)
    CONSTBOOSTERINTERFACEMSGBUTTONEVENTMSGPRESSDOWN = int32(0)
    CONSTBOOSTERINTERFACEMSGBUTTONEVENTMSGPRESSUP = int32(1)
    CONSTBOOSTERINTERFACEMSGBUTTONEVENTMSGSINGLECLICK = int32(0)
    CONSTBOOSTERINTERFACEMSGBUTTONEVENTMSGTRIPLECLICK = int32(0)
    CONSTBOOSTERINTERFACEMSGFALLDOWNSTATEHASFALLEN = int32(2)
    CONSTBOOSTERINTERFACEMSGFALLDOWNSTATEISFALLING = int32(1)
    CONSTBOOSTERINTERFACEMSGFALLDOWNSTATEISGETTINGUP = int32(3)
    CONSTBOOSTERINTERFACEMSGFALLDOWNSTATEISREADY = int32(0)
    CONSTBOOSTERINTERFACEMSGLOWCMDCMDTYPEPARALLEL = int32(0)
    CONSTBOOSTERINTERFACEMSGLOWCMDCMDTYPESERIAL = int32(1)
    CONSTSENSORMSGSMSGPOINTFIELDFLOAT32 = int32(7)
    CONSTSENSORMSGSMSGPOINTFIELDFLOAT64 = int32(8)
    CONSTSENSORMSGSMSGPOINTFIELDINT16 = int32(3)
    CONSTSENSORMSGSMSGPOINTFIELDINT32 = int32(5)
    CONSTSENSORMSGSMSGPOINTFIELDINT8 = int32(1)
    CONSTSENSORMSGSMSGPOINTFIELDUINT16 = int32(4)
    CONSTSENSORMSGSMSGPOINTFIELDUINT32 = int32(6)
    CONSTSENSORMSGSMSGPOINTFIELDUINT8 = int32(2)
)

var sampleFrameBytes = []byte{0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x80, 0x3e, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xc0, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x1c, 0x41, 0x00, 0x00, 0x00, 0x00}

func SampleFrame() []byte {
    cp := make([]byte, len(sampleFrameBytes))
    copy(cp, sampleFrameBytes)
    return cp
}

type ObservationRecord struct {
    wire []byte
    positions [3]int
    Rpy float32
    Gyro float32
    Acc float32
}

func SampleObservation() ObservationRecord {
    return ObservationRecord{
        Rpy: float32(0.25),
        Gyro: float32(-1.5),
        Acc: float32(9.75),
    }
}

var sampleObsReqs = [][2]int{{0, 1}, {1, 1}, {2, 1}}

func DecodeObservation(data []byte) (ObservationRecord, bool) {
    var rec ObservationRecord
    var bits [3]uint64
    data = append([]byte(nil), data...)
    if !observation.ProjectBatchAt(data, 1, sampleObsReqs, bits[:], rec.positions[:]) { return rec, false }
    rec.wire = data
    rec.Rpy = math.Float32frombits(uint32(bits[0]))
    rec.Gyro = math.Float32frombits(uint32(bits[1]))
    rec.Acc = math.Float32frombits(uint32(bits[2]))
    return rec, true
}

func (rec ObservationRecord) Encode(out []byte) (int, bool) {
    wire := rec.wire
    if wire == nil { wire = sampleFrameBytes }
    if len(out) < len(wire) { return 0, false }
    copy(out, wire)
    at0 := 8
    if rec.wire != nil { at0 = rec.positions[0] }
    { bw := uint64(math.Float32bits(rec.Rpy))
      out[at0+0] = byte(bw >> 0)
      out[at0+1] = byte(bw >> 8)
      out[at0+2] = byte(bw >> 16)
      out[at0+3] = byte(bw >> 24)
    }
    if wire[1] == 0 { for a, b := at0, at0+3; a < b; a, b = a+1, b-1 { out[a], out[b] = out[b], out[a] } }
    at1 := 20
    if rec.wire != nil { at1 = rec.positions[1] }
    { bw := uint64(math.Float32bits(rec.Gyro))
      out[at1+0] = byte(bw >> 0)
      out[at1+1] = byte(bw >> 8)
      out[at1+2] = byte(bw >> 16)
      out[at1+3] = byte(bw >> 24)
    }
    if wire[1] == 0 { for a, b := at1, at1+3; a < b; a, b = a+1, b-1 { out[a], out[b] = out[b], out[a] } }
    at2 := 32
    if rec.wire != nil { at2 = rec.positions[2] }
    { bw := uint64(math.Float32bits(rec.Acc))
      out[at2+0] = byte(bw >> 0)
      out[at2+1] = byte(bw >> 8)
      out[at2+2] = byte(bw >> 16)
      out[at2+3] = byte(bw >> 24)
    }
    if wire[1] == 0 { for a, b := at2, at2+3; a < b; a, b = a+1, b-1 { out[a], out[b] = out[b], out[a] } }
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
    ",booster_interface/msg/BoosterApiReqMsg,booster_interface/msg/BoosterApiRespMsg,booster_interface/msg/ButtonEventMsg,booster_interface/msg/FallDownState,booster_interface/msg/HandActionStatus,booster_interface/msg/HandCommand,booster_interface/msg/HandDdsMsg,booster_interface/msg/HandParam,booster_interface/msg/ImuState,booster_interface/msg/LowCmd,booster_interface/msg/LowState,booster_interface/msg/MotorCmd,booster_interface/msg/MotorState,booster_interface/msg/Odometer,booster_interface/msg/ProneBodyControlStatus,booster_interface/msg/RawBytesMsg,booster_interface/msg/RemoteControllerState,booster_interface/msg/RobotReplayTrajID,booster_interface/msg/RobotStatesMsg,booster_interface/msg/Subtitle,booster_interface/srv/AgentService_Request,booster_interface/srv/AgentService_Response,booster_interface/srv/RpcService_Request,booster_interface/srv/RpcService_Response,builtin_interfaces/msg/Time,geometry_msgs/msg/Point,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistWithCovariance,geometry_msgs/msg/Vector3,nav_msgs/msg/Odometry,sensor_msgs/msg/CameraInfo,sensor_msgs/msg/Image,sensor_msgs/msg/Imu,sensor_msgs/msg/JointState,sensor_msgs/msg/PointCloud2,sensor_msgs/msg/PointField,sensor_msgs/msg/RegionOfInterest,std_msgs/msg/Header,tf2_msgs/msg/TFMessage,",
}
var routeChunks = []string{
    ",/ai_subtitle,/battery_state,/booster/audio/bluetooth_events,/booster/audio/errors,/booster/audio/events,/booster/audio/progress,/CameraApiTopic,/HandEyeCalibApiTopic,/HandEyeCalibApiTopic,/HandEyeCalibApiTopic,/LightControlApiTopic,/HandEyeCalibApiTopic,/HandEyeCalibApiTopic,/booster_rpc_service,/booster_rpc_service,/booster_rpc_service,",
}
var feedbackRouteChunks = []string{
    ",/ai_subtitle,/battery_state,/booster/audio/bluetooth_events,/booster/audio/errors,/booster/audio/events,/booster/audio/progress,",
}
var commandRouteChunks = []string{
    ",/CameraApiTopic,/HandEyeCalibApiTopic,/LightControlApiTopic,/booster_rpc_service,",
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

const DomainDOF = 23
const DomainControlHz = 500
const (
    BOOSTER_MODE_DAMPING int32 = 0
    BOOSTER_MODE_PREPARE int32 = 1
    BOOSTER_MODE_WALKING int32 = 2
    BOOSTER_MODE_CUSTOM int32 = 3
    BOOSTER_HAND_LEFT int32 = 0
    BOOSTER_HAND_RIGHT int32 = 1
    BOOSTER_LED_READY int32 = 2
    BOOSTER_SUBTITLE_EN int32 = 1
)

func wrosReadI32Le(b []byte, off int) int32 {
    u := uint32(b[off]) | (uint32(b[off+1]) << 8) | (uint32(b[off+2]) << 16) | (uint32(b[off+3]) << 24)
    return int32(u)
}
func wrosWriteI32Le(b []byte, off int, v int32) {
    u := uint32(v)
    b[off] = byte(u); b[off+1] = byte(u >> 8); b[off+2] = byte(u >> 16); b[off+3] = byte(u >> 24)
}

const BoosterLocoModeCmdMagic int32 = 1464992769
type BoosterLocoModeCmd struct {
    LocoModeCode int32
    PrepareHeightMm int32
    GaitEnableBit int32
    RecoverTriggerBit int32
    ApiTokenId int32
}
func SampleBoosterLocoModeCmd() BoosterLocoModeCmd {
    return BoosterLocoModeCmd{ LocoModeCode: 2, PrepareHeightMm: 680, GaitEnableBit: 1, RecoverTriggerBit: 0, ApiTokenId: 2001 }
}
func (r BoosterLocoModeCmd) Validate() bool {
    if r.LocoModeCode < 0 || r.LocoModeCode > 5 { return false }
    if r.PrepareHeightMm < 200 || r.PrepareHeightMm > 900 { return false }
    if r.GaitEnableBit < 0 || r.GaitEnableBit > 1 { return false }
    if r.RecoverTriggerBit < 0 || r.RecoverTriggerBit > 1 { return false }
    if r.ApiTokenId < 1000 || r.ApiTokenId > 9999 { return false }
    return true
}
func (r BoosterLocoModeCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, BoosterLocoModeCmdMagic)
    wrosWriteI32Le(out, 4, r.LocoModeCode)
    wrosWriteI32Le(out, 8, r.PrepareHeightMm)
    wrosWriteI32Le(out, 12, r.GaitEnableBit)
    wrosWriteI32Le(out, 16, r.RecoverTriggerBit)
    wrosWriteI32Le(out, 20, r.ApiTokenId)
    return 24
}
func DecodeBoosterLocoModeCmd(data []byte) (BoosterLocoModeCmd, bool) {
    var r BoosterLocoModeCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != BoosterLocoModeCmdMagic { return r, false }
    r.LocoModeCode = wrosReadI32Le(data, 4)
    r.PrepareHeightMm = wrosReadI32Le(data, 8)
    r.GaitEnableBit = wrosReadI32Le(data, 12)
    r.RecoverTriggerBit = wrosReadI32Le(data, 16)
    r.ApiTokenId = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const BoosterLowMotorCmdMagic int32 = 1464992770
type BoosterLowMotorCmd struct {
    MotorSlotIdx int32
    PosQMrad int32
    VelDqMradS int32
    KpGainMilli int32
    KdGainMilli int32
}
func SampleBoosterLowMotorCmd() BoosterLowMotorCmd {
    return BoosterLowMotorCmd{ MotorSlotIdx: 4, PosQMrad: 350, VelDqMradS: 900, KpGainMilli: 45000, KdGainMilli: 2500 }
}
func (r BoosterLowMotorCmd) Validate() bool {
    if r.MotorSlotIdx < 0 || r.MotorSlotIdx > 22 { return false }
    if r.PosQMrad < -3142 || r.PosQMrad > 3142 { return false }
    if r.VelDqMradS < -8000 || r.VelDqMradS > 8000 { return false }
    if r.KpGainMilli < 0 || r.KpGainMilli > 500000 { return false }
    if r.KdGainMilli < 0 || r.KdGainMilli > 50000 { return false }
    return true
}
func (r BoosterLowMotorCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, BoosterLowMotorCmdMagic)
    wrosWriteI32Le(out, 4, r.MotorSlotIdx)
    wrosWriteI32Le(out, 8, r.PosQMrad)
    wrosWriteI32Le(out, 12, r.VelDqMradS)
    wrosWriteI32Le(out, 16, r.KpGainMilli)
    wrosWriteI32Le(out, 20, r.KdGainMilli)
    return 24
}
func DecodeBoosterLowMotorCmd(data []byte) (BoosterLowMotorCmd, bool) {
    var r BoosterLowMotorCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != BoosterLowMotorCmdMagic { return r, false }
    r.MotorSlotIdx = wrosReadI32Le(data, 4)
    r.PosQMrad = wrosReadI32Le(data, 8)
    r.VelDqMradS = wrosReadI32Le(data, 12)
    r.KpGainMilli = wrosReadI32Le(data, 16)
    r.KdGainMilli = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const BoosterHeadHandAuxCmdMagic int32 = 1464992771
type BoosterHeadHandAuxCmd struct {
    HandSideCode int32
    HeadPitchMrad int32
    HeadYawMrad int32
    HandClosePermille int32
    LedPatternCode int32
}
func SampleBoosterHeadHandAuxCmd() BoosterHeadHandAuxCmd {
    return BoosterHeadHandAuxCmd{ HandSideCode: 0, HeadPitchMrad: 150, HeadYawMrad: -100, HandClosePermille: 500, LedPatternCode: 2 }
}
func (r BoosterHeadHandAuxCmd) Validate() bool {
    if r.HandSideCode < 0 || r.HandSideCode > 1 { return false }
    if r.HeadPitchMrad < -600 || r.HeadPitchMrad > 600 { return false }
    if r.HeadYawMrad < -1200 || r.HeadYawMrad > 1200 { return false }
    if r.HandClosePermille < 0 || r.HandClosePermille > 1000 { return false }
    if r.LedPatternCode < 0 || r.LedPatternCode > 7 { return false }
    return true
}
func (r BoosterHeadHandAuxCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, BoosterHeadHandAuxCmdMagic)
    wrosWriteI32Le(out, 4, r.HandSideCode)
    wrosWriteI32Le(out, 8, r.HeadPitchMrad)
    wrosWriteI32Le(out, 12, r.HeadYawMrad)
    wrosWriteI32Le(out, 16, r.HandClosePermille)
    wrosWriteI32Le(out, 20, r.LedPatternCode)
    return 24
}
func DecodeBoosterHeadHandAuxCmd(data []byte) (BoosterHeadHandAuxCmd, bool) {
    var r BoosterHeadHandAuxCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != BoosterHeadHandAuxCmdMagic { return r, false }
    r.HandSideCode = wrosReadI32Le(data, 4)
    r.HeadPitchMrad = wrosReadI32Le(data, 8)
    r.HeadYawMrad = wrosReadI32Le(data, 12)
    r.HandClosePermille = wrosReadI32Le(data, 16)
    r.LedPatternCode = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const BoosterDiagTelemetryMagic int32 = 1464992772
type BoosterDiagTelemetry struct {
    LocoModeCode int32
    ImuPitchMrad int32
    BodyVxMmS int32
    BattSocPct int32
    TempMaxMc int32
}
func SampleBoosterDiagTelemetry() BoosterDiagTelemetry {
    return BoosterDiagTelemetry{ LocoModeCode: 2, ImuPitchMrad: 12, BodyVxMmS: 800, BattSocPct: 89, TempMaxMc: 41200 }
}
func (r BoosterDiagTelemetry) Validate() bool {
    if r.LocoModeCode < 0 || r.LocoModeCode > 5 { return false }
    if r.ImuPitchMrad < -1570 || r.ImuPitchMrad > 1570 { return false }
    if r.BodyVxMmS < -2000 || r.BodyVxMmS > 2500 { return false }
    if r.BattSocPct < 0 || r.BattSocPct > 100 { return false }
    if r.TempMaxMc < -10000 || r.TempMaxMc > 95000 { return false }
    return true
}
func (r BoosterDiagTelemetry) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, BoosterDiagTelemetryMagic)
    wrosWriteI32Le(out, 4, r.LocoModeCode)
    wrosWriteI32Le(out, 8, r.ImuPitchMrad)
    wrosWriteI32Le(out, 12, r.BodyVxMmS)
    wrosWriteI32Le(out, 16, r.BattSocPct)
    wrosWriteI32Le(out, 20, r.TempMaxMc)
    return 24
}
func DecodeBoosterDiagTelemetry(data []byte) (BoosterDiagTelemetry, bool) {
    var r BoosterDiagTelemetry
    if len(data) != 24 || wrosReadI32Le(data, 0) != BoosterDiagTelemetryMagic { return r, false }
    r.LocoModeCode = wrosReadI32Le(data, 4)
    r.ImuPitchMrad = wrosReadI32Le(data, 8)
    r.BodyVxMmS = wrosReadI32Le(data, 12)
    r.BattSocPct = wrosReadI32Le(data, 16)
    r.TempMaxMc = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

type BoosterLocoModeClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewBoosterLocoModeClient(c RobotClient) *BoosterLocoModeClient {
    return &BoosterLocoModeClient{Client: c, NextSeq: 1}
}
func (s *BoosterLocoModeClient) ChangeLocomotionMode(cmd BoosterLocoModeCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type BoosterLowMotorClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewBoosterLowMotorClient(c RobotClient) *BoosterLowMotorClient {
    return &BoosterLowMotorClient{Client: c, NextSeq: 1}
}
func (s *BoosterLowMotorClient) PublishLowLevelMotorCmd(cmd BoosterLowMotorCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type BoosterHeadHandAuxClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewBoosterHeadHandAuxClient(c RobotClient) *BoosterHeadHandAuxClient {
    return &BoosterHeadHandAuxClient{Client: c, NextSeq: 1}
}
func (s *BoosterHeadHandAuxClient) RotateHeadAndControlHand(cmd BoosterHeadHandAuxCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type BoosterDiagTelemetryClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewBoosterDiagTelemetryClient(c RobotClient) *BoosterDiagTelemetryClient {
    return &BoosterDiagTelemetryClient{Client: c, NextSeq: 1}
}
func (s *BoosterDiagTelemetryClient) DecodeImuAndMotorDiag(cmd BoosterDiagTelemetry, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitFeedbackSeq(seq, wire[:], dst)
}

var nativeMethodChunks = []string{
    ",B1LocoClient::Init,B1LocoClient::ChangeMode,B1LocoClient::Move,B1LocoClient::RotateHead,B1LocoClient::GetMode,B1LocoClient::ControlDexterousHand,B1LocoClient::WaveHand,B1LocoClient::Handshake,B1LocoClient::SwitchHandEndEffectorControlMode,B1LocoClient::SendApiRequest,B1LowClient::Init,B1LowClient::PublishLowCmd,B1LowClient::SubscribeLowState,B1LowClient::SubscribeImu,B1LowClient::SubscribeOdometer,B1AudioClient::SubscribeSubtitle,",
}
var nativeGroupChunks = []string{
    ",booster_interface,booster_robotics_sdk,",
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
    MujocoJoint             = "AAHead_yaw"
    MujocoActuator          = "AAHead_yaw"
    MujocoActuation         = "actuator"
    MujocoNq                = 30
    MujocoNv                = 29
    MujocoNu                = 23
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
