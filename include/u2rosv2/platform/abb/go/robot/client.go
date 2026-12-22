//go:build wasm

package robot

import (
    "math"
    "strings"
    "unsafe"
    "github.com/UlteSoft/uwvm2-ros-sdk-v2/abb/observation"
)

const (
    ExtensionModule  = "uwvm_ros_v2.platform_extension.abb.v1"
    DefaultVersion   = uint32(1280)
    DefaultProfileID = uint32(66756009)
    HasProfile       = true
    HasRT            = false
    BigEndianCDRFlag = uint64(1) << 32
    RMWBufferFlag    = uint64(1) << 33
    ProfileCount          = 2
    WireTypeCount         = 3
    OfficialRecordCount   = 139
    OfficialConstantCount = 127
    RouteCount            = 6
    RouteSampleCount      = 6
    FeedbackRouteCount    = 2
    CommandRouteCount     = 4
    RtOpCount             = 0
    NativeMethodCount     = 286
    PROFILEABBROBOTDRIVER050 = uint32(66756009)
    PROFILEABBROS2100 = uint32(1147717684)
    WIRETYPEABBRAPIDMSGSPOS = uint32(1)
    WIRETYPEABBRAPIDMSGSORIENT = uint32(2)
    WIRETYPEABBRAPIDMSGSPOSE = uint32(3)
    CONSTABBEGMMSGSEGMCHANNELSTATEEGMUNDEFINED = int32(1)
    CONSTABBEGMMSGSEGMCHANNELSTATEEGMERROR = int32(2)
    CONSTABBEGMMSGSEGMCHANNELSTATEEGMSTOPPED = int32(3)
    CONSTABBEGMMSGSEGMCHANNELSTATEEGMRUNNING = int32(4)
    CONSTABBEGMMSGSEGMCHANNELSTATEMOTORSUNDEFINED = int32(1)
    CONSTABBEGMMSGSEGMCHANNELSTATEMOTORSON = int32(2)
    CONSTABBEGMMSGSEGMCHANNELSTATEMOTORSOFF = int32(3)
    CONSTABBEGMMSGSEGMCHANNELSTATERAPIDUNDEFINED = int32(1)
    CONSTABBEGMMSGSEGMCHANNELSTATERAPIDSTOPPED = int32(2)
    CONSTABBEGMMSGSEGMCHANNELSTATERAPIDRUNNING = int32(3)
    CONSTABBRAPIDSMADDINMSGSSTATEMACHINESTATESMSTATEUNKNOWN = int32(1)
    CONSTABBRAPIDSMADDINMSGSSTATEMACHINESTATESMSTATEIDLE = int32(2)
    CONSTABBRAPIDSMADDINMSGSSTATEMACHINESTATESMSTATEINITIALIZE = int32(3)
    CONSTABBRAPIDSMADDINMSGSSTATEMACHINESTATESMSTATERUNRAPIDROUTINE = int32(4)
    CONSTABBRAPIDSMADDINMSGSSTATEMACHINESTATESMSTATERUNEGMROUTINE = int32(5)
    CONSTABBRAPIDSMADDINMSGSSTATEMACHINESTATEEGMACTIONUNKNOWN = int32(1)
    CONSTABBRAPIDSMADDINMSGSSTATEMACHINESTATEEGMACTIONNONE = int32(2)
    CONSTABBRAPIDSMADDINMSGSSTATEMACHINESTATEEGMACTIONRUNJOINT = int32(3)
    CONSTABBRAPIDSMADDINMSGSSTATEMACHINESTATEEGMACTIONRUNPOSE = int32(4)
    CONSTABBRAPIDSMADDINMSGSSTATEMACHINESTATEEGMACTIONSTOP = int32(5)
    CONSTABBRAPIDSMADDINMSGSSTATEMACHINESTATEEGMACTIONSTARTSTREAM = int32(6)
    CONSTABBRAPIDSMADDINMSGSSTATEMACHINESTATEEGMACTIONSTOPSTREAM = int32(7)
    CONSTABBRAPIDSMADDINMSGSSETSGCOMMANDREQUESTSGCOMMANDUNKNOWN = int32(1)
    CONSTABBRAPIDSMADDINMSGSSETSGCOMMANDREQUESTSGCOMMANDNONE = int32(2)
    CONSTABBRAPIDSMADDINMSGSSETSGCOMMANDREQUESTSGCOMMANDINITIALIZE = int32(3)
    CONSTABBRAPIDSMADDINMSGSSETSGCOMMANDREQUESTSGCOMMANDCALIBRATE = int32(4)
    CONSTABBRAPIDSMADDINMSGSSETSGCOMMANDREQUESTSGCOMMANDMOVETO = int32(5)
    CONSTABBRAPIDSMADDINMSGSSETSGCOMMANDREQUESTSGCOMMANDGRIPIN = int32(6)
    CONSTABBRAPIDSMADDINMSGSSETSGCOMMANDREQUESTSGCOMMANDGRIPOUT = int32(7)
    CONSTABBRAPIDSMADDINMSGSSETSGCOMMANDREQUESTSGCOMMANDBLOWON1 = int32(8)
    CONSTABBRAPIDSMADDINMSGSSETSGCOMMANDREQUESTSGCOMMANDBLOWON2 = int32(9)
    CONSTABBRAPIDSMADDINMSGSSETSGCOMMANDREQUESTSGCOMMANDBLOWOFF1 = int32(10)
    CONSTABBRAPIDSMADDINMSGSSETSGCOMMANDREQUESTSGCOMMANDBLOWOFF2 = int32(11)
    CONSTABBRAPIDSMADDINMSGSSETSGCOMMANDREQUESTSGCOMMANDVACUUMON1 = int32(12)
    CONSTABBRAPIDSMADDINMSGSSETSGCOMMANDREQUESTSGCOMMANDVACUUMON2 = int32(13)
    CONSTABBRAPIDSMADDINMSGSSETSGCOMMANDREQUESTSGCOMMANDVACUUMOFF1 = int32(14)
    CONSTABBRAPIDSMADDINMSGSSETSGCOMMANDREQUESTSGCOMMANDVACUUMOFF2 = int32(15)
    CONSTABBROBOTMSGSRAPIDTASKSTATEEXECUTIONSTATEUNKNOWN = int32(1)
    CONSTABBROBOTMSGSRAPIDTASKSTATEEXECUTIONSTATEREADY = int32(2)
    CONSTABBROBOTMSGSRAPIDTASKSTATEEXECUTIONSTATESTOPPED = int32(3)
    CONSTABBROBOTMSGSRAPIDTASKSTATEEXECUTIONSTATESTARTED = int32(4)
    CONSTABBROBOTMSGSRAPIDTASKSTATEEXECUTIONSTATEUNINITIALIZED = int32(5)
    CONSTABBROBOTMSGSSERVICERESPONSESSUCCESS = ""
    CONSTABBROBOTMSGSSERVICERESPONSESRCSUCCESS = int32(1)
    CONSTABBROBOTMSGSSERVICERESPONSESFAILED = "Service failed (e.g. timeout or resource not found, see the DEBUG log for details)"
    CONSTABBROBOTMSGSSERVICERESPONSESRCFAILED = int32(2)
    CONSTABBROBOTMSGSSERVICERESPONSESSERVERISBUSY = "Server is busy"
    CONSTABBROBOTMSGSSERVICERESPONSESRCSERVERISBUSY = int32(1001)
    CONSTABBROBOTMSGSSERVICERESPONSESEMPTYFILENAME = "Filename is empty"
    CONSTABBROBOTMSGSSERVICERESPONSESRCEMPTYFILENAME = int32(2001)
    CONSTABBROBOTMSGSSERVICERESPONSESEMPTYSIGNALNAME = "Signal name is empty"
    CONSTABBROBOTMSGSSERVICERESPONSESRCEMPTYSIGNALNAME = int32(2002)
    CONSTABBROBOTMSGSSERVICERESPONSESEMPTYRAPIDTASKNAME = "RAPID task name is empty"
    CONSTABBROBOTMSGSSERVICERESPONSESRCEMPTYRAPIDTASKNAME = int32(2003)
    CONSTABBROBOTMSGSSERVICERESPONSESEMPTYRAPIDMODULENAME = "RAPID module name is empty"
    CONSTABBROBOTMSGSSERVICERESPONSESRCEMPTYRAPIDMODULENAME = int32(2004)
    CONSTABBROBOTMSGSSERVICERESPONSESEMPTYRAPIDSYMBOLNAME = "RAPID symbol name is empty"
    CONSTABBROBOTMSGSSERVICERESPONSESRCEMPTYRAPIDSYMBOLNAME = int32(2005)
    CONSTABBROBOTMSGSSERVICERESPONSESNOTINAUTOMODE = "Robot controller is not in AUTO mode"
    CONSTABBROBOTMSGSSERVICERESPONSESRCNOTINAUTOMODE = int32(3001)
    CONSTABBROBOTMSGSSERVICERESPONSESMOTORSAREOFF = "Motors are off"
    CONSTABBROBOTMSGSSERVICERESPONSESRCMOTORSAREOFF = int32(3002)
    CONSTABBROBOTMSGSSERVICERESPONSESMOTORSAREON = "Motors are on"
    CONSTABBROBOTMSGSSERVICERESPONSESRCMOTORSAREON = int32(3003)
    CONSTABBROBOTMSGSSERVICERESPONSESRAPIDNOTSTOPPED = "RAPID has not been stopped"
    CONSTABBROBOTMSGSSERVICERESPONSESRCRAPIDNOTSTOPPED = int32(3004)
    CONSTABBROBOTMSGSSERVICERESPONSESRAPIDNOTRUNNING = "RAPID is not running"
    CONSTABBROBOTMSGSSERVICERESPONSESRCRAPIDNOTRUNNING = int32(3005)
    CONSTABBROBOTMSGSSERVICERESPONSESSMRUNTIMESTATESMISSING = "No runtime states received for any StateMachine Add-In instance"
    CONSTABBROBOTMSGSSERVICERESPONSESRCSMRUNTIMESTATESMISSING = int32(4001)
    CONSTABBROBOTMSGSSERVICERESPONSESSMUNKNOWNRAPIDTASK = "RAPID task not found among known StateMachine Add-In instances"
    CONSTABBROBOTMSGSSERVICERESPONSESRCSMUNKNOWNRAPIDTASK = int32(4002)
    CONSTABBROBOTMSGSSERVICERESPONSESSMUNINITIALIZED = "StateMachine Add-In instance has not been initialized"
    CONSTABBROBOTMSGSSERVICERESPONSESRCSMUNINITIALIZED = int32(4003)
    CONSTABBPROTOABBROBOTMECHANICALUNITTYPEUNDEFINED = int32(0)
    CONSTABBPROTOABBROBOTMECHANICALUNITTYPENONE = int32(1)
    CONSTABBPROTOABBROBOTMECHANICALUNITTYPETCPROBOT = int32(2)
    CONSTABBPROTOABBROBOTMECHANICALUNITTYPEROBOT = int32(3)
    CONSTABBPROTOABBROBOTMECHANICALUNITTYPESINGLE = int32(4)
    CONSTABBPROTOABBROBOTMECHANICALUNITMODEDEACTIVATED = int32(0)
    CONSTABBPROTOABBROBOTMECHANICALUNITMODEACTIVATED = int32(1)
    CONSTABBPROTOABBROBOTRAPIDTASKEXECUTIONSTATEUNKNOWN = int32(1)
    CONSTABBPROTOABBROBOTRAPIDTASKEXECUTIONSTATEREADY = int32(2)
    CONSTABBPROTOABBROBOTRAPIDTASKEXECUTIONSTATESTOPPED = int32(3)
    CONSTABBPROTOABBROBOTRAPIDTASKEXECUTIONSTATESTARTED = int32(4)
    CONSTABBPROTOABBROBOTRAPIDTASKEXECUTIONSTATEUNINITIALIZED = int32(5)
    CONSTABBPROTOABBEGMEGMHEADERMESSAGETYPEMSGTYPEUNDEFINED = int32(0)
    CONSTABBPROTOABBEGMEGMHEADERMESSAGETYPEMSGTYPECOMMAND = int32(1)
    CONSTABBPROTOABBEGMEGMHEADERMESSAGETYPEMSGTYPEDATA = int32(2)
    CONSTABBPROTOABBEGMEGMHEADERMESSAGETYPEMSGTYPECORRECTION = int32(3)
    CONSTABBPROTOABBEGMEGMHEADERMESSAGETYPEMSGTYPEPATHCORRECTION = int32(4)
    CONSTABBPROTOABBEGMEGMMOTORSTATEMOTORSTATETYPEMOTORSUNDEFINED = int32(0)
    CONSTABBPROTOABBEGMEGMMOTORSTATEMOTORSTATETYPEMOTORSON = int32(1)
    CONSTABBPROTOABBEGMEGMMOTORSTATEMOTORSTATETYPEMOTORSOFF = int32(2)
    CONSTABBPROTOABBEGMEGMMCISTATEMCISTATETYPEMCIUNDEFINED = int32(0)
    CONSTABBPROTOABBEGMEGMMCISTATEMCISTATETYPEMCIERROR = int32(1)
    CONSTABBPROTOABBEGMEGMMCISTATEMCISTATETYPEMCISTOPPED = int32(2)
    CONSTABBPROTOABBEGMEGMMCISTATEMCISTATETYPEMCIRUNNING = int32(3)
    CONSTABBPROTOABBEGMEGMRAPIDCTRLEXECSTATERAPIDCTRLEXECSTATETYPERAPIDUNDEFINED = int32(0)
    CONSTABBPROTOABBEGMEGMRAPIDCTRLEXECSTATERAPIDCTRLEXECSTATETYPERAPIDSTOPPED = int32(1)
    CONSTABBPROTOABBEGMEGMRAPIDCTRLEXECSTATERAPIDCTRLEXECSTATETYPERAPIDRUNNING = int32(2)
    CONSTABBPROTOABBEGMWRAPPERHEADERMESSAGETYPEUNDEFINED = int32(0)
    CONSTABBPROTOABBEGMWRAPPERHEADERMESSAGETYPEDATA = int32(1)
    CONSTABBPROTOABBEGMWRAPPERHEADERRWVERSIONRWUNKNOWN = int32(0)
    CONSTABBPROTOABBEGMWRAPPERHEADERRWVERSIONRW610ANDNEWER = int32(1)
    CONSTABBPROTOABBEGMWRAPPERHEADERRWVERSIONRWBETWEEN6AND60603 = int32(2)
    CONSTABBPROTOABBEGMWRAPPERHEADERRWVERSIONRWBETWEEN607AND60902 = int32(3)
    CONSTABBPROTOABBEGMWRAPPERHEADEREGMVERSIONEGMUNKNOWN = int32(0)
    CONSTABBPROTOABBEGMWRAPPERHEADEREGMVERSIONEGM10 = int32(1)
    CONSTABBPROTOABBEGMWRAPPERHEADEREGMVERSIONEGM11 = int32(2)
    CONSTABBPROTOABBEGMWRAPPERSTATUSEGMSTATEEGMUNDEFINED = int32(0)
    CONSTABBPROTOABBEGMWRAPPERSTATUSEGMSTATEEGMERROR = int32(1)
    CONSTABBPROTOABBEGMWRAPPERSTATUSEGMSTATEEGMSTOPPED = int32(2)
    CONSTABBPROTOABBEGMWRAPPERSTATUSEGMSTATEEGMRUNNING = int32(3)
    CONSTABBPROTOABBEGMWRAPPERSTATUSMOTORSTATEMOTORSUNDEFINED = int32(0)
    CONSTABBPROTOABBEGMWRAPPERSTATUSMOTORSTATEMOTORSON = int32(1)
    CONSTABBPROTOABBEGMWRAPPERSTATUSMOTORSTATEMOTORSOFF = int32(2)
    CONSTABBPROTOABBEGMWRAPPERSTATUSRAPIDEXECUTIONSTATERAPIDUNDEFINED = int32(0)
    CONSTABBPROTOABBEGMWRAPPERSTATUSRAPIDEXECUTIONSTATERAPIDSTOPPED = int32(1)
    CONSTABBPROTOABBEGMWRAPPERSTATUSRAPIDEXECUTIONSTATERAPIDRUNNING = int32(2)
    CONSTABBPROTOABBEGMWRAPPERTRAJECTORYEXECUTIONPROGRESSSTATEUNDEFINED = int32(0)
    CONSTABBPROTOABBEGMWRAPPERTRAJECTORYEXECUTIONPROGRESSSTATENORMAL = int32(1)
    CONSTABBPROTOABBEGMWRAPPERTRAJECTORYEXECUTIONPROGRESSSTATERAMPDOWN = int32(2)
    CONSTABBPROTOABBEGMWRAPPERTRAJECTORYEXECUTIONPROGRESSSTATESTATICGOAL = int32(3)
    CONSTABBPROTOABBEGMWRAPPERTRAJECTORYEXECUTIONPROGRESSSUBSTATENONE = int32(0)
    CONSTABBPROTOABBEGMWRAPPERTRAJECTORYEXECUTIONPROGRESSSUBSTATERUNNING = int32(1)
    CONSTABBPROTOABBEGMWRAPPERTRAJECTORYEXECUTIONPROGRESSSUBSTATEFINISHED = int32(2)
)

var sampleFrameBytes = []byte{0x00, 0x00, 0x48, 0x41, 0x00, 0x00, 0x30, 0xc0, 0x00, 0x00, 0x00, 0x3f}

func SampleFrame() []byte {
    cp := make([]byte, len(sampleFrameBytes))
    copy(cp, sampleFrameBytes)
    return cp
}

type ObservationRecord struct {
    wire []byte
    positions [3]int
    X float32
    Y float32
    Z float32
}

func SampleObservation() ObservationRecord {
    return ObservationRecord{
        X: float32(12.5),
        Y: float32(-2.75),
        Z: float32(0.5),
    }
}

var sampleObsReqs = [][2]int{{0, 0}, {1, 0}, {2, 0}}

func DecodeObservation(data []byte) (ObservationRecord, bool) {
    var rec ObservationRecord
    var bits [3]uint64
    data = append([]byte(nil), data...)
    if !observation.ProjectBatchAt(data, 0, sampleObsReqs, bits[:], rec.positions[:]) { return rec, false }
    rec.wire = data
    rec.X = math.Float32frombits(uint32(bits[0]))
    rec.Y = math.Float32frombits(uint32(bits[1]))
    rec.Z = math.Float32frombits(uint32(bits[2]))
    return rec, true
}

func (rec ObservationRecord) Encode(out []byte) (int, bool) {
    wire := rec.wire
    if wire == nil { wire = sampleFrameBytes }
    if len(out) < len(wire) { return 0, false }
    copy(out, wire)
    at0 := 0
    if rec.wire != nil { at0 = rec.positions[0] }
    { bw := uint64(math.Float32bits(rec.X))
      out[at0+0] = byte(bw >> 0)
      out[at0+1] = byte(bw >> 8)
      out[at0+2] = byte(bw >> 16)
      out[at0+3] = byte(bw >> 24)
    }
    at1 := 4
    if rec.wire != nil { at1 = rec.positions[1] }
    { bw := uint64(math.Float32bits(rec.Y))
      out[at1+0] = byte(bw >> 0)
      out[at1+1] = byte(bw >> 8)
      out[at1+2] = byte(bw >> 16)
      out[at1+3] = byte(bw >> 24)
    }
    at2 := 8
    if rec.wire != nil { at2 = rec.positions[2] }
    { bw := uint64(math.Float32bits(rec.Z))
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
    ",std_msgs/Header,abb_egm_msgs/EGMChannelState,abb_egm_msgs/EGMState,abb_rapid_msgs/ConfData,abb_rapid_msgs/ExtJoint,abb_rapid_msgs/RobJoint,abb_rapid_msgs/JointTarget,abb_rapid_msgs/Pos,abb_rapid_msgs/Orient,abb_rapid_msgs/LoadData,abb_rapid_msgs/Pose,abb_rapid_msgs/RobTarget,abb_rapid_msgs/ToolData,abb_rapid_msgs/WObjData,abb_rapid_sm_addin_msgs/EGMActivateSettings,abb_rapid_sm_addin_msgs/EGMRunSettings,abb_rapid_sm_addin_msgs/EGMSetupSettings,abb_rapid_sm_addin_msgs/EGMStopSettings,abb_rapid_sm_addin_msgs/EGMSettings,abb_rapid_sm_addin_msgs/StateMachineState,abb_rapid_sm_addin_msgs/RuntimeState,abb_rapid_sm_addin_msgs/GetEGMSettingsRequest,abb_rapid_sm_addin_msgs/GetEGMSettingsResponse,abb_rapid_sm_addin_msgs/SetEGMSettingsRequest,abb_rapid_sm_addin_msgs/SetEGMSettingsResponse,abb_rapid_sm_addin_msgs/SetRAPIDRoutineRequest,abb_rapid_sm_addin_msgs/SetRAPIDRoutineResponse,abb_rapid_sm_addin_msgs/SetSGCommandRequest,abb_rapid_sm_addin_msgs/SetSGCommandResponse,abb_robot_msgs/MechanicalUnitState,abb_robot_msgs/RAPIDSymbolPath,abb_robot_msgs/RAPIDTaskState,abb_robot_msgs/ServiceResponses,abb_robot_msgs/SystemState,abb_robot_msgs/GetFileContentsRequest,abb_robot_msgs/GetFileContentsResponse,abb_robot_msgs/GetIOSignalRequest,abb_robot_msgs/GetIOSignalResponse,abb_robot_msgs/GetRAPIDBoolRequest,abb_robot_msgs/GetRAPIDBoolResponse,abb_robot_msgs/GetRAPIDDnumRequest,abb_robot_msgs/GetRAPIDDnumResponse,abb_robot_msgs/GetRAPIDNumRequest,abb_robot_msgs/GetRAPIDNumResponse,abb_robot_msgs/GetRAPIDStringRequest,abb_robot_msgs/GetRAPIDStringResponse,abb_robot_msgs/GetRAPIDSymbolRequest,abb_robot_msgs/GetRAPIDSymbolResponse,abb_robot_msgs/GetRobotControllerDescriptionRequest,abb_robot_msgs/GetRobotControllerDescriptionResponse,abb_robot_msgs/GetSpeedRatioRequest,",
    ",abb_robot_msgs/GetSpeedRatioResponse,abb_robot_msgs/SetFileContentsRequest,abb_robot_msgs/SetFileContentsResponse,abb_robot_msgs/SetIOSignalRequest,abb_robot_msgs/SetIOSignalResponse,abb_robot_msgs/SetRAPIDBoolRequest,abb_robot_msgs/SetRAPIDBoolResponse,abb_robot_msgs/SetRAPIDDnumRequest,abb_robot_msgs/SetRAPIDDnumResponse,abb_robot_msgs/SetRAPIDNumRequest,abb_robot_msgs/SetRAPIDNumResponse,abb_robot_msgs/SetRAPIDStringRequest,abb_robot_msgs/SetRAPIDStringResponse,abb_robot_msgs/SetRAPIDSymbolRequest,abb_robot_msgs/SetRAPIDSymbolResponse,abb_robot_msgs/SetSpeedRatioRequest,abb_robot_msgs/SetSpeedRatioResponse,abb_robot_msgs/TriggerWithResultCodeRequest,abb_robot_msgs/TriggerWithResultCodeResponse,abb_proto/abb.robot.Header,abb_proto/abb.robot.RobotControllerDescription,abb_proto/abb.robot.RobotWareVersion,abb_proto/abb.robot.Cartesian,abb_proto/abb.robot.Quaternion,abb_proto/abb.robot.Pose,abb_proto/abb.robot.RobotIndicators,abb_proto/abb.robot.OptionIndicators,abb_proto/abb.robot.AddInIndicators,abb_proto/abb.robot.SystemIndicators,abb_proto/abb.robot.Transmission,abb_proto/abb.robot.Arm,abb_proto/abb.robot.Joint,abb_proto/abb.robot.StandardizedJoint,abb_proto/abb.robot.Single,abb_proto/abb.robot.Robot,abb_proto/abb.robot.MechanicalUnit,abb_proto/abb.robot.MechanicalUnitGroup,abb_proto/abb.robot.RAPIDModule,abb_proto/abb.robot.RAPIDTask,abb_proto/abb.egm.EgmHeader,abb_proto/abb.egm.EgmCartesian,abb_proto/abb.egm.EgmQuaternion,abb_proto/abb.egm.EgmEuler,abb_proto/abb.egm.EgmClock,abb_proto/abb.egm.EgmPose,abb_proto/abb.egm.EgmCartesianSpeed,abb_proto/abb.egm.EgmJoints,abb_proto/abb.egm.EgmExternalJoints,abb_proto/abb.egm.EgmPlanned,abb_proto/abb.egm.EgmSpeedRef,abb_proto/abb.egm.EgmPathCorr,abb_proto/abb.egm.EgmFeedBack,abb_proto/abb.egm.EgmMotorState,",
    ",abb_proto/abb.egm.EgmMCIState,abb_proto/abb.egm.EgmRapidCtrlExecState,abb_proto/abb.egm.EgmTestSignals,abb_proto/abb.egm.EgmMeasuredForce,abb_proto/abb.egm.EgmRobot,abb_proto/abb.egm.EgmSensor,abb_proto/abb.egm.EgmSensorPathCorr,abb_proto/abb.egm.wrapper.Header,abb_proto/abb.egm.wrapper.Status,abb_proto/abb.egm.wrapper.Clock,abb_proto/abb.egm.wrapper.Joints,abb_proto/abb.egm.wrapper.JointSpace,abb_proto/abb.egm.wrapper.Cartesian,abb_proto/abb.egm.wrapper.Euler,abb_proto/abb.egm.wrapper.Quaternion,abb_proto/abb.egm.wrapper.CartesianPose,abb_proto/abb.egm.wrapper.CartesianVelocity,abb_proto/abb.egm.wrapper.CartesianSpace,abb_proto/abb.egm.wrapper.Robot,abb_proto/abb.egm.wrapper.External,abb_proto/abb.egm.wrapper.Feedback,abb_proto/abb.egm.wrapper.Planned,abb_proto/abb.egm.wrapper.Input,abb_proto/abb.egm.wrapper.Output,abb_proto/abb.egm.wrapper.trajectory.JointGoal,abb_proto/abb.egm.wrapper.trajectory.CartesianGoal,abb_proto/abb.egm.wrapper.trajectory.RobotGoal,abb_proto/abb.egm.wrapper.trajectory.ExternalGoal,abb_proto/abb.egm.wrapper.trajectory.PointGoal,abb_proto/abb.egm.wrapper.trajectory.RobotPositionGoal,abb_proto/abb.egm.wrapper.trajectory.RobotVelocityGoal,abb_proto/abb.egm.wrapper.trajectory.TrajectoryGoal,abb_proto/abb.egm.wrapper.trajectory.StaticPositionGoal,abb_proto/abb.egm.wrapper.trajectory.StaticVelocityGoal,abb_proto/abb.egm.wrapper.trajectory.ExecutionProgress,",
}
var routeChunks = []string{
    ",/abb/read,/abb/read,/abb/publish,/abb/call,/abb/call,/abb/publish,",
}
var feedbackRouteChunks = []string{
    ",/abb/read,",
}
var commandRouteChunks = []string{
    ",/abb/publish,/abb/call,",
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
    ABB_RWS_OPMODE_INIT int32 = 0
    ABB_RWS_OPMODE_AUTO int32 = 1
    ABB_RWS_OPMODE_MANUAL_REDUCED int32 = 2
    ABB_EGM_STATE_STOPPED int32 = 0
    ABB_EGM_STATE_RUNNING int32 = 2
    ABB_MOTORS_OFF int32 = 0
    ABB_MOTORS_ON int32 = 1
    ABB_RAPID_EXEC_RUNNING int32 = 1
)

func wrosReadI32Le(b []byte, off int) int32 {
    u := uint32(b[off]) | (uint32(b[off+1]) << 8) | (uint32(b[off+2]) << 16) | (uint32(b[off+3]) << 24)
    return int32(u)
}
func wrosWriteI32Le(b []byte, off int, v int32) {
    u := uint32(v)
    b[off] = byte(u); b[off+1] = byte(u >> 8); b[off+2] = byte(u >> 16); b[off+3] = byte(u >> 24)
}

const AbbRwsStateCmdMagic int32 = 1464992001
type AbbRwsStateCmd struct {
    OpModeCode int32
    MotorsState int32
    RapidExecFlag int32
    SmAddinState int32
    MechUnitIdx int32
}
func SampleAbbRwsStateCmd() AbbRwsStateCmd {
    return AbbRwsStateCmd{ OpModeCode: 1, MotorsState: 1, RapidExecFlag: 1, SmAddinState: 2, MechUnitIdx: 0 }
}
func (r AbbRwsStateCmd) Validate() bool {
    if r.OpModeCode < 0 || r.OpModeCode > 4 { return false }
    if r.MotorsState < 0 || r.MotorsState > 2 { return false }
    if r.RapidExecFlag < 0 || r.RapidExecFlag > 1 { return false }
    if r.SmAddinState < 0 || r.SmAddinState > 8 { return false }
    if r.MechUnitIdx < 0 || r.MechUnitIdx > 7 { return false }
    return true
}
func (r AbbRwsStateCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, AbbRwsStateCmdMagic)
    wrosWriteI32Le(out, 4, r.OpModeCode)
    wrosWriteI32Le(out, 8, r.MotorsState)
    wrosWriteI32Le(out, 12, r.RapidExecFlag)
    wrosWriteI32Le(out, 16, r.SmAddinState)
    wrosWriteI32Le(out, 20, r.MechUnitIdx)
    return 24
}
func DecodeAbbRwsStateCmd(data []byte) (AbbRwsStateCmd, bool) {
    var r AbbRwsStateCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != AbbRwsStateCmdMagic { return r, false }
    r.OpModeCode = wrosReadI32Le(data, 4)
    r.MotorsState = wrosReadI32Le(data, 8)
    r.RapidExecFlag = wrosReadI32Le(data, 12)
    r.SmAddinState = wrosReadI32Le(data, 16)
    r.MechUnitIdx = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const AbbEgmJointCmdMagic int32 = 1464992002
type AbbEgmJointCmd struct {
    EgmChannelIdx int32
    AxisIndex int32
    JointTargetMdeg int32
    SpeedRefMdegS int32
    CondMinMs int32
}
func SampleAbbEgmJointCmd() AbbEgmJointCmd {
    return AbbEgmJointCmd{ EgmChannelIdx: 0, AxisIndex: 2, JointTargetMdeg: 45000, SpeedRefMdegS: 25000, CondMinMs: 200 }
}
func (r AbbEgmJointCmd) Validate() bool {
    if r.EgmChannelIdx < 0 || r.EgmChannelIdx > 3 { return false }
    if r.AxisIndex < 0 || r.AxisIndex > 5 { return false }
    if r.JointTargetMdeg < -180000 || r.JointTargetMdeg > 180000 { return false }
    if r.SpeedRefMdegS < -120000 || r.SpeedRefMdegS > 120000 { return false }
    if r.CondMinMs < 1 || r.CondMinMs > 5000 { return false }
    return true
}
func (r AbbEgmJointCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, AbbEgmJointCmdMagic)
    wrosWriteI32Le(out, 4, r.EgmChannelIdx)
    wrosWriteI32Le(out, 8, r.AxisIndex)
    wrosWriteI32Le(out, 12, r.JointTargetMdeg)
    wrosWriteI32Le(out, 16, r.SpeedRefMdegS)
    wrosWriteI32Le(out, 20, r.CondMinMs)
    return 24
}
func DecodeAbbEgmJointCmd(data []byte) (AbbEgmJointCmd, bool) {
    var r AbbEgmJointCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != AbbEgmJointCmdMagic { return r, false }
    r.EgmChannelIdx = wrosReadI32Le(data, 4)
    r.AxisIndex = wrosReadI32Le(data, 8)
    r.JointTargetMdeg = wrosReadI32Le(data, 12)
    r.SpeedRefMdegS = wrosReadI32Le(data, 16)
    r.CondMinMs = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const AbbRapidIoCmdMagic int32 = 1464992003
type AbbRapidIoCmd struct {
    SignalPortIdx int32
    DigitalOutVal int32
    AnalogMvOut int32
    RapidTaskIdx int32
    SymbolTagId int32
}
func SampleAbbRapidIoCmd() AbbRapidIoCmd {
    return AbbRapidIoCmd{ SignalPortIdx: 4, DigitalOutVal: 1, AnalogMvOut: 5000, RapidTaskIdx: 0, SymbolTagId: 101 }
}
func (r AbbRapidIoCmd) Validate() bool {
    if r.SignalPortIdx < 0 || r.SignalPortIdx > 63 { return false }
    if r.DigitalOutVal < 0 || r.DigitalOutVal > 1 { return false }
    if r.AnalogMvOut < -10000 || r.AnalogMvOut > 10000 { return false }
    if r.RapidTaskIdx < 0 || r.RapidTaskIdx > 7 { return false }
    if r.SymbolTagId < 1 || r.SymbolTagId > 99999 { return false }
    return true
}
func (r AbbRapidIoCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, AbbRapidIoCmdMagic)
    wrosWriteI32Le(out, 4, r.SignalPortIdx)
    wrosWriteI32Le(out, 8, r.DigitalOutVal)
    wrosWriteI32Le(out, 12, r.AnalogMvOut)
    wrosWriteI32Le(out, 16, r.RapidTaskIdx)
    wrosWriteI32Le(out, 20, r.SymbolTagId)
    return 24
}
func DecodeAbbRapidIoCmd(data []byte) (AbbRapidIoCmd, bool) {
    var r AbbRapidIoCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != AbbRapidIoCmdMagic { return r, false }
    r.SignalPortIdx = wrosReadI32Le(data, 4)
    r.DigitalOutVal = wrosReadI32Le(data, 8)
    r.AnalogMvOut = wrosReadI32Le(data, 12)
    r.RapidTaskIdx = wrosReadI32Le(data, 16)
    r.SymbolTagId = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const AbbEgmControllerTelemetryMagic int32 = 1464992004
type AbbEgmControllerTelemetry struct {
    CtrlModeCode int32
    EgmUtilPct int32
    AxisPosMdeg int32
    AxisVelMdegS int32
    MotorsOnBit int32
}
func SampleAbbEgmControllerTelemetry() AbbEgmControllerTelemetry {
    return AbbEgmControllerTelemetry{ CtrlModeCode: 1, EgmUtilPct: 73, AxisPosMdeg: 44950, AxisVelMdegS: 12000, MotorsOnBit: 1 }
}
func (r AbbEgmControllerTelemetry) Validate() bool {
    if r.CtrlModeCode < 0 || r.CtrlModeCode > 4 { return false }
    if r.EgmUtilPct < 0 || r.EgmUtilPct > 100 { return false }
    if r.AxisPosMdeg < -180000 || r.AxisPosMdeg > 180000 { return false }
    if r.AxisVelMdegS < -120000 || r.AxisVelMdegS > 120000 { return false }
    if r.MotorsOnBit < 0 || r.MotorsOnBit > 1 { return false }
    return true
}
func (r AbbEgmControllerTelemetry) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, AbbEgmControllerTelemetryMagic)
    wrosWriteI32Le(out, 4, r.CtrlModeCode)
    wrosWriteI32Le(out, 8, r.EgmUtilPct)
    wrosWriteI32Le(out, 12, r.AxisPosMdeg)
    wrosWriteI32Le(out, 16, r.AxisVelMdegS)
    wrosWriteI32Le(out, 20, r.MotorsOnBit)
    return 24
}
func DecodeAbbEgmControllerTelemetry(data []byte) (AbbEgmControllerTelemetry, bool) {
    var r AbbEgmControllerTelemetry
    if len(data) != 24 || wrosReadI32Le(data, 0) != AbbEgmControllerTelemetryMagic { return r, false }
    r.CtrlModeCode = wrosReadI32Le(data, 4)
    r.EgmUtilPct = wrosReadI32Le(data, 8)
    r.AxisPosMdeg = wrosReadI32Le(data, 12)
    r.AxisVelMdegS = wrosReadI32Le(data, 16)
    r.MotorsOnBit = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

type AbbRwsStateMachineClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewAbbRwsStateMachineClient(c RobotClient) *AbbRwsStateMachineClient {
    return &AbbRwsStateMachineClient{Client: c, NextSeq: 1}
}
func (s *AbbRwsStateMachineClient) SetAutoMotorsAndRapid(cmd AbbRwsStateCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type AbbEgmGuidanceClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewAbbEgmGuidanceClient(c RobotClient) *AbbEgmGuidanceClient {
    return &AbbEgmGuidanceClient{Client: c, NextSeq: 1}
}
func (s *AbbEgmGuidanceClient) SendEgmJointReference(cmd AbbEgmJointCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type AbbRapidIoClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewAbbRapidIoClient(c RobotClient) *AbbRapidIoClient {
    return &AbbRapidIoClient{Client: c, NextSeq: 1}
}
func (s *AbbRapidIoClient) WriteSignalAndSymbol(cmd AbbRapidIoCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type AbbControllerMonitorClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewAbbControllerMonitorClient(c RobotClient) *AbbControllerMonitorClient {
    return &AbbControllerMonitorClient{Client: c, NextSeq: 1}
}
func (s *AbbControllerMonitorClient) MonitorControllerState(cmd AbbEgmControllerTelemetry, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitFeedbackSeq(seq, wire[:], dst)
}

var nativeMethodChunks = []string{
    ",Channel::getMechanicalUnitGroupName,Channel::read,Channel::write,Controller::calculate,Controller::update,ControllerMotion::initialize,ControllerMotion::readInputs,ControllerMotion::readOutputs,ControllerMotion::waitForMessage,ControllerMotion::writeInputs,ControllerMotion::writeOutputs,EGM::getCurrentAction,EGM::getSettings,EGM::setSettings,EGM::signalEGMStartJoint,EGM::signalEGMStartPose,EGM::signalEGMStartStream,EGM::signalEGMStop,EGM::signalEGMStopStream,EGMBaseInterface::getConfiguration,EGMBaseInterface::getStatus,EGMBaseInterface::isConnected,EGMBaseInterface::isInitialized,EGMBaseInterface::setConfiguration,EGMControllerInterface::read,EGMControllerInterface::waitForMessage,EGMControllerInterface::write,EGMInterpolator::evaluate,EGMInterpolator::getDuration,EGMInterpolator::update,EGMLogger::add,EGMLogger::calculateTimeLogged,EGMLogger::flush,EGMManager::read,EGMManager::waitForMessage,EGMManager::write,EGMStateController::init,EGMStateController::starting,EGMStateController::stopping,EGMStateController::update,EGMTrajectoryInterface::addTrajectory,EGMTrajectoryInterface::finishStaticGoal,EGMTrajectoryInterface::getConfiguration,EGMTrajectoryInterface::resumeTrajectory,EGMTrajectoryInterface::retrieveExecutionProgress,EGMTrajectoryInterface::setConfiguration,EGMTrajectoryInterface::setStaticGoal,EGMTrajectoryInterface::startStaticGoal,EGMTrajectoryInterface::stopTrajectory,EGMTrajectoryInterface::updateDurationFactor,InputContainer::current,InputContainer::estimatedSampleTime,InputContainer::extractParsedInformation,InputContainer::initial,InputContainer::isFirstMessage,InputContainer::parseFromArray,InputContainer::previous,InputContainer::statesOk,InputContainer::updatePrevious,Main::getCurrentState,Main::isStateIdle,Main::isStationary,",
    ",MotionStep::conditionMet,MotionStep::evaluateInterpolator,MotionStep::interpolationDurationReached,MotionStep::prepareNormalGoal,MotionStep::prepareRampDownGoal,MotionStep::prepareStaticGoal,MotionStep::resetMotionStep,MotionStep::updateConfigurations,MotionStep::updateInterpolator,OutputContainer::clearReply,OutputContainer::constructReply,OutputContainer::generateDemoOutputs,OutputContainer::prepareOutputs,OutputContainer::previous,OutputContainer::reply,OutputContainer::sequenceNumber,OutputContainer::updatePrevious,POCOClient::findSubstringContent,POCOClient::httpDelete,POCOClient::httpGet,POCOClient::httpPost,POCOClient::httpPut,POCOClient::setHTTPTimeout,POCOClient::webSocketConnect,POCOClient::webSocketExist,POCOClient::webSocketReceiveFrame,POCOClient::webSocketShutdown,RAPID::runCallByVar,RAPID::runModuleLoad,RAPID::runModuleUnload,RAPID::runMoveAbsJ,RAPID::runMoveJ,RAPID::runMoveToCalibrationPosition,RAPID::setMoveSpeed,RAPID::setRoutineName,RAPID::signalRunRAPIDRoutine,RWSInterface::collectRuntimeInfo,RWSInterface::collectStaticInfo,RWSInterface::deleteFile,RWSInterface::endSubscription,RWSInterface::forceCloseSubscription,RWSInterface::getCFGArms,RWSInterface::getCFGJoints,RWSInterface::getCFGMechanicalUnitGroups,RWSInterface::getCFGMechanicalUnits,RWSInterface::getCFGPresentOptions,RWSInterface::getCFGRobots,RWSInterface::getCFGSingles,RWSInterface::getCFGTransmission,RWSInterface::getFile,RWSInterface::getIOSignal,RWSInterface::getLogText,RWSInterface::getLogTextLatestEvent,RWSInterface::getMechanicalUnitDynamicInfo,RWSInterface::getMechanicalUnitJointTarget,RWSInterface::getMechanicalUnitRobTarget,RWSInterface::getMechanicalUnitStaticInfo,RWSInterface::getPresentRobotWareOptions,RWSInterface::getRAPIDModulesInfo,RWSInterface::getRAPIDSymbolData,",
    ",RWSInterface::getRAPIDTasks,RWSInterface::getSpeedRatio,RWSInterface::getSystemInfo,RWSInterface::isAutoMode,RWSInterface::isMotorsOn,RWSInterface::isRAPIDRunning,RWSInterface::registerLocalUser,RWSInterface::registerRemoteUser,RWSInterface::resetRAPIDProgramPointer,RWSInterface::setHTTPTimeout,RWSInterface::setIOSignal,RWSInterface::setMotorsOff,RWSInterface::setMotorsOn,RWSInterface::setRAPIDSymbolData,RWSInterface::setSpeedRatio,RWSInterface::startRAPIDExecution,RWSInterface::startSubscription,RWSInterface::stopRAPIDExecution,RWSInterface::uploadFile,RWSInterface::waitForSubscriptionEvent,RWSManager::collectAndParseSystemData,RWSManager::collectAndUpdateRuntimeData,RWSManager::debugText,RWSManager::isInterfaceReady,RWSManager::runPriorityService,RWSManager::runService,RWSStateMachineInterface::services,SG::dualBlow1Off,SG::dualBlow1On,SG::dualBlow2Off,SG::dualBlow2On,SG::dualCalibrate,SG::dualGetSettings,SG::dualGripIn,SG::dualGripOut,SG::dualInitialize,SG::dualMoveTo,SG::dualSetSettings,SG::dualVacuum1Off,SG::dualVacuum1On,SG::dualVacuum2Off,SG::dualVacuum2On,SG::leftBlow1Off,SG::leftBlow1On,SG::leftBlow2Off,SG::leftBlow2On,SG::leftCalibrate,SG::leftGetSettings,SG::leftGripIn,SG::leftGripOut,SG::leftInitialize,SG::leftMoveTo,SG::leftSetSettings,SG::leftVacuum1Off,SG::leftVacuum1On,SG::leftVacuum2Off,SG::leftVacuum2On,SG::rightBlow1Off,SG::rightBlow1On,SG::rightBlow2Off,SG::rightBlow2On,SG::rightCalibrate,SG::rightGetSettings,SG::rightGripIn,SG::rightGripOut,SG::rightInitialize,SG::rightMoveTo,SG::rightSetSettings,SG::rightVacuum1Off,SG::rightVacuum1On,SG::rightVacuum2Off,SG::rightVacuum2On,SG::signalRunSGRoutine,Services::egm,Services::main,Services::rapid,Services::sg,Services::utility,Services::watchdog,Slerp::evaluate,Slerp::update,SoftRamp::evaluate,",
    ",SoftRamp::update,SplineConditions::setConditions,SplinePolynomial::evaluate,SplinePolynomial::update,StateManager::activateStateManager,StateManager::getState,StateManager::getSubState,StateManager::mapState,StateManager::mapSubState,StateManager::resetStateManager,StateManager::setPendingState,StateManager::updateState,StateManager::verifyState,SubscriptionResources::add,SubscriptionResources::addIOSignal,SubscriptionResources::addRAPIDPersistantVariable,SubscriptionResources::getResources,SystemDataParser::description,Trajectory::addTrajectoryPointBack,Trajectory::addTrajectoryPointFront,Trajectory::copyTo,Trajectory::retriveNextTrajectoryPoint,Trajectory::size,TrajectoryMotion::addTrajectory,TrajectoryMotion::finishStaticGoal,TrajectoryMotion::generateOutputs,TrajectoryMotion::resumeTrajectory,TrajectoryMotion::retrieveExecutionProgress,TrajectoryMotion::setStaticGoal,TrajectoryMotion::startStaticGoal,TrajectoryMotion::stopTrajectory,TrajectoryMotion::updateConfigurations,TrajectoryMotion::updateDurationFactor,TriBool::isFalse,TriBool::isTrue,TriBool::isUnknown,TriBool::toString,UDPServer::isInitialized,Utility::getBaseFrame,Utility::getCalibrationTarget,Watchdog::isActive,Watchdog::isCheckingExternalStatus,Watchdog::setExternalStatusSignal,Watchdog::signalStopRequest,RWSClient::deleteFile,RWSClient::endSubscription,RWSClient::forceCloseSubscription,RWSClient::getConfigurationInstances,RWSClient::getContollerService,RWSClient::getFile,RWSClient::getIOSignal,RWSClient::getIOSignals,RWSClient::getLogText,RWSClient::getLogTextLatestEvent,RWSClient::getMechanicalUnitDynamicInfo,RWSClient::getMechanicalUnitJointTarget,RWSClient::getMechanicalUnitRobTarget,RWSClient::getMechanicalUnitStaticInfo,RWSClient::getPanelControllerState,RWSClient::getPanelOperationMode,",
    ",RWSClient::getRAPIDExecution,RWSClient::getRAPIDModulesInfo,RWSClient::getRAPIDSymbolData,RWSClient::getRAPIDSymbolProperties,RWSClient::getRAPIDTasks,RWSClient::getRobotWareSystem,RWSClient::getSpeedRatio,RWSClient::logout,RWSClient::parseMessage,RWSClient::registerLocalUser,RWSClient::registerRemoteUser,RWSClient::resetRAPIDProgramPointer,RWSClient::setIOSignal,RWSClient::setMotorsOff,RWSClient::setMotorsOn,RWSClient::setRAPIDSymbolData,RWSClient::setSpeedRatio,RWSClient::startRAPIDExecution,RWSClient::startSubscription,RWSClient::stopRAPIDExecution,RWSClient::uploadFile,RWSClient::waitForSubscriptionEvent,",
}
var nativeGroupChunks = []string{
    ",std_msgs,abb_egm_msgs,abb_rapid_msgs,abb_rapid_sm_addin_msgs,abb_robot_msgs,abb_libegm,abb_librws,abb_egm_rws_managers,abb_robot_driver,",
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
    MujocoModel             = "abb_irb1200_support/urdf/irb1200_5_90.xacro"
    MujocoJoint             = "joint_3"
    MujocoActuator          = ""
    MujocoActuation         = "urdf-joint-effort"
    MujocoNq                = 6
    MujocoNv                = 6
    MujocoNu                = 0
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
