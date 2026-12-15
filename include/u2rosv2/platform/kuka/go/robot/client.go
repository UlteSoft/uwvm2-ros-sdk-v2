//go:build wasm

package robot

import (
    "math"
    "strings"
    "unsafe"
    "github.com/UlteSoft/uwvm2-ros-sdk-v2/kuka/observation"
)

const (
    ExtensionModule  = "uwvm_ros_v2.platform_extension.kuka.v1"
    DefaultVersion   = uint32(131072)
    DefaultProfileID = uint32(1645821729)
    HasProfile       = true
    HasRT            = false
    BigEndianCDRFlag = uint64(1) << 32
    RMWBufferFlag    = uint64(1) << 33
    ProfileCount          = 104
    WireTypeCount         = 67
    OfficialRecordCount   = 67
    OfficialConstantCount = 76
    RouteCount            = 3575
    RouteSampleCount      = 16
    FeedbackRouteCount    = 1850
    CommandRouteCount     = 1725
    RtOpCount             = 0
    NativeMethodCount     = 24
    PROFILEEACHEAD200 = uint32(1769215551)
    PROFILEEAC130 = uint32(2434008114)
    PROFILEEAC131 = uint32(2450785733)
    PROFILEEAC140 = uint32(2722190991)
    PROFILEEAC141 = uint32(2705413372)
    PROFILEEAC200 = uint32(4204571414)
    PROFILEFRI1110 = uint32(2677494039)
    PROFILEFRI1130 = uint32(1234734253)
    PROFILEFRI1140 = uint32(3837293828)
    PROFILEFRI1150 = uint32(3405135787)
    PROFILEFRI1160 = uint32(2389311162)
    PROFILEFRI1170 = uint32(4125476705)
    PROFILEFRI250 = uint32(513508745)
    PROFILEFRI260 = uint32(240891340)
    PROFILEFRI270 = uint32(1956268531)
    PROFILEIIQKAOS2HUMBLE110 = uint32(2919605201)
    PROFILEIIQKAOS2SDKBASELINE200 = uint32(1798136452)
    PROFILEIIQKAOS2200 = uint32(1645821729)
    PROFILEIIWAMOVEIT140 = uint32(260836321)
    PROFILEIIWA110 = uint32(2635446719)
    PROFILEIIWA120 = uint32(3756711566)
    PROFILEIIWA125 = uint32(3840599661)
    PROFILEIIWA130 = uint32(1187464053)
    PROFILEIIWA231 = uint32(51942631)
    PROFILEKROSHU200200 = uint32(2628871860)
    PROFILEKROSHUHUMBLE110 = uint32(1551120567)
    PROFILEKROSHUROLLING090 = uint32(2296793338)
    PROFILEKROSHUSUNRISEDRIVER000 = uint32(943347448)
    PROFILEKROSHU001 = uint32(2108413734)
    PROFILEKROSHU002 = uint32(2091636115)
    PROFILEKROSHU003 = uint32(2074858496)
    PROFILEKROSHU004 = uint32(2192301829)
    PROFILEKROSHU005 = uint32(2175524210)
    PROFILEKROSHU006 = uint32(2158746591)
    PROFILEKROSHU007 = uint32(2141968972)
    PROFILEKROSHU090 = uint32(2402084634)
    PROFILEKROSHU091 = uint32(2418862253)
    PROFILEKROSHU092 = uint32(2368529396)
    PROFILEKROSHU100 = uint32(1859239526)
    PROFILEKROSHU110 = uint32(1974411053)
    PROFILEKROSHU200 = uint32(3283853459)
    PROFILEKSSEKI200 = uint32(3967730588)
    PROFILEKSSMXA200 = uint32(573768899)
    PROFILEKSSRSI200 = uint32(589044077)
    PROFILELBRFOXYFOXYV115115 = uint32(3816900930)
    PROFILELBRFOXY113 = uint32(2059532327)
    PROFILELBRFOXY115 = uint32(2025977089)
    PROFILELBRGALACTIC100 = uint32(1249361429)
    PROFILELBRHUMBLEFRI1200 = uint32(2174109963)
    PROFILELBRHUMBLEFRI1210 = uint32(437944420)
    PROFILELBRHUMBLEFRI1211 = uint32(454722039)
    PROFILELBRHUMBLEFRI1212 = uint32(471499658)
    PROFILELBRHUMBLEFRI1220 = uint32(726127297)
    PROFILELBRHUMBLEFRI1221 = uint32(709349678)
    PROFILELBRHUMBLEFRI1222 = uint32(692572059)
    PROFILELBRHUMBLEFRI1223 = uint32(675794440)
    PROFILELBRHUMBLEFRI2200 = uint32(3790340246)
    PROFILELBRHUMBLEFRI2210 = uint32(3915854365)
    PROFILELBRHUMBLEFRI2211 = uint32(3899076746)
    PROFILELBRHUMBLEFRI2212 = uint32(3882299127)
    PROFILELBRHUMBLEFRI2220 = uint32(943355616)
    PROFILELBRHUMBLEFRI2221 = uint32(960133235)
    PROFILELBRHUMBLEFRI2222 = uint32(976910854)
    PROFILELBRHUMBLEFRI2223 = uint32(993688473)
    PROFILELBRHUMBLE120 = uint32(2269821660)
    PROFILELBRHUMBLE121 = uint32(2286599279)
    PROFILELBRHUMBLE122 = uint32(2303376898)
    PROFILELBRHUMBLE123 = uint32(2320154517)
    PROFILELBRHUMBLE124 = uint32(2202711184)
    PROFILELBRHUMBLE125 = uint32(2219488803)
    PROFILELBRHUMBLE130 = uint32(3995541443)
    PROFILELBRHUMBLE131 = uint32(3978763824)
    PROFILELBRHUMBLE140 = uint32(2246852190)
    PROFILELBRHUMBLE141 = uint32(2263629809)
    PROFILELBRHUMBLE142 = uint32(2213296952)
    PROFILELBRHUMBLE143 = uint32(2230074571)
    PROFILELBRJAZZYFRI1JAZZYV250250 = uint32(1870294616)
    PROFILELBRJAZZYFRI1ROLLING250 = uint32(105816459)
    PROFILELBRJAZZYFRI1230 = uint32(763813541)
    PROFILELBRJAZZYFRI1240 = uint32(3345584764)
    PROFILELBRJAZZYFRI1241 = uint32(3362362383)
    PROFILELBRJAZZYFRI1242 = uint32(3379140002)
    PROFILELBRJAZZYFRI1243 = uint32(3395917621)
    PROFILELBRJAZZYFRI1250 = uint32(2923872483)
    PROFILELBRJAZZYFRI2JAZZYV250250 = uint32(3920909543)
    PROFILELBRJAZZYFRI2ROLLING250 = uint32(2569487334)
    PROFILELBRJAZZYFRI2230 = uint32(2320831212)
    PROFILELBRJAZZYFRI2240 = uint32(4034027285)
    PROFILELBRJAZZYFRI2241 = uint32(4017249666)
    PROFILELBRJAZZYFRI2242 = uint32(4000472047)
    PROFILELBRJAZZYFRI2243 = uint32(3983694428)
    PROFILELBRJAZZYFRI2250 = uint32(160772270)
    PROFILELBRMELODIC000 = uint32(3308160899)
    PROFILELBRNOETIC000 = uint32(2698457472)
    PROFILEROSINDUSTRIALHYDRO001 = uint32(2703669497)
    PROFILEROSINDUSTRIALINDIGO010 = uint32(3422665589)
    PROFILEROSINDUSTRIALMELODIC010 = uint32(878580702)
    PROFILEYOUBOTHYDRO110 = uint32(1783703798)
    PROFILEYOUBOTINDIGO112 = uint32(1277631664)
    PROFILEYOUBOT100 = uint32(3468441526)
    PROFILEYOUBOT110 = uint32(3573167293)
    PROFILEYOUBOT111 = uint32(3556389674)
    PROFILEYOUBOT112 = uint32(3539612055)
    PROFILEYOUBOT113 = uint32(3522834436)
    WIRETYPECONTROLLERMANAGERMSGSSRVSETHARDWARECOMPONENTSTATEREQUEST = uint32(10692987)
    WIRETYPEACTIONMSGSMSGGOALSTATUS = uint32(120001644)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYRESULT = uint32(190631043)
    WIRETYPEKUKADRIVERINTERFACESMSGKSSSTATUS = uint32(291740885)
    WIRETYPELIFECYCLEMSGSMSGTRANSITION = uint32(329757886)
    WIRETYPEGEOMETRYMSGSMSGVECTOR3 = uint32(330273489)
    WIRETYPESTDMSGSMSGFLOAT64 = uint32(429464344)
    WIRETYPECONTROLMSGSMSGJOINTTRAJECTORYCONTROLLERSTATE = uint32(444847766)
    WIRETYPEKUKADRIVERINTERFACESMSGKSSSTATUSARRAY = uint32(470553110)
    WIRETYPELIFECYCLEMSGSSRVGETAVAILABLETRANSITIONSRESPONSE = uint32(640635596)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYSENDGOALRESPONSE = uint32(674125851)
    WIRETYPECONTROLMSGSMSGJOINTCOMPONENTTOLERANCE = uint32(856739846)
    WIRETYPESTDMSGSMSGHEADER = uint32(1051438685)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYSENDGOALREQUEST = uint32(1082430533)
    WIRETYPEACTIONMSGSSRVCANCELGOALRESPONSE = uint32(1127843338)
    WIRETYPESTDMSGSMSGSTRING = uint32(1195749121)
    WIRETYPESTDMSGSMSGFLOAT64MULTIARRAY = uint32(1303890382)
    WIRETYPECONTROLMSGSMSGJOINTTOLERANCE = uint32(1385888647)
    WIRETYPERCLINTERFACESMSGSETPARAMETERSRESULT = uint32(1460987083)
    WIRETYPESTDMSGSMSGUINT8 = uint32(1462880640)
    WIRETYPETRAJECTORYMSGSMSGJOINTTRAJECTORY = uint32(1468727807)
    WIRETYPEKUKADRIVERINTERFACESMSGHARDWAREEVENT = uint32(1481005428)
    WIRETYPECONTROLMSGSMSGINTERFACEVALUE = uint32(1522127028)
    WIRETYPEKUKADRIVERINTERFACESMSGFRICONFIGURATION = uint32(1634692807)
    WIRETYPERCLINTERFACESMSGPARAMETERVALUE = uint32(1731710282)
    WIRETYPECONTROLLERMANAGERMSGSSRVSWITCHCONTROLLERRESPONSE = uint32(1928177903)
    WIRETYPELIFECYCLEMSGSSRVGETAVAILABLETRANSITIONSREQUEST = uint32(2003436992)
    WIRETYPESTDMSGSMSGUINT32 = uint32(2004587353)
    WIRETYPESTDMSGSMSGMULTIARRAYDIMENSION = uint32(2007778622)
    WIRETYPETRAJECTORYMSGSMSGMULTIDOFJOINTTRAJECTORYPOINT = uint32(2062206021)
    WIRETYPEBUILTININTERFACESMSGDURATION = uint32(2076999440)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYGETRESULTREQUEST = uint32(2078656193)
    WIRETYPEKUKADRIVERINTERFACESMSGFRISTATE = uint32(2115202616)
    WIRETYPELIFECYCLEMSGSMSGSTATE = uint32(2124629306)
    WIRETYPETRAJECTORYMSGSMSGMULTIDOFJOINTTRAJECTORY = uint32(2170580265)
    WIRETYPERCLINTERFACESSRVSETPARAMETERSRESPONSE = uint32(2224074000)
    WIRETYPECONTROLLERMANAGERMSGSSRVSWITCHCONTROLLERREQUEST = uint32(2434480433)
    WIRETYPECONTROLMSGSSRVQUERYTRAJECTORYSTATEREQUEST = uint32(2478991880)
    WIRETYPERCLINTERFACESSRVSETPARAMETERSREQUEST = uint32(2503681276)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYGOAL = uint32(2709551861)
    WIRETYPEGEOMETRYMSGSMSGTWIST = uint32(2728878210)
    WIRETYPEBUILTININTERFACESMSGTIME = uint32(2749373673)
    WIRETYPELIFECYCLEMSGSSRVGETSTATERESPONSE = uint32(2777044750)
    WIRETYPECONTROLMSGSSRVQUERYTRAJECTORYSTATERESPONSE = uint32(2793640100)
    WIRETYPESENSORMSGSMSGJOINTSTATE = uint32(2818941008)
    WIRETYPESTDMSGSMSGBOOL = uint32(2889004680)
    WIRETYPEKUKADRIVERINTERFACESMSGFRISTATEARRAY = uint32(2970347861)
    WIRETYPEACTIONMSGSSRVCANCELGOALREQUEST = uint32(2975255862)
    WIRETYPERCLINTERFACESMSGPARAMETER = uint32(3050940005)
    WIRETYPESTDMSGSMSGMULTIARRAYLAYOUT = uint32(3073711352)
    WIRETYPELIFECYCLEMSGSSRVCHANGESTATERESPONSE = uint32(3079258384)
    WIRETYPELIFECYCLEMSGSSRVGETAVAILABLESTATESREQUEST = uint32(3404056546)
    WIRETYPELIFECYCLEMSGSSRVCHANGESTATEREQUEST = uint32(3411689724)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYFEEDBACKMESSAGE = uint32(3490289368)
    WIRETYPEGEOMETRYMSGSMSGQUATERNION = uint32(3542516987)
    WIRETYPELIFECYCLEMSGSMSGTRANSITIONDESCRIPTION = uint32(3590859424)
    WIRETYPECONTROLLERMANAGERMSGSSRVSETHARDWARECOMPONENTSTATERESPONSE = uint32(3591148025)
    WIRETYPELIFECYCLEMSGSSRVGETSTATEREQUEST = uint32(3595526178)
    WIRETYPEACTIONMSGSMSGGOALINFO = uint32(3610239674)
    WIRETYPEGEOMETRYMSGSMSGTRANSFORM = uint32(3634546013)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYGETRESULTRESPONSE = uint32(3637406015)
    WIRETYPEACTIONMSGSMSGGOALSTATUSARRAY = uint32(3690838273)
    WIRETYPETRAJECTORYMSGSMSGJOINTTRAJECTORYPOINT = uint32(3732943991)
    WIRETYPECONTROLMSGSMSGDYNAMICINTERFACEGROUPVALUES = uint32(3962115201)
    WIRETYPEUNIQUEIDENTIFIERMSGSMSGUUID = uint32(4013926049)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYFEEDBACK = uint32(4103457345)
    WIRETYPELIFECYCLEMSGSSRVGETAVAILABLESTATESRESPONSE = uint32(4274181070)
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
    CONSTCONTROLLERMANAGERMSGSSRVSWITCHCONTROLLERREQUESTAUTO = int32(3)
    CONSTCONTROLLERMANAGERMSGSSRVSWITCHCONTROLLERREQUESTBESTEFFORT = int32(1)
    CONSTCONTROLLERMANAGERMSGSSRVSWITCHCONTROLLERREQUESTFORCEAUTO = int32(4)
    CONSTCONTROLLERMANAGERMSGSSRVSWITCHCONTROLLERREQUESTSTRICT = int32(2)
    CONSTKUKADRIVERINTERFACESMSGKSSSTATUSAUT = int32(3)
    CONSTKUKADRIVERINTERFACESMSGKSSSTATUSCARTESIANPOSITIONCONTROL = int32(5)
    CONSTKUKADRIVERINTERFACESMSGKSSSTATUSEXT = int32(4)
    CONSTKUKADRIVERINTERFACESMSGKSSSTATUSJOINTPOSITIONCONTROL = int32(1)
    CONSTKUKADRIVERINTERFACESMSGKSSSTATUSRSI12MS = int32(2)
    CONSTKUKADRIVERINTERFACESMSGKSSSTATUSRSI4MS = int32(1)
    CONSTKUKADRIVERINTERFACESMSGKSSSTATUST1 = int32(1)
    CONSTKUKADRIVERINTERFACESMSGKSSSTATUST2 = int32(2)
    CONSTKUKADRIVERINTERFACESMSGKSSSTATUSUNSPECIFIED = int32(0)
    CONSTLIFECYCLEMSGSMSGSTATEPRIMARYSTATEACTIVE = int32(3)
    CONSTLIFECYCLEMSGSMSGSTATEPRIMARYSTATEFINALIZED = int32(4)
    CONSTLIFECYCLEMSGSMSGSTATEPRIMARYSTATEINACTIVE = int32(2)
    CONSTLIFECYCLEMSGSMSGSTATEPRIMARYSTATEUNCONFIGURED = int32(1)
    CONSTLIFECYCLEMSGSMSGSTATEPRIMARYSTATEUNKNOWN = int32(0)
    CONSTLIFECYCLEMSGSMSGSTATETRANSITIONSTATEACTIVATING = int32(13)
    CONSTLIFECYCLEMSGSMSGSTATETRANSITIONSTATECLEANINGUP = int32(11)
    CONSTLIFECYCLEMSGSMSGSTATETRANSITIONSTATECONFIGURING = int32(10)
    CONSTLIFECYCLEMSGSMSGSTATETRANSITIONSTATEDEACTIVATING = int32(14)
    CONSTLIFECYCLEMSGSMSGSTATETRANSITIONSTATEERRORPROCESSING = int32(15)
    CONSTLIFECYCLEMSGSMSGSTATETRANSITIONSTATESHUTTINGDOWN = int32(12)
    CONSTLIFECYCLEMSGSMSGTRANSITIONTRANSITIONACTIVATE = int32(3)
    CONSTLIFECYCLEMSGSMSGTRANSITIONTRANSITIONACTIVESHUTDOWN = int32(7)
    CONSTLIFECYCLEMSGSMSGTRANSITIONTRANSITIONCALLBACKERROR = int32(99)
    CONSTLIFECYCLEMSGSMSGTRANSITIONTRANSITIONCALLBACKFAILURE = int32(98)
    CONSTLIFECYCLEMSGSMSGTRANSITIONTRANSITIONCALLBACKSUCCESS = int32(97)
    CONSTLIFECYCLEMSGSMSGTRANSITIONTRANSITIONCLEANUP = int32(2)
    CONSTLIFECYCLEMSGSMSGTRANSITIONTRANSITIONCONFIGURE = int32(1)
    CONSTLIFECYCLEMSGSMSGTRANSITIONTRANSITIONCREATE = int32(0)
    CONSTLIFECYCLEMSGSMSGTRANSITIONTRANSITIONDEACTIVATE = int32(4)
    CONSTLIFECYCLEMSGSMSGTRANSITIONTRANSITIONDESTROY = int32(8)
    CONSTLIFECYCLEMSGSMSGTRANSITIONTRANSITIONINACTIVESHUTDOWN = int32(6)
    CONSTLIFECYCLEMSGSMSGTRANSITIONTRANSITIONONACTIVATEERROR = int32(32)
    CONSTLIFECYCLEMSGSMSGTRANSITIONTRANSITIONONACTIVATEFAILURE = int32(31)
    CONSTLIFECYCLEMSGSMSGTRANSITIONTRANSITIONONACTIVATESUCCESS = int32(30)
    CONSTLIFECYCLEMSGSMSGTRANSITIONTRANSITIONONCLEANUPERROR = int32(22)
    CONSTLIFECYCLEMSGSMSGTRANSITIONTRANSITIONONCLEANUPFAILURE = int32(21)
    CONSTLIFECYCLEMSGSMSGTRANSITIONTRANSITIONONCLEANUPSUCCESS = int32(20)
    CONSTLIFECYCLEMSGSMSGTRANSITIONTRANSITIONONCONFIGUREERROR = int32(12)
    CONSTLIFECYCLEMSGSMSGTRANSITIONTRANSITIONONCONFIGUREFAILURE = int32(11)
    CONSTLIFECYCLEMSGSMSGTRANSITIONTRANSITIONONCONFIGURESUCCESS = int32(10)
    CONSTLIFECYCLEMSGSMSGTRANSITIONTRANSITIONONDEACTIVATEERROR = int32(42)
    CONSTLIFECYCLEMSGSMSGTRANSITIONTRANSITIONONDEACTIVATEFAILURE = int32(41)
    CONSTLIFECYCLEMSGSMSGTRANSITIONTRANSITIONONDEACTIVATESUCCESS = int32(40)
    CONSTLIFECYCLEMSGSMSGTRANSITIONTRANSITIONONERRORERROR = int32(62)
    CONSTLIFECYCLEMSGSMSGTRANSITIONTRANSITIONONERRORFAILURE = int32(61)
    CONSTLIFECYCLEMSGSMSGTRANSITIONTRANSITIONONERRORSUCCESS = int32(60)
    CONSTLIFECYCLEMSGSMSGTRANSITIONTRANSITIONONSHUTDOWNERROR = int32(52)
    CONSTLIFECYCLEMSGSMSGTRANSITIONTRANSITIONONSHUTDOWNFAILURE = int32(51)
    CONSTLIFECYCLEMSGSMSGTRANSITIONTRANSITIONONSHUTDOWNSUCCESS = int32(50)
    CONSTLIFECYCLEMSGSMSGTRANSITIONTRANSITIONUNCONFIGUREDSHUTDOWN = int32(5)
)

var sampleFrameBytes = []byte{0x00, 0x01, 0x00, 0x00, 0x00, 0x02, 0x01, 0x00, 0x00, 0x00, 0x00, 0x03, 0x00}

func SampleFrame() []byte {
    cp := make([]byte, len(sampleFrameBytes))
    copy(cp, sampleFrameBytes)
    return cp
}

type ObservationRecord struct {
    wire []byte
    positions [4]int
    CycleTime uint8
    DrivesPowered bool
    GuardStop bool
    OperationMode uint8
}

func SampleObservation() ObservationRecord {
    return ObservationRecord{
        CycleTime: uint8(2),
        DrivesPowered: true,
        GuardStop: false,
        OperationMode: uint8(3),
    }
}

var sampleObsReqs = [][2]int{{1, 0}, {2, 0}, {4, 0}, {7, 0}}

func DecodeObservation(data []byte) (ObservationRecord, bool) {
    var rec ObservationRecord
    var bits [4]uint64
    data = append([]byte(nil), data...)
    if !observation.ProjectBatchAt(data, 1, sampleObsReqs, bits[:], rec.positions[:]) { return rec, false }
    rec.wire = data
    rec.CycleTime = uint8(bits[0])
    rec.DrivesPowered = bits[1] != 0
    rec.GuardStop = bits[2] != 0
    rec.OperationMode = uint8(bits[3])
    return rec, true
}

func (rec ObservationRecord) Encode(out []byte) (int, bool) {
    wire := rec.wire
    if wire == nil { wire = sampleFrameBytes }
    if len(out) < len(wire) { return 0, false }
    copy(out, wire)
    at0 := 5
    if rec.wire != nil { at0 = rec.positions[0] }
    out[at0] = byte(rec.CycleTime)
    at1 := 6
    if rec.wire != nil { at1 = rec.positions[1] }
    if rec.DrivesPowered { out[at1] = 1 } else { out[at1] = 0 }
    at2 := 8
    if rec.wire != nil { at2 = rec.positions[2] }
    if rec.GuardStop { out[at2] = 1 } else { out[at2] = 0 }
    at3 := 11
    if rec.wire != nil { at3 = rec.positions[3] }
    out[at3] = byte(rec.OperationMode)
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
    ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/DynamicInterfaceGroupValues,control_msgs/msg/InterfaceValue,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,control_msgs/msg/JointTrajectoryControllerState,control_msgs/srv/QueryTrajectoryState_Request,control_msgs/srv/QueryTrajectoryState_Response,controller_manager_msgs/srv/SetHardwareComponentState_Request,controller_manager_msgs/srv/SetHardwareComponentState_Response,controller_manager_msgs/srv/SwitchController_Request,controller_manager_msgs/srv/SwitchController_Response,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/Vector3,kuka_driver_interfaces/msg/FRIState,kuka_driver_interfaces/msg/FRIStateArray,kuka_driver_interfaces/msg/FriConfiguration,kuka_driver_interfaces/msg/HardwareEvent,kuka_driver_interfaces/msg/KssStatus,kuka_driver_interfaces/msg/KssStatusArray,lifecycle_msgs/msg/State,lifecycle_msgs/msg/Transition,lifecycle_msgs/msg/TransitionDescription,lifecycle_msgs/srv/ChangeState_Request,lifecycle_msgs/srv/ChangeState_Response,lifecycle_msgs/srv/GetAvailableStates_Request,lifecycle_msgs/srv/GetAvailableStates_Response,",
    ",lifecycle_msgs/srv/GetAvailableTransitions_Request,lifecycle_msgs/srv/GetAvailableTransitions_Response,lifecycle_msgs/srv/GetState_Request,lifecycle_msgs/srv/GetState_Response,rcl_interfaces/msg/Parameter,rcl_interfaces/msg/ParameterValue,rcl_interfaces/msg/SetParametersResult,rcl_interfaces/srv/SetParameters_Request,rcl_interfaces/srv/SetParameters_Response,sensor_msgs/msg/JointState,std_msgs/msg/Bool,std_msgs/msg/Float64,std_msgs/msg/Float64MultiArray,std_msgs/msg/Header,std_msgs/msg/MultiArrayDimension,std_msgs/msg/MultiArrayLayout,std_msgs/msg/String,std_msgs/msg/UInt32,std_msgs/msg/UInt8,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,",
}
var routeChunks = []string{
    ",/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/robot_manager/get_available_states,/robot_manager/get_available_transitions,/robot_manager/get_state,/robot_manager/get_transition_graph,/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState,/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel,/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile,/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring,/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring,",
}
var feedbackRouteChunks = []string{
    ",/eac/MotionStateExternal,",
}
var commandRouteChunks = []string{
    ",/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/robot_manager/get_available_states,/robot_manager/get_available_transitions,/robot_manager/get_state,/robot_manager/get_transition_graph,/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState,/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel,/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile,/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring,/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring,",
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
    KUKA_FRI_SESSION_IDLE int32 = 1
    KUKA_FRI_MONITORING_READY int32 = 2
    KUKA_FRI_COMMANDING_WAIT int32 = 3
    KUKA_FRI_COMMANDING_ACTIVE int32 = 4
    KUKA_CTRL_POSITION int32 = 10
    KUKA_CTRL_JOINT_IMPEDANCE int32 = 20
    KUKA_SAFETY_NORMAL int32 = 0
    KUKA_DRIVES_ENABLE int32 = 1
)

func wrosReadI32Le(b []byte, off int) int32 {
    u := uint32(b[off]) | (uint32(b[off+1]) << 8) | (uint32(b[off+2]) << 16) | (uint32(b[off+3]) << 24)
    return int32(u)
}
func wrosWriteI32Le(b []byte, off int, v int32) {
    u := uint32(v)
    b[off] = byte(u); b[off+1] = byte(u >> 8); b[off+2] = byte(u >> 16); b[off+3] = byte(u >> 24)
}

const KukaFriSessionModeCmdMagic int32 = 1464996097
type KukaFriSessionModeCmd struct {
    SessionStateReq int32
    CtrlModeCode int32
    DrivesEnableBit int32
    SafetyAckBit int32
    SampleRateMs int32
}
func SampleKukaFriSessionModeCmd() KukaFriSessionModeCmd {
    return KukaFriSessionModeCmd{ SessionStateReq: 4, CtrlModeCode: 20, DrivesEnableBit: 1, SafetyAckBit: 1, SampleRateMs: 1 }
}
func (r KukaFriSessionModeCmd) Validate() bool {
    if r.SessionStateReq < 1 || r.SessionStateReq > 5 { return false }
    if r.CtrlModeCode < 10 || r.CtrlModeCode > 30 { return false }
    if r.DrivesEnableBit < 0 || r.DrivesEnableBit > 1 { return false }
    if r.SafetyAckBit < 0 || r.SafetyAckBit > 1 { return false }
    if r.SampleRateMs < 1 || r.SampleRateMs > 20 { return false }
    return true
}
func (r KukaFriSessionModeCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, KukaFriSessionModeCmdMagic)
    wrosWriteI32Le(out, 4, r.SessionStateReq)
    wrosWriteI32Le(out, 8, r.CtrlModeCode)
    wrosWriteI32Le(out, 12, r.DrivesEnableBit)
    wrosWriteI32Le(out, 16, r.SafetyAckBit)
    wrosWriteI32Le(out, 20, r.SampleRateMs)
    return 24
}
func DecodeKukaFriSessionModeCmd(data []byte) (KukaFriSessionModeCmd, bool) {
    var r KukaFriSessionModeCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != KukaFriSessionModeCmdMagic { return r, false }
    r.SessionStateReq = wrosReadI32Le(data, 4)
    r.CtrlModeCode = wrosReadI32Le(data, 8)
    r.DrivesEnableBit = wrosReadI32Le(data, 12)
    r.SafetyAckBit = wrosReadI32Le(data, 16)
    r.SampleRateMs = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const KukaFriJointTorqueCmdMagic int32 = 1464996098
type KukaFriJointTorqueCmd struct {
    AxisIndex int32
    PosQMrad int32
    StiffnessNmRad int32
    DampingPermille int32
    TorqueOverlayMnm int32
}
func SampleKukaFriJointTorqueCmd() KukaFriJointTorqueCmd {
    return KukaFriJointTorqueCmd{ AxisIndex: 3, PosQMrad: 500, StiffnessNmRad: 450, DampingPermille: 700, TorqueOverlayMnm: 8000 }
}
func (r KukaFriJointTorqueCmd) Validate() bool {
    if r.AxisIndex < 0 || r.AxisIndex > 6 { return false }
    if r.PosQMrad < -2967 || r.PosQMrad > 2967 { return false }
    if r.StiffnessNmRad < 0 || r.StiffnessNmRad > 3000 { return false }
    if r.DampingPermille < 0 || r.DampingPermille > 1000 { return false }
    if r.TorqueOverlayMnm < -176000 || r.TorqueOverlayMnm > 176000 { return false }
    return true
}
func (r KukaFriJointTorqueCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, KukaFriJointTorqueCmdMagic)
    wrosWriteI32Le(out, 4, r.AxisIndex)
    wrosWriteI32Le(out, 8, r.PosQMrad)
    wrosWriteI32Le(out, 12, r.StiffnessNmRad)
    wrosWriteI32Le(out, 16, r.DampingPermille)
    wrosWriteI32Le(out, 20, r.TorqueOverlayMnm)
    return 24
}
func DecodeKukaFriJointTorqueCmd(data []byte) (KukaFriJointTorqueCmd, bool) {
    var r KukaFriJointTorqueCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != KukaFriJointTorqueCmdMagic { return r, false }
    r.AxisIndex = wrosReadI32Le(data, 4)
    r.PosQMrad = wrosReadI32Le(data, 8)
    r.StiffnessNmRad = wrosReadI32Le(data, 12)
    r.DampingPermille = wrosReadI32Le(data, 16)
    r.TorqueOverlayMnm = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const KukaRsiCartesianCmdMagic int32 = 1464996099
type KukaRsiCartesianCmd struct {
    RsiFrameId int32
    DxUm int32
    DyUm int32
    DzUm int32
    KrcDoutMask int32
}
func SampleKukaRsiCartesianCmd() KukaRsiCartesianCmd {
    return KukaRsiCartesianCmd{ RsiFrameId: 42, DxUm: 1200, DyUm: -500, DzUm: 800, KrcDoutMask: 1 }
}
func (r KukaRsiCartesianCmd) Validate() bool {
    if r.RsiFrameId < 1 || r.RsiFrameId > 99999 { return false }
    if r.DxUm < -50000 || r.DxUm > 50000 { return false }
    if r.DyUm < -50000 || r.DyUm > 50000 { return false }
    if r.DzUm < -50000 || r.DzUm > 50000 { return false }
    if r.KrcDoutMask < 0 || r.KrcDoutMask > 255 { return false }
    return true
}
func (r KukaRsiCartesianCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, KukaRsiCartesianCmdMagic)
    wrosWriteI32Le(out, 4, r.RsiFrameId)
    wrosWriteI32Le(out, 8, r.DxUm)
    wrosWriteI32Le(out, 12, r.DyUm)
    wrosWriteI32Le(out, 16, r.DzUm)
    wrosWriteI32Le(out, 20, r.KrcDoutMask)
    return 24
}
func DecodeKukaRsiCartesianCmd(data []byte) (KukaRsiCartesianCmd, bool) {
    var r KukaRsiCartesianCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != KukaRsiCartesianCmdMagic { return r, false }
    r.RsiFrameId = wrosReadI32Le(data, 4)
    r.DxUm = wrosReadI32Le(data, 8)
    r.DyUm = wrosReadI32Le(data, 12)
    r.DzUm = wrosReadI32Le(data, 16)
    r.KrcDoutMask = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const KukaFriMonitorTelemetryMagic int32 = 1464996100
type KukaFriMonitorTelemetry struct {
    SessionStateCode int32
    TrackingPerfPct int32
    MeasQMrad int32
    ExtTauMnm int32
    KssDrivesOnBit int32
}
func SampleKukaFriMonitorTelemetry() KukaFriMonitorTelemetry {
    return KukaFriMonitorTelemetry{ SessionStateCode: 4, TrackingPerfPct: 98, MeasQMrad: 499, ExtTauMnm: 650, KssDrivesOnBit: 1 }
}
func (r KukaFriMonitorTelemetry) Validate() bool {
    if r.SessionStateCode < 1 || r.SessionStateCode > 5 { return false }
    if r.TrackingPerfPct < 0 || r.TrackingPerfPct > 100 { return false }
    if r.MeasQMrad < -2967 || r.MeasQMrad > 2967 { return false }
    if r.ExtTauMnm < -176000 || r.ExtTauMnm > 176000 { return false }
    if r.KssDrivesOnBit < 0 || r.KssDrivesOnBit > 1 { return false }
    return true
}
func (r KukaFriMonitorTelemetry) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, KukaFriMonitorTelemetryMagic)
    wrosWriteI32Le(out, 4, r.SessionStateCode)
    wrosWriteI32Le(out, 8, r.TrackingPerfPct)
    wrosWriteI32Le(out, 12, r.MeasQMrad)
    wrosWriteI32Le(out, 16, r.ExtTauMnm)
    wrosWriteI32Le(out, 20, r.KssDrivesOnBit)
    return 24
}
func DecodeKukaFriMonitorTelemetry(data []byte) (KukaFriMonitorTelemetry, bool) {
    var r KukaFriMonitorTelemetry
    if len(data) != 24 || wrosReadI32Le(data, 0) != KukaFriMonitorTelemetryMagic { return r, false }
    r.SessionStateCode = wrosReadI32Le(data, 4)
    r.TrackingPerfPct = wrosReadI32Le(data, 8)
    r.MeasQMrad = wrosReadI32Le(data, 12)
    r.ExtTauMnm = wrosReadI32Le(data, 16)
    r.KssDrivesOnBit = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

type KukaFriSessionClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewKukaFriSessionClient(c RobotClient) *KukaFriSessionClient {
    return &KukaFriSessionClient{Client: c, NextSeq: 1}
}
func (s *KukaFriSessionClient) ConfigureFriSessionMode(cmd KukaFriSessionModeCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type KukaFriJointOverlayClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewKukaFriJointOverlayClient(c RobotClient) *KukaFriJointOverlayClient {
    return &KukaFriJointOverlayClient{Client: c, NextSeq: 1}
}
func (s *KukaFriJointOverlayClient) SendFriJointImpedanceCmd(cmd KukaFriJointTorqueCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type KukaRsiCartesianIoClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewKukaRsiCartesianIoClient(c RobotClient) *KukaRsiCartesianIoClient {
    return &KukaRsiCartesianIoClient{Client: c, NextSeq: 1}
}
func (s *KukaRsiCartesianIoClient) SendRsiCartesianCorr(cmd KukaRsiCartesianCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type KukaFriMonitorClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewKukaFriMonitorClient(c RobotClient) *KukaFriMonitorClient {
    return &KukaFriMonitorClient{Client: c, NextSeq: 1}
}
func (s *KukaFriMonitorClient) ReadKssAndFriTelemetry(cmd KukaFriMonitorTelemetry, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitFeedbackSeq(seq, wire[:], dst)
}

var nativeMethodChunks = []string{
    ",kuka.fri.CartesianVector,kuka.fri.ConnectionInfo,kuka.fri.FRICommandMessage,kuka.fri.FRIMonitoringMessage,kuka.fri.FriIOValue,kuka.fri.JointValues,kuka.fri.MessageCommandData,kuka.fri.MessageHeader,kuka.fri.MessageIpoData,kuka.fri.MessageMonitorData,kuka.fri.QuaternionTransformation,kuka.fri.RedundancyInformation,kuka.fri.RobotInfo,kuka.fri.TimeStamp,kuka/fri_wire/FRICommandMessage,kuka/fri_wire/FRIMonitoringMessage,kuka::fri::ClientApplication::connect,kuka::fri::ClientApplication::step,kuka::fri::ClientApplication::disconnect,kuka::fri::LBRClient::waitForCommand,kuka::fri::LBRClient::command,kuka::fri::LBRClient::monitor,kuka::fri::LBRState::getMeasuredJointPosition,kuka::fri::LBRCommand::setJointPosition,",
}
var nativeGroupChunks = []string{
    ",vendor_native,",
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
    MujocoActuator          = "actuator1"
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
