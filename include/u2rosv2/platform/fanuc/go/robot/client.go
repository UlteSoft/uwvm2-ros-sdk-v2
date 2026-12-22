//go:build wasm

package robot

import (
    "math"
    "strings"
    "unsafe"
    "github.com/UlteSoft/uwvm2-ros-sdk-v2/fanuc/observation"
)

const (
    ExtensionModule  = "uwvm_ros_v2.platform_extension.fanuc.v1"
    DefaultVersion   = uint32(132352)
    DefaultProfileID = uint32(1130163310)
    HasProfile       = true
    HasRT            = false
    BigEndianCDRFlag = uint64(1) << 32
    RMWBufferFlag    = uint64(1) << 33
    ProfileCount          = 28
    WireTypeCount         = 151
    OfficialRecordCount   = 151
    OfficialConstantCount = 102
    RouteCount            = 1274
    RouteSampleCount      = 16
    FeedbackRouteCount    = 449
    CommandRouteCount     = 825
    RtOpCount             = 0
    NativeMethodCount     = 65
    PROFILEGROOVY010 = uint32(2064046720)
    PROFILEHUMBLE100 = uint32(2366703953)
    PROFILEHUMBLE101 = uint32(2349926334)
    PROFILEHUMBLE102 = uint32(2333148715)
    PROFILEHUMBLE103 = uint32(2316371096)
    PROFILEHUMBLE104 = uint32(2433814429)
    PROFILEHUMBLE110 = uint32(640984170)
    PROFILEHUMBLE111 = uint32(657761789)
    PROFILEHUMBLE120 = uint32(3793898267)
    PROFILEHUMBLE121 = uint32(3777120648)
    PROFILEHUMBLE122 = uint32(3827453505)
    PROFILEHUMBLE123 = uint32(3810675886)
    PROFILEHUMBLE130 = uint32(2068178484)
    PROFILEHUMBLE140 = uint32(1633839325)
    PROFILEHUMBLE150 = uint32(1508325206)
    PROFILEHUMBLE160 = uint32(3066256519)
    PROFILEHUMBLE170 = uint32(2956307872)
    PROFILEHYDRO032 = uint32(835905910)
    PROFILEINDIGO050 = uint32(159277864)
    PROFILEJAZZY200 = uint32(1436092777)
    PROFILEJAZZY210 = uint32(4005340290)
    PROFILEJAZZY220 = uint32(2878852563)
    PROFILEJAZZY230 = uint32(3290222252)
    PROFILEJAZZY240 = uint32(708451029)
    PROFILEJAZZY250 = uint32(1130163310)
    PROFILEKINETIC051 = uint32(2777073044)
    PROFILEMELODIC051 = uint32(2169937686)
    PROFILENOETIC060 = uint32(1779330961)
    WIRETYPEFANUCMSGSMSGNUMREGCMD = uint32(7549850)
    WIRETYPEFANUCSTREAMMSGSTOPPACKET = uint32(4217298)
    WIRETYPEFANUCMSGSSRVSETPAYLOADVALUERESPONSE = uint32(76365647)
    WIRETYPERMIMSGSSRVADDMOTIONINSTRUCTIONRESPONSE = uint32(91557056)
    WIRETYPEFANUCMSGSSRVGETPAYLOADCOMPRESPONSE = uint32(98146261)
    WIRETYPEACTIONMSGSMSGGOALSTATUS = uint32(120001644)
    WIRETYPESTDMSGSMSGINT32 = uint32(122833988)
    WIRETYPEFANUCMSGSSRVGETPAYLOADIDREQUEST = uint32(128706345)
    WIRETYPEFANUCMSGSSRVGETPAYLOADVALUEREQUEST = uint32(188206925)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYRESULT = uint32(190631043)
    WIRETYPEFANUCMSGSSRVGETPAYLOADVALUERESPONSE = uint32(203924403)
    WIRETYPEFANUCSTREAMMSGCONTROLLERCAPABILITYPACKET = uint32(309950424)
    WIRETYPEFANUCMSGSMSGFORCESENSOR = uint32(327343621)
    WIRETYPEGEOMETRYMSGSMSGVECTOR3 = uint32(330273489)
    WIRETYPEFANUCSTREAMMSGTHRESHOLDPACKET = uint32(360963097)
    WIRETYPEFANUCMSGSSRVCFGFORCESENSORRESPONSE = uint32(364947643)
    WIRETYPECONTROLMSGSMSGJOINTTRAJECTORYCONTROLLERSTATE = uint32(444847766)
    WIRETYPEFANUCMSGSSRVGETUTOOLDATAREQUEST = uint32(468073363)
    WIRETYPEFANUCMSGSSRVGETNUMREGREQUEST = uint32(510452556)
    WIRETYPERMIMSGSSRVADDWAITDINREQUEST = uint32(555678950)
    WIRETYPEFANUCMSGSSRVSETBOOLIOREQUEST = uint32(597069742)
    WIRETYPEFANUCMSGSSRVSETPAYLOADCOMPREQUEST = uint32(597920491)
    WIRETYPEFANUCMSGSSRVSETANALOGIORESPONSE = uint32(610618826)
    WIRETYPEFANUCMSGSMSGANALOGIOSTATE = uint32(629255185)
    WIRETYPEFANUCMSGSMSGNUMREGSTATE = uint32(629370855)
    WIRETYPEFANUCMSGSSRVSETUFRAMEUTOOLRESPONSE = uint32(657640201)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYSENDGOALRESPONSE = uint32(674125851)
    WIRETYPEFANUCMSGSSRVGETANALOGIOREQUEST = uint32(694009218)
    WIRETYPEFANUCMSGSMSGROBOTSTATUSEXT = uint32(726096617)
    WIRETYPEFANUCMSGSSRVSETPOSREGRESPONSE = uint32(759866790)
    WIRETYPEFANUCMSGSSRVGETANALOGIORESPONSE = uint32(828454894)
    WIRETYPECONTROLMSGSMSGJOINTCOMPONENTTOLERANCE = uint32(856739846)
    WIRETYPEFANUCMSGSMSGCONNECTIONSTATUS = uint32(874311890)
    WIRETYPEFANUCMSGSSRVCFGFORCESENSORREQUEST = uint32(881556581)
    WIRETYPEFANUCMSGSSRVSETNUMREGRESPONSE = uint32(950062172)
    WIRETYPERMIMSGSMSGCOMMANDOPTIONS = uint32(1010178396)
    WIRETYPESTDMSGSMSGHEADER = uint32(1051438685)
    WIRETYPERMIMSGSSRVADDSETUTOOLREQUEST = uint32(1059825103)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYSENDGOALREQUEST = uint32(1082430533)
    WIRETYPEACTIONMSGSSRVCANCELGOALRESPONSE = uint32(1127843338)
    WIRETYPEFANUCMSGSSRVGETUFRAMEUTOOLRESPONSE = uint32(1146895861)
    WIRETYPEFANUCMSGSSRVRESETREQUEST = uint32(1218254545)
    WIRETYPEFANUCSTREAMMSGSTARTPACKET = uint32(1218665202)
    WIRETYPERMIMSGSMSGCALLPARAM = uint32(1258377254)
    WIRETYPESTDMSGSMSGFLOAT64MULTIARRAY = uint32(1303890382)
    WIRETYPECONTROLMSGSMSGJOINTTOLERANCE = uint32(1385888647)
    WIRETYPEFANUCMSGSSRVSETUFRAMEDATARESPONSE = uint32(1393132770)
    WIRETYPEFANUCMSGSMSGIOCMD = uint32(1454616436)
    WIRETYPEFANUCMSGSSRVSETGROUPIORESPONSE = uint32(1466235283)
    WIRETYPETRAJECTORYMSGSMSGJOINTTRAJECTORY = uint32(1468727807)
    WIRETYPEFANUCMSGSSRVSETUFRAMEDATAREQUEST = uint32(1480773790)
    WIRETYPEFANUCMSGSSRVGETPAYLOADCOMPREQUEST = uint32(1489170575)
    WIRETYPEFANUCMSGSSRVSETPAYLOADCOMPRESPONSE = uint32(1491160425)
    WIRETYPEFANUCMSGSSRVSETUFRAMEUTOOLREQUEST = uint32(1600041227)
    WIRETYPERMIMSGSSRVADDCALLRESPONSE = uint32(1699882006)
    WIRETYPERMIMSGSMSGJOINT = uint32(1711735479)
    WIRETYPERMIMSGSSRVADDSETUFRAMERESPONSE = uint32(1728292410)
    WIRETYPEFANUCMSGSMSGNUMREG = uint32(1748400066)
    WIRETYPEFANUCMSGSSRVSETPAYLOADIDRESPONSE = uint32(1772975811)
    WIRETYPERMIMSGSMSGMOTIONINSTRUCTIONOPTIONS = uint32(1776930149)
    WIRETYPEFANUCMSGSMSGBOOLIO = uint32(1798212948)
    WIRETYPEFANUCMSGSSRVSETGROUPIOREQUEST = uint32(1819070637)
    WIRETYPEFANUCSTREAMMSGROBOTSTATUSPACKET = uint32(1831910208)
    WIRETYPERMIMSGSSRVADDMOTIONINSTRUCTIONREQUEST = uint32(1904241964)
    WIRETYPEFANUCMSGSSRVGETUTOOLDATARESPONSE = uint32(1970869057)
    WIRETYPEFANUCMSGSSRVREADERRORRESPONSE = uint32(1992671492)
    WIRETYPESTDMSGSMSGMULTIARRAYDIMENSION = uint32(2007778622)
    WIRETYPEFANUCMSGSSRVGETUFRAMEDATARESPONSE = uint32(2054636750)
    WIRETYPETRAJECTORYMSGSMSGMULTIDOFJOINTTRAJECTORYPOINT = uint32(2062206021)
    WIRETYPEFANUCMSGSSRVGETUFRAMEDATAREQUEST = uint32(2066363106)
    WIRETYPEFANUCMSGSSRVSETNUMREGREQUEST = uint32(2076120976)
    WIRETYPEBUILTININTERFACESMSGDURATION = uint32(2076999440)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYGETRESULTREQUEST = uint32(2078656193)
    WIRETYPEFANUCMSGSMSGIOTYPE = uint32(2148974604)
    WIRETYPETRAJECTORYMSGSMSGMULTIDOFJOINTTRAJECTORY = uint32(2170580265)
    WIRETYPEFANUCMSGSMSGROBOTSTATUS = uint32(2192752418)
    WIRETYPEFANUCSTREAMMSGROBOTTHRESHOLDPACKET = uint32(2193604909)
    WIRETYPEFANUCMSGSSRVSETUTOOLDATAREQUEST = uint32(2215336735)
    WIRETYPEFANUCMSGSSRVGETTCPSPEEDREQUEST = uint32(2216444508)
    WIRETYPEFANUCMSGSSRVREADERRORREQUEST = uint32(2220681192)
    WIRETYPEGEOMETRYMSGSMSGWRENCH = uint32(2294980202)
    WIRETYPERMIMSGSSRVADDCALLREQUEST = uint32(2320868730)
    WIRETYPEFANUCMSGSSRVSETPOSREGREQUEST = uint32(2372619850)
    WIRETYPEFANUCMSGSSRVSETPAYLOADVALUEREQUEST = uint32(2419850257)
    WIRETYPEFANUCMSGSSRVSWITCHCONTROLSTATERESPONSE = uint32(2427441892)
    WIRETYPECONTROLMSGSSRVQUERYTRAJECTORYSTATEREQUEST = uint32(2478991880)
    WIRETYPEFANUCMSGSMSGCOLLABORATIVESPEEDSCALING = uint32(2498559081)
    WIRETYPERMIMSGSSRVADDSETPAYLOADRESPONSE = uint32(2561557520)
    WIRETYPEFANUCMSGSSRVGETPAYLOADIDRESPONSE = uint32(2623665687)
    WIRETYPERMIMSGSSRVADDWAITDINRESPONSE = uint32(2662755642)
    WIRETYPEFANUCMSGSSRVGETTCPSPEEDRESPONSE = uint32(2692536560)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYGOAL = uint32(2709551861)
    WIRETYPEFANUCMSGSSRVGETBOOLIORESPONSE = uint32(2726697022)
    WIRETYPEGEOMETRYMSGSMSGTWIST = uint32(2728878210)
    WIRETYPERMIMSGSSRVADDSETPAYLOADREQUEST = uint32(2738983420)
    WIRETYPEBUILTININTERFACESMSGTIME = uint32(2749373673)
    WIRETYPEFANUCMSGSMSGIOSTATE = uint32(2750721497)
    WIRETYPEFANUCMSGSSRVSWITCHCONTROLSTATEREQUEST = uint32(2790603592)
    WIRETYPECONTROLMSGSSRVQUERYTRAJECTORYSTATERESPONSE = uint32(2793640100)
    WIRETYPERMIMSGSSRVADDSETUTOOLRESPONSE = uint32(2796348693)
    WIRETYPERMIMSGSSRVADDSETUFRAMEREQUEST = uint32(2802089958)
    WIRETYPESENSORMSGSMSGJOINTSTATE = uint32(2818941008)
    WIRETYPEFANUCMSGSSRVGETUFRAMEUTOOLREQUEST = uint32(2821907503)
    WIRETYPERMIMSGSMSGCOMMAND = uint32(2832082930)
    WIRETYPEGEOMETRYMSGSMSGWRENCHSTAMPED = uint32(2868157576)
    WIRETYPEFANUCMSGSSRVSETUTOOLDATARESPONSE = uint32(2891020581)
    WIRETYPERMIMSGSMSGCARTESIAN = uint32(2917943325)
    WIRETYPEFANUCSTREAMMSGGPIOCONFIGRESULTPACKET = uint32(2918260762)
    WIRETYPERMIMSGSMSGSPEEDTYPE = uint32(2926392392)
    WIRETYPEFANUCMSGSSRVSETGENOVERRIDERESPONSE = uint32(2969017396)
    WIRETYPEACTIONMSGSSRVCANCELGOALREQUEST = uint32(2975255862)
    WIRETYPERMIMSGSSRVCALLCOMMANDRESPONSE = uint32(2982272796)
    WIRETYPEFANUCMSGSSRVGETPOSREGRESPONSE = uint32(3013927690)
    WIRETYPEFANUCMSGSMSGANALOGIO = uint32(3018025292)
    WIRETYPEFANUCMSGSSRVGETGROUPIORESPONSE = uint32(3035031639)
    WIRETYPESTDMSGSMSGMULTIARRAYLAYOUT = uint32(3073711352)
    WIRETYPEFANUCSTREAMMSGCOMMANDPACKET = uint32(3181249567)
    WIRETYPERMIMSGSMSGMOTIONTYPE = uint32(3206014239)
    WIRETYPERMIMSGSMSGTERMTYPE = uint32(3258959983)
    WIRETYPEFANUCMSGSMSGFRAME = uint32(3415778373)
    WIRETYPEFANUCMSGSSRVRESETRESPONSE = uint32(3450461199)
    WIRETYPEFANUCSTREAMMSGGPIOCONFIGPACKET = uint32(3467115303)
    WIRETYPEFANUCSTREAMMSGCONTROLLERCAPABILITYRESULTPACKET = uint32(3473914469)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYFEEDBACKMESSAGE = uint32(3490289368)
    WIRETYPEFANUCMSGSSRVSETGENOVERRIDEREQUEST = uint32(3513960664)
    WIRETYPERMIMSGSSRVADDWAITTIMEREQUEST = uint32(3524519714)
    WIRETYPEGEOMETRYMSGSMSGQUATERNION = uint32(3542516987)
    WIRETYPERMIMSGSMSGREPRESENTATION = uint32(3581477712)
    WIRETYPEFANUCMSGSSRVSETBOOLIORESPONSE = uint32(3584878322)
    WIRETYPEACTIONMSGSMSGGOALINFO = uint32(3610239674)
    WIRETYPEFANUCMSGSSRVGETNUMREGRESPONSE = uint32(3622615904)
    WIRETYPEGEOMETRYMSGSMSGTRANSFORM = uint32(3634546013)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYGETRESULTRESPONSE = uint32(3637406015)
    WIRETYPERMIMSGSSRVCALLCOMMANDREQUEST = uint32(3685928272)
    WIRETYPEACTIONMSGSMSGGOALSTATUSARRAY = uint32(3690838273)
    WIRETYPETRAJECTORYMSGSMSGJOINTTRAJECTORYPOINT = uint32(3732943991)
    WIRETYPEFANUCMSGSSRVGETCARTESIANPOSITIONREQUEST = uint32(3840958099)
    WIRETYPEFANUCMSGSMSGRMISTATUS = uint32(3864657474)
    WIRETYPEFANUCMSGSSRVSETPAYLOADIDREQUEST = uint32(3964687389)
    WIRETYPEFANUCSTREAMMSGGPIOCONTROLCONFIG = uint32(3987074524)
    WIRETYPEUNIQUEIDENTIFIERMSGSMSGUUID = uint32(4013926049)
    WIRETYPEFANUCMSGSSRVGETBOOLIOREQUEST = uint32(4022790034)
    WIRETYPEFANUCMSGSSRVGETCARTESIANPOSITIONRESPONSE = uint32(4033752129)
    WIRETYPEFANUCMSGSSRVSETANALOGIOREQUEST = uint32(4063221494)
    WIRETYPEFANUCMSGSMSGANALOGIOCMD = uint32(4066166876)
    WIRETYPEFANUCMSGSSRVGETPOSREGREQUEST = uint32(4077657142)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYFEEDBACK = uint32(4103457345)
    WIRETYPEFANUCMSGSSRVGETGROUPIOREQUEST = uint32(4130791273)
    WIRETYPEFANUCSTREAMMSGFORCESENSORCONFIGPACKET = uint32(4133314337)
    WIRETYPERMIMSGSSRVADDWAITTIMERESPONSE = uint32(4226210830)
    WIRETYPEFANUCSTREAMMSGV3ROBOTSTATUSPACKET = uint32(4271244445)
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
    CONSTFANUCMSGSMSGIOTYPEAI = "AI"
    CONSTFANUCMSGSMSGIOTYPEAO = "AO"
    CONSTFANUCMSGSMSGIOTYPEDI = "DI"
    CONSTFANUCMSGSMSGIOTYPEDO = "DO"
    CONSTFANUCMSGSMSGIOTYPEF = "F"
    CONSTFANUCMSGSMSGIOTYPEGI = "GI"
    CONSTFANUCMSGSMSGIOTYPEGO = "GO"
    CONSTFANUCMSGSMSGIOTYPEM = "M"
    CONSTFANUCMSGSMSGIOTYPERI = "RI"
    CONSTFANUCMSGSMSGIOTYPERO = "RO"
    CONSTFANUCMSGSMSGIOTYPESI = "SI"
    CONSTFANUCMSGSMSGIOTYPESO = "SO"
    CONSTFANUCMSGSMSGIOTYPEUI = "UI"
    CONSTFANUCMSGSMSGIOTYPEUO = "UO"
    CONSTFANUCMSGSMSGIOTYPEWI = "WI"
    CONSTFANUCMSGSMSGIOTYPEWO = "WO"
    CONSTFANUCMSGSMSGIOTYPEWSI = "WSI"
    CONSTFANUCMSGSMSGIOTYPEWSO = "WSO"
    CONSTFANUCMSGSMSGROBOTSTATUSCONTACTSTOPMODEDSBL = int32(3)
    CONSTFANUCMSGSMSGROBOTSTATUSCONTACTSTOPMODEESCP = int32(4)
    CONSTFANUCMSGSMSGROBOTSTATUSCONTACTSTOPMODENONE = int32(0)
    CONSTFANUCMSGSMSGROBOTSTATUSCONTACTSTOPMODESAFE = int32(1)
    CONSTFANUCMSGSMSGROBOTSTATUSCONTACTSTOPMODESTOP = int32(2)
    CONSTFANUCMSGSSRVSWITCHCONTROLSTATEREQUESTSTART = int32(1)
    CONSTFANUCMSGSSRVSWITCHCONTROLSTATEREQUESTSTOP = int32(0)
    CONSTRMIMSGSMSGCALLPARAMAR = "AR"
    CONSTRMIMSGSMSGCALLPARAMFLOAT = "FLOAT"
    CONSTRMIMSGSMSGCALLPARAMINT = "INT"
    CONSTRMIMSGSMSGCALLPARAMINTEGER = "INT"
    CONSTRMIMSGSMSGCALLPARAMP = "P"
    CONSTRMIMSGSMSGCALLPARAMPR = "PR"
    CONSTRMIMSGSMSGCALLPARAMR = "R"
    CONSTRMIMSGSMSGCALLPARAMSR = "SR"
    CONSTRMIMSGSMSGCALLPARAMSTR = "String"
    CONSTRMIMSGSMSGCALLPARAMSTRING = "String"
    CONSTRMIMSGSMSGCOMMANDABORT = "ABORT"
    CONSTRMIMSGSMSGCOMMANDINIT = "INITIALIZE"
    CONSTRMIMSGSMSGCOMMANDINITIAZLIE = "INITIALIZE"
    CONSTRMIMSGSMSGCOMMANDPAUSE = "PAUSE"
    CONSTRMIMSGSMSGCOMMANDRESUME = "RESUME"
    CONSTRMIMSGSMSGCOMMANDOPTIONSPLTZMSPIDN = "MSPIDN"
    CONSTRMIMSGSMSGCOMMANDOPTIONSPLTZMSPIUP = "MSPIUP"
    CONSTRMIMSGSMSGCOMMANDOPTIONSPLTZPSPIDN = "PSPIDN"
    CONSTRMIMSGSMSGCOMMANDOPTIONSPLTZPSPIUP = "PSPIUP"
    CONSTRMIMSGSMSGCOMMANDOPTIONSPLTZZERODN = "ZERODN"
    CONSTRMIMSGSMSGCOMMANDOPTIONSPLTZZEROUP = "ZEROUP"
    CONSTRMIMSGSMSGCOMMANDOPTIONSRTSAOFF = "OFF"
    CONSTRMIMSGSMSGCOMMANDOPTIONSRTSAON = "ON"
    CONSTRMIMSGSMSGMOTIONINSTRUCTIONOPTIONSLCBTYPEDB = "DB"
    CONSTRMIMSGSMSGMOTIONINSTRUCTIONOPTIONSLCBTYPETA = "TA"
    CONSTRMIMSGSMSGMOTIONINSTRUCTIONOPTIONSLCBTYPETB = "TB"
    CONSTRMIMSGSMSGMOTIONINSTRUCTIONOPTIONSPORTTYPEDO = int32(1)
    CONSTRMIMSGSMSGMOTIONINSTRUCTIONOPTIONSPORTTYPEDOUT = int32(1)
    CONSTRMIMSGSMSGMOTIONINSTRUCTIONOPTIONSPORTTYPERO = int32(2)
    CONSTRMIMSGSMSGMOTIONINSTRUCTIONOPTIONSPORTTYPEROUT = int32(2)
    CONSTRMIMSGSMSGMOTIONTYPEC = "C"
    CONSTRMIMSGSMSGMOTIONTYPECIRCULAR = "C"
    CONSTRMIMSGSMSGMOTIONTYPEJ = "J"
    CONSTRMIMSGSMSGMOTIONTYPEJOINT = "J"
    CONSTRMIMSGSMSGMOTIONTYPEL = "L"
    CONSTRMIMSGSMSGMOTIONTYPELINEAR = "L"
    CONSTRMIMSGSMSGMOTIONTYPES = "S"
    CONSTRMIMSGSMSGMOTIONTYPESPLINE = "S"
    CONSTRMIMSGSMSGREPRESENTATIONC = "CARTESIAN"
    CONSTRMIMSGSMSGREPRESENTATIONCART = "CARTESIAN"
    CONSTRMIMSGSMSGREPRESENTATIONCARTESIAN = "CARTESIAN"
    CONSTRMIMSGSMSGREPRESENTATIONJ = "JOINT"
    CONSTRMIMSGSMSGREPRESENTATIONJOINT = "JOINT"
    CONSTRMIMSGSMSGSPEEDTYPEINCHMIN = "InchMin"
    CONSTRMIMSGSMSGSPEEDTYPEMMSEC = "mmSec"
    CONSTRMIMSGSMSGSPEEDTYPEMSEC = "mSec"
    CONSTRMIMSGSMSGSPEEDTYPEPERCENT = "Percent"
    CONSTRMIMSGSMSGSPEEDTYPEPERCENTAGE = "Percent"
    CONSTRMIMSGSMSGSPEEDTYPESEC = "Time"
    CONSTRMIMSGSMSGSPEEDTYPESECONDS = "Time"
    CONSTRMIMSGSMSGSPEEDTYPETIME = "Time"
    CONSTRMIMSGSMSGTERMTYPECD = "CD"
    CONSTRMIMSGSMSGTERMTYPECNT = "CNT"
    CONSTRMIMSGSMSGTERMTYPECR = "CR"
    CONSTRMIMSGSMSGTERMTYPEFINE = "FINE"
)

var sampleFrameBytes = []byte{0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x20, 0xc0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x04, 0x41, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbe, 0x02, 0x00, 0x00, 0x00}

func SampleFrame() []byte {
    cp := make([]byte, len(sampleFrameBytes))
    copy(cp, sampleFrameBytes)
    return cp
}

type ObservationRecord struct {
    wire []byte
    positions [4]int
    ForceX float32
    ForceZ float32
    MomentZ float32
    FsType uint32
}

func SampleObservation() ObservationRecord {
    return ObservationRecord{
        ForceX: float32(-2.5),
        ForceZ: float32(8.25),
        MomentZ: float32(-0.125),
        FsType: uint32(2),
    }
}

var sampleObsReqs = [][2]int{{0, 0}, {2, 0}, {5, 0}, {6, 0}}

func DecodeObservation(data []byte) (ObservationRecord, bool) {
    var rec ObservationRecord
    var bits [4]uint64
    data = append([]byte(nil), data...)
    if !observation.ProjectBatchAt(data, 1, sampleObsReqs, bits[:], rec.positions[:]) { return rec, false }
    rec.wire = data
    rec.ForceX = math.Float32frombits(uint32(bits[0]))
    rec.ForceZ = math.Float32frombits(uint32(bits[1]))
    rec.MomentZ = math.Float32frombits(uint32(bits[2]))
    rec.FsType = uint32(bits[3])
    return rec, true
}

func (rec ObservationRecord) Encode(out []byte) (int, bool) {
    wire := rec.wire
    if wire == nil { wire = sampleFrameBytes }
    if len(out) < len(wire) { return 0, false }
    copy(out, wire)
    at0 := 4
    if rec.wire != nil { at0 = rec.positions[0] }
    { bw := uint64(math.Float32bits(rec.ForceX))
      out[at0+0] = byte(bw >> 0)
      out[at0+1] = byte(bw >> 8)
      out[at0+2] = byte(bw >> 16)
      out[at0+3] = byte(bw >> 24)
    }
    if wire[1] == 0 { for a, b := at0, at0+3; a < b; a, b = a+1, b-1 { out[a], out[b] = out[b], out[a] } }
    at1 := 12
    if rec.wire != nil { at1 = rec.positions[1] }
    { bw := uint64(math.Float32bits(rec.ForceZ))
      out[at1+0] = byte(bw >> 0)
      out[at1+1] = byte(bw >> 8)
      out[at1+2] = byte(bw >> 16)
      out[at1+3] = byte(bw >> 24)
    }
    if wire[1] == 0 { for a, b := at1, at1+3; a < b; a, b = a+1, b-1 { out[a], out[b] = out[b], out[a] } }
    at2 := 24
    if rec.wire != nil { at2 = rec.positions[2] }
    { bw := uint64(math.Float32bits(rec.MomentZ))
      out[at2+0] = byte(bw >> 0)
      out[at2+1] = byte(bw >> 8)
      out[at2+2] = byte(bw >> 16)
      out[at2+3] = byte(bw >> 24)
    }
    if wire[1] == 0 { for a, b := at2, at2+3; a < b; a, b = a+1, b-1 { out[a], out[b] = out[b], out[a] } }
    at3 := 28
    if rec.wire != nil { at3 = rec.positions[3] }
    { bw := uint64(rec.FsType)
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
    ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,control_msgs/msg/JointTrajectoryControllerState,control_msgs/srv/QueryTrajectoryState_Request,control_msgs/srv/QueryTrajectoryState_Response,fanuc_msgs/msg/AnalogIO,fanuc_msgs/msg/AnalogIOCmd,fanuc_msgs/msg/AnalogIOState,fanuc_msgs/msg/BoolIO,fanuc_msgs/msg/CollaborativeSpeedScaling,fanuc_msgs/msg/ConnectionStatus,fanuc_msgs/msg/ForceSensor,fanuc_msgs/msg/Frame,fanuc_msgs/msg/IOCmd,fanuc_msgs/msg/IOState,fanuc_msgs/msg/IOType,fanuc_msgs/msg/NumReg,fanuc_msgs/msg/NumRegCmd,fanuc_msgs/msg/NumRegState,fanuc_msgs/msg/RMIStatus,fanuc_msgs/msg/RobotStatus,fanuc_msgs/msg/RobotStatusExt,fanuc_msgs/srv/CfgForceSensor_Request,fanuc_msgs/srv/CfgForceSensor_Response,fanuc_msgs/srv/GetAnalogIO_Request,fanuc_msgs/srv/GetAnalogIO_Response,fanuc_msgs/srv/GetBoolIO_Request,fanuc_msgs/srv/GetBoolIO_Response,fanuc_msgs/srv/GetCartesianPosition_Request,fanuc_msgs/srv/GetCartesianPosition_Response,fanuc_msgs/srv/GetGroupIO_Request,fanuc_msgs/srv/GetGroupIO_Response,fanuc_msgs/srv/GetNumReg_Request,fanuc_msgs/srv/GetNumReg_Response,fanuc_msgs/srv/GetPayloadComp_Request,",
    ",fanuc_msgs/srv/GetPayloadComp_Response,fanuc_msgs/srv/GetPayloadID_Request,fanuc_msgs/srv/GetPayloadID_Response,fanuc_msgs/srv/GetPayloadValue_Request,fanuc_msgs/srv/GetPayloadValue_Response,fanuc_msgs/srv/GetPosReg_Request,fanuc_msgs/srv/GetPosReg_Response,fanuc_msgs/srv/GetTCPSpeed_Request,fanuc_msgs/srv/GetTCPSpeed_Response,fanuc_msgs/srv/GetUFrameData_Request,fanuc_msgs/srv/GetUFrameData_Response,fanuc_msgs/srv/GetUFrameUTool_Request,fanuc_msgs/srv/GetUFrameUTool_Response,fanuc_msgs/srv/GetUToolData_Request,fanuc_msgs/srv/GetUToolData_Response,fanuc_msgs/srv/ReadError_Request,fanuc_msgs/srv/ReadError_Response,fanuc_msgs/srv/Reset_Request,fanuc_msgs/srv/Reset_Response,fanuc_msgs/srv/SetAnalogIO_Request,fanuc_msgs/srv/SetAnalogIO_Response,fanuc_msgs/srv/SetBoolIO_Request,fanuc_msgs/srv/SetBoolIO_Response,fanuc_msgs/srv/SetGenOverride_Request,fanuc_msgs/srv/SetGenOverride_Response,fanuc_msgs/srv/SetGroupIO_Request,fanuc_msgs/srv/SetGroupIO_Response,fanuc_msgs/srv/SetNumReg_Request,fanuc_msgs/srv/SetNumReg_Response,fanuc_msgs/srv/SetPayloadComp_Request,fanuc_msgs/srv/SetPayloadComp_Response,fanuc_msgs/srv/SetPayloadID_Request,fanuc_msgs/srv/SetPayloadID_Response,fanuc_msgs/srv/SetPayloadValue_Request,fanuc_msgs/srv/SetPayloadValue_Response,fanuc_msgs/srv/SetPosReg_Request,fanuc_msgs/srv/SetPosReg_Response,fanuc_msgs/srv/SetUFrameData_Request,fanuc_msgs/srv/SetUFrameData_Response,fanuc_msgs/srv/SetUFrameUTool_Request,fanuc_msgs/srv/SetUFrameUTool_Response,fanuc_msgs/srv/SetUToolData_Request,fanuc_msgs/srv/SetUToolData_Response,fanuc_msgs/srv/SwitchControlState_Request,fanuc_msgs/srv/SwitchControlState_Response,fanuc_stream/msg/CommandPacket,fanuc_stream/msg/ControllerCapabilityPacket,fanuc_stream/msg/ControllerCapabilityResultPacket,",
    ",fanuc_stream/msg/ForceSensorConfigPacket,fanuc_stream/msg/GPIOConfigPacket,fanuc_stream/msg/GPIOConfigResultPacket,fanuc_stream/msg/GPIOControlConfig,fanuc_stream/msg/RobotStatusPacket,fanuc_stream/msg/RobotThresholdPacket,fanuc_stream/msg/StartPacket,fanuc_stream/msg/StopPacket,fanuc_stream/msg/ThresholdPacket,fanuc_stream/msg/V3RobotStatusPacket,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/Vector3,geometry_msgs/msg/Wrench,geometry_msgs/msg/WrenchStamped,rmi_msgs/msg/CallParam,rmi_msgs/msg/Cartesian,rmi_msgs/msg/Command,rmi_msgs/msg/CommandOptions,rmi_msgs/msg/Joint,rmi_msgs/msg/MotionInstructionOptions,rmi_msgs/msg/MotionType,rmi_msgs/msg/Representation,rmi_msgs/msg/SpeedType,rmi_msgs/msg/TermType,rmi_msgs/srv/AddCall_Request,rmi_msgs/srv/AddCall_Response,rmi_msgs/srv/AddMotionInstruction_Request,rmi_msgs/srv/AddMotionInstruction_Response,rmi_msgs/srv/AddSetPayload_Request,rmi_msgs/srv/AddSetPayload_Response,rmi_msgs/srv/AddSetUFrame_Request,rmi_msgs/srv/AddSetUFrame_Response,rmi_msgs/srv/AddSetUTool_Request,rmi_msgs/srv/AddSetUTool_Response,rmi_msgs/srv/AddWaitDIN_Request,rmi_msgs/srv/AddWaitDIN_Response,rmi_msgs/srv/AddWaitTime_Request,rmi_msgs/srv/AddWaitTime_Response,rmi_msgs/srv/CallCommand_Request,rmi_msgs/srv/CallCommand_Response,sensor_msgs/msg/JointState,std_msgs/msg/Float64MultiArray,std_msgs/msg/Header,std_msgs/msg/Int32,std_msgs/msg/MultiArrayDimension,std_msgs/msg/MultiArrayLayout,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,",
}
var routeChunks = []string{
    ",/feedback_states,/joint_states,/joint_trajectory_action/feedback,/joint_trajectory_action/result,/joint_trajectory_action/status,/robot_status,/fanuc_gpio_controller/get_analog_io,/fanuc_gpio_controller/get_bool_io,/fanuc_gpio_controller/get_group_io,/fanuc_gpio_controller/get_num_reg,/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/joint_path_command,/stop_motion,/joint_path_command,/joint_trajectory_action/cancel,/joint_trajectory_action/goal,",
}
var feedbackRouteChunks = []string{
    ",/feedback_states,/joint_states,/joint_trajectory_action/feedback,/joint_trajectory_action/result,/joint_trajectory_action/status,/robot_status,",
}
var commandRouteChunks = []string{
    ",/fanuc_gpio_controller/get_analog_io,/fanuc_gpio_controller/get_bool_io,/fanuc_gpio_controller/get_group_io,/fanuc_gpio_controller/get_num_reg,/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/joint_path_command,/stop_motion,/joint_trajectory_action/cancel,/joint_trajectory_action/goal,",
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
const DomainControlHz = 125
const (
    FANUC_RMI_CONNECT int32 = 1
    FANUC_RMI_INIT int32 = 2
    FANUC_STREAM_START int32 = 1
    FANUC_STREAM_STOP int32 = 2
    FANUC_MOTION_JOINT int32 = 0
    FANUC_MOTION_CARTESIAN int32 = 1
    FANUC_DO_ON int32 = 1
    FANUC_SAFETY_NORMAL int32 = 0
)

func wrosReadI32Le(b []byte, off int) int32 {
    u := uint32(b[off]) | (uint32(b[off+1]) << 8) | (uint32(b[off+2]) << 16) | (uint32(b[off+3]) << 24)
    return int32(u)
}
func wrosWriteI32Le(b []byte, off int, v int32) {
    u := uint32(v)
    b[off] = byte(u); b[off+1] = byte(u >> 8); b[off+2] = byte(u >> 16); b[off+3] = byte(u >> 24)
}

const FanucRmiModeCmdMagic int32 = 1464994561
type FanucRmiModeCmd struct {
    RmiOpCode int32
    StreamModeBit int32
    MotionGroupIdx int32
    SpeedOverridePct int32
    SeqSyncId int32
}
func SampleFanucRmiModeCmd() FanucRmiModeCmd {
    return FanucRmiModeCmd{ RmiOpCode: 2, StreamModeBit: 1, MotionGroupIdx: 1, SpeedOverridePct: 60, SeqSyncId: 100 }
}
func (r FanucRmiModeCmd) Validate() bool {
    if r.RmiOpCode < 0 || r.RmiOpCode > 5 { return false }
    if r.StreamModeBit < 0 || r.StreamModeBit > 1 { return false }
    if r.MotionGroupIdx < 1 || r.MotionGroupIdx > 4 { return false }
    if r.SpeedOverridePct < 1 || r.SpeedOverridePct > 100 { return false }
    if r.SeqSyncId < 1 || r.SeqSyncId > 999999 { return false }
    return true
}
func (r FanucRmiModeCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, FanucRmiModeCmdMagic)
    wrosWriteI32Le(out, 4, r.RmiOpCode)
    wrosWriteI32Le(out, 8, r.StreamModeBit)
    wrosWriteI32Le(out, 12, r.MotionGroupIdx)
    wrosWriteI32Le(out, 16, r.SpeedOverridePct)
    wrosWriteI32Le(out, 20, r.SeqSyncId)
    return 24
}
func DecodeFanucRmiModeCmd(data []byte) (FanucRmiModeCmd, bool) {
    var r FanucRmiModeCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != FanucRmiModeCmdMagic { return r, false }
    r.RmiOpCode = wrosReadI32Le(data, 4)
    r.StreamModeBit = wrosReadI32Le(data, 8)
    r.MotionGroupIdx = wrosReadI32Le(data, 12)
    r.SpeedOverridePct = wrosReadI32Le(data, 16)
    r.SeqSyncId = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const FanucStreamJointCmdMagic int32 = 1464994562
type FanucStreamJointCmd struct {
    CoordSelectCode int32
    AxisIndex int32
    JointCmdMdeg int32
    IoTypeCode int32
    LastPacketFlag int32
}
func SampleFanucStreamJointCmd() FanucStreamJointCmd {
    return FanucStreamJointCmd{ CoordSelectCode: 0, AxisIndex: 1, JointCmdMdeg: 25000, IoTypeCode: 0, LastPacketFlag: 0 }
}
func (r FanucStreamJointCmd) Validate() bool {
    if r.CoordSelectCode < 0 || r.CoordSelectCode > 1 { return false }
    if r.AxisIndex < 0 || r.AxisIndex > 5 { return false }
    if r.JointCmdMdeg < -360000 || r.JointCmdMdeg > 360000 { return false }
    if r.IoTypeCode < 0 || r.IoTypeCode > 4 { return false }
    if r.LastPacketFlag < 0 || r.LastPacketFlag > 1 { return false }
    return true
}
func (r FanucStreamJointCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, FanucStreamJointCmdMagic)
    wrosWriteI32Le(out, 4, r.CoordSelectCode)
    wrosWriteI32Le(out, 8, r.AxisIndex)
    wrosWriteI32Le(out, 12, r.JointCmdMdeg)
    wrosWriteI32Le(out, 16, r.IoTypeCode)
    wrosWriteI32Le(out, 20, r.LastPacketFlag)
    return 24
}
func DecodeFanucStreamJointCmd(data []byte) (FanucStreamJointCmd, bool) {
    var r FanucStreamJointCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != FanucStreamJointCmdMagic { return r, false }
    r.CoordSelectCode = wrosReadI32Le(data, 4)
    r.AxisIndex = wrosReadI32Le(data, 8)
    r.JointCmdMdeg = wrosReadI32Le(data, 12)
    r.IoTypeCode = wrosReadI32Le(data, 16)
    r.LastPacketFlag = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const FanucToolIoRegCmdMagic int32 = 1464994563
type FanucToolIoRegCmd struct {
    RegKindCode int32
    PortIndex int32
    RegIntVal int32
    DoBitVal int32
    GroupMask int32
}
func SampleFanucToolIoRegCmd() FanucToolIoRegCmd {
    return FanucToolIoRegCmd{ RegKindCode: 1, PortIndex: 10, RegIntVal: 250, DoBitVal: 1, GroupMask: 1 }
}
func (r FanucToolIoRegCmd) Validate() bool {
    if r.RegKindCode < 0 || r.RegKindCode > 3 { return false }
    if r.PortIndex < 1 || r.PortIndex > 512 { return false }
    if r.RegIntVal < -100000 || r.RegIntVal > 100000 { return false }
    if r.DoBitVal < 0 || r.DoBitVal > 1 { return false }
    if r.GroupMask < 1 || r.GroupMask > 15 { return false }
    return true
}
func (r FanucToolIoRegCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, FanucToolIoRegCmdMagic)
    wrosWriteI32Le(out, 4, r.RegKindCode)
    wrosWriteI32Le(out, 8, r.PortIndex)
    wrosWriteI32Le(out, 12, r.RegIntVal)
    wrosWriteI32Le(out, 16, r.DoBitVal)
    wrosWriteI32Le(out, 20, r.GroupMask)
    return 24
}
func DecodeFanucToolIoRegCmd(data []byte) (FanucToolIoRegCmd, bool) {
    var r FanucToolIoRegCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != FanucToolIoRegCmdMagic { return r, false }
    r.RegKindCode = wrosReadI32Le(data, 4)
    r.PortIndex = wrosReadI32Le(data, 8)
    r.RegIntVal = wrosReadI32Le(data, 12)
    r.DoBitVal = wrosReadI32Le(data, 16)
    r.GroupMask = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const FanucStreamStatusTelemetryMagic int32 = 1464994564
type FanucStreamStatusTelemetry struct {
    StreamStatusCode int32
    ServoReadyBit int32
    MeasForceMn int32
    MeasJointMdeg int32
    FaultCode int32
}
func SampleFanucStreamStatusTelemetry() FanucStreamStatusTelemetry {
    return FanucStreamStatusTelemetry{ StreamStatusCode: 1, ServoReadyBit: 1, MeasForceMn: 4200, MeasJointMdeg: 24980, FaultCode: 0 }
}
func (r FanucStreamStatusTelemetry) Validate() bool {
    if r.StreamStatusCode < 0 || r.StreamStatusCode > 8 { return false }
    if r.ServoReadyBit < 0 || r.ServoReadyBit > 1 { return false }
    if r.MeasForceMn < -500000 || r.MeasForceMn > 500000 { return false }
    if r.MeasJointMdeg < -360000 || r.MeasJointMdeg > 360000 { return false }
    if r.FaultCode < 0 || r.FaultCode > 99999 { return false }
    return true
}
func (r FanucStreamStatusTelemetry) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, FanucStreamStatusTelemetryMagic)
    wrosWriteI32Le(out, 4, r.StreamStatusCode)
    wrosWriteI32Le(out, 8, r.ServoReadyBit)
    wrosWriteI32Le(out, 12, r.MeasForceMn)
    wrosWriteI32Le(out, 16, r.MeasJointMdeg)
    wrosWriteI32Le(out, 20, r.FaultCode)
    return 24
}
func DecodeFanucStreamStatusTelemetry(data []byte) (FanucStreamStatusTelemetry, bool) {
    var r FanucStreamStatusTelemetry
    if len(data) != 24 || wrosReadI32Le(data, 0) != FanucStreamStatusTelemetryMagic { return r, false }
    r.StreamStatusCode = wrosReadI32Le(data, 4)
    r.ServoReadyBit = wrosReadI32Le(data, 8)
    r.MeasForceMn = wrosReadI32Le(data, 12)
    r.MeasJointMdeg = wrosReadI32Le(data, 16)
    r.FaultCode = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

type FanucRmiControllerClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewFanucRmiControllerClient(c RobotClient) *FanucRmiControllerClient {
    return &FanucRmiControllerClient{Client: c, NextSeq: 1}
}
func (s *FanucRmiControllerClient) InitializeRmiAndStartStream(cmd FanucRmiModeCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type FanucStreamMotionClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewFanucStreamMotionClient(c RobotClient) *FanucStreamMotionClient {
    return &FanucStreamMotionClient{Client: c, NextSeq: 1}
}
func (s *FanucStreamMotionClient) SendStreamJointCommand(cmd FanucStreamJointCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type FanucToolIoRegisterClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewFanucToolIoRegisterClient(c RobotClient) *FanucToolIoRegisterClient {
    return &FanucToolIoRegisterClient{Client: c, NextSeq: 1}
}
func (s *FanucToolIoRegisterClient) WriteRegisterOrDout(cmd FanucToolIoRegCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type FanucStreamStatusClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewFanucStreamStatusClient(c RobotClient) *FanucStreamStatusClient {
    return &FanucStreamStatusClient{Client: c, NextSeq: 1}
}
func (s *FanucStreamStatusClient) ReadForceAndStreamStatus(cmd FanucStreamStatusTelemetry, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitFeedbackSeq(seq, wire[:], dst)
}

var nativeMethodChunks = []string{
    ",fanuc_stream/msg/CommandPacket,fanuc_stream/msg/ControllerCapabilityPacket,fanuc_stream/msg/ControllerCapabilityResultPacket,fanuc_stream/msg/ForceSensorConfigPacket,fanuc_stream/msg/GPIOConfigPacket,fanuc_stream/msg/GPIOConfigResultPacket,fanuc_stream/msg/RobotStatusPacket,fanuc_stream/msg/RobotThresholdPacket,fanuc_stream/msg/StartPacket,fanuc_stream/msg/StopPacket,fanuc_stream/msg/ThresholdPacket,fanuc_stream/msg/V3RobotStatusPacket,action_msgs/srv/CancelGoal,control_msgs/action/FollowJointTrajectory_GetResult,control_msgs/action/FollowJointTrajectory_SendGoal,control_msgs/srv/QueryTrajectoryState,fanuc_msgs/srv/CfgForceSensor,fanuc_msgs/srv/GetAnalogIO,fanuc_msgs/srv/GetBoolIO,fanuc_msgs/srv/GetCartesianPosition,fanuc_msgs/srv/GetGroupIO,fanuc_msgs/srv/GetNumReg,fanuc_msgs/srv/GetPayloadComp,fanuc_msgs/srv/GetPayloadID,fanuc_msgs/srv/GetPayloadValue,fanuc_msgs/srv/GetPosReg,fanuc_msgs/srv/GetTCPSpeed,fanuc_msgs/srv/GetUFrameData,fanuc_msgs/srv/GetUFrameUTool,fanuc_msgs/srv/GetUToolData,fanuc_msgs/srv/ReadError,fanuc_msgs/srv/Reset,fanuc_msgs/srv/SetAnalogIO,fanuc_msgs/srv/SetBoolIO,fanuc_msgs/srv/SetGenOverride,fanuc_msgs/srv/SetGroupIO,fanuc_msgs/srv/SetNumReg,fanuc_msgs/srv/SetPayloadComp,fanuc_msgs/srv/SetPayloadID,fanuc_msgs/srv/SetPayloadValue,fanuc_msgs/srv/SetPosReg,fanuc_msgs/srv/SetUFrameData,fanuc_msgs/srv/SetUFrameUTool,fanuc_msgs/srv/SetUToolData,fanuc_msgs/srv/SwitchControlState,industrial_msgs/srv/CmdJointTrajectory,industrial_msgs/srv/GetRobotInfo,industrial_msgs/srv/SetDrivePower,industrial_msgs/srv/SetRemoteLoggerLevel,industrial_msgs/srv/StartMotion,industrial_msgs/srv/StopMotion,rmi_msgs/srv/AddCall,rmi_msgs/srv/AddMotionInstruction,rmi_msgs/srv/AddSetPayload,rmi_msgs/srv/AddSetUFrame,rmi_msgs/srv/AddSetUTool,rmi_msgs/srv/AddWaitDIN,",
    ",rmi_msgs/srv/AddWaitTime,rmi_msgs/srv/CallCommand,fanuc_rmi::Connect,fanuc_rmi::Initialize,fanuc_rmi::ReadJointAngles,fanuc_rmi::SetSpeedOverride,fanuc_rmi::Abort,fanuc_rmi::Reset,",
}
var nativeGroupChunks = []string{
    ",fanuc_stream,",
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
    MujocoJoint             = "J1"
    MujocoActuator          = "J1"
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
