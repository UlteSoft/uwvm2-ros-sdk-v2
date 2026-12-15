//go:build wasm

package robot

import (
    "math"
    "strings"
    "unsafe"
    "github.com/UlteSoft/uwvm2-ros-sdk-v2/flexiv/observation"
)

const (
    ExtensionModule  = "uwvm_ros_v2.platform_extension.flexiv.v1"
    DefaultVersion   = uint32(131328)
    DefaultProfileID = uint32(4005340290)
    HasProfile       = true
    HasRT            = false
    BigEndianCDRFlag = uint64(1) << 32
    RMWBufferFlag    = uint64(1) << 33
    ProfileCount          = 38
    WireTypeCount         = 80
    OfficialRecordCount   = 80
    OfficialConstantCount = 34
    RouteCount            = 4915
    RouteSampleCount      = 16
    FeedbackRouteCount    = 977
    CommandRouteCount     = 3938
    RtOpCount             = 0
    NativeMethodCount     = 55
    PROFILEFOXYHEAD090 = uint32(1266375369)
    PROFILEFOXY060 = uint32(1190304571)
    PROFILEFOXY061 = uint32(1173526952)
    PROFILEFOXY070 = uint32(1612016852)
    PROFILEFOXY080 = uint32(3464912213)
    PROFILEFOXY090 = uint32(3886624494)
    PROFILEHUMBLEV1HEAD194 = uint32(1920793017)
    PROFILEHUMBLE0100 = uint32(2516920271)
    PROFILEHUMBLE080 = uint32(1324895238)
    PROFILEHUMBLE091 = uint32(3570721210)
    PROFILEHUMBLE140 = uint32(1633839325)
    PROFILEHUMBLE150 = uint32(1508325206)
    PROFILEHUMBLE151 = uint32(1525102825)
    PROFILEHUMBLE160 = uint32(3066256519)
    PROFILEHUMBLE170 = uint32(2956307872)
    PROFILEHUMBLE180 = uint32(353748297)
    PROFILEHUMBLE190 = uint32(775460578)
    PROFILEHUMBLE191 = uint32(792238197)
    PROFILEHUMBLE193 = uint32(758682959)
    PROFILEHUMBLE194 = uint32(708350102)
    PROFILEHUMBLE200 = uint32(3154917560)
    PROFILEHUMBLE210 = uint32(585670047)
    PROFILEJAZZYV1HEAD194 = uint32(2661580080)
    PROFILEJAZZY180 = uint32(3577699592)
    PROFILEJAZZY190 = uint32(998109487)
    PROFILEJAZZY191 = uint32(981331868)
    PROFILEJAZZY193 = uint32(1014887106)
    PROFILEJAZZY194 = uint32(930999011)
    PROFILEJAZZY200 = uint32(1436092777)
    PROFILEJAZZY210 = uint32(4005340290)
    PROFILELYRICALV1HEAD194 = uint32(84290)
    PROFILELYRICAL194 = uint32(373838385)
    PROFILEMAINHEAD0100 = uint32(284276998)
    PROFILENOETIC0100 = uint32(3574946932)
    PROFILENOETIC061 = uint32(1762553342)
    PROFILENOETIC070 = uint32(53611178)
    PROFILENOETIC080 = uint32(2634148287)
    PROFILENOETIC090 = uint32(3055860568)
    WIRETYPEACTIONMSGSMSGGOALSTATUS = uint32(120001644)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYRESULT = uint32(190631043)
    WIRETYPEFLEXIVMSGSACTIONMOVESENDGOALRESPONSE = uint32(197772519)
    WIRETYPECONTROLMSGSACTIONGRIPPERCOMMANDFEEDBACKMESSAGE = uint32(233314272)
    WIRETYPEFLEXIVMSGSACTIONGRASPFEEDBACKMESSAGE = uint32(278190254)
    WIRETYPEGEOMETRYMSGSMSGVECTOR3 = uint32(330273489)
    WIRETYPECONTROLMSGSMSGGRIPPERCOMMAND = uint32(386927652)
    WIRETYPEGEOMETRYMSGSMSGTWISTSTAMPED = uint32(400168000)
    WIRETYPECONTROLMSGSACTIONGRIPPERCOMMANDGOAL = uint32(406361709)
    WIRETYPECONTROLMSGSMSGJOINTTRAJECTORYCONTROLLERSTATE = uint32(444847766)
    WIRETYPECONTROLMSGSACTIONGRIPPERCOMMANDGETRESULTRESPONSE = uint32(504552599)
    WIRETYPEFLEXIVMSGSACTIONGRASPGETRESULTREQUEST = uint32(584285883)
    WIRETYPEFLEXIVMSGSACTIONMOVESENDGOALREQUEST = uint32(619031929)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYSENDGOALRESPONSE = uint32(674125851)
    WIRETYPECONTROLMSGSMSGJOINTCOMPONENTTOLERANCE = uint32(856739846)
    WIRETYPEFLEXIVMSGSACTIONGRASPRESULT = uint32(946705105)
    WIRETYPEFLEXIVRDKSRVINVOKEREQUEST = uint32(953873090)
    WIRETYPEFLEXIVRDKMSGJOINTTORQUECOMMAND = uint32(962767339)
    WIRETYPESTDMSGSMSGHEADER = uint32(1051438685)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYSENDGOALREQUEST = uint32(1082430533)
    WIRETYPEACTIONMSGSSRVCANCELGOALRESPONSE = uint32(1127843338)
    WIRETYPEFLEXIVRDKMSGROBOTSTATE = uint32(1358283133)
    WIRETYPECONTROLMSGSMSGJOINTTOLERANCE = uint32(1385888647)
    WIRETYPEGEOMETRYMSGSMSGPOSE = uint32(1403995258)
    WIRETYPEFLEXIVMSGSMSGROBOTSTATES = uint32(1457557399)
    WIRETYPETRAJECTORYMSGSMSGJOINTTRAJECTORY = uint32(1468727807)
    WIRETYPEGEOMETRYMSGSMSGPOINT = uint32(1571244019)
    WIRETYPEFLEXIVRDKMSGCARTESIANCOMMAND = uint32(1733319775)
    WIRETYPEFLEXIVMSGSACTIONGRASPGETRESULTRESPONSE = uint32(1788634425)
    WIRETYPEFLEXIVMSGSACTIONMOVEGETRESULTREQUEST = uint32(1797818901)
    WIRETYPEFLEXIVRDKMSGJOINTPOSITIONCOMMANDS = uint32(1860562381)
    WIRETYPEFLEXIVMSGSACTIONMOVERESULT = uint32(1896446479)
    WIRETYPETRAJECTORYMSGSMSGMULTIDOFJOINTTRAJECTORYPOINT = uint32(2062206021)
    WIRETYPEBUILTININTERFACESMSGDURATION = uint32(2076999440)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYGETRESULTREQUEST = uint32(2078656193)
    WIRETYPECONTROLMSGSACTIONGRIPPERCOMMANDRESULT = uint32(2159287147)
    WIRETYPEFLEXIVRDKMSGROBOTSTATES = uint32(2162092298)
    WIRETYPECONTROLMSGSACTIONGRIPPERCOMMANDGETRESULTREQUEST = uint32(2164356777)
    WIRETYPETRAJECTORYMSGSMSGMULTIDOFJOINTTRAJECTORY = uint32(2170580265)
    WIRETYPEFLEXIVMSGSMSGMODE = uint32(2190926896)
    WIRETYPEGEOMETRYMSGSMSGWRENCH = uint32(2294980202)
    WIRETYPEFLEXIVMSGSACTIONMOVEFEEDBACKMESSAGE = uint32(2338475580)
    WIRETYPECONTROLMSGSACTIONGRIPPERCOMMANDFEEDBACK = uint32(2443909577)
    WIRETYPEFLEXIVRDKMSGJOINTPOSITIONCOMMAND = uint32(2454548332)
    WIRETYPECONTROLMSGSSRVQUERYTRAJECTORYSTATEREQUEST = uint32(2478991880)
    WIRETYPECONTROLMSGSACTIONGRIPPERCOMMANDSENDGOALREQUEST = uint32(2481692989)
    WIRETYPECONTROLMSGSACTIONGRIPPERCOMMANDSENDGOALRESPONSE = uint32(2612483939)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYGOAL = uint32(2709551861)
    WIRETYPEFLEXIVMSGSACTIONMOVEGETRESULTRESPONSE = uint32(2710083051)
    WIRETYPEGEOMETRYMSGSMSGTWIST = uint32(2728878210)
    WIRETYPEBUILTININTERFACESMSGTIME = uint32(2749373673)
    WIRETYPEFLEXIVMSGSACTIONGRASPSENDGOALRESPONSE = uint32(2792403301)
    WIRETYPECONTROLMSGSSRVQUERYTRAJECTORYSTATERESPONSE = uint32(2793640100)
    WIRETYPEFLEXIVMSGSACTIONMOVEGOAL = uint32(2814043129)
    WIRETYPESENSORMSGSMSGJOINTSTATE = uint32(2818941008)
    WIRETYPEGEOMETRYMSGSMSGPOSESTAMPED = uint32(2848275800)
    WIRETYPEGEOMETRYMSGSMSGWRENCHSTAMPED = uint32(2868157576)
    WIRETYPESTDMSGSMSGBOOL = uint32(2889004680)
    WIRETYPEFLEXIVMSGSACTIONMOVEFEEDBACK = uint32(2896592893)
    WIRETYPEFLEXIVMSGSMSGJOINTPOSVEL = uint32(2917857312)
    WIRETYPEACTIONMSGSSRVCANCELGOALREQUEST = uint32(2975255862)
    WIRETYPEFLEXIVMSGSMSGDIGITAL = uint32(3018271517)
    WIRETYPEFLEXIVRDKSRVINVOKERESPONSE = uint32(3423280686)
    WIRETYPEFLEXIVRDKMSGCARTESIANCOMMANDS = uint32(3481344324)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYFEEDBACKMESSAGE = uint32(3490289368)
    WIRETYPEFLEXIVMSGSACTIONGRASPGOAL = uint32(3495628699)
    WIRETYPESTDSRVSSRVTRIGGERRESPONSE = uint32(3505427558)
    WIRETYPEGEOMETRYMSGSMSGQUATERNION = uint32(3542516987)
    WIRETYPEACTIONMSGSMSGGOALINFO = uint32(3610239674)
    WIRETYPEGEOMETRYMSGSMSGTRANSFORM = uint32(3634546013)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYGETRESULTRESPONSE = uint32(3637406015)
    WIRETYPEFLEXIVMSGSMSGGPIOSTATES = uint32(3644633318)
    WIRETYPEACTIONMSGSMSGGOALSTATUSARRAY = uint32(3690838273)
    WIRETYPETRAJECTORYMSGSMSGJOINTTRAJECTORYPOINT = uint32(3732943991)
    WIRETYPEFLEXIVRDKMSGJOINTTORQUECOMMANDS = uint32(3998284360)
    WIRETYPEUNIQUEIDENTIFIERMSGSMSGUUID = uint32(4013926049)
    WIRETYPEFLEXIVMSGSACTIONGRASPFEEDBACK = uint32(4103074159)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYFEEDBACK = uint32(4103457345)
    WIRETYPEFLEXIVMSGSACTIONGRASPSENDGOALREQUEST = uint32(4120596831)
    WIRETYPESTDSRVSSRVTRIGGERREQUEST = uint32(4123542794)
    CONSTACTIONMSGSMSGGOALSTATUSSTATUSABORTED = int32(6)
    CONSTACTIONMSGSMSGGOALSTATUSSTATUSACCEPTED = int32(1)
    CONSTACTIONMSGSMSGGOALSTATUSSTATUSCANCELED = int32(5)
    CONSTACTIONMSGSMSGGOALSTATUSSTATUSCANCELING = int32(3)
    CONSTACTIONMSGSMSGGOALSTATUSSTATUSEXECUTING = int32(2)
    CONSTACTIONMSGSMSGGOALSTATUSSTATUSSUCCEEDED = int32(4)
    CONSTACTIONMSGSMSGGOALSTATUSSTATUSUNKNOWN = int32(0)
    CONSTACTIONMSGSSRVCANCELGOALRESPONSEERRORGOALTERMINATED = int32(3)
    CONSTACTIONMSGSSRVCANCELGOALRESPONSEERRORNONE = int32(0)
    CONSTACTIONMSGSSRVCANCELGOALRESPONSEERRORREJECTED = int32(1)
    CONSTACTIONMSGSSRVCANCELGOALRESPONSEERRORUNKNOWNGOALID = int32(2)
    CONSTCONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYRESULTGOALTOLERANCEVIOLATED = int32(-5)
    CONSTCONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYRESULTINVALIDGOAL = int32(-1)
    CONSTCONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYRESULTINVALIDJOINTS = int32(-2)
    CONSTCONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYRESULTOLDHEADERTIMESTAMP = int32(-3)
    CONSTCONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYRESULTPATHTOLERANCEVIOLATED = int32(-4)
    CONSTCONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYRESULTSUCCESSFUL = int32(0)
    CONSTCONTROLMSGSMSGJOINTCOMPONENTTOLERANCEROTATION = int32(5)
    CONSTCONTROLMSGSMSGJOINTCOMPONENTTOLERANCETRANSLATION = int32(4)
    CONSTCONTROLMSGSMSGJOINTCOMPONENTTOLERANCEXAXIS = int32(1)
    CONSTCONTROLMSGSMSGJOINTCOMPONENTTOLERANCEYAXIS = int32(2)
    CONSTCONTROLMSGSMSGJOINTCOMPONENTTOLERANCEZAXIS = int32(3)
    CONSTFLEXIVMSGSMSGMODEMODEIDLE = int32(0)
    CONSTFLEXIVMSGSMSGMODEMODENRTCARTESIANMOTIONFORCE = int32(9)
    CONSTFLEXIVMSGSMSGMODEMODENRTJOINTIMPEDANCE = int32(3)
    CONSTFLEXIVMSGSMSGMODEMODENRTJOINTPOSITION = int32(5)
    CONSTFLEXIVMSGSMSGMODEMODENRTPLANEXECUTION = int32(6)
    CONSTFLEXIVMSGSMSGMODEMODENRTPRIMITIVEEXECUTION = int32(7)
    CONSTFLEXIVMSGSMSGMODEMODENRTSUPERPRIMITIVE = int32(10)
    CONSTFLEXIVMSGSMSGMODEMODERTCARTESIANMOTIONFORCE = int32(8)
    CONSTFLEXIVMSGSMSGMODEMODERTJOINTIMPEDANCE = int32(2)
    CONSTFLEXIVMSGSMSGMODEMODERTJOINTPOSITION = int32(4)
    CONSTFLEXIVMSGSMSGMODEMODERTJOINTTORQUE = int32(1)
    CONSTFLEXIVMSGSMSGMODEMODEUNKNOWN = int32(-1)
)

var sampleFrameBytes = []byte{0x00, 0x01, 0x00, 0x00, 0x06, 0x01}

func SampleFrame() []byte {
    cp := make([]byte, len(sampleFrameBytes))
    copy(cp, sampleFrameBytes)
    return cp
}

type ObservationRecord struct {
    wire []byte
    positions [2]int
    Pin uint8
    State bool
}

func SampleObservation() ObservationRecord {
    return ObservationRecord{
        Pin: uint8(6),
        State: true,
    }
}

var sampleObsReqs = [][2]int{{0, 0}, {1, 0}}

func DecodeObservation(data []byte) (ObservationRecord, bool) {
    var rec ObservationRecord
    var bits [2]uint64
    data = append([]byte(nil), data...)
    if !observation.ProjectBatchAt(data, 1, sampleObsReqs, bits[:], rec.positions[:]) { return rec, false }
    rec.wire = data
    rec.Pin = uint8(bits[0])
    rec.State = bits[1] != 0
    return rec, true
}

func (rec ObservationRecord) Encode(out []byte) (int, bool) {
    wire := rec.wire
    if wire == nil { wire = sampleFrameBytes }
    if len(out) < len(wire) { return 0, false }
    copy(out, wire)
    at0 := 4
    if rec.wire != nil { at0 = rec.positions[0] }
    out[at0] = byte(rec.Pin)
    at1 := 5
    if rec.wire != nil { at1 = rec.positions[1] }
    if rec.State { out[at1] = 1 } else { out[at1] = 0 }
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
    ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/action/GripperCommand_Feedback,control_msgs/action/GripperCommand_FeedbackMessage,control_msgs/action/GripperCommand_GetResult_Request,control_msgs/action/GripperCommand_GetResult_Response,control_msgs/action/GripperCommand_Goal,control_msgs/action/GripperCommand_Result,control_msgs/action/GripperCommand_SendGoal_Request,control_msgs/action/GripperCommand_SendGoal_Response,control_msgs/msg/GripperCommand,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,control_msgs/msg/JointTrajectoryControllerState,control_msgs/srv/QueryTrajectoryState_Request,control_msgs/srv/QueryTrajectoryState_Response,flexiv_msgs/action/Grasp_Feedback,flexiv_msgs/action/Grasp_FeedbackMessage,flexiv_msgs/action/Grasp_GetResult_Request,flexiv_msgs/action/Grasp_GetResult_Response,flexiv_msgs/action/Grasp_Goal,flexiv_msgs/action/Grasp_Result,flexiv_msgs/action/Grasp_SendGoal_Request,flexiv_msgs/action/Grasp_SendGoal_Response,flexiv_msgs/action/Move_Feedback,flexiv_msgs/action/Move_FeedbackMessage,flexiv_msgs/action/Move_GetResult_Request,flexiv_msgs/action/Move_GetResult_Response,flexiv_msgs/action/Move_Goal,",
    ",flexiv_msgs/action/Move_Result,flexiv_msgs/action/Move_SendGoal_Request,flexiv_msgs/action/Move_SendGoal_Response,flexiv_msgs/msg/Digital,flexiv_msgs/msg/GPIOStates,flexiv_msgs/msg/JointPosVel,flexiv_msgs/msg/Mode,flexiv_msgs/msg/RobotStates,flexiv_rdk/msg/CartesianCommand,flexiv_rdk/msg/CartesianCommands,flexiv_rdk/msg/JointPositionCommand,flexiv_rdk/msg/JointPositionCommands,flexiv_rdk/msg/JointTorqueCommand,flexiv_rdk/msg/JointTorqueCommands,flexiv_rdk/msg/RobotState,flexiv_rdk/msg/RobotStates,flexiv_rdk/srv/Invoke_Request,flexiv_rdk/srv/Invoke_Response,geometry_msgs/msg/Point,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseStamped,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistStamped,geometry_msgs/msg/Vector3,geometry_msgs/msg/Wrench,geometry_msgs/msg/WrenchStamped,sensor_msgs/msg/JointState,std_msgs/msg/Bool,std_msgs/msg/Header,std_srvs/srv/Trigger_Request,std_srvs/srv/Trigger_Response,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,",
}
var routeChunks = []string{
    ",/dynamic_joint_states,/external_wrench_in_base_broadcaster/external_wrench_in_base,/external_wrench_in_tcp_broadcaster/external_wrench_in_tcp,/force_torque_sensor_broadcaster/wrench,/joint_states,/rdk/getRobotStates,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rdk/Gripper/getGripperStates,/rdk/Gripper/grasp,/rdk/Gripper/move,/rdk/Gripper/stop,/rdk/Model/getCoriolisForce,",
}
var feedbackRouteChunks = []string{
    ",/dynamic_joint_states,/external_wrench_in_base_broadcaster/external_wrench_in_base,/external_wrench_in_tcp_broadcaster/external_wrench_in_tcp,/force_torque_sensor_broadcaster/wrench,/joint_states,/rdk/getRobotStates,",
}
var commandRouteChunks = []string{
    ",/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rdk/Gripper/getGripperStates,/rdk/Gripper/grasp,/rdk/Gripper/move,/rdk/Gripper/stop,/rdk/Model/getCoriolisForce,",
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

const DomainDOF = 7
const DomainControlHz = 1000
const (
    FLEXIV_MODE_IDLE int32 = 0
    FLEXIV_MODE_RT_JOINT_POSITION int32 = 1
    FLEXIV_MODE_RT_JOINT_TORQUE int32 = 2
    FLEXIV_MODE_NRT_CARTESIAN int32 = 4
    FLEXIV_MODE_NRT_PLAN_EXEC int32 = 5
    FLEXIV_GRIPPER_MOVE int32 = 1
    FLEXIV_GRIPPER_GRASP int32 = 2
    FLEXIV_FAULT_NONE int32 = 0
)

func wrosReadI32Le(b []byte, off int) int32 {
    u := uint32(b[off]) | (uint32(b[off+1]) << 8) | (uint32(b[off+2]) << 16) | (uint32(b[off+3]) << 24)
    return int32(u)
}
func wrosWriteI32Le(b []byte, off int, v int32) {
    u := uint32(v)
    b[off] = byte(u); b[off+1] = byte(u >> 8); b[off+2] = byte(u >> 16); b[off+3] = byte(u >> 24)
}

const FlexivOperationalModeCmdMagic int32 = 1464994817
type FlexivOperationalModeCmd struct {
    RdkModeCode int32
    EnableDriveBit int32
    ClearFaultBit int32
    PlanIndexId int32
    WatchdogMs int32
}
func SampleFlexivOperationalModeCmd() FlexivOperationalModeCmd {
    return FlexivOperationalModeCmd{ RdkModeCode: 2, EnableDriveBit: 1, ClearFaultBit: 1, PlanIndexId: 0, WatchdogMs: 100 }
}
func (r FlexivOperationalModeCmd) Validate() bool {
    if r.RdkModeCode < 0 || r.RdkModeCode > 7 { return false }
    if r.EnableDriveBit < 0 || r.EnableDriveBit > 1 { return false }
    if r.ClearFaultBit < 0 || r.ClearFaultBit > 1 { return false }
    if r.PlanIndexId < 0 || r.PlanIndexId > 255 { return false }
    if r.WatchdogMs < 1 || r.WatchdogMs > 2000 { return false }
    return true
}
func (r FlexivOperationalModeCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, FlexivOperationalModeCmdMagic)
    wrosWriteI32Le(out, 4, r.RdkModeCode)
    wrosWriteI32Le(out, 8, r.EnableDriveBit)
    wrosWriteI32Le(out, 12, r.ClearFaultBit)
    wrosWriteI32Le(out, 16, r.PlanIndexId)
    wrosWriteI32Le(out, 20, r.WatchdogMs)
    return 24
}
func DecodeFlexivOperationalModeCmd(data []byte) (FlexivOperationalModeCmd, bool) {
    var r FlexivOperationalModeCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != FlexivOperationalModeCmdMagic { return r, false }
    r.RdkModeCode = wrosReadI32Le(data, 4)
    r.EnableDriveBit = wrosReadI32Le(data, 8)
    r.ClearFaultBit = wrosReadI32Le(data, 12)
    r.PlanIndexId = wrosReadI32Le(data, 16)
    r.WatchdogMs = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const FlexivRtJointTorqueCmdMagic int32 = 1464994818
type FlexivRtJointTorqueCmd struct {
    ControlModeCode int32
    AxisIndex int32
    PosQMrad int32
    TorqueMnm int32
    MaxVelMradS int32
}
func SampleFlexivRtJointTorqueCmd() FlexivRtJointTorqueCmd {
    return FlexivRtJointTorqueCmd{ ControlModeCode: 2, AxisIndex: 3, PosQMrad: 400, TorqueMnm: 6500, MaxVelMradS: 1500 }
}
func (r FlexivRtJointTorqueCmd) Validate() bool {
    if r.ControlModeCode < 1 || r.ControlModeCode > 3 { return false }
    if r.AxisIndex < 0 || r.AxisIndex > 6 { return false }
    if r.PosQMrad < -3142 || r.PosQMrad > 3142 { return false }
    if r.TorqueMnm < -120000 || r.TorqueMnm > 120000 { return false }
    if r.MaxVelMradS < 50 || r.MaxVelMradS > 4000 { return false }
    return true
}
func (r FlexivRtJointTorqueCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, FlexivRtJointTorqueCmdMagic)
    wrosWriteI32Le(out, 4, r.ControlModeCode)
    wrosWriteI32Le(out, 8, r.AxisIndex)
    wrosWriteI32Le(out, 12, r.PosQMrad)
    wrosWriteI32Le(out, 16, r.TorqueMnm)
    wrosWriteI32Le(out, 20, r.MaxVelMradS)
    return 24
}
func DecodeFlexivRtJointTorqueCmd(data []byte) (FlexivRtJointTorqueCmd, bool) {
    var r FlexivRtJointTorqueCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != FlexivRtJointTorqueCmdMagic { return r, false }
    r.ControlModeCode = wrosReadI32Le(data, 4)
    r.AxisIndex = wrosReadI32Le(data, 8)
    r.PosQMrad = wrosReadI32Le(data, 12)
    r.TorqueMnm = wrosReadI32Le(data, 16)
    r.MaxVelMradS = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const FlexivCartesianImpedanceCmdMagic int32 = 1464994819
type FlexivCartesianImpedanceCmd struct {
    GripperOpCode int32
    WidthUm int32
    ForceLimitMn int32
    TransStiffNM int32
    DoPortMask int32
}
func SampleFlexivCartesianImpedanceCmd() FlexivCartesianImpedanceCmd {
    return FlexivCartesianImpedanceCmd{ GripperOpCode: 2, WidthUm: 42000, ForceLimitMn: 25000, TransStiffNM: 2500, DoPortMask: 1 }
}
func (r FlexivCartesianImpedanceCmd) Validate() bool {
    if r.GripperOpCode < 0 || r.GripperOpCode > 3 { return false }
    if r.WidthUm < 0 || r.WidthUm > 100000 { return false }
    if r.ForceLimitMn < 1000 || r.ForceLimitMn > 60000 { return false }
    if r.TransStiffNM < 100 || r.TransStiffNM > 10000 { return false }
    if r.DoPortMask < 0 || r.DoPortMask > 65535 { return false }
    return true
}
func (r FlexivCartesianImpedanceCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, FlexivCartesianImpedanceCmdMagic)
    wrosWriteI32Le(out, 4, r.GripperOpCode)
    wrosWriteI32Le(out, 8, r.WidthUm)
    wrosWriteI32Le(out, 12, r.ForceLimitMn)
    wrosWriteI32Le(out, 16, r.TransStiffNM)
    wrosWriteI32Le(out, 20, r.DoPortMask)
    return 24
}
func DecodeFlexivCartesianImpedanceCmd(data []byte) (FlexivCartesianImpedanceCmd, bool) {
    var r FlexivCartesianImpedanceCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != FlexivCartesianImpedanceCmdMagic { return r, false }
    r.GripperOpCode = wrosReadI32Le(data, 4)
    r.WidthUm = wrosReadI32Le(data, 8)
    r.ForceLimitMn = wrosReadI32Le(data, 12)
    r.TransStiffNM = wrosReadI32Le(data, 16)
    r.DoPortMask = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const FlexivRobotStatesTelemetryMagic int32 = 1464994820
type FlexivRobotStatesTelemetry struct {
    RdkModeCode int32
    FaultStateBit int32
    JointQMrad int32
    ExtForceMn int32
    DigitalInMask int32
}
func SampleFlexivRobotStatesTelemetry() FlexivRobotStatesTelemetry {
    return FlexivRobotStatesTelemetry{ RdkModeCode: 2, FaultStateBit: 0, JointQMrad: 398, ExtForceMn: 1250, DigitalInMask: 5 }
}
func (r FlexivRobotStatesTelemetry) Validate() bool {
    if r.RdkModeCode < 0 || r.RdkModeCode > 7 { return false }
    if r.FaultStateBit < 0 || r.FaultStateBit > 1 { return false }
    if r.JointQMrad < -3142 || r.JointQMrad > 3142 { return false }
    if r.ExtForceMn < -200000 || r.ExtForceMn > 200000 { return false }
    if r.DigitalInMask < 0 || r.DigitalInMask > 65535 { return false }
    return true
}
func (r FlexivRobotStatesTelemetry) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, FlexivRobotStatesTelemetryMagic)
    wrosWriteI32Le(out, 4, r.RdkModeCode)
    wrosWriteI32Le(out, 8, r.FaultStateBit)
    wrosWriteI32Le(out, 12, r.JointQMrad)
    wrosWriteI32Le(out, 16, r.ExtForceMn)
    wrosWriteI32Le(out, 20, r.DigitalInMask)
    return 24
}
func DecodeFlexivRobotStatesTelemetry(data []byte) (FlexivRobotStatesTelemetry, bool) {
    var r FlexivRobotStatesTelemetry
    if len(data) != 24 || wrosReadI32Le(data, 0) != FlexivRobotStatesTelemetryMagic { return r, false }
    r.RdkModeCode = wrosReadI32Le(data, 4)
    r.FaultStateBit = wrosReadI32Le(data, 8)
    r.JointQMrad = wrosReadI32Le(data, 12)
    r.ExtForceMn = wrosReadI32Le(data, 16)
    r.DigitalInMask = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

type FlexivModeLifecycleClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewFlexivModeLifecycleClient(c RobotClient) *FlexivModeLifecycleClient {
    return &FlexivModeLifecycleClient{Client: c, NextSeq: 1}
}
func (s *FlexivModeLifecycleClient) EnableAndSetRdkMode(cmd FlexivOperationalModeCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type FlexivRtTorqueMotionClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewFlexivRtTorqueMotionClient(c RobotClient) *FlexivRtTorqueMotionClient {
    return &FlexivRtTorqueMotionClient{Client: c, NextSeq: 1}
}
func (s *FlexivRtTorqueMotionClient) StreamJointTorqueCommand(cmd FlexivRtJointTorqueCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type FlexivCartesianGripperClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewFlexivCartesianGripperClient(c RobotClient) *FlexivCartesianGripperClient {
    return &FlexivCartesianGripperClient{Client: c, NextSeq: 1}
}
func (s *FlexivCartesianGripperClient) SetCartesianStiffnessAndGripper(cmd FlexivCartesianImpedanceCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type FlexivRobotStatesClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewFlexivRobotStatesClient(c RobotClient) *FlexivRobotStatesClient {
    return &FlexivRobotStatesClient{Client: c, NextSeq: 1}
}
func (s *FlexivRobotStatesClient) DecodeRobotStatesAndDigitalIo(cmd FlexivRobotStatesTelemetry, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitFeedbackSeq(seq, wire[:], dst)
}

var nativeMethodChunks = []string{
    ",Gripper.getGripperStates,Gripper.grasp,Gripper.move,Gripper.stop,Model.getCoriolisForce,Model.getCoriolisMatrix,Model.getGravityForce,Model.getJacobian,Model.getJacobianDot,Model.getMassMatrix,Model.reload,Model.update,Robot.clearFault,Robot.connect,Robot.disconnect,Robot.enable,Robot.executePlan,Robot.executePrimitive,Robot.getGlobalVariables,Robot.getMode,Robot.getPlanInfo,Robot.getPlanNameList,Robot.getPrimitiveStates,Robot.info,Robot.isBusy,Robot.isConnected,Robot.isEnablingButtonPressed,Robot.isEstopReleased,Robot.isFault,Robot.isOperational,Robot.isRecoveryState,Robot.isStopped,Robot.pausePlan,Robot.readDigitalInput,Robot.resetCartesianStiffness,Robot.resetMaxContactWrench,Robot.resetNullSpacePosture,Robot.runAutoRecovery,Robot.sendCartesianMotionForce,Robot.sendJointPosition,Robot.setCartesianStiffness,Robot.setForceControlAxis,Robot.setForceControlFrame,Robot.setGlobalVariables,Robot.setMaxContactWrench,Robot.setMode,Robot.setNullSpacePosture,Robot.setPassiveForceControl,Robot.stop,Robot.switchTcp,Robot.writeDigitalOutput,getRobotStates,streamCartesianMotionForce,streamJointPosition,streamJointTorque,",
}
var nativeGroupChunks = []string{
    ",flexiv_rdk,",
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
    MujocoJoint             = "joint1"
    MujocoActuator          = "joint1"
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
