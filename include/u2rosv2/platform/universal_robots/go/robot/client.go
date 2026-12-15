//go:build wasm

package robot

import (
    "math"
    "strings"
    "unsafe"
    "github.com/UlteSoft/uwvm2-ros-sdk-v2/universal_robots/observation"
)

const (
    ExtensionModule  = "uwvm_ros_v2.platform_extension.universal_robots.v1"
    DefaultVersion   = uint32(459520)
    DefaultProfileID = uint32(3501097133)
    HasProfile       = true
    HasRT            = false
    BigEndianCDRFlag = uint64(1) << 32
    RMWBufferFlag    = uint64(1) << 33
    ProfileCount          = 1
    WireTypeCount         = 3
    OfficialRecordCount   = 96
    OfficialConstantCount = 114
    RouteCount            = 3
    RouteSampleCount      = 3
    FeedbackRouteCount    = 1
    CommandRouteCount     = 2
    RtOpCount             = 0
    NativeMethodCount     = 16
    PROFILEURROS2730 = uint32(3501097133)
    WIRETYPEURDASHBOARDMSGSSAFETYSTATUS = uint32(1)
    WIRETYPEURDASHBOARDMSGSROBOTMODE = uint32(2)
    WIRETYPEURDASHBOARDMSGSPROGRAMSTATE = uint32(3)
    CONSTURDASHBOARDMSGSMSGOPERATIONALMODEMANUAL = "MANUAL"
    CONSTURDASHBOARDMSGSMSGOPERATIONALMODEAUTOMATIC = "AUTOMATIC"
    CONSTURDASHBOARDMSGSMSGPROGRAMINFORMATIONPROGRAMSTATEDRAFT = "DRAFT"
    CONSTURDASHBOARDMSGSMSGPROGRAMINFORMATIONPROGRAMSTATEFINAL = "FINAL"
    CONSTURDASHBOARDMSGSMSGPROGRAMSTATESTOPPED = "STOPPED"
    CONSTURDASHBOARDMSGSMSGPROGRAMSTATEPLAYING = "PLAYING"
    CONSTURDASHBOARDMSGSMSGPROGRAMSTATEPAUSED = "PAUSED"
    CONSTURDASHBOARDMSGSMSGROBOTMODENOCONTROLLER = int32(-1)
    CONSTURDASHBOARDMSGSMSGROBOTMODEDISCONNECTED = int32(0)
    CONSTURDASHBOARDMSGSMSGROBOTMODECONFIRMSAFETY = int32(1)
    CONSTURDASHBOARDMSGSMSGROBOTMODEBOOTING = int32(2)
    CONSTURDASHBOARDMSGSMSGROBOTMODEPOWEROFF = int32(3)
    CONSTURDASHBOARDMSGSMSGROBOTMODEPOWERON = int32(4)
    CONSTURDASHBOARDMSGSMSGROBOTMODEIDLE = int32(5)
    CONSTURDASHBOARDMSGSMSGROBOTMODEBACKDRIVE = int32(6)
    CONSTURDASHBOARDMSGSMSGROBOTMODERUNNING = int32(7)
    CONSTURDASHBOARDMSGSMSGROBOTMODEUPDATINGFIRMWARE = int32(8)
    CONSTURDASHBOARDMSGSMSGSAFETYMODENORMAL = int32(1)
    CONSTURDASHBOARDMSGSMSGSAFETYMODEREDUCED = int32(2)
    CONSTURDASHBOARDMSGSMSGSAFETYMODEPROTECTIVESTOP = int32(3)
    CONSTURDASHBOARDMSGSMSGSAFETYMODERECOVERY = int32(4)
    CONSTURDASHBOARDMSGSMSGSAFETYMODESAFEGUARDSTOP = int32(5)
    CONSTURDASHBOARDMSGSMSGSAFETYMODESYSTEMEMERGENCYSTOP = int32(6)
    CONSTURDASHBOARDMSGSMSGSAFETYMODEROBOTEMERGENCYSTOP = int32(7)
    CONSTURDASHBOARDMSGSMSGSAFETYMODEVIOLATION = int32(8)
    CONSTURDASHBOARDMSGSMSGSAFETYMODEFAULT = int32(9)
    CONSTURDASHBOARDMSGSMSGSAFETYMODEVALIDATEJOINTID = int32(10)
    CONSTURDASHBOARDMSGSMSGSAFETYMODEUNDEFINEDSAFETYMODE = int32(11)
    CONSTURDASHBOARDMSGSMSGSAFETYMODEAUTOMATICMODESAFEGUARDSTOP = int32(12)
    CONSTURDASHBOARDMSGSMSGSAFETYMODESYSTEMTHREEPOSITIONENABLINGSTOP = int32(13)
    CONSTURDASHBOARDMSGSMSGSAFETYSTATUSNORMAL = int32(1)
    CONSTURDASHBOARDMSGSMSGSAFETYSTATUSREDUCED = int32(2)
    CONSTURDASHBOARDMSGSMSGSAFETYSTATUSPROTECTIVESTOP = int32(3)
    CONSTURDASHBOARDMSGSMSGSAFETYSTATUSRECOVERY = int32(4)
    CONSTURDASHBOARDMSGSMSGSAFETYSTATUSSAFEGUARDSTOP = int32(5)
    CONSTURDASHBOARDMSGSMSGSAFETYSTATUSSYSTEMEMERGENCYSTOP = int32(6)
    CONSTURDASHBOARDMSGSMSGSAFETYSTATUSROBOTEMERGENCYSTOP = int32(7)
    CONSTURDASHBOARDMSGSMSGSAFETYSTATUSVIOLATION = int32(8)
    CONSTURDASHBOARDMSGSMSGSAFETYSTATUSFAULT = int32(9)
    CONSTURDASHBOARDMSGSMSGSAFETYSTATUSVALIDATEJOINTID = int32(10)
    CONSTURDASHBOARDMSGSMSGSAFETYSTATUSUNDEFINEDSAFETYMODE = int32(11)
    CONSTURDASHBOARDMSGSMSGSAFETYSTATUSAUTOMATICMODESAFEGUARDSTOP = int32(12)
    CONSTURDASHBOARDMSGSMSGSAFETYSTATUSSYSTEMTHREEPOSITIONENABLINGSTOP = int32(13)
    CONSTURDASHBOARDMSGSMSGSAFETYSTATUSTPTHREEPOSITIONENABLINGSTOP = int32(14)
    CONSTURDASHBOARDMSGSMSGSAFETYSTATUSIMMIEMERGENCYSTOP = int32(15)
    CONSTURDASHBOARDMSGSMSGSAFETYSTATUSIMMISAFEGUARDSTOP = int32(16)
    CONSTURDASHBOARDMSGSMSGSAFETYSTATUSPROFISAFEWAITINGFORPARAMETERS = int32(17)
    CONSTURDASHBOARDMSGSMSGSAFETYSTATUSPROFISAFEAUTOMATICMODESAFEGUARDSTOP = int32(18)
    CONSTURDASHBOARDMSGSMSGSAFETYSTATUSPROFISAFESAFEGUARDSTOP = int32(19)
    CONSTURDASHBOARDMSGSMSGSAFETYSTATUSPROFISAFEEMERGENCYSTOP = int32(20)
    CONSTURDASHBOARDMSGSMSGSAFETYSTATUSSAFETYAPISAFEGUARDSTOP = int32(22)
    CONSTURDASHBOARDMSGSMSGSAFETYSTATUSIOPLANESTOP = int32(23)
    CONSTURDASHBOARDMSGSMSGUSERROLEPROGRAMMER = "PROGRAMMER"
    CONSTURDASHBOARDMSGSMSGUSERROLEOPERATOR = "OPERATOR"
    CONSTURDASHBOARDMSGSMSGUSERROLENONE = "NONE"
    CONSTURDASHBOARDMSGSMSGUSERROLELOCKED = "LOCKED"
    CONSTURDASHBOARDMSGSMSGUSERROLERESTRICTED = "RESTRICTED"
    CONSTURDASHBOARDMSGSSRVGENERATEFLIGHTREPORTREQUESTCONTROLLER = "controller"
    CONSTURDASHBOARDMSGSSRVGENERATEFLIGHTREPORTREQUESTSOFTWARE = "software"
    CONSTURDASHBOARDMSGSSRVGENERATEFLIGHTREPORTREQUESTSYSTEM = "system"
    CONSTURMSGSMSGANALOGCURRENT = int32(0)
    CONSTURMSGSMSGANALOGVOLTAGE = int32(1)
    CONSTURMSGSMSGTOOLDATAMSGANALOGINPUTRANGECURRENT = int32(0)
    CONSTURMSGSMSGTOOLDATAMSGANALOGINPUTRANGEVOLTAGE = int32(1)
    CONSTURMSGSMSGTOOLDATAMSGTOOLBOOTLOADERMODE = int32(249)
    CONSTURMSGSMSGTOOLDATAMSGTOOLRUNNINGMODE = int32(253)
    CONSTURMSGSMSGTOOLDATAMSGTOOLIDLEMODE = int32(255)
    CONSTURMSGSSRVSETFORCEMODEREQUESTTCPTOORIGIN = int32(1)
    CONSTURMSGSSRVSETFORCEMODEREQUESTNOTRANSFORM = int32(2)
    CONSTURMSGSSRVSETFORCEMODEREQUESTTCPVELOCITYTOXY = int32(3)
    CONSTURMSGSSRVSETIOREQUESTPINAOUT0 = int32(0)
    CONSTURMSGSSRVSETIOREQUESTPINAOUT1 = int32(1)
    CONSTURMSGSSRVSETIOREQUESTPINDOUT0 = int32(0)
    CONSTURMSGSSRVSETIOREQUESTPINDOUT1 = int32(1)
    CONSTURMSGSSRVSETIOREQUESTPINDOUT2 = int32(2)
    CONSTURMSGSSRVSETIOREQUESTPINDOUT3 = int32(3)
    CONSTURMSGSSRVSETIOREQUESTPINDOUT4 = int32(4)
    CONSTURMSGSSRVSETIOREQUESTPINDOUT5 = int32(5)
    CONSTURMSGSSRVSETIOREQUESTPINDOUT6 = int32(6)
    CONSTURMSGSSRVSETIOREQUESTPINDOUT7 = int32(7)
    CONSTURMSGSSRVSETIOREQUESTPINCONFOUT0 = int32(8)
    CONSTURMSGSSRVSETIOREQUESTPINCONFOUT1 = int32(9)
    CONSTURMSGSSRVSETIOREQUESTPINCONFOUT2 = int32(10)
    CONSTURMSGSSRVSETIOREQUESTPINCONFOUT3 = int32(11)
    CONSTURMSGSSRVSETIOREQUESTPINCONFOUT4 = int32(12)
    CONSTURMSGSSRVSETIOREQUESTPINCONFOUT5 = int32(13)
    CONSTURMSGSSRVSETIOREQUESTPINCONFOUT6 = int32(14)
    CONSTURMSGSSRVSETIOREQUESTPINCONFOUT7 = int32(15)
    CONSTURMSGSSRVSETIOREQUESTPINTOOLDOUT0 = int32(16)
    CONSTURMSGSSRVSETIOREQUESTPINTOOLDOUT1 = int32(17)
    CONSTURMSGSSRVSETIOREQUESTPINTOOLT1DOUT0 = int32(18)
    CONSTURMSGSSRVSETIOREQUESTPINTOOLT1DOUT1 = int32(19)
    CONSTURMSGSSRVSETIOREQUESTPINTOOLT1DOUT2 = int32(20)
    CONSTURMSGSSRVSETIOREQUESTPINTOOLT1DOUT3 = int32(21)
    CONSTURMSGSSRVSETIOREQUESTFUNSETDIGITALOUT = int32(1)
    CONSTURMSGSSRVSETIOREQUESTFUNSETFLAG = int32(2)
    CONSTURMSGSSRVSETIOREQUESTFUNSETANALOGOUT = int32(3)
    CONSTURMSGSSRVSETIOREQUESTFUNSETTOOLVOLTAGE = int32(4)
    CONSTURMSGSSRVSETIOREQUESTFUNSETTOOLVOLTAGET2 = int32(5)
    CONSTURMSGSSRVSETIOREQUESTSTATEOFF = int32(0)
    CONSTURMSGSSRVSETIOREQUESTSTATEON = int32(1)
    CONSTURMSGSSRVSETIOREQUESTSTATETOOLVOLTAGE0V = int32(0)
    CONSTURMSGSSRVSETIOREQUESTSTATETOOLVOLTAGE12V = int32(12)
    CONSTURMSGSSRVSETIOREQUESTSTATETOOLVOLTAGE24V = int32(24)
    CONSTURMSGSSRVSETIOREQUESTSTATETOOLVOLTAGE48V = int32(48)
    CONSTURMSGSACTIONFOLLOWJOINTTRAJECTORYUNTILGOALTOOLCONTACT = int32(0)
    CONSTURMSGSACTIONFOLLOWJOINTTRAJECTORYUNTILRESULTSUCCESSFUL = int32(0)
    CONSTURMSGSACTIONFOLLOWJOINTTRAJECTORYUNTILRESULTINVALIDGOAL = int32(-1)
    CONSTURMSGSACTIONFOLLOWJOINTTRAJECTORYUNTILRESULTINVALIDJOINTS = int32(-2)
    CONSTURMSGSACTIONFOLLOWJOINTTRAJECTORYUNTILRESULTOLDHEADERTIMESTAMP = int32(-3)
    CONSTURMSGSACTIONFOLLOWJOINTTRAJECTORYUNTILRESULTPATHTOLERANCEVIOLATED = int32(-4)
    CONSTURMSGSACTIONFOLLOWJOINTTRAJECTORYUNTILRESULTGOALTOLERANCEVIOLATED = int32(-5)
    CONSTURMSGSACTIONFOLLOWJOINTTRAJECTORYUNTILRESULTTRIGGERED = int32(0)
    CONSTURMSGSACTIONFOLLOWJOINTTRAJECTORYUNTILRESULTNOTTRIGGERED = int32(1)
)

var sampleFrameBytes = []byte{0x00, 0x01, 0x00, 0x00, 0x03}

func SampleFrame() []byte {
    cp := make([]byte, len(sampleFrameBytes))
    copy(cp, sampleFrameBytes)
    return cp
}

type ObservationRecord struct {
    wire []byte
    positions [1]int
    Status int8
}

func SampleObservation() ObservationRecord {
    return ObservationRecord{
        Status: int8(3),
    }
}

var sampleObsReqs = [][2]int{{0, 0}}

func DecodeObservation(data []byte) (ObservationRecord, bool) {
    var rec ObservationRecord
    var bits [1]uint64
    data = append([]byte(nil), data...)
    if !observation.ProjectBatchAt(data, 1, sampleObsReqs, bits[:], rec.positions[:]) { return rec, false }
    rec.wire = data
    rec.Status = int8(bits[0])
    return rec, true
}

func (rec ObservationRecord) Encode(out []byte) (int, bool) {
    wire := rec.wire
    if wire == nil { wire = sampleFrameBytes }
    if len(out) < len(wire) { return 0, false }
    copy(out, wire)
    at0 := 4
    if rec.wire != nil { at0 = rec.positions[0] }
    out[at0] = byte(rec.Status)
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
    ",ur_dashboard_msgs/msg/OperationalMode,ur_dashboard_msgs/msg/ProgramInformation,ur_dashboard_msgs/msg/ProgramState,ur_dashboard_msgs/msg/RobotMode,ur_dashboard_msgs/msg/SafetyMode,ur_dashboard_msgs/msg/SafetyStatus,ur_dashboard_msgs/msg/UserRole,ur_dashboard_msgs/msg/VersionInformation,ur_dashboard_msgs/srv/AddToLog_Request,ur_dashboard_msgs/srv/AddToLog_Response,ur_dashboard_msgs/srv/DownloadProgram_Request,ur_dashboard_msgs/srv/DownloadProgram_Response,ur_dashboard_msgs/srv/DownloadSupportFile_Request,ur_dashboard_msgs/srv/DownloadSupportFile_Response,ur_dashboard_msgs/srv/GenerateFlightReport_Request,ur_dashboard_msgs/srv/GenerateFlightReport_Response,ur_dashboard_msgs/srv/GenerateSupportFile_Request,ur_dashboard_msgs/srv/GenerateSupportFile_Response,ur_dashboard_msgs/srv/GetLoadedProgram_Request,ur_dashboard_msgs/srv/GetLoadedProgram_Response,ur_dashboard_msgs/srv/GetOperationalMode_Request,ur_dashboard_msgs/srv/GetOperationalMode_Response,ur_dashboard_msgs/srv/GetPolyScopeVersion_Request,ur_dashboard_msgs/srv/GetPolyScopeVersion_Response,ur_dashboard_msgs/srv/GetProgramState_Request,ur_dashboard_msgs/srv/GetProgramState_Response,ur_dashboard_msgs/srv/GetPrograms_Request,ur_dashboard_msgs/srv/GetPrograms_Response,ur_dashboard_msgs/srv/GetRobotMode_Request,ur_dashboard_msgs/srv/GetRobotMode_Response,ur_dashboard_msgs/srv/GetRobotModel_Request,ur_dashboard_msgs/srv/GetRobotModel_Response,ur_dashboard_msgs/srv/GetSafetyMode_Request,ur_dashboard_msgs/srv/GetSafetyMode_Response,ur_dashboard_msgs/srv/GetSafetyStatus_Request,ur_dashboard_msgs/srv/GetSafetyStatus_Response,ur_dashboard_msgs/srv/GetSerialNumber_Request,ur_dashboard_msgs/srv/GetSerialNumber_Response,ur_dashboard_msgs/srv/GetUserRole_Request,ur_dashboard_msgs/srv/GetUserRole_Response,",
    ",ur_dashboard_msgs/srv/IsInRemoteControl_Request,ur_dashboard_msgs/srv/IsInRemoteControl_Response,ur_dashboard_msgs/srv/IsProgramRunning_Request,ur_dashboard_msgs/srv/IsProgramRunning_Response,ur_dashboard_msgs/srv/IsProgramSaved_Request,ur_dashboard_msgs/srv/IsProgramSaved_Response,ur_dashboard_msgs/srv/Load_Request,ur_dashboard_msgs/srv/Load_Response,ur_dashboard_msgs/srv/Popup_Request,ur_dashboard_msgs/srv/Popup_Response,ur_dashboard_msgs/srv/RawRequest_Request,ur_dashboard_msgs/srv/RawRequest_Response,ur_dashboard_msgs/srv/SetOperationalMode_Request,ur_dashboard_msgs/srv/SetOperationalMode_Response,ur_dashboard_msgs/srv/SetUserRole_Request,ur_dashboard_msgs/srv/SetUserRole_Response,ur_dashboard_msgs/srv/UploadProgram_Request,ur_dashboard_msgs/srv/UploadProgram_Response,ur_dashboard_msgs/action/SetMode_Goal,ur_dashboard_msgs/action/SetMode_Result,ur_dashboard_msgs/action/SetMode_Feedback,ur_msgs/msg/Analog,ur_msgs/msg/Digital,ur_msgs/msg/FrictionModelParameters,ur_msgs/msg/IOStates,ur_msgs/msg/MasterboardDataMsg,ur_msgs/msg/RobotModeDataMsg,ur_msgs/msg/RobotStateRTMsg,ur_msgs/msg/ToolDataMsg,ur_msgs/msg/ToolDataT1Msg,ur_msgs/msg/ToolDataT2Msg,ur_msgs/srv/GetRobotSoftwareVersion_Request,ur_msgs/srv/GetRobotSoftwareVersion_Response,ur_msgs/srv/SetAnalogOutput_Request,ur_msgs/srv/SetAnalogOutput_Response,ur_msgs/srv/SetForceMode_Request,ur_msgs/srv/SetForceMode_Response,ur_msgs/srv/SetFrictionModelParameters_Request,ur_msgs/srv/SetFrictionModelParameters_Response,ur_msgs/srv/SetGravity_Request,ur_msgs/srv/SetGravity_Response,ur_msgs/srv/SetIO_Request,ur_msgs/srv/SetIO_Response,ur_msgs/srv/SetPayload_Request,ur_msgs/srv/SetPayload_Response,ur_msgs/srv/SetSpeedSliderFraction_Request,ur_msgs/srv/SetSpeedSliderFraction_Response,",
    ",ur_msgs/action/FollowJointTrajectoryUntil_Goal,ur_msgs/action/FollowJointTrajectoryUntil_Result,ur_msgs/action/FollowJointTrajectoryUntil_Feedback,ur_msgs/action/SendScript_Goal,ur_msgs/action/SendScript_Result,ur_msgs/action/SendScript_Feedback,ur_msgs/action/ToolContact_Goal,ur_msgs/action/ToolContact_Result,ur_msgs/action/ToolContact_Feedback,",
}
var routeChunks = []string{
    ",/universal_robots/read,/universal_robots/call,/universal_robots/publish,",
}
var feedbackRouteChunks = []string{
    ",/universal_robots/read,",
}
var commandRouteChunks = []string{
    ",/universal_robots/call,/universal_robots/publish,",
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
const DomainControlHz = 500
const (
    UR_MODE_POWER_OFF int32 = 3
    UR_MODE_IDLE int32 = 5
    UR_MODE_RUNNING int32 = 7
    UR_SAFETY_NORMAL int32 = 1
    UR_SAFETY_PROTECTIVE_STOP int32 = 3
    UR_PROG_STOPPED int32 = 0
    UR_PROG_PLAYING int32 = 1
    UR_TOOL_VOLTAGE_24V int32 = 24
)

func wrosReadI32Le(b []byte, off int) int32 {
    u := uint32(b[off]) | (uint32(b[off+1]) << 8) | (uint32(b[off+2]) << 16) | (uint32(b[off+3]) << 24)
    return int32(u)
}
func wrosWriteI32Le(b []byte, off int, v int32) {
    u := uint32(v)
    b[off] = byte(u); b[off+1] = byte(u >> 8); b[off+2] = byte(u >> 16); b[off+3] = byte(u >> 24)
}

const UrDashboardModeCmdMagic int32 = 1465000449
type UrDashboardModeCmd struct {
    DashboardOpCode int32
    RobotModeTarget int32
    SafetyResetBit int32
    ProgramSlotId int32
    SpeedSliderPct int32
}
func SampleUrDashboardModeCmd() UrDashboardModeCmd {
    return UrDashboardModeCmd{ DashboardOpCode: 1, RobotModeTarget: 7, SafetyResetBit: 1, ProgramSlotId: 12, SpeedSliderPct: 80 }
}
func (r UrDashboardModeCmd) Validate() bool {
    if r.DashboardOpCode < 0 || r.DashboardOpCode > 8 { return false }
    if r.RobotModeTarget < 0 || r.RobotModeTarget > 8 { return false }
    if r.SafetyResetBit < 0 || r.SafetyResetBit > 1 { return false }
    if r.ProgramSlotId < 0 || r.ProgramSlotId > 1024 { return false }
    if r.SpeedSliderPct < 1 || r.SpeedSliderPct > 100 { return false }
    return true
}
func (r UrDashboardModeCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, UrDashboardModeCmdMagic)
    wrosWriteI32Le(out, 4, r.DashboardOpCode)
    wrosWriteI32Le(out, 8, r.RobotModeTarget)
    wrosWriteI32Le(out, 12, r.SafetyResetBit)
    wrosWriteI32Le(out, 16, r.ProgramSlotId)
    wrosWriteI32Le(out, 20, r.SpeedSliderPct)
    return 24
}
func DecodeUrDashboardModeCmd(data []byte) (UrDashboardModeCmd, bool) {
    var r UrDashboardModeCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != UrDashboardModeCmdMagic { return r, false }
    r.DashboardOpCode = wrosReadI32Le(data, 4)
    r.RobotModeTarget = wrosReadI32Le(data, 8)
    r.SafetyResetBit = wrosReadI32Le(data, 12)
    r.ProgramSlotId = wrosReadI32Le(data, 16)
    r.SpeedSliderPct = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const UrRtdeServoJCmdMagic int32 = 1465000450
type UrRtdeServoJCmd struct {
    AxisIndex int32
    QDesMrad int32
    DqDesMradS int32
    LookaheadMs int32
    GainP int32
}
func SampleUrRtdeServoJCmd() UrRtdeServoJCmd {
    return UrRtdeServoJCmd{ AxisIndex: 2, QDesMrad: 1570, DqDesMradS: 900, LookaheadMs: 100, GainP: 300 }
}
func (r UrRtdeServoJCmd) Validate() bool {
    if r.AxisIndex < 0 || r.AxisIndex > 5 { return false }
    if r.QDesMrad < -6283 || r.QDesMrad > 6283 { return false }
    if r.DqDesMradS < -3300 || r.DqDesMradS > 3300 { return false }
    if r.LookaheadMs < 30 || r.LookaheadMs > 200 { return false }
    if r.GainP < 100 || r.GainP > 2000 { return false }
    return true
}
func (r UrRtdeServoJCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, UrRtdeServoJCmdMagic)
    wrosWriteI32Le(out, 4, r.AxisIndex)
    wrosWriteI32Le(out, 8, r.QDesMrad)
    wrosWriteI32Le(out, 12, r.DqDesMradS)
    wrosWriteI32Le(out, 16, r.LookaheadMs)
    wrosWriteI32Le(out, 20, r.GainP)
    return 24
}
func DecodeUrRtdeServoJCmd(data []byte) (UrRtdeServoJCmd, bool) {
    var r UrRtdeServoJCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != UrRtdeServoJCmdMagic { return r, false }
    r.AxisIndex = wrosReadI32Le(data, 4)
    r.QDesMrad = wrosReadI32Le(data, 8)
    r.DqDesMradS = wrosReadI32Le(data, 12)
    r.LookaheadMs = wrosReadI32Le(data, 16)
    r.GainP = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const UrToolIoPayloadCmdMagic int32 = 1465000451
type UrToolIoPayloadCmd struct {
    ToolVoltageV int32
    DoutPinIdx int32
    DoutLevelBit int32
    PayloadMassG int32
    AoutPermille int32
}
func SampleUrToolIoPayloadCmd() UrToolIoPayloadCmd {
    return UrToolIoPayloadCmd{ ToolVoltageV: 24, DoutPinIdx: 2, DoutLevelBit: 1, PayloadMassG: 1250, AoutPermille: 500 }
}
func (r UrToolIoPayloadCmd) Validate() bool {
    if r.ToolVoltageV < 0 || r.ToolVoltageV > 24 { return false }
    if r.DoutPinIdx < 0 || r.DoutPinIdx > 17 { return false }
    if r.DoutLevelBit < 0 || r.DoutLevelBit > 1 { return false }
    if r.PayloadMassG < 0 || r.PayloadMassG > 20000 { return false }
    if r.AoutPermille < 0 || r.AoutPermille > 1000 { return false }
    return true
}
func (r UrToolIoPayloadCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, UrToolIoPayloadCmdMagic)
    wrosWriteI32Le(out, 4, r.ToolVoltageV)
    wrosWriteI32Le(out, 8, r.DoutPinIdx)
    wrosWriteI32Le(out, 12, r.DoutLevelBit)
    wrosWriteI32Le(out, 16, r.PayloadMassG)
    wrosWriteI32Le(out, 20, r.AoutPermille)
    return 24
}
func DecodeUrToolIoPayloadCmd(data []byte) (UrToolIoPayloadCmd, bool) {
    var r UrToolIoPayloadCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != UrToolIoPayloadCmdMagic { return r, false }
    r.ToolVoltageV = wrosReadI32Le(data, 4)
    r.DoutPinIdx = wrosReadI32Le(data, 8)
    r.DoutLevelBit = wrosReadI32Le(data, 12)
    r.PayloadMassG = wrosReadI32Le(data, 16)
    r.AoutPermille = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const UrRtdeReceiveTelemetryMagic int32 = 1465000452
type UrRtdeReceiveTelemetry struct {
    RobotModeCode int32
    SafetyModeCode int32
    ProgramRunning int32
    ActualQMrad int32
    SpeedScalingPct int32
}
func SampleUrRtdeReceiveTelemetry() UrRtdeReceiveTelemetry {
    return UrRtdeReceiveTelemetry{ RobotModeCode: 7, SafetyModeCode: 1, ProgramRunning: 1, ActualQMrad: 1569, SpeedScalingPct: 80 }
}
func (r UrRtdeReceiveTelemetry) Validate() bool {
    if r.RobotModeCode < 0 || r.RobotModeCode > 8 { return false }
    if r.SafetyModeCode < 1 || r.SafetyModeCode > 11 { return false }
    if r.ProgramRunning < 0 || r.ProgramRunning > 1 { return false }
    if r.ActualQMrad < -6283 || r.ActualQMrad > 6283 { return false }
    if r.SpeedScalingPct < 0 || r.SpeedScalingPct > 100 { return false }
    return true
}
func (r UrRtdeReceiveTelemetry) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, UrRtdeReceiveTelemetryMagic)
    wrosWriteI32Le(out, 4, r.RobotModeCode)
    wrosWriteI32Le(out, 8, r.SafetyModeCode)
    wrosWriteI32Le(out, 12, r.ProgramRunning)
    wrosWriteI32Le(out, 16, r.ActualQMrad)
    wrosWriteI32Le(out, 20, r.SpeedScalingPct)
    return 24
}
func DecodeUrRtdeReceiveTelemetry(data []byte) (UrRtdeReceiveTelemetry, bool) {
    var r UrRtdeReceiveTelemetry
    if len(data) != 24 || wrosReadI32Le(data, 0) != UrRtdeReceiveTelemetryMagic { return r, false }
    r.RobotModeCode = wrosReadI32Le(data, 4)
    r.SafetyModeCode = wrosReadI32Le(data, 8)
    r.ProgramRunning = wrosReadI32Le(data, 12)
    r.ActualQMrad = wrosReadI32Le(data, 16)
    r.SpeedScalingPct = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

type UrDashboardClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewUrDashboardClient(c RobotClient) *UrDashboardClient {
    return &UrDashboardClient{Client: c, NextSeq: 1}
}
func (s *UrDashboardClient) PowerOnAndReleaseBrakes(cmd UrDashboardModeCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type UrRtdeControlClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewUrRtdeControlClient(c RobotClient) *UrRtdeControlClient {
    return &UrRtdeControlClient{Client: c, NextSeq: 1}
}
func (s *UrRtdeControlClient) SendRtdeServoJ(cmd UrRtdeServoJCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type UrToolIoClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewUrToolIoClient(c RobotClient) *UrToolIoClient {
    return &UrToolIoClient{Client: c, NextSeq: 1}
}
func (s *UrToolIoClient) SetToolVoltageAndPayload(cmd UrToolIoPayloadCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type UrRtdeReceiveClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewUrRtdeReceiveClient(c RobotClient) *UrRtdeReceiveClient {
    return &UrRtdeReceiveClient{Client: c, NextSeq: 1}
}
func (s *UrRtdeReceiveClient) ReadRtdeAndSafetyStatus(cmd UrRtdeReceiveTelemetry, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitFeedbackSeq(seq, wire[:], dst)
}

var nativeMethodChunks = []string{
    ",RTDEControlInterface::moveJ,RTDEControlInterface::moveL,RTDEControlInterface::servoJ,RTDEControlInterface::speedJ,RTDEControlInterface::stopJ,RTDEControlInterface::setPayload,RTDEControlInterface::zeroFtSensor,RTDEReceiveInterface::getActualQ,RTDEReceiveInterface::getRobotMode,RTDEReceiveInterface::getSafetyMode,DashboardClient::powerOn,DashboardClient::brakeRelease,DashboardClient::play,DashboardClient::stop,DashboardClient::unlockProtectiveStop,RTDEIOInterface::setStandardDigitalOut,",
}
var nativeGroupChunks = []string{
    ",ur_dashboard_msgs,ur_msgs,",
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
    MujocoJoint             = "shoulder_pan_joint"
    MujocoActuator          = "shoulder_pan"
    MujocoActuation         = "actuator"
    MujocoNq                = 6
    MujocoNv                = 6
    MujocoNu                = 6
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
