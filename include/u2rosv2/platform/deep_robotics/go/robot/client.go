//go:build wasm

package robot

import (
    "math"
    "strings"
    "unsafe"
    "github.com/UlteSoft/uwvm2-ros-sdk-v2/deep_robotics/observation"
)

const (
    ExtensionModule  = "uwvm_ros_v2.platform_extension.deep_robotics.v1"
    DefaultVersion   = uint32(65792)
    DefaultProfileID = uint32(247606524)
    HasProfile       = true
    HasRT            = false
    BigEndianCDRFlag = uint64(1) << 32
    RMWBufferFlag    = uint64(1) << 33
    ProfileCount          = 21
    WireTypeCount         = 44
    OfficialRecordCount   = 44
    OfficialConstantCount = 14
    RouteCount            = 435
    RouteSampleCount      = 16
    FeedbackRouteCount    = 197
    CommandRouteCount     = 238
    RtOpCount             = 0
    NativeMethodCount     = 16
    PROFILEDR02MONITOR100 = uint32(1560655757)
    PROFILEDR02PROSIM120 = uint32(4030549708)
    PROFILEDR02PRO140 = uint32(2278995488)
    PROFILEDR02STDSIM120 = uint32(4005795130)
    PROFILEDR02STD130 = uint32(2332643467)
    PROFILEDRDDS110 = uint32(247606524)
    PROFILELITE3TRANSFER000 = uint32(3410881450)
    PROFILELITE3UDP010 = uint32(2832499959)
    PROFILELITE3130 = uint32(3602970516)
    PROFILEM20MONITOR100 = uint32(2963382702)
    PROFILEM20PRO141 = uint32(2960084068)
    PROFILEM20141 = uint32(1139889934)
    PROFILEM20SMONITOR100 = uint32(3213968151)
    PROFILEM20S141 = uint32(13283751)
    PROFILEROBOTSERVERSDKMONITOR010 = uint32(749285645)
    PROFILES10MONITOR100 = uint32(3586260183)
    PROFILES10PIPER100 = uint32(1476170863)
    PROFILES10141 = uint32(422194407)
    PROFILEX30MONITOR3026 = uint32(4011931858)
    PROFILEX30ROS1400 = uint32(3741754872)
    PROFILEX30UDP2290 = uint32(83968907)
    WIRETYPEDRDDSMSGJOINTSDATACMD = uint32(6503542)
    WIRETYPEDRDDSSRVSTDSRVSTRINGRESPONSE = uint32(88451506)
    WIRETYPEDRDDSMSGNAVSAT = uint32(320355540)
    WIRETYPEGEOMETRYMSGSMSGVECTOR3 = uint32(330273489)
    WIRETYPEDRDDSSRVSTDSRVINT32RESPONSE = uint32(455343043)
    WIRETYPEDRDDSMSGLEDSTATUSLIGHT = uint32(500446598)
    WIRETYPEDRDDSMSGBATTERYDATAVALUE = uint32(898730677)
    WIRETYPESTDMSGSMSGHEADER = uint32(1051438685)
    WIRETYPEDRDDSMSGFAULTEVENTARRAY = uint32(1169682312)
    WIRETYPESTDMSGSMSGSTRING = uint32(1195749121)
    WIRETYPESENSORMSGSMSGIMU = uint32(1719955074)
    WIRETYPEDRDDSMSGIMUDATA = uint32(1833565664)
    WIRETYPEDRDDSMSGMOTIONINFO = uint32(2075917733)
    WIRETYPEDRDDSMSGGAITVALUE = uint32(2079150903)
    WIRETYPEDRDDSMSGSTDMSGINT32 = uint32(2207489839)
    WIRETYPEDRDDSMSGNAVCMDVALUE = uint32(2261145161)
    WIRETYPEDRDDSMSGJOINTSCMD = uint32(2305776406)
    WIRETYPEDRDDSMSGIMUDATAVALUE = uint32(2431855057)
    WIRETYPEDRDDSMSGJOINTS = uint32(2447685958)
    WIRETYPEDRDDSMSGSTEERVALUE = uint32(2508219293)
    WIRETYPEDRDDSMSGJOINTDATACMD = uint32(2528055727)
    WIRETYPEBUILTININTERFACESMSGTIME = uint32(2749373673)
    WIRETYPEDRDDSMSGJOINTSDATA = uint32(2828764262)
    WIRETYPEDRDDSMSGSTEER = uint32(2889427812)
    WIRETYPEDRDDSMSGSTDMSGFLOAT32 = uint32(2891988608)
    WIRETYPEDRDDSMSGBATTERYDATA = uint32(2960186268)
    WIRETYPEDRDDSMSGMOTIONINFOVALUE = uint32(2985065866)
    WIRETYPEDRDDSMSGMOTIONSTATEVALUE = uint32(3040727479)
    WIRETYPEDRDDSMSGNAVSATVALUE = uint32(3047259309)
    WIRETYPEDRDDSMSGJOINTCMDVALUE = uint32(3090543092)
    WIRETYPEDRDDSMSGJOINTDATA = uint32(3199845825)
    WIRETYPEDRDDSMSGSTDSTATUS = uint32(3224625190)
    WIRETYPEDRDDSMSGJOINTVALUE = uint32(3412194622)
    WIRETYPEDRDDSMSGNAVCMD = uint32(3535129880)
    WIRETYPEGEOMETRYMSGSMSGQUATERNION = uint32(3542516987)
    WIRETYPEDRDDSMSGFAULTEVENT = uint32(3551257139)
    WIRETYPEDRDDSMSGJOINTSDATACMDVALUE = uint32(3644397911)
    WIRETYPEDRDDSMSGGAIT = uint32(3723199382)
    WIRETYPEDRDDSMSGMETATYPE = uint32(3852858626)
    WIRETYPEDRDDSMSGMOTIONSTATE = uint32(3862930198)
    WIRETYPEDRDDSSRVSTDSRVINT32REQUEST = uint32(3865500445)
    WIRETYPEDRDDSMSGLEDSTATUSLIGHTVALUE = uint32(3920556359)
    WIRETYPEDRDDSMSGJOINTSDATAVALUE = uint32(4030343271)
    WIRETYPEDRDDSSRVSTDSRVSTRINGREQUEST = uint32(4082438254)
    CONSTDRDDSMSGFAULTEVENTSEVERITYALERT = int32(6)
    CONSTDRDDSMSGFAULTEVENTSEVERITYCRITICAL = int32(5)
    CONSTDRDDSMSGFAULTEVENTSEVERITYDEBUG = int32(0)
    CONSTDRDDSMSGFAULTEVENTSEVERITYEMERG = int32(7)
    CONSTDRDDSMSGFAULTEVENTSEVERITYERROR = int32(4)
    CONSTDRDDSMSGFAULTEVENTSEVERITYINFO = int32(1)
    CONSTDRDDSMSGFAULTEVENTSEVERITYNOTICE = int32(2)
    CONSTDRDDSMSGFAULTEVENTSEVERITYWARN = int32(3)
    CONSTDRDDSMSGFAULTEVENTTYPESTART = int32(1)
    CONSTDRDDSMSGFAULTEVENTTYPESTOP = int32(2)
    CONSTDRDDSMSGGAITGAITTROT = int32(1)
    CONSTDRDDSMSGGAITGAITPRONK = int32(2)
    CONSTDRDDSMSGROBOTSTATEMODESTAND = int32(1)
    CONSTDRDDSMSGROBOTSTATEMODEDAMPING = int32(0)
)

var sampleFrameBytes = []byte{0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x80, 0x3e, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x40, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xc0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x18, 0x41}

func SampleFrame() []byte {
    cp := make([]byte, len(sampleFrameBytes))
    copy(cp, sampleFrameBytes)
    return cp
}

type ObservationRecord struct {
    wire []byte
    positions [4]int
    Roll float32
    Yaw float32
    OmegaZ float32
    AccZ float32
}

func SampleObservation() ObservationRecord {
    return ObservationRecord{
        Roll: float32(0.25),
        Yaw: float32(-0.75),
        OmegaZ: float32(1.5),
        AccZ: float32(9.5),
    }
}

var sampleObsReqs = [][2]int{{0, 0}, {2, 0}, {5, 0}, {8, 0}}

func DecodeObservation(data []byte) (ObservationRecord, bool) {
    var rec ObservationRecord
    var bits [4]uint64
    data = append([]byte(nil), data...)
    if !observation.ProjectBatchAt(data, 1, sampleObsReqs, bits[:], rec.positions[:]) { return rec, false }
    rec.wire = data
    rec.Roll = math.Float32frombits(uint32(bits[0]))
    rec.Yaw = math.Float32frombits(uint32(bits[1]))
    rec.OmegaZ = math.Float32frombits(uint32(bits[2]))
    rec.AccZ = math.Float32frombits(uint32(bits[3]))
    return rec, true
}

func (rec ObservationRecord) Encode(out []byte) (int, bool) {
    wire := rec.wire
    if wire == nil { wire = sampleFrameBytes }
    if len(out) < len(wire) { return 0, false }
    copy(out, wire)
    at0 := 4
    if rec.wire != nil { at0 = rec.positions[0] }
    { bw := uint64(math.Float32bits(rec.Roll))
      out[at0+0] = byte(bw >> 0)
      out[at0+1] = byte(bw >> 8)
      out[at0+2] = byte(bw >> 16)
      out[at0+3] = byte(bw >> 24)
    }
    if wire[1] == 0 { for a, b := at0, at0+3; a < b; a, b = a+1, b-1 { out[a], out[b] = out[b], out[a] } }
    at1 := 12
    if rec.wire != nil { at1 = rec.positions[1] }
    { bw := uint64(math.Float32bits(rec.Yaw))
      out[at1+0] = byte(bw >> 0)
      out[at1+1] = byte(bw >> 8)
      out[at1+2] = byte(bw >> 16)
      out[at1+3] = byte(bw >> 24)
    }
    if wire[1] == 0 { for a, b := at1, at1+3; a < b; a, b = a+1, b-1 { out[a], out[b] = out[b], out[a] } }
    at2 := 24
    if rec.wire != nil { at2 = rec.positions[2] }
    { bw := uint64(math.Float32bits(rec.OmegaZ))
      out[at2+0] = byte(bw >> 0)
      out[at2+1] = byte(bw >> 8)
      out[at2+2] = byte(bw >> 16)
      out[at2+3] = byte(bw >> 24)
    }
    if wire[1] == 0 { for a, b := at2, at2+3; a < b; a, b = a+1, b-1 { out[a], out[b] = out[b], out[a] } }
    at3 := 36
    if rec.wire != nil { at3 = rec.positions[3] }
    { bw := uint64(math.Float32bits(rec.AccZ))
      out[at3+0] = byte(bw >> 0)
      out[at3+1] = byte(bw >> 8)
      out[at3+2] = byte(bw >> 16)
      out[at3+3] = byte(bw >> 24)
    }
    if wire[1] == 0 { for a, b := at3, at3+3; a < b; a, b = a+1, b-1 { out[a], out[b] = out[b], out[a] } }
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
    ",builtin_interfaces/msg/Time,drdds/msg/BatteryData,drdds/msg/BatteryDataValue,drdds/msg/FaultEvent,drdds/msg/FaultEventArray,drdds/msg/Gait,drdds/msg/GaitValue,drdds/msg/ImuData,drdds/msg/ImuDataValue,drdds/msg/JointCmdValue,drdds/msg/JointData,drdds/msg/JointDataCmd,drdds/msg/JointValue,drdds/msg/Joints,drdds/msg/JointsCmd,drdds/msg/JointsData,drdds/msg/JointsDataCmd,drdds/msg/JointsDataCmdValue,drdds/msg/JointsDataValue,drdds/msg/LedStatusLight,drdds/msg/LedStatusLightValue,drdds/msg/MetaType,drdds/msg/MotionInfo,drdds/msg/MotionInfoValue,drdds/msg/MotionState,drdds/msg/MotionStateValue,drdds/msg/NavCmd,drdds/msg/NavCmdValue,drdds/msg/NavSat,drdds/msg/NavSatValue,drdds/msg/StdMsgFloat32,drdds/msg/StdMsgInt32,drdds/msg/StdStatus,drdds/msg/Steer,drdds/msg/SteerValue,drdds/srv/StdSrvInt32_Request,drdds/srv/StdSrvInt32_Response,drdds/srv/StdSrvString_Request,drdds/srv/StdSrvString_Response,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Vector3,sensor_msgs/msg/Imu,std_msgs/msg/Header,std_msgs/msg/String,",
}
var routeChunks = []string{
    ",/monitor/3145729/15728640,/monitor/3145730/15728640,/monitor/3145828/15728640,/monitor/3145855/15728640,/IMU_DATA_BASE,/IMU_DATA_HEAD,/monitor/3145730/4194305,/DEVELOPER_MODE,/site_bind/drdds/srv/StdSrvInt32,/DEVELOPER_MODE,/site_bind/drdds/srv/StdSrvInt32,/monitor/3145729/1048578,/monitor/3145729/2097154,/monitor/3145729/3145730,/monitor/3145730/4194306,/monitor/3145828/5,",
}
var feedbackRouteChunks = []string{
    ",/monitor/3145729/15728640,/monitor/3145730/15728640,/monitor/3145828/15728640,/monitor/3145855/15728640,/IMU_DATA_BASE,/IMU_DATA_HEAD,",
}
var commandRouteChunks = []string{
    ",/monitor/3145730/4194305,/DEVELOPER_MODE,/site_bind/drdds/srv/StdSrvInt32,/monitor/3145729/1048578,/monitor/3145729/2097154,/monitor/3145729/3145730,/monitor/3145730/4194306,/monitor/3145828/5,",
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

const DomainDOF = 12
const DomainControlHz = 1000
const (
    DR_MODE_PASSIVE int32 = 0
    DR_MODE_STAND_UP int32 = 1
    DR_MODE_TROT int32 = 2
    DR_MODE_JOINT_RT int32 = 4
    DR_GAIT_NORMAL int32 = 0
    DR_GAIT_STAIRS int32 = 1
    DR_PAYLOAD_POWER_ON int32 = 1
    DR_IMU_NOMINAL int32 = 0
)

func wrosReadI32Le(b []byte, off int) int32 {
    u := uint32(b[off]) | (uint32(b[off+1]) << 8) | (uint32(b[off+2]) << 16) | (uint32(b[off+3]) << 24)
    return int32(u)
}
func wrosWriteI32Le(b []byte, off int, v int32) {
    u := uint32(v)
    b[off] = byte(u); b[off+1] = byte(u >> 8); b[off+2] = byte(u >> 16); b[off+3] = byte(u >> 24)
}

const DeepRoboticsGaitModeCmdMagic int32 = 1464993537
type DeepRoboticsGaitModeCmd struct {
    RobotModeCode int32
    GaitTypeCode int32
    BodyHeightMm int32
    StandEnableBit int32
    WatchdogMs int32
}
func SampleDeepRoboticsGaitModeCmd() DeepRoboticsGaitModeCmd {
    return DeepRoboticsGaitModeCmd{ RobotModeCode: 2, GaitTypeCode: 1, BodyHeightMm: 320, StandEnableBit: 1, WatchdogMs: 100 }
}
func (r DeepRoboticsGaitModeCmd) Validate() bool {
    if r.RobotModeCode < 0 || r.RobotModeCode > 6 { return false }
    if r.GaitTypeCode < 0 || r.GaitTypeCode > 4 { return false }
    if r.BodyHeightMm < 180 || r.BodyHeightMm > 480 { return false }
    if r.StandEnableBit < 0 || r.StandEnableBit > 1 { return false }
    if r.WatchdogMs < 10 || r.WatchdogMs > 2000 { return false }
    return true
}
func (r DeepRoboticsGaitModeCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, DeepRoboticsGaitModeCmdMagic)
    wrosWriteI32Le(out, 4, r.RobotModeCode)
    wrosWriteI32Le(out, 8, r.GaitTypeCode)
    wrosWriteI32Le(out, 12, r.BodyHeightMm)
    wrosWriteI32Le(out, 16, r.StandEnableBit)
    wrosWriteI32Le(out, 20, r.WatchdogMs)
    return 24
}
func DecodeDeepRoboticsGaitModeCmd(data []byte) (DeepRoboticsGaitModeCmd, bool) {
    var r DeepRoboticsGaitModeCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != DeepRoboticsGaitModeCmdMagic { return r, false }
    r.RobotModeCode = wrosReadI32Le(data, 4)
    r.GaitTypeCode = wrosReadI32Le(data, 8)
    r.BodyHeightMm = wrosReadI32Le(data, 12)
    r.StandEnableBit = wrosReadI32Le(data, 16)
    r.WatchdogMs = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const DeepRoboticsJointTorqueCmdMagic int32 = 1464993538
type DeepRoboticsJointTorqueCmd struct {
    LegIndex int32
    JointIndex int32
    PosQMrad int32
    VelDqMradS int32
    TorqueFfMnm int32
}
func SampleDeepRoboticsJointTorqueCmd() DeepRoboticsJointTorqueCmd {
    return DeepRoboticsJointTorqueCmd{ LegIndex: 0, JointIndex: 2, PosQMrad: -780, VelDqMradS: 1500, TorqueFfMnm: 12000 }
}
func (r DeepRoboticsJointTorqueCmd) Validate() bool {
    if r.LegIndex < 0 || r.LegIndex > 3 { return false }
    if r.JointIndex < 0 || r.JointIndex > 11 { return false }
    if r.PosQMrad < -3142 || r.PosQMrad > 3142 { return false }
    if r.VelDqMradS < -12000 || r.VelDqMradS > 12000 { return false }
    if r.TorqueFfMnm < -80000 || r.TorqueFfMnm > 80000 { return false }
    return true
}
func (r DeepRoboticsJointTorqueCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, DeepRoboticsJointTorqueCmdMagic)
    wrosWriteI32Le(out, 4, r.LegIndex)
    wrosWriteI32Le(out, 8, r.JointIndex)
    wrosWriteI32Le(out, 12, r.PosQMrad)
    wrosWriteI32Le(out, 16, r.VelDqMradS)
    wrosWriteI32Le(out, 20, r.TorqueFfMnm)
    return 24
}
func DecodeDeepRoboticsJointTorqueCmd(data []byte) (DeepRoboticsJointTorqueCmd, bool) {
    var r DeepRoboticsJointTorqueCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != DeepRoboticsJointTorqueCmdMagic { return r, false }
    r.LegIndex = wrosReadI32Le(data, 4)
    r.JointIndex = wrosReadI32Le(data, 8)
    r.PosQMrad = wrosReadI32Le(data, 12)
    r.VelDqMradS = wrosReadI32Le(data, 16)
    r.TorqueFfMnm = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const DeepRoboticsPayloadIoCmdMagic int32 = 1464993539
type DeepRoboticsPayloadIoCmd struct {
    PayloadRailBit int32
    LidarPowerBit int32
    HeadlightPct int32
    GaitStepHeightMm int32
    AuxPortIdx int32
}
func SampleDeepRoboticsPayloadIoCmd() DeepRoboticsPayloadIoCmd {
    return DeepRoboticsPayloadIoCmd{ PayloadRailBit: 1, LidarPowerBit: 1, HeadlightPct: 75, GaitStepHeightMm: 90, AuxPortIdx: 1 }
}
func (r DeepRoboticsPayloadIoCmd) Validate() bool {
    if r.PayloadRailBit < 0 || r.PayloadRailBit > 1 { return false }
    if r.LidarPowerBit < 0 || r.LidarPowerBit > 1 { return false }
    if r.HeadlightPct < 0 || r.HeadlightPct > 100 { return false }
    if r.GaitStepHeightMm < 20 || r.GaitStepHeightMm > 180 { return false }
    if r.AuxPortIdx < 0 || r.AuxPortIdx > 7 { return false }
    return true
}
func (r DeepRoboticsPayloadIoCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, DeepRoboticsPayloadIoCmdMagic)
    wrosWriteI32Le(out, 4, r.PayloadRailBit)
    wrosWriteI32Le(out, 8, r.LidarPowerBit)
    wrosWriteI32Le(out, 12, r.HeadlightPct)
    wrosWriteI32Le(out, 16, r.GaitStepHeightMm)
    wrosWriteI32Le(out, 20, r.AuxPortIdx)
    return 24
}
func DecodeDeepRoboticsPayloadIoCmd(data []byte) (DeepRoboticsPayloadIoCmd, bool) {
    var r DeepRoboticsPayloadIoCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != DeepRoboticsPayloadIoCmdMagic { return r, false }
    r.PayloadRailBit = wrosReadI32Le(data, 4)
    r.LidarPowerBit = wrosReadI32Le(data, 8)
    r.HeadlightPct = wrosReadI32Le(data, 12)
    r.GaitStepHeightMm = wrosReadI32Le(data, 16)
    r.AuxPortIdx = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const DeepRoboticsStateTelemetryMagic int32 = 1464993540
type DeepRoboticsStateTelemetry struct {
    RobotModeCode int32
    ImuRollMrad int32
    FootContactMask int32
    BattVoltageMv int32
    JointTempMc int32
}
func SampleDeepRoboticsStateTelemetry() DeepRoboticsStateTelemetry {
    return DeepRoboticsStateTelemetry{ RobotModeCode: 2, ImuRollMrad: 8, FootContactMask: 10, BattVoltageMv: 49500, JointTempMc: 43000 }
}
func (r DeepRoboticsStateTelemetry) Validate() bool {
    if r.RobotModeCode < 0 || r.RobotModeCode > 6 { return false }
    if r.ImuRollMrad < -1570 || r.ImuRollMrad > 1570 { return false }
    if r.FootContactMask < 0 || r.FootContactMask > 15 { return false }
    if r.BattVoltageMv < 36000 || r.BattVoltageMv > 58800 { return false }
    if r.JointTempMc < -10000 || r.JointTempMc > 95000 { return false }
    return true
}
func (r DeepRoboticsStateTelemetry) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, DeepRoboticsStateTelemetryMagic)
    wrosWriteI32Le(out, 4, r.RobotModeCode)
    wrosWriteI32Le(out, 8, r.ImuRollMrad)
    wrosWriteI32Le(out, 12, r.FootContactMask)
    wrosWriteI32Le(out, 16, r.BattVoltageMv)
    wrosWriteI32Le(out, 20, r.JointTempMc)
    return 24
}
func DecodeDeepRoboticsStateTelemetry(data []byte) (DeepRoboticsStateTelemetry, bool) {
    var r DeepRoboticsStateTelemetry
    if len(data) != 24 || wrosReadI32Le(data, 0) != DeepRoboticsStateTelemetryMagic { return r, false }
    r.RobotModeCode = wrosReadI32Le(data, 4)
    r.ImuRollMrad = wrosReadI32Le(data, 8)
    r.FootContactMask = wrosReadI32Le(data, 12)
    r.BattVoltageMv = wrosReadI32Le(data, 16)
    r.JointTempMc = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

type DeepRoboticsGaitModeClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewDeepRoboticsGaitModeClient(c RobotClient) *DeepRoboticsGaitModeClient {
    return &DeepRoboticsGaitModeClient{Client: c, NextSeq: 1}
}
func (s *DeepRoboticsGaitModeClient) SetLocomotionGait(cmd DeepRoboticsGaitModeCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type DeepRoboticsJointTorqueClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewDeepRoboticsJointTorqueClient(c RobotClient) *DeepRoboticsJointTorqueClient {
    return &DeepRoboticsJointTorqueClient{Client: c, NextSeq: 1}
}
func (s *DeepRoboticsJointTorqueClient) SendLegJointCommand(cmd DeepRoboticsJointTorqueCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type DeepRoboticsPayloadIoClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewDeepRoboticsPayloadIoClient(c RobotClient) *DeepRoboticsPayloadIoClient {
    return &DeepRoboticsPayloadIoClient{Client: c, NextSeq: 1}
}
func (s *DeepRoboticsPayloadIoClient) ConfigurePayloadRails(cmd DeepRoboticsPayloadIoCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type DeepRoboticsStateTelemetryClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewDeepRoboticsStateTelemetryClient(c RobotClient) *DeepRoboticsStateTelemetryClient {
    return &DeepRoboticsStateTelemetryClient{Client: c, NextSeq: 1}
}
func (s *DeepRoboticsStateTelemetryClient) DecodeImuAndContact(cmd DeepRoboticsStateTelemetry, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitFeedbackSeq(seq, wire[:], dst)
}

var nativeMethodChunks = []string{
    ",Sender::SendCmd,Sender::RobotCtl,Sender::AllJointBackZero,Receiver::GetRobotData,Receiver::GetImuData,Receiver::GetJointData,ParseCommand::SetGait,ParseCommand::SendMove,ParseCommand::StandUp,ParseCommand::LieDown,ParseCommand::TriggerDamping,ParseCommand::SetPayloadPower,ParseCommand::YawTurn,ParseCommand::RollPitch,Receiver::GetBatteryData,Receiver::GetFaultEvents,",
}
var nativeGroupChunks = []string{
    ",drdds,dr_sdk,",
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
    MujocoModel             = "Lite3.xml"
    MujocoJoint             = "FL_HipX_joint"
    MujocoActuator          = "FL_HipX_joint_ctrl"
    MujocoActuation         = "actuator"
    MujocoNq                = 19
    MujocoNv                = 18
    MujocoNu                = 12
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
