//go:build wasm

package robot

import (
    "math"
    "strings"
    "unsafe"
    "github.com/UlteSoft/uwvm2-ros-sdk-v2/hello_robot/observation"
)

const (
    ExtensionModule  = "uwvm_ros_v2.platform_extension.hello_robot.v1"
    DefaultVersion   = uint32(512)
    DefaultProfileID = uint32(2260725097)
    HasProfile       = true
    HasRT            = false
    BigEndianCDRFlag = uint64(1) << 32
    RMWBufferFlag    = uint64(1) << 33
    ProfileCount          = 175
    WireTypeCount         = 120
    OfficialRecordCount   = 120
    OfficialConstantCount = 103
    RouteCount            = 9280
    RouteSampleCount      = 16
    FeedbackRouteCount    = 416
    CommandRouteCount     = 8864
    RtOpCount             = 0
    NativeMethodCount     = 1083
    PROFILEAICLIENT033 = uint32(2405034601)
    PROFILEBODY420261021 = uint32(2835648073)
    PROFILEBODY4202610212 = uint32(3616106549)
    PROFILEBODY42026112 = uint32(3286626025)
    PROFILEBODY42026512 = uint32(3379923799)
    PROFILEBODY42026514 = uint32(3346368561)
    PROFILEBODY42026527 = uint32(3027740895)
    PROFILEBODY42026625 = uint32(2380396578)
    PROFILEBODY4202672 = uint32(1167398460)
    PROFILEBODY4202673 = uint32(1184176079)
    PROFILEBODY42026731 = uint32(448054490)
    PROFILEBODY420267312 = uint32(3991481450)
    PROFILEBODY4202676 = uint32(1100287984)
    PROFILEBODY4202678 = uint32(1335174650)
    PROFILEBODY42026821 = uint32(3828412948)
    PROFILEBODY42026911 = uint32(1713631142)
    PROFILEBODY4202694 = uint32(3448911468)
    PROFILEBODY0010 = uint32(1124504142)
    PROFILEBODY0011 = uint32(1141281761)
    PROFILEBODY0012 = uint32(1090948904)
    PROFILEBODY0013 = uint32(1107726523)
    PROFILEBODY0014 = uint32(1191614618)
    PROFILEBODY0015 = uint32(1208392237)
    PROFILEBODY0016 = uint32(1158059380)
    PROFILEBODY0017 = uint32(1174836999)
    PROFILEBODY0018 = uint32(990283190)
    PROFILEBODY0019 = uint32(1007060809)
    PROFILEBODY0020 = uint32(3171123397)
    PROFILEBODY0021 = uint32(3154345778)
    PROFILEBODY0022 = uint32(3137568159)
    PROFILEBODY0023 = uint32(3120790540)
    PROFILEBODY0024 = uint32(3104012921)
    PROFILEBODY0025 = uint32(3087235302)
    PROFILEBODY0026 = uint32(3070457683)
    PROFILEBODY004 = uint32(2657044561)
    PROFILEBODY005 = uint32(2640266942)
    PROFILEBODY007 = uint32(2606711704)
    PROFILEBODY008 = uint32(2589934085)
    PROFILEBODY009 = uint32(2573156466)
    PROFILEBODY010 = uint32(2598640918)
    PROFILEBODY011 = uint32(2615418537)
    PROFILEBODY0110 = uint32(18623195)
    PROFILEBODY0111 = uint32(1845576)
    PROFILEBODY0111DEV0 = uint32(1017200027)
    PROFILEBODY0112 = uint32(52178433)
    PROFILEBODY0112DEV0 = uint32(357549532)
    PROFILEBODY0112DEV1 = uint32(374327151)
    PROFILEBODY0112DEV2 = uint32(391104770)
    PROFILEBODY0112DEV3 = uint32(407882389)
    PROFILEBODY0112DEV4 = uint32(290439056)
    PROFILEBODY0112DEV5 = uint32(307216675)
    PROFILEBODY0112DEV6 = uint32(323994294)
    PROFILEBODY0113 = uint32(35400814)
    PROFILEBODY0113DEV0 = uint32(2147842357)
    PROFILEBODY0114 = uint32(85733671)
    PROFILEBODY0115 = uint32(68956052)
    PROFILEBODY0116 = uint32(119288909)
    PROFILEBODY0117 = uint32(102511290)
    PROFILEBODY0118 = uint32(4179369539)
    PROFILEBODY0119 = uint32(4162591920)
    PROFILEBODY012 = uint32(2565085680)
    PROFILEBODY0120 = uint32(1863616832)
    PROFILEBODY0121 = uint32(1880394451)
    PROFILEBODY0122 = uint32(1897172070)
    PROFILEBODY013 = uint32(2581863299)
    PROFILEBODY014 = uint32(2665751394)
    PROFILEBODY014DEV0 = uint32(2864685761)
    PROFILEBODY015DEV0 = uint32(1204040616)
    PROFILEBODY015DEV1 = uint32(1220818235)
    PROFILEBODY016 = uint32(2632196156)
    PROFILEBODY017 = uint32(2648973775)
    PROFILEBODY018 = uint32(2732861870)
    PROFILEBODY019 = uint32(2749639489)
    PROFILEBODY020 = uint32(4156572231)
    PROFILEBODY021 = uint32(4139794612)
    PROFILEBODY022 = uint32(4190127469)
    PROFILEBODY030 = uint32(4046623584)
    PROFILEBODY031 = uint32(4063401203)
    PROFILEBODY032 = uint32(4080178822)
    PROFILEBODY033 = uint32(4096956441)
    PROFILEBODY034 = uint32(4113734060)
    PROFILEBODY035DEV0 = uint32(2129521270)
    PROFILEBODY035DEV1 = uint32(2146298889)
    PROFILEBODY035DEV2 = uint32(2095966032)
    PROFILEBODY040DEV0 = uint32(3325210828)
    PROFILEBODY041DEV0 = uint32(3591179813)
    PROFILEBODY0410 = uint32(451711434)
    PROFILEBODY0411 = uint32(468489053)
    PROFILEBODY0412 = uint32(418156196)
    PROFILEBODY0413 = uint32(434933815)
    PROFILEBODY0414 = uint32(384600958)
    PROFILEBODY0415 = uint32(401378577)
    PROFILEBODY0416 = uint32(351045720)
    PROFILEBODY0417 = uint32(367823339)
    PROFILEBODY0418 = uint32(317490482)
    PROFILEBODY0419 = uint32(334268101)
    PROFILEBODY042DEV0 = uint32(3842198554)
    PROFILEBODY0420 = uint32(350898625)
    PROFILEBODY0421 = uint32(334121006)
    PROFILEBODY0422 = uint32(317343387)
    PROFILEBODY0423 = uint32(300565768)
    PROFILEBODY0424 = uint32(418009101)
    PROFILEBODY0425 = uint32(401231482)
    PROFILEBODY0426 = uint32(384453863)
    PROFILEBODY0427 = uint32(367676244)
    PROFILEBODY0428 = uint32(216677673)
    PROFILEBODY0429 = uint32(199900054)
    PROFILEBODY043DEV0 = uint32(4230998091)
    PROFILEBODY0430 = uint32(250085816)
    PROFILEBODY0431 = uint32(266863435)
    PROFILEBODY0432 = uint32(283641054)
    PROFILEBODY0433 = uint32(300418673)
    PROFILEBODY044DEV0 = uint32(3353352464)
    PROFILEBODY045DEV0 = uint32(3112599145)
    PROFILEBODY046DEV0 = uint32(2921933998)
    PROFILEBODY047DEV0 = uint32(3576216207)
    PROFILEBODY048 = uint32(3322798713)
    PROFILEBODY049 = uint32(3306021094)
    PROFILEBODY050DEV0 = uint32(1120732105)
    PROFILEBODY051 = uint32(1748077501)
    PROFILEBODY051DEV0 = uint32(2766586864)
    PROFILEBODY052 = uint32(1697744644)
    PROFILEBODY053 = uint32(1714522263)
    PROFILEBODY054 = uint32(1664189406)
    PROFILEBODY055 = uint32(1680967025)
    PROFILEBODY056 = uint32(1630634168)
    PROFILEBODY057 = uint32(1647411787)
    PROFILEBODY060 = uint32(589246683)
    PROFILEBODY061 = uint32(572469064)
    PROFILEBODY062 = uint32(622801921)
    PROFILEBODY063 = uint32(606024302)
    PROFILEBODY064 = uint32(656357159)
    PROFILEBODY065 = uint32(639579540)
    PROFILEBODY066 = uint32(689912397)
    PROFILEBODY067 = uint32(673134778)
    PROFILEBODY068 = uint32(455025731)
    PROFILEBODY070 = uint32(3158494196)
    PROFILEBODY071 = uint32(3175271815)
    PROFILEBODY0710 = uint32(2804537109)
    PROFILEBODY0711 = uint32(2787759490)
    PROFILEBODY0712 = uint32(2770981871)
    PROFILEBODY0713 = uint32(2754204252)
    PROFILEBODY0714 = uint32(2737426633)
    PROFILEBODY0715 = uint32(2720649014)
    PROFILEBODY0716 = uint32(2703871395)
    PROFILEBODY0717 = uint32(2687093776)
    PROFILEBODY0718 = uint32(2938758061)
    PROFILEBODY0719 = uint32(2921980442)
    PROFILEBODY072 = uint32(3192049434)
    PROFILEBODY0720 = uint32(2905349918)
    PROFILEBODY0721 = uint32(2922127537)
    PROFILEBODY0722 = uint32(2871794680)
    PROFILEBODY0723 = uint32(2888572299)
    PROFILEBODY0724 = uint32(2972460394)
    PROFILEBODY0725 = uint32(2989238013)
    PROFILEBODY0726 = uint32(2938905156)
    PROFILEBODY0727 = uint32(2955682775)
    PROFILEBODY0728 = uint32(2771128966)
    PROFILEBODY0729 = uint32(2787906585)
    PROFILEBODY073 = uint32(3208827053)
    PROFILEBODY0730 = uint32(3006162727)
    PROFILEBODY0731 = uint32(2989385108)
    PROFILEBODY074 = uint32(3091383720)
    PROFILEBODY076 = uint32(3124938958)
    PROFILEBODY078 = uint32(3024273244)
    PROFILEBODY079 = uint32(3041050863)
    PROFILEGALACTIC020 = uint32(505087531)
    PROFILEHUMBLE020 = uint32(1301925768)
    PROFILEJAZZY020 = uint32(1300537497)
    PROFILEMELODIC020 = uint32(3307980152)
    PROFILEMUJOCO4202657 = uint32(2662064110)
    PROFILEMUJOCO050 = uint32(974232077)
    PROFILENOETIC020 = uint32(1046466333)
    PROFILEROS1MASTER020 = uint32(555792169)
    PROFILESTRETCH4JAZZY020 = uint32(2260725097)
    WIRETYPEGEOMETRYMSGSMSGPOLYGONSTAMPED = uint32(27731427)
    WIRETYPESENSORMSGSMSGBATTERYSTATE = uint32(92045115)
    WIRETYPEACTIONMSGSMSGGOALSTATUS = uint32(120001644)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYRESULT = uint32(190631043)
    WIRETYPENAV2MSGSACTIONDOCKROBOTSENDGOALRESPONSE = uint32(209019002)
    WIRETYPENAV2MSGSACTIONDOCKROBOTSENDGOALREQUEST = uint32(216336934)
    WIRETYPESENSORMSGSMSGIMAGE = uint32(232456162)
    WIRETYPENAV2MSGSACTIONNAVIGATETOPOSEGETRESULTRESPONSE = uint32(261969784)
    WIRETYPEDIAGNOSTICMSGSMSGDIAGNOSTICARRAY = uint32(265191608)
    WIRETYPEGEOMETRYMSGSMSGVECTOR3 = uint32(330273489)
    WIRETYPEGEOMETRYMSGSMSGTWISTWITHCOVARIANCESTAMPED = uint32(379056723)
    WIRETYPEGEOMETRYMSGSMSGTWISTSTAMPED = uint32(400168000)
    WIRETYPENAV2MSGSACTIONUNDOCKROBOTGETRESULTREQUEST = uint32(410791881)
    WIRETYPENAV2MSGSACTIONDOCKROBOTRESULT = uint32(452671656)
    WIRETYPENAV2MSGSACTIONCOMPUTEPATHTOPOSESENDGOALRESPONSE = uint32(497220313)
    WIRETYPENAV2MSGSACTIONNAVIGATETOPOSERESULT = uint32(513572668)
    WIRETYPENAV2MSGSACTIONUNDOCKROBOTFEEDBACK = uint32(578427945)
    WIRETYPEHELLOROBOTSERIALMSGUSBFRAME = uint32(602331535)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYSENDGOALRESPONSE = uint32(674125851)
    WIRETYPECONTROLMSGSMSGJOINTCOMPONENTTOLERANCE = uint32(856739846)
    WIRETYPENAV2MSGSACTIONDOCKROBOTGETRESULTREQUEST = uint32(876846328)
    WIRETYPEVISUALIZATIONMSGSMSGMARKER = uint32(1039484123)
    WIRETYPESTDMSGSMSGHEADER = uint32(1051438685)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYSENDGOALREQUEST = uint32(1082430533)
    WIRETYPEACTIONMSGSSRVCANCELGOALRESPONSE = uint32(1127843338)
    WIRETYPENAV2MSGSACTIONDOCKROBOTGOAL = uint32(1176471202)
    WIRETYPESTDMSGSMSGSTRING = uint32(1195749121)
    WIRETYPENAV2MSGSACTIONUNDOCKROBOTGETRESULTRESPONSE = uint32(1208276023)
    WIRETYPEDIAGNOSTICMSGSMSGDIAGNOSTICSTATUS = uint32(1229241973)
    WIRETYPENAV2MSGSACTIONUNDOCKROBOTSENDGOALREQUEST = uint32(1229721565)
    WIRETYPESENSORMSGSMSGCAMERAINFO = uint32(1264000006)
    WIRETYPESTDMSGSMSGFLOAT64MULTIARRAY = uint32(1303890382)
    WIRETYPENAV2MSGSACTIONDOCKROBOTFEEDBACK = uint32(1364176134)
    WIRETYPECONTROLMSGSMSGJOINTTOLERANCE = uint32(1385888647)
    WIRETYPENAV2MSGSACTIONCOMPUTEPATHTOPOSEFEEDBACKMESSAGE = uint32(1398552394)
    WIRETYPEGEOMETRYMSGSMSGPOSE = uint32(1403995258)
    WIRETYPERCLINTERFACESMSGSETPARAMETERSRESULT = uint32(1460987083)
    WIRETYPETRAJECTORYMSGSMSGJOINTTRAJECTORY = uint32(1468727807)
    WIRETYPENAV2MSGSACTIONNAVIGATETOPOSEFEEDBACK = uint32(1500781242)
    WIRETYPESENSORMSGSMSGPOINTCLOUD2 = uint32(1505041768)
    WIRETYPEVISUALIZATIONMSGSMSGMARKERARRAY = uint32(1509570000)
    WIRETYPEDIAGNOSTICMSGSMSGKEYVALUE = uint32(1526209352)
    WIRETYPEVISIONMSGSMSGOBJECTHYPOTHESISWITHPOSE = uint32(1529606835)
    WIRETYPENAV2MSGSSRVRELOADDOCKDATABASEREQUEST = uint32(1542098331)
    WIRETYPENAV2MSGSACTIONCOMPUTEPATHTOPOSEGETRESULTREQUEST = uint32(1546736695)
    WIRETYPEGEOMETRYMSGSMSGPOSEWITHCOVARIANCESTAMPED = uint32(1549077947)
    WIRETYPEGEOMETRYMSGSMSGPOINT = uint32(1571244019)
    WIRETYPEGEOMETRYMSGSMSGPOINT32 = uint32(1666071670)
    WIRETYPESENSORMSGSMSGIMU = uint32(1719955074)
    WIRETYPERCLINTERFACESMSGPARAMETERVALUE = uint32(1731710282)
    WIRETYPECONTROLMSGSMSGJOINTJOG = uint32(1735752628)
    WIRETYPENAV2MSGSACTIONCOMPUTEPATHTOPOSEGOAL = uint32(1756420151)
    WIRETYPETF2MSGSMSGTFMESSAGE = uint32(1872740098)
    WIRETYPENAV2MSGSACTIONNAVIGATETOPOSEGETRESULTREQUEST = uint32(1884041620)
    WIRETYPENAVMSGSMSGODOMETRY = uint32(1939916691)
    WIRETYPEVISUALIZATIONMSGSMSGUVCOORDINATE = uint32(1958916600)
    WIRETYPERCLINTERFACESSRVGETPARAMETERSREQUEST = uint32(1969367320)
    WIRETYPENAV2MSGSACTIONDOCKROBOTFEEDBACKMESSAGE = uint32(1998823941)
    WIRETYPESTDMSGSMSGMULTIARRAYDIMENSION = uint32(2007778622)
    WIRETYPENAV2MSGSACTIONNAVIGATETOPOSESENDGOALREQUEST = uint32(2017688258)
    WIRETYPEROSGRAPHMSGSMSGCLOCK = uint32(2032789587)
    WIRETYPETRAJECTORYMSGSMSGMULTIDOFJOINTTRAJECTORYPOINT = uint32(2062206021)
    WIRETYPEBUILTININTERFACESMSGDURATION = uint32(2076999440)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYGETRESULTREQUEST = uint32(2078656193)
    WIRETYPENAV2MSGSACTIONUNDOCKROBOTGOAL = uint32(2126304205)
    WIRETYPENAV2MSGSACTIONCOMPUTEPATHTOPOSEGETRESULTRESPONSE = uint32(2162908813)
    WIRETYPETRAJECTORYMSGSMSGMULTIDOFJOINTTRAJECTORY = uint32(2170580265)
    WIRETYPERCLINTERFACESSRVSETPARAMETERSRESPONSE = uint32(2224074000)
    WIRETYPENAV2MSGSACTIONNAVIGATETOPOSEFEEDBACKMESSAGE = uint32(2242827201)
    WIRETYPESENSORMSGSMSGREGIONOFINTEREST = uint32(2356305858)
    WIRETYPEVISUALIZATIONMSGSMSGMESHFILE = uint32(2382950438)
    WIRETYPESTDSRVSSRVSETBOOLREQUEST = uint32(2385052046)
    WIRETYPEGEOMETRYMSGSMSGTWISTWITHCOVARIANCE = uint32(2430634955)
    WIRETYPENAVMSGSMSGPATH = uint32(2465935183)
    WIRETYPERCLINTERFACESSRVSETPARAMETERSREQUEST = uint32(2503681276)
    WIRETYPENAV2MSGSSRVRELOADDOCKDATABASERESPONSE = uint32(2519221657)
    WIRETYPENAV2MSGSACTIONNAVIGATETOPOSESENDGOALRESPONSE = uint32(2644063790)
    WIRETYPEVISIONMSGSMSGDETECTION3DARRAY = uint32(2649450038)
    WIRETYPENAV2MSGSACTIONCOMPUTEPATHTOPOSEFEEDBACK = uint32(2704869635)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYGOAL = uint32(2709551861)
    WIRETYPEGEOMETRYMSGSMSGTWIST = uint32(2728878210)
    WIRETYPEBUILTININTERFACESMSGTIME = uint32(2749373673)
    WIRETYPESENSORMSGSMSGJOINTSTATE = uint32(2818941008)
    WIRETYPEGEOMETRYMSGSMSGPOSESTAMPED = uint32(2848275800)
    WIRETYPESENSORMSGSMSGCOMPRESSEDIMAGE = uint32(2849356969)
    WIRETYPESENSORMSGSMSGMAGNETICFIELD = uint32(2879021989)
    WIRETYPESTDMSGSMSGBOOL = uint32(2889004680)
    WIRETYPENAV2MSGSACTIONUNDOCKROBOTSENDGOALRESPONSE = uint32(2973667971)
    WIRETYPEACTIONMSGSSRVCANCELGOALREQUEST = uint32(2975255862)
    WIRETYPESTDMSGSMSGCOLORRGBA = uint32(3005912773)
    WIRETYPERCLINTERFACESMSGPARAMETER = uint32(3050940005)
    WIRETYPESTDMSGSMSGMULTIARRAYLAYOUT = uint32(3073711352)
    WIRETYPESTDSRVSSRVSETBOOLRESPONSE = uint32(3082561106)
    WIRETYPESENSORMSGSMSGJOY = uint32(3130898549)
    WIRETYPESENSORMSGSMSGLASERSCAN = uint32(3257335253)
    WIRETYPENAV2MSGSACTIONCOMPUTEPATHTOPOSESENDGOALREQUEST = uint32(3284668379)
    WIRETYPENAV2MSGSACTIONUNDOCKROBOTFEEDBACKMESSAGE = uint32(3386635648)
    WIRETYPENAV2MSGSACTIONCOMPUTEPATHTOPOSERESULT = uint32(3461040661)
    WIRETYPENAV2MSGSACTIONNAVIGATETOPOSEGOAL = uint32(3482099582)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYFEEDBACKMESSAGE = uint32(3490289368)
    WIRETYPESTDSRVSSRVTRIGGERRESPONSE = uint32(3505427558)
    WIRETYPESENSORMSGSMSGPOINTFIELD = uint32(3512663715)
    WIRETYPEGEOMETRYMSGSMSGPOLYGON = uint32(3525738587)
    WIRETYPEGEOMETRYMSGSMSGQUATERNION = uint32(3542516987)
    WIRETYPEVISIONMSGSMSGDETECTION3D = uint32(3577842101)
    WIRETYPEACTIONMSGSMSGGOALINFO = uint32(3610239674)
    WIRETYPEGEOMETRYMSGSMSGPOSEWITHCOVARIANCE = uint32(3617021779)
    WIRETYPEGEOMETRYMSGSMSGTRANSFORM = uint32(3634546013)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYGETRESULTRESPONSE = uint32(3637406015)
    WIRETYPEACTIONMSGSMSGGOALSTATUSARRAY = uint32(3690838273)
    WIRETYPERCLINTERFACESSRVGETPARAMETERSRESPONSE = uint32(3724410228)
    WIRETYPETRAJECTORYMSGSMSGJOINTTRAJECTORYPOINT = uint32(3732943991)
    WIRETYPEVISIONMSGSMSGOBJECTHYPOTHESIS = uint32(3740891698)
    WIRETYPEGEOMETRYMSGSMSGTRANSFORMSTAMPED = uint32(3741478445)
    WIRETYPEVISIONMSGSMSGBOUNDINGBOX3D = uint32(3945943615)
    WIRETYPEUNIQUEIDENTIFIERMSGSMSGUUID = uint32(4013926049)
    WIRETYPENAV2MSGSACTIONUNDOCKROBOTRESULT = uint32(4056475851)
    WIRETYPENAV2MSGSACTIONDOCKROBOTGETRESULTRESPONSE = uint32(4084602068)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYFEEDBACK = uint32(4103457345)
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
    CONSTDIAGNOSTICMSGSMSGDIAGNOSTICSTATUSERROR = int32(2)
    CONSTDIAGNOSTICMSGSMSGDIAGNOSTICSTATUSOK = int32(0)
    CONSTDIAGNOSTICMSGSMSGDIAGNOSTICSTATUSSTALE = int32(3)
    CONSTDIAGNOSTICMSGSMSGDIAGNOSTICSTATUSWARN = int32(1)
    CONSTNAV2MSGSACTIONCOMPUTEPATHTOPOSERESULTGOALOCCUPIED = int32(206)
    CONSTNAV2MSGSACTIONCOMPUTEPATHTOPOSERESULTGOALOUTSIDEMAP = int32(204)
    CONSTNAV2MSGSACTIONCOMPUTEPATHTOPOSERESULTINVALIDPLANNER = int32(201)
    CONSTNAV2MSGSACTIONCOMPUTEPATHTOPOSERESULTNONE = int32(0)
    CONSTNAV2MSGSACTIONCOMPUTEPATHTOPOSERESULTNOVALIDPATH = int32(208)
    CONSTNAV2MSGSACTIONCOMPUTEPATHTOPOSERESULTSTARTOCCUPIED = int32(205)
    CONSTNAV2MSGSACTIONCOMPUTEPATHTOPOSERESULTSTARTOUTSIDEMAP = int32(203)
    CONSTNAV2MSGSACTIONCOMPUTEPATHTOPOSERESULTTFERROR = int32(202)
    CONSTNAV2MSGSACTIONCOMPUTEPATHTOPOSERESULTTIMEOUT = int32(207)
    CONSTNAV2MSGSACTIONCOMPUTEPATHTOPOSERESULTUNKNOWN = int32(200)
    CONSTNAV2MSGSACTIONDOCKROBOTFEEDBACKCONTROLLING = int32(3)
    CONSTNAV2MSGSACTIONDOCKROBOTFEEDBACKINITIALPERCEPTION = int32(2)
    CONSTNAV2MSGSACTIONDOCKROBOTFEEDBACKNAVTOSTAGINGPOSE = int32(1)
    CONSTNAV2MSGSACTIONDOCKROBOTFEEDBACKNONE = int32(0)
    CONSTNAV2MSGSACTIONDOCKROBOTFEEDBACKRETRY = int32(5)
    CONSTNAV2MSGSACTIONDOCKROBOTFEEDBACKWAITFORCHARGE = int32(4)
    CONSTNAV2MSGSACTIONDOCKROBOTRESULTDOCKNOTINDB = int32(901)
    CONSTNAV2MSGSACTIONDOCKROBOTRESULTDOCKNOTVALID = int32(902)
    CONSTNAV2MSGSACTIONDOCKROBOTRESULTFAILEDTOCHARGE = int32(906)
    CONSTNAV2MSGSACTIONDOCKROBOTRESULTFAILEDTOCONTROL = int32(905)
    CONSTNAV2MSGSACTIONDOCKROBOTRESULTFAILEDTODETECTDOCK = int32(904)
    CONSTNAV2MSGSACTIONDOCKROBOTRESULTFAILEDTOSTAGE = int32(903)
    CONSTNAV2MSGSACTIONDOCKROBOTRESULTNONE = int32(0)
    CONSTNAV2MSGSACTIONDOCKROBOTRESULTUNKNOWN = int32(999)
    CONSTNAV2MSGSACTIONNAVIGATETOPOSERESULTNONE = int32(0)
    CONSTNAV2MSGSACTIONUNDOCKROBOTRESULTDOCKNOTVALID = int32(902)
    CONSTNAV2MSGSACTIONUNDOCKROBOTRESULTFAILEDTOCONTROL = int32(905)
    CONSTNAV2MSGSACTIONUNDOCKROBOTRESULTNONE = int32(0)
    CONSTNAV2MSGSACTIONUNDOCKROBOTRESULTUNKNOWN = int32(999)
    CONSTSENSORMSGSMSGBATTERYSTATEPOWERSUPPLYHEALTHCOLD = int32(6)
    CONSTSENSORMSGSMSGBATTERYSTATEPOWERSUPPLYHEALTHDEAD = int32(3)
    CONSTSENSORMSGSMSGBATTERYSTATEPOWERSUPPLYHEALTHGOOD = int32(1)
    CONSTSENSORMSGSMSGBATTERYSTATEPOWERSUPPLYHEALTHOVERHEAT = int32(2)
    CONSTSENSORMSGSMSGBATTERYSTATEPOWERSUPPLYHEALTHOVERVOLTAGE = int32(4)
    CONSTSENSORMSGSMSGBATTERYSTATEPOWERSUPPLYHEALTHSAFETYTIMEREXPIRE = int32(8)
    CONSTSENSORMSGSMSGBATTERYSTATEPOWERSUPPLYHEALTHUNKNOWN = int32(0)
    CONSTSENSORMSGSMSGBATTERYSTATEPOWERSUPPLYHEALTHUNSPECFAILURE = int32(5)
    CONSTSENSORMSGSMSGBATTERYSTATEPOWERSUPPLYHEALTHWATCHDOGTIMEREXPIRE = int32(7)
    CONSTSENSORMSGSMSGBATTERYSTATEPOWERSUPPLYSTATUSCHARGING = int32(1)
    CONSTSENSORMSGSMSGBATTERYSTATEPOWERSUPPLYSTATUSDISCHARGING = int32(2)
    CONSTSENSORMSGSMSGBATTERYSTATEPOWERSUPPLYSTATUSFULL = int32(4)
    CONSTSENSORMSGSMSGBATTERYSTATEPOWERSUPPLYSTATUSNOTCHARGING = int32(3)
    CONSTSENSORMSGSMSGBATTERYSTATEPOWERSUPPLYSTATUSUNKNOWN = int32(0)
    CONSTSENSORMSGSMSGBATTERYSTATEPOWERSUPPLYTECHNOLOGYLIFE = int32(4)
    CONSTSENSORMSGSMSGBATTERYSTATEPOWERSUPPLYTECHNOLOGYLIMN = int32(6)
    CONSTSENSORMSGSMSGBATTERYSTATEPOWERSUPPLYTECHNOLOGYLION = int32(2)
    CONSTSENSORMSGSMSGBATTERYSTATEPOWERSUPPLYTECHNOLOGYLIPO = int32(3)
    CONSTSENSORMSGSMSGBATTERYSTATEPOWERSUPPLYTECHNOLOGYNICD = int32(5)
    CONSTSENSORMSGSMSGBATTERYSTATEPOWERSUPPLYTECHNOLOGYNIMH = int32(1)
    CONSTSENSORMSGSMSGBATTERYSTATEPOWERSUPPLYTECHNOLOGYTERNARY = int32(7)
    CONSTSENSORMSGSMSGBATTERYSTATEPOWERSUPPLYTECHNOLOGYUNKNOWN = int32(0)
    CONSTSENSORMSGSMSGBATTERYSTATEPOWERSUPPLYTECHNOLOGYVRLA = int32(8)
    CONSTSENSORMSGSMSGPOINTFIELDFLOAT32 = int32(7)
    CONSTSENSORMSGSMSGPOINTFIELDFLOAT64 = int32(8)
    CONSTSENSORMSGSMSGPOINTFIELDINT16 = int32(3)
    CONSTSENSORMSGSMSGPOINTFIELDINT32 = int32(5)
    CONSTSENSORMSGSMSGPOINTFIELDINT8 = int32(1)
    CONSTSENSORMSGSMSGPOINTFIELDUINT16 = int32(4)
    CONSTSENSORMSGSMSGPOINTFIELDUINT32 = int32(6)
    CONSTSENSORMSGSMSGPOINTFIELDUINT8 = int32(2)
    CONSTVISUALIZATIONMSGSMSGMARKERADD = int32(0)
    CONSTVISUALIZATIONMSGSMSGMARKERARROW = int32(0)
    CONSTVISUALIZATIONMSGSMSGMARKERARROWSTRIP = int32(12)
    CONSTVISUALIZATIONMSGSMSGMARKERCUBE = int32(1)
    CONSTVISUALIZATIONMSGSMSGMARKERCUBELIST = int32(6)
    CONSTVISUALIZATIONMSGSMSGMARKERCYLINDER = int32(3)
    CONSTVISUALIZATIONMSGSMSGMARKERDELETE = int32(2)
    CONSTVISUALIZATIONMSGSMSGMARKERDELETEALL = int32(3)
    CONSTVISUALIZATIONMSGSMSGMARKERLINELIST = int32(5)
    CONSTVISUALIZATIONMSGSMSGMARKERLINESTRIP = int32(4)
    CONSTVISUALIZATIONMSGSMSGMARKERMESHRESOURCE = int32(10)
    CONSTVISUALIZATIONMSGSMSGMARKERMODIFY = int32(0)
    CONSTVISUALIZATIONMSGSMSGMARKERPOINTS = int32(8)
    CONSTVISUALIZATIONMSGSMSGMARKERSPHERE = int32(2)
    CONSTVISUALIZATIONMSGSMSGMARKERSPHERELIST = int32(7)
    CONSTVISUALIZATIONMSGSMSGMARKERTEXTVIEWFACING = int32(9)
    CONSTVISUALIZATIONMSGSMSGMARKERTRIANGLELIST = int32(11)
)

var sampleFrameBytes = []byte{0x00, 0x00, 0x00, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x18, 0x41, 0x88, 0xff, 0x00, 0x00, 0x00, 0x00, 0x01, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x78, 0x56, 0x34, 0x12, 0x00, 0x00, 0x00, 0x00}

func SampleFrame() []byte {
    cp := make([]byte, len(sampleFrameBytes))
    copy(cp, sampleFrameBytes)
    return cp
}

type ObservationRecord struct {
    wire []byte
    positions [5]int
    Ax float32
    Az float32
    A0 int16
    SingleTapCount uint32
    Timestamp uint32
}

func SampleObservation() ObservationRecord {
    return ObservationRecord{
        Ax: float32(0.5),
        Az: float32(9.5),
        A0: int16(-120),
        SingleTapCount: uint32(513),
        Timestamp: uint32(305419896),
    }
}

var sampleObsReqs = [][2]int{{0, 0}, {2, 0}, {3, 0}, {8, 0}, {10, 0}}

func DecodeObservation(data []byte) (ObservationRecord, bool) {
    var rec ObservationRecord
    var bits [5]uint64
    data = append([]byte(nil), data...)
    if !observation.ProjectBatchAt(data, 0, sampleObsReqs, bits[:], rec.positions[:]) { return rec, false }
    rec.wire = data
    rec.Ax = math.Float32frombits(uint32(bits[0]))
    rec.Az = math.Float32frombits(uint32(bits[1]))
    rec.A0 = int16(bits[2])
    rec.SingleTapCount = uint32(bits[3])
    rec.Timestamp = uint32(bits[4])
    return rec, true
}

func (rec ObservationRecord) Encode(out []byte) (int, bool) {
    wire := rec.wire
    if wire == nil { wire = sampleFrameBytes }
    if len(out) < len(wire) { return 0, false }
    copy(out, wire)
    at0 := 0
    if rec.wire != nil { at0 = rec.positions[0] }
    { bw := uint64(math.Float32bits(rec.Ax))
      out[at0+0] = byte(bw >> 0)
      out[at0+1] = byte(bw >> 8)
      out[at0+2] = byte(bw >> 16)
      out[at0+3] = byte(bw >> 24)
    }
    at1 := 8
    if rec.wire != nil { at1 = rec.positions[1] }
    { bw := uint64(math.Float32bits(rec.Az))
      out[at1+0] = byte(bw >> 0)
      out[at1+1] = byte(bw >> 8)
      out[at1+2] = byte(bw >> 16)
      out[at1+3] = byte(bw >> 24)
    }
    at2 := 12
    if rec.wire != nil { at2 = rec.positions[2] }
    { bw := uint64(rec.A0)
      out[at2+0] = byte(bw >> 0)
      out[at2+1] = byte(bw >> 8)
    }
    at3 := 18
    if rec.wire != nil { at3 = rec.positions[3] }
    { bw := uint64(rec.SingleTapCount)
      out[at3+0] = byte(bw >> 0)
      out[at3+1] = byte(bw >> 8)
      out[at3+2] = byte(bw >> 16)
      out[at3+3] = byte(bw >> 24)
    }
    at4 := 26
    if rec.wire != nil { at4 = rec.positions[4] }
    { bw := uint64(rec.Timestamp)
      out[at4+0] = byte(bw >> 0)
      out[at4+1] = byte(bw >> 8)
      out[at4+2] = byte(bw >> 16)
      out[at4+3] = byte(bw >> 24)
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
    ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointJog,control_msgs/msg/JointTolerance,diagnostic_msgs/msg/DiagnosticArray,diagnostic_msgs/msg/DiagnosticStatus,diagnostic_msgs/msg/KeyValue,geometry_msgs/msg/Point,geometry_msgs/msg/Point32,geometry_msgs/msg/Polygon,geometry_msgs/msg/PolygonStamped,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseStamped,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/PoseWithCovarianceStamped,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistStamped,geometry_msgs/msg/TwistWithCovariance,geometry_msgs/msg/TwistWithCovarianceStamped,geometry_msgs/msg/Vector3,hello_robot_serial/msg/UsbFrame,nav2_msgs/action/ComputePathToPose_Feedback,nav2_msgs/action/ComputePathToPose_FeedbackMessage,nav2_msgs/action/ComputePathToPose_GetResult_Request,nav2_msgs/action/ComputePathToPose_GetResult_Response,nav2_msgs/action/ComputePathToPose_Goal,nav2_msgs/action/ComputePathToPose_Result,nav2_msgs/action/ComputePathToPose_SendGoal_Request,nav2_msgs/action/ComputePathToPose_SendGoal_Response,",
    ",nav2_msgs/action/DockRobot_Feedback,nav2_msgs/action/DockRobot_FeedbackMessage,nav2_msgs/action/DockRobot_GetResult_Request,nav2_msgs/action/DockRobot_GetResult_Response,nav2_msgs/action/DockRobot_Goal,nav2_msgs/action/DockRobot_Result,nav2_msgs/action/DockRobot_SendGoal_Request,nav2_msgs/action/DockRobot_SendGoal_Response,nav2_msgs/action/NavigateToPose_Feedback,nav2_msgs/action/NavigateToPose_FeedbackMessage,nav2_msgs/action/NavigateToPose_GetResult_Request,nav2_msgs/action/NavigateToPose_GetResult_Response,nav2_msgs/action/NavigateToPose_Goal,nav2_msgs/action/NavigateToPose_Result,nav2_msgs/action/NavigateToPose_SendGoal_Request,nav2_msgs/action/NavigateToPose_SendGoal_Response,nav2_msgs/action/UndockRobot_Feedback,nav2_msgs/action/UndockRobot_FeedbackMessage,nav2_msgs/action/UndockRobot_GetResult_Request,nav2_msgs/action/UndockRobot_GetResult_Response,nav2_msgs/action/UndockRobot_Goal,nav2_msgs/action/UndockRobot_Result,nav2_msgs/action/UndockRobot_SendGoal_Request,nav2_msgs/action/UndockRobot_SendGoal_Response,nav2_msgs/srv/ReloadDockDatabase_Request,nav2_msgs/srv/ReloadDockDatabase_Response,nav_msgs/msg/Odometry,nav_msgs/msg/Path,rcl_interfaces/msg/Parameter,rcl_interfaces/msg/ParameterValue,rcl_interfaces/msg/SetParametersResult,rcl_interfaces/srv/GetParameters_Request,rcl_interfaces/srv/GetParameters_Response,rcl_interfaces/srv/SetParameters_Request,rcl_interfaces/srv/SetParameters_Response,rosgraph_msgs/msg/Clock,sensor_msgs/msg/BatteryState,sensor_msgs/msg/CameraInfo,sensor_msgs/msg/CompressedImage,sensor_msgs/msg/Image,sensor_msgs/msg/Imu,sensor_msgs/msg/JointState,sensor_msgs/msg/Joy,sensor_msgs/msg/LaserScan,sensor_msgs/msg/MagneticField,sensor_msgs/msg/PointCloud2,sensor_msgs/msg/PointField,sensor_msgs/msg/RegionOfInterest,std_msgs/msg/Bool,",
    ",std_msgs/msg/ColorRGBA,std_msgs/msg/Float64MultiArray,std_msgs/msg/Header,std_msgs/msg/MultiArrayDimension,std_msgs/msg/MultiArrayLayout,std_msgs/msg/String,std_srvs/srv/SetBool_Request,std_srvs/srv/SetBool_Response,std_srvs/srv/Trigger_Request,std_srvs/srv/Trigger_Response,tf2_msgs/msg/TFMessage,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,vision_msgs/msg/BoundingBox3D,vision_msgs/msg/Detection3D,vision_msgs/msg/Detection3DArray,vision_msgs/msg/ObjectHypothesis,vision_msgs/msg/ObjectHypothesisWithPose,visualization_msgs/msg/Marker,visualization_msgs/msg/MarkerArray,visualization_msgs/msg/MeshFile,visualization_msgs/msg/UVCoordinate,",
}
var routeChunks = []string{
    ",/aruco/axes,/aruco/marker_array,/aruco/point_cloud2,/aruco/wrist_inside,/aruco/wrist_top,/backup/_action/feedback,/body/agent/query,/body/core/query,/body/motion/query,/body/simulation/query,/body/behavior/query,/body/agent/execute,/body/core/execute,/body/motion/execute,/body/simulation/execute,/body/behavior/execute,",
}
var feedbackRouteChunks = []string{
    ",/aruco/axes,/aruco/marker_array,/aruco/point_cloud2,/aruco/wrist_inside,/aruco/wrist_top,/backup/_action/feedback,",
}
var commandRouteChunks = []string{
    ",/body/agent/query,/body/core/query,/body/motion/query,/body/simulation/query,/body/behavior/query,/body/agent/execute,/body/core/execute,/body/motion/execute,/body/simulation/execute,/body/behavior/execute,",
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

const DomainDOF = 5
const DomainControlHz = 100
const (
    STRETCH_RUNSTOP_OFF int32 = 0
    STRETCH_RUNSTOP_ON int32 = 1
    STRETCH_MODE_POSITION int32 = 1
    STRETCH_MODE_NAVIGATION int32 = 2
    STRETCH_MODE_TRAJECTORY int32 = 3
    STRETCH_HOMED_TRUE int32 = 1
    STRETCH_GRIPPER_CLOSE int32 = 0
    STRETCH_GRIPPER_OPEN int32 = 1
)

func wrosReadI32Le(b []byte, off int) int32 {
    u := uint32(b[off]) | (uint32(b[off+1]) << 8) | (uint32(b[off+2]) << 16) | (uint32(b[off+3]) << 24)
    return int32(u)
}
func wrosWriteI32Le(b []byte, off int, v int32) {
    u := uint32(v)
    b[off] = byte(u); b[off+1] = byte(u >> 8); b[off+2] = byte(u >> 16); b[off+3] = byte(u >> 24)
}

const StretchRunstopModeCmdMagic int32 = 1464995585
type StretchRunstopModeCmd struct {
    CtrlModeCode int32
    RunstopEngageBit int32
    HomeLiftArmBit int32
    WaccSafetyFlag int32
    WatchdogMs int32
}
func SampleStretchRunstopModeCmd() StretchRunstopModeCmd {
    return StretchRunstopModeCmd{ CtrlModeCode: 1, RunstopEngageBit: 0, HomeLiftArmBit: 1, WaccSafetyFlag: 1, WatchdogMs: 200 }
}
func (r StretchRunstopModeCmd) Validate() bool {
    if r.CtrlModeCode < 0 || r.CtrlModeCode > 4 { return false }
    if r.RunstopEngageBit < 0 || r.RunstopEngageBit > 1 { return false }
    if r.HomeLiftArmBit < 0 || r.HomeLiftArmBit > 1 { return false }
    if r.WaccSafetyFlag < 0 || r.WaccSafetyFlag > 1 { return false }
    if r.WatchdogMs < 20 || r.WatchdogMs > 5000 { return false }
    return true
}
func (r StretchRunstopModeCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, StretchRunstopModeCmdMagic)
    wrosWriteI32Le(out, 4, r.CtrlModeCode)
    wrosWriteI32Le(out, 8, r.RunstopEngageBit)
    wrosWriteI32Le(out, 12, r.HomeLiftArmBit)
    wrosWriteI32Le(out, 16, r.WaccSafetyFlag)
    wrosWriteI32Le(out, 20, r.WatchdogMs)
    return 24
}
func DecodeStretchRunstopModeCmd(data []byte) (StretchRunstopModeCmd, bool) {
    var r StretchRunstopModeCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != StretchRunstopModeCmdMagic { return r, false }
    r.CtrlModeCode = wrosReadI32Le(data, 4)
    r.RunstopEngageBit = wrosReadI32Le(data, 8)
    r.HomeLiftArmBit = wrosReadI32Le(data, 12)
    r.WaccSafetyFlag = wrosReadI32Le(data, 16)
    r.WatchdogMs = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const StretchMobileArmCmdMagic int32 = 1464995586
type StretchMobileArmCmd struct {
    AxisGroupCode int32
    BaseVxMmS int32
    LiftPosMm int32
    ArmExtMm int32
    BaseWzMradS int32
}
func SampleStretchMobileArmCmd() StretchMobileArmCmd {
    return StretchMobileArmCmd{ AxisGroupCode: 1, BaseVxMmS: 220, LiftPosMm: 620, ArmExtMm: 280, BaseWzMradS: 0 }
}
func (r StretchMobileArmCmd) Validate() bool {
    if r.AxisGroupCode < 0 || r.AxisGroupCode > 3 { return false }
    if r.BaseVxMmS < -600 || r.BaseVxMmS > 600 { return false }
    if r.LiftPosMm < 0 || r.LiftPosMm > 1100 { return false }
    if r.ArmExtMm < 0 || r.ArmExtMm > 520 { return false }
    if r.BaseWzMradS < -1500 || r.BaseWzMradS > 1500 { return false }
    return true
}
func (r StretchMobileArmCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, StretchMobileArmCmdMagic)
    wrosWriteI32Le(out, 4, r.AxisGroupCode)
    wrosWriteI32Le(out, 8, r.BaseVxMmS)
    wrosWriteI32Le(out, 12, r.LiftPosMm)
    wrosWriteI32Le(out, 16, r.ArmExtMm)
    wrosWriteI32Le(out, 20, r.BaseWzMradS)
    return 24
}
func DecodeStretchMobileArmCmd(data []byte) (StretchMobileArmCmd, bool) {
    var r StretchMobileArmCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != StretchMobileArmCmdMagic { return r, false }
    r.AxisGroupCode = wrosReadI32Le(data, 4)
    r.BaseVxMmS = wrosReadI32Le(data, 8)
    r.LiftPosMm = wrosReadI32Le(data, 12)
    r.ArmExtMm = wrosReadI32Le(data, 16)
    r.BaseWzMradS = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const StretchDexWristGripperCmdMagic int32 = 1464995587
type StretchDexWristGripperCmd struct {
    WristYawMrad int32
    WristPitchMrad int32
    GripperPct int32
    HeadPanMrad int32
    HeadTiltMrad int32
}
func SampleStretchDexWristGripperCmd() StretchDexWristGripperCmd {
    return StretchDexWristGripperCmd{ WristYawMrad: 120, WristPitchMrad: -250, GripperPct: 50, HeadPanMrad: 0, HeadTiltMrad: -400 }
}
func (r StretchDexWristGripperCmd) Validate() bool {
    if r.WristYawMrad < -1750 || r.WristYawMrad > 3900 { return false }
    if r.WristPitchMrad < -1570 || r.WristPitchMrad > 560 { return false }
    if r.GripperPct < -100 || r.GripperPct > 100 { return false }
    if r.HeadPanMrad < -3800 || r.HeadPanMrad > 1600 { return false }
    if r.HeadTiltMrad < -1600 || r.HeadTiltMrad > 450 { return false }
    return true
}
func (r StretchDexWristGripperCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, StretchDexWristGripperCmdMagic)
    wrosWriteI32Le(out, 4, r.WristYawMrad)
    wrosWriteI32Le(out, 8, r.WristPitchMrad)
    wrosWriteI32Le(out, 12, r.GripperPct)
    wrosWriteI32Le(out, 16, r.HeadPanMrad)
    wrosWriteI32Le(out, 20, r.HeadTiltMrad)
    return 24
}
func DecodeStretchDexWristGripperCmd(data []byte) (StretchDexWristGripperCmd, bool) {
    var r StretchDexWristGripperCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != StretchDexWristGripperCmdMagic { return r, false }
    r.WristYawMrad = wrosReadI32Le(data, 4)
    r.WristPitchMrad = wrosReadI32Le(data, 8)
    r.GripperPct = wrosReadI32Le(data, 12)
    r.HeadPanMrad = wrosReadI32Le(data, 16)
    r.HeadTiltMrad = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const StretchRobotTelemetryMagic int32 = 1464995588
type StretchRobotTelemetry struct {
    RunstopActiveBit int32
    HomedReadyBit int32
    PackVoltageMv int32
    LiftMeasMm int32
    ArmMeasMm int32
}
func SampleStretchRobotTelemetry() StretchRobotTelemetry {
    return StretchRobotTelemetry{ RunstopActiveBit: 0, HomedReadyBit: 1, PackVoltageMv: 12800, LiftMeasMm: 618, ArmMeasMm: 279 }
}
func (r StretchRobotTelemetry) Validate() bool {
    if r.RunstopActiveBit < 0 || r.RunstopActiveBit > 1 { return false }
    if r.HomedReadyBit < 0 || r.HomedReadyBit > 1 { return false }
    if r.PackVoltageMv < 10500 || r.PackVoltageMv > 14600 { return false }
    if r.LiftMeasMm < 0 || r.LiftMeasMm > 1100 { return false }
    if r.ArmMeasMm < 0 || r.ArmMeasMm > 520 { return false }
    return true
}
func (r StretchRobotTelemetry) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, StretchRobotTelemetryMagic)
    wrosWriteI32Le(out, 4, r.RunstopActiveBit)
    wrosWriteI32Le(out, 8, r.HomedReadyBit)
    wrosWriteI32Le(out, 12, r.PackVoltageMv)
    wrosWriteI32Le(out, 16, r.LiftMeasMm)
    wrosWriteI32Le(out, 20, r.ArmMeasMm)
    return 24
}
func DecodeStretchRobotTelemetry(data []byte) (StretchRobotTelemetry, bool) {
    var r StretchRobotTelemetry
    if len(data) != 24 || wrosReadI32Le(data, 0) != StretchRobotTelemetryMagic { return r, false }
    r.RunstopActiveBit = wrosReadI32Le(data, 4)
    r.HomedReadyBit = wrosReadI32Le(data, 8)
    r.PackVoltageMv = wrosReadI32Le(data, 12)
    r.LiftMeasMm = wrosReadI32Le(data, 16)
    r.ArmMeasMm = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

type StretchHomingModeClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewStretchHomingModeClient(c RobotClient) *StretchHomingModeClient {
    return &StretchHomingModeClient{Client: c, NextSeq: 1}
}
func (s *StretchHomingModeClient) HomeAndSetRunstop(cmd StretchRunstopModeCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type StretchBaseLiftArmClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewStretchBaseLiftArmClient(c RobotClient) *StretchBaseLiftArmClient {
    return &StretchBaseLiftArmClient{Client: c, NextSeq: 1}
}
func (s *StretchBaseLiftArmClient) MoveBaseLiftAndArm(cmd StretchMobileArmCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type StretchWristGripperHeadClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewStretchWristGripperHeadClient(c RobotClient) *StretchWristGripperHeadClient {
    return &StretchWristGripperHeadClient{Client: c, NextSeq: 1}
}
func (s *StretchWristGripperHeadClient) SetDexWristAndGripper(cmd StretchDexWristGripperCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type StretchTelemetryClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewStretchTelemetryClient(c RobotClient) *StretchTelemetryClient {
    return &StretchTelemetryClient{Client: c, NextSeq: 1}
}
func (s *StretchTelemetryClient) UnpackWaccStatus(cmd StretchRobotTelemetry, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitFeedbackSeq(seq, wire[:], dst)
}

var nativeMethodChunks = []string{
    ",AbstractRobotClient.at_goal,AbstractRobotClient.execute_trajectory,AbstractRobotClient.get_base_pose,AbstractRobotClient.get_pose_graph,AbstractRobotClient.get_robot_model,AbstractRobotClient.in_manipulation_mode,AbstractRobotClient.in_navigation_mode,AbstractRobotClient.last_motion_failed,AbstractRobotClient.move_base_to,AbstractRobotClient.move_to_manip_posture,AbstractRobotClient.move_to_nav_posture,AbstractRobotClient.reset,AbstractRobotClient.start,AbstractRobotClient.switch_to_navigation_mode,Arm.follow_trajectory,Arm.get_soft_motion_limits,Arm.get_trajectory_time_remaining,Arm.get_trajectory_ts,Arm.home,Arm.is_trajectory_active,Arm.motor_current_to_translate_force,Arm.motor_rad_to_translate,Arm.motor_rad_to_translate_m,Arm.move_by,Arm.move_to,Arm.pretty_print,Arm.pull_status,Arm.push_command,Arm.set_soft_motion_limit_max,Arm.set_soft_motion_limit_min,Arm.set_soft_motion_limits,Arm.set_velocity,Arm.startup,Arm.step_sentry,Arm.stop,Arm.stop_trajectory,Arm.translate_force_to_motor_current,Arm.translate_m_to_motor_rad,Arm.translate_to_motor_rad,Arm.update_trajectory,Base.check_deprecated_contact_model,Base.contact_thresh_to_motor_current,Base.enable_freewheel_mode,Base.enable_pos_incr_mode,Base.follow_trajectory,Base.get_trajectory_time_remaining,Base.get_trajectory_ts,Base.is_trajectory_active,Base.motor_current_to_rotation_effort_pct,Base.motor_current_to_rotation_pseudo_N,Base.motor_current_to_rotation_torque,Base.motor_current_to_translate_effort_pct,Base.motor_current_to_translation_force,Base.motor_current_to_translation_pseudo_N,Base.motor_rad_to_rotate,Base.motor_rad_to_translate,Base.pretty_print,Base.pull_status,Base.pull_status_async,Base.push_command,Base.reset_odometry,Base.rotate_by,Base.rotate_to_motor_rad,Base.rotation_effort_pct_to_motor_current,",
    ",Base.rotation_pseudo_N_to_motor_current,Base.rotation_to_translation,Base.rotation_torque_to_motor_current,Base.set_rotational_velocity,Base.set_translate_velocity,Base.set_velocity,Base.startup,Base.step_sentry,Base.stop,Base.stop_trajectory,Base.translate_by,Base.translate_to_motor_rad,Base.translation_effort_pct_to_motor_current,Base.translation_force_to_motor_current,Base.translation_pseudo_N_to_motor_current,Base.translation_to_rotation,Base.update_trajectory,Base.wait_for_contact,Base.wait_until_at_setpoint,Base.wait_while_is_moving,BaseController.base_vel_to_motor_vel,BaseController.compute_motor_acceleration,BaseController.compute_wheel_acceleration,BaseController.get_base_pose,BaseController.handle_move_by,BaseController.motor_vel_to_base_vel,BaseController.push_command,BaseController.update,BaseSubsystem.rotate_by,BaseSubsystem.set_velocity,BaseSubsystem.translate_by,BaseTunning.get_gains,BaseTunning.init,BaseTunning.menu,BaseTunning.plot,BaseTunning.reset,BaseTunning.set_gains,BaseTunning.set_traj,BaseTunning.update,BaseZmqServer.get_control_mode,BaseZmqServer.get_full_observation_message,BaseZmqServer.get_servo_message,BaseZmqServer.get_state_message,BaseZmqServer.handle_action,BaseZmqServer.is_running,BaseZmqServer.spin_recv,BaseZmqServer.spin_send,BaseZmqServer.spin_send_servo,BaseZmqServer.spin_send_state,BaseZmqServer.start,CalibrateIntrinsicsThreeHeadCameras.calculate_per_image_rmse,CalibrateIntrinsicsThreeHeadCameras.do_calibration,CalibrateIntrinsicsThreeHeadCameras.has_frame_been_stable,CalibrateIntrinsicsThreeHeadCameras.is_capture_request_pending,CalibrateIntrinsicsThreeHeadCameras.log_instructions,CalibrateIntrinsicsThreeHeadCameras.log_message,CalibrateIntrinsicsThreeHeadCameras.print_calibration_results,",
    ",CalibrateIntrinsicsThreeHeadCameras.process_image_frame,CalibrateIntrinsicsThreeHeadCameras.process_synced_image_frame,CalibrateIntrinsicsThreeHeadCameras.request_capture,CalibrateIntrinsicsThreeHeadCameras.reset_stability,CalibrateIntrinsicsThreeHeadCameras.save_calibration,CalibrateIntrinsicsThreeHeadCameras.show_dropped_frame,CalibrateIntrinsicsThreeHeadCameras.show_interactive_windows,CollisionArmCamera.lift_in_danger_zone,CollisionArmCamera.lift_near_danger_zone,CollisionArmCamera.pan_in_danger_zone,CollisionArmCamera.prevent_lift_raise_into_camera,CollisionArmCamera.prevent_pan_camera_into_arm,CollisionArmCamera.prevent_tilt_camera_into_arm,CollisionArmCamera.step,CollisionArmCamera.tilt_in_danger_zone,CollisionStretchGripper.dist_fingertips_forward_of_base,CollisionStretchGripper.dist_fingertips_forward_of_yaw,CollisionStretchGripper.dist_fingertips_side_of_base,CollisionStretchGripper.dist_fingertips_side_of_yaw,CollisionStretchGripper.dist_palm_past_base,CollisionStretchGripper.dist_puller_forward_of_yaw,CollisionStretchGripper.dist_puller_past_base,CollisionStretchGripper.dist_yaw_forward_of_base,CollisionStretchGripper.dist_yaw_side_of_base,CollisionStretchGripper.prevent_fingertips_lower_into_base,CollisionStretchGripper.prevent_fingtips_yaw_into_base,CollisionStretchGripper.prevent_palm_lower_into_base,CollisionStretchGripper.prevent_palm_retract_into_base,CollisionStretchGripper.prevent_puller_lower_into_base,CollisionStretchGripper.prevent_puller_retract_into_base,CollisionStretchGripper.step,CommandArm.command_button_to_motion,CommandArm.command_stick_to_motion,CommandArm.stop_motion,CommandBase.command_button_to_linear_motion,CommandBase.command_button_to_rotation_motion,CommandBase.command_stick_to_motion,CommandBase.is_fastbase_safe,",
    ",CommandBase.stop_motion,CommandGripperPosition.close_gripper,CommandGripperPosition.open_gripper,CommandGripperPosition.stop_gripper,CommandLift.command_button_to_motion,CommandLift.command_stick_to_motion,CommandLift.stop_motion,CommandParallelGripperPosition.close_gripper,CommandParallelGripperPosition.open_gripper,CommandParallelGripperPosition.stop_gripper,CommandStretchGripperPosition.close_gripper,CommandStretchGripperPosition.open_gripper,CommandStretchGripperPosition.stop_gripper,DXLEndOfArmStatusThread.run,DXLEndOfArmStatusThread.step,DXLHeadStatusThread.run,DXLHeadStatusThread.step,EndOfArm.cancel_homing,EndOfArm.change_handedness,EndOfArm.disable_torque,EndOfArm.enable_torque,EndOfArm.get_joint,EndOfArm.get_joint_configuration,EndOfArm.hold_position,EndOfArm.home,EndOfArm.home_joint,EndOfArm.is_homed,EndOfArm.is_tool_present,EndOfArm.move_by,EndOfArm.move_by_mm,EndOfArm.move_to,EndOfArm.move_to_mm,EndOfArm.pause_sentry,EndOfArm.pose,EndOfArm.pre_stow,EndOfArm.pull_status,EndOfArm.quick_stop,EndOfArm.set_velocity,EndOfArm.startup,EndOfArm.step_collision_avoidance,EndOfArm.stow,EndOfArm.unpause_sentry,EndOfArmClient.TODOwait_on_motion_finish,EndOfArmClient.TODOwait_on_motion_start,EndOfArmClient.change_handedness,EndOfArmClient.disable_torque,EndOfArmClient.do_ping,EndOfArmClient.enable_torque,EndOfArmClient.hold_position,EndOfArmClient.home,EndOfArmClient.is_homed,EndOfArmClient.is_moving,EndOfArmClient.is_tool_present,EndOfArmClient.move_by,EndOfArmClient.move_by_mm,EndOfArmClient.move_to,EndOfArmClient.move_to_mm,EndOfArmClient.pause_sentry,EndOfArmClient.pose,EndOfArmClient.quick_stop,EndOfArmClient.set_velocity,EndOfArmClient.stop,EndOfArmClient.stow,EndOfArmClient.unpause_sentry,EndOfArmClient.wait_on_motion_finish,EndOfArmClient.wait_on_motion_start,",
    ",EndOfArmForwardKinematics.tool_fk,EndOfArmLoop.enable_rate_logging,EndOfArmLoop.get_rate_log,EndOfArmLoop.is_homed,EndOfArmLoop.pull_status,EndOfArmLoop.push_command,EndOfArmLoop.startup,EndOfArmLoop.step_collision_avoidance,EndOfArmLoop.step_sentry,EndOfArmLoop.stop,EndOfArmStatusThread.run,EndOfArmStatusThread.step,GripperCameraLuxonis.focus_roi,GripperCameraLuxonis.get_frames,GripperCameraLuxonis.get_gripper_intrinsics,GripperCameraLuxonis.is_open,GripperCameraLuxonis.set_auto_exposure,GripperCameraLuxonis.set_auto_white_balance,GripperCameraLuxonis.set_manual_exposure,GripperCameraLuxonis.set_manual_white_balance,GripperCameraLuxonis.stop,GripperConversion.aperture_angle_degrees_to_servo_angle_degrees,GripperConversion.aperture_m_to_aperture_angle_degrees,GripperConversion.aperture_m_to_servo_angle_degrees,GripperConversion.aperture_to_finger_rad,GripperConversion.aperture_to_robotis,GripperConversion.aperture_to_servo,GripperConversion.finger_rad_to_aperture,GripperConversion.finger_to_robotis,GripperConversion.finger_to_servo,GripperConversion.get_status,GripperConversion.robotis_to_aperture,GripperConversion.robotis_to_finger,GripperConversion.servo_angle_degrees_to_aperture_angle_degrees,GripperConversion.servo_angle_degrees_to_aperture_m,GripperConversion.servo_to_aperture,GripperConversion.servo_to_finger,GripperConversion.status_to_all,GripperHandedness.get_joint_targets,GripperHandedness.get_name,GripperHandedness.move_to,GripperHandedness.opposite,GripperHandedness.play_sound_file,GripperSlider.close,GripperSlider.connect,GripperSlider.get_value,Head.get_joint,Head.home,Head.move_by,Head.move_to,Head.pose,Head.set_velocity,Head.startup,HeadAtlas.pixel,HeadAtlas.row_slice,HeadAtlas.uv,HomeRobotZmqClient.arm_to,HomeRobotZmqClient.at_goal,",
    ",HomeRobotZmqClient.blocking_spin,HomeRobotZmqClient.blocking_spin_rerun,HomeRobotZmqClient.blocking_spin_servo,HomeRobotZmqClient.blocking_spin_state,HomeRobotZmqClient.close_gripper,HomeRobotZmqClient.execute_trajectory,HomeRobotZmqClient.get_base_pose,HomeRobotZmqClient.get_camera_K,HomeRobotZmqClient.get_ee_pose,HomeRobotZmqClient.get_ee_rgbd,HomeRobotZmqClient.get_frame_pose,HomeRobotZmqClient.get_gripper_position,HomeRobotZmqClient.get_head_pose,HomeRobotZmqClient.get_head_rgbd,HomeRobotZmqClient.get_images,HomeRobotZmqClient.get_joint_efforts,HomeRobotZmqClient.get_joint_positions,HomeRobotZmqClient.get_joint_state,HomeRobotZmqClient.get_joint_velocities,HomeRobotZmqClient.get_observation,HomeRobotZmqClient.get_pan_tilt,HomeRobotZmqClient.get_pose_graph,HomeRobotZmqClient.get_robot_model,HomeRobotZmqClient.get_servo_observation,HomeRobotZmqClient.get_six_joints,HomeRobotZmqClient.get_zmq_context,HomeRobotZmqClient.gripper_to,HomeRobotZmqClient.head_to,HomeRobotZmqClient.in_manipulation_mode,HomeRobotZmqClient.in_navigation_mode,HomeRobotZmqClient.is_running,HomeRobotZmqClient.is_up_to_date,HomeRobotZmqClient.last_motion_failed,HomeRobotZmqClient.look_at_ee,HomeRobotZmqClient.look_front,HomeRobotZmqClient.move_base_to,HomeRobotZmqClient.move_to_manip_posture,HomeRobotZmqClient.move_to_nav_posture,HomeRobotZmqClient.open_gripper,HomeRobotZmqClient.out_of_date,HomeRobotZmqClient.reset,HomeRobotZmqClient.robot_to,HomeRobotZmqClient.say,HomeRobotZmqClient.say_sync,HomeRobotZmqClient.send_action,HomeRobotZmqClient.send_message,HomeRobotZmqClient.set_base_velocity,HomeRobotZmqClient.set_velocity,HomeRobotZmqClient.solve_ik,HomeRobotZmqClient.start,HomeRobotZmqClient.stop,HomeRobotZmqClient.switch_to_manipulation_mode,HomeRobotZmqClient.switch_to_navigation_mode,",
    ",HomeRobotZmqClient.update_servo,HomeRobotZmqClient.wait_for_waypoint,IKSolverBase.compute_fk,IKSolverBase.compute_ik,IKSolverBase.get_dof,IKSolverBase.get_frame_pose,IKSolverBase.get_num_controllable_joints,IMUBase.calculate_tilt_angle,IMUBase.get_quaternion,IMUBase.get_status,IMUBase.pretty_print,IMUBase.quat_to_ypr,IMUBase.unpack_status,Lift.follow_trajectory,Lift.get_soft_motion_limits,Lift.get_trajectory_time_remaining,Lift.get_trajectory_ts,Lift.home,Lift.is_trajectory_active,Lift.motor_current_to_translate_force,Lift.motor_rad_to_translate_m,Lift.move_by,Lift.move_to,Lift.pretty_print,Lift.pull_status,Lift.push_command,Lift.set_i_feedforward_payload,Lift.set_soft_motion_limit_max,Lift.set_soft_motion_limit_min,Lift.set_soft_motion_limits,Lift.set_velocity,Lift.startup,Lift.step_sentry,Lift.stop,Lift.stop_trajectory,Lift.translate_force_to_motor_current,Lift.translate_m_to_motor_rad,Lift.translate_to_motor_rad,Lift.update_trajectory,MobileBaseImuCalibrator.calculate_error,MobileBaseImuCalibrator.calculate_normalization,MobileBaseImuCalibrator.get_calibration_options,MobileBaseImuCalibrator.get_names_of_parameters_to_fit,MobileBaseImuCalibrator.initial_parameters,MobileBaseImuCalibrator.load_data,MobileBaseImuCalibrator.pack_parameters,MobileBaseImuCalibrator.parameter_error_term,MobileBaseImuCalibrator.post_fit_processing,MobileBaseImuCalibrator.print_data,MobileBaseImuCalibrator.qc_draw_geometries,MobileBaseImuCalibrator.set_soft_constraints,MobileBaseImuCalibrator.unpack_parameters,MobileBaseImuCalibrator.visualize_data,MobileBaseImuCalibrator.visualize_fit,OmniBase.base_vel_to_motor_vel,OmniBase.compute_motor_acceleration,OmniBase.compute_wheel_acceleration,OmniBase.disable_guarded_mode,OmniBase.enable_freewheel_mode,OmniBase.enable_guarded_mode,",
    ",OmniBase.enable_hold_mode,OmniBase.enable_pos_incr_mode,OmniBase.enable_rate_logging,OmniBase.get_odom,OmniBase.get_rate_log,OmniBase.hard_stop,OmniBase.is_homed,OmniBase.is_sync_required,OmniBase.load_rpc_results,OmniBase.motor_vel_to_base_vel,OmniBase.move_by,OmniBase.pause_transport,OmniBase.pretty_print,OmniBase.pull_status,OmniBase.push_command,OmniBase.rotate_by,OmniBase.set_curr_max_accel_w_r,OmniBase.set_curr_max_accel_xy_m,OmniBase.set_curr_max_vel_w_r,OmniBase.set_curr_max_vel_xy_m,OmniBase.set_guarded_contact_sensitivity,OmniBase.set_velocity,OmniBase.startup,OmniBase.step_sentry,OmniBase.stop,OmniBase.translate_by,OmniBase.unpause_transport,OmniBase.wait_until_at_setpoint,OmniBase.wait_while_is_moving,OmniBase.wheel_move_by,OmniBase.wheel_move_to,OmniBaseClient.enable_freewheel_mode,OmniBaseClient.enable_hold_mode,OmniBaseClient.get_guarded_contact_modes,OmniBaseClient.hard_stop,OmniBaseClient.is_moving,OmniBaseClient.rotate_by,OmniBaseClient.set_guarded_contact_sensitivity,OmniBaseClient.set_velocity,OmniBaseClient.stop,OmniBaseClient.translate_by,OmniBaseClient.wheel_move_by,OmniBaseClient.wheel_move_to,ParallelGripper.home,ParallelGripper.mm_to_servo_rad,ParallelGripper.move_by,ParallelGripper.move_by_mm,ParallelGripper.move_to,ParallelGripper.move_to_mm,ParallelGripper.pose,ParallelGripper.pretty_print,ParallelGripper.pull_status,ParallelGripper.servo_rad_to_mm,ParallelGripper.set_velocity,ParallelGripper.startup,ParallelGripper.step_sentry,ParallelGripperClient.move_by_mm,ParallelGripperClient.move_to_mm,ParallelGripperMetadata.actuator_to_aperture,ParallelGripperMetadata.actuator_to_command,ParallelGripperMetadata.aperture_to_actuator,ParallelGripperMetadata.client_class,ParallelGripperMetadata.command_to_actuator,",
    ",ParallelGripperMetadata.command_to_urdf,ParallelGripperMetadata.status_to_metadata,ParallelGripperMetadata.urdf_to_command,Pimu.board_reset,Pimu.cliff_event_reset,Pimu.get_cpu_temp,Pimu.get_current,Pimu.get_temp,Pimu.get_voltage,Pimu.imu_reset,Pimu.pack_config,Pimu.pack_trigger,Pimu.pretty_print,Pimu.pull_status,Pimu.push_command,Pimu.rpc_board_info_reply,Pimu.rpc_config_reply,Pimu.rpc_motor_sync_reply,Pimu.rpc_status_reply,Pimu.rpc_trigger_reply,Pimu.runstop_event_reset,Pimu.runstop_event_trigger,Pimu.set_buzzer_off,Pimu.set_buzzer_on,Pimu.set_fan_off,Pimu.set_fan_on,Pimu.startup,Pimu.step_sentry,Pimu.stop,Pimu.trigger_beep,Pimu.trigger_motor_sync,Pimu.unpack_board_info,Pimu.unpack_status,PimuBase.board_reset,PimuBase.cliff_event_reset,PimuBase.disable_firmware_trace,PimuBase.enable_firmware_trace,PimuBase.get_cpu_temp,PimuBase.get_current,PimuBase.get_current_charge,PimuBase.get_current_efuse,PimuBase.get_current_shunt,PimuBase.get_temp,PimuBase.get_tilt_type,PimuBase.get_voltage,PimuBase.imu_reset,PimuBase.is_ready_for_sync,PimuBase.pack_config,PimuBase.pack_trigger,PimuBase.pretty_print,PimuBase.pull_load_test,PimuBase.pull_status,PimuBase.pull_status_async,PimuBase.pull_status_aux,PimuBase.push_command,PimuBase.push_command_async,PimuBase.push_load_test,PimuBase.read_firmware_trace,PimuBase.rpc_board_info_reply,PimuBase.rpc_config_reply,PimuBase.rpc_motor_sync_reply,PimuBase.rpc_read_firmware_trace_reply,PimuBase.rpc_status_reply,PimuBase.rpc_trigger_reply,PimuBase.runstop_event_reset,PimuBase.runstop_event_trigger,PimuBase.set_buzzer_off,PimuBase.set_buzzer_on,PimuBase.set_config,PimuBase.set_fan_off,PimuBase.set_fan_on,PimuBase.startup,PimuBase.step_sentry,PimuBase.stop,PimuBase.trigger_beep,PimuBase.trigger_lightbar_test,PimuBase.trigger_motor_sync,",
    ",PimuBase.unpack_board_info,PimuBase.unpack_status,Pimu_Protocol_P0.unpack_status,Pimu_Protocol_P1.disable_firmware_trace,Pimu_Protocol_P1.enable_firmware_trace,Pimu_Protocol_P1.read_firmware_trace,Pimu_Protocol_P1.rpc_read_firmware_trace_reply,Pimu_Protocol_P1.unpack_status,Pimu_Protocol_P2.disable_firmware_trace,Pimu_Protocol_P2.enable_firmware_trace,Pimu_Protocol_P2.read_firmware_trace,Pimu_Protocol_P2.rpc_read_firmware_trace_reply,Pimu_Protocol_P2.unpack_debug_trace,Pimu_Protocol_P2.unpack_print_trace,Pimu_Protocol_P2.unpack_status,Pimu_Protocol_P3.is_ready_for_sync,Pimu_Protocol_P3.pull_load_test,Pimu_Protocol_P3.pull_status_aux,Pimu_Protocol_P3.push_load_test,Pimu_Protocol_P3.rpc_load_test_pull_reply,Pimu_Protocol_P3.rpc_load_test_push_reply,Pimu_Protocol_P3.rpc_motor_sync_reply,Pimu_Protocol_P3.rpc_status_aux_reply,Pimu_Protocol_P3.trigger_motor_sync,Pimu_Protocol_P3.unpack_motor_sync_reply,Pimu_Protocol_P3.unpack_status_aux,Pimu_Protocol_P4.unpack_status,Pimu_Protocol_P5.unpack_status,Pimu_Protocol_P6.unpack_status,PowerPeriphBase.board_reset,PowerPeriphBase.enable_rate_logging,PowerPeriphBase.get_periph_power_state,PowerPeriphBase.get_rate_log,PowerPeriphBase.get_runstop_cause,PowerPeriphBase.load_rpc_results,PowerPeriphBase.pause_transport,PowerPeriphBase.pretty_print,PowerPeriphBase.pull_status,PowerPeriphBase.push_command,PowerPeriphBase.startup,PowerPeriphBase.step_sentry,PowerPeriphBase.stop,PowerPeriphBase.trigger_motor_sync,PowerPeriphBase.unpause_transport,Robot.custom_excepthook,Robot.disable_collision_mgmt,Robot.enable_collision_mgmt,Robot.follow_trajectory,Robot.get_status,Robot.get_stow_pos,Robot.home,Robot.is_calibrated,Robot.is_homed,Robot.is_trajectory_active,Robot.pretty_print,Robot.push_command,Robot.push_command_coro,",
    ",Robot.set_guarded_contact_sensitivity,Robot.start_event_loop,Robot.startup,Robot.stop,Robot.stop_event_loop,Robot.stop_trajectory,Robot.stow,Robot.wait_command,RobotClient.clear_runstop,RobotClient.get_guarded_contact_modes,RobotClient.home,RobotClient.is_homed,RobotClient.is_moving,RobotClient.is_runstopped,RobotClient.pause_sentry,RobotClient.run,RobotClient.set_guarded_contact_sensitivity,RobotClient.stow,RobotClient.trigger_motor_sync,RobotClient.trigger_runstop,RobotClient.unpause_sentry,RobotClient.wait_command,RobotClient.wait_on_motion_finish,RobotClient.wait_on_motion_start,RobotClientLineSensorLoop.apply_tare,RobotClientLineSensorLoop.calibrated_sensors,RobotClientLineSensorLoop.is_sensor_updated,RobotClientLineSensorLoop.pull_status,RobotClientLineSensorLoop.stop,RobotClientLineSensorLoop.uncalibrated_sensors,RobotClientLineSensorLoop.wait_on_sensor_updated,RobotCollision.disable_model,RobotCollision.enable_model,RobotCollision.startup,RobotCollision.step,RobotCollisionCompute.alert,RobotCollisionCompute.is_link_in_collsion,RobotCollisionCompute.pretty_print,RobotCollisionCompute.startup,RobotCollisionCompute.step,RobotCollisionCompute.was_link_in_collsion,RobotCollisionMgmt.alert,RobotCollisionMgmt.check_pts_in_cube,RobotCollisionMgmt.disable,RobotCollisionMgmt.enable,RobotCollisionMgmt.get_joint_configuration,RobotCollisionMgmt.get_joint_motor,RobotCollisionMgmt.is_link_in_collsion,RobotCollisionMgmt.pretty_print,RobotCollisionMgmt.startup,RobotCollisionMgmt.step,RobotCollisionMgmt.stop,RobotCollisionMgmt.was_link_in_collsion,RobotCollisionModel.limit,RobotCollisionModel.step,RobotCore.clear_runstop,RobotCore.get_rate_log,RobotCore.get_status,RobotCore.get_status_aux,RobotCore.get_subsystem,RobotCore.home,RobotCore.is_homed,RobotCore.is_runstopped,",
    ",RobotCore.is_stowed,RobotCore.load_rpc_results,RobotCore.pause_transport,RobotCore.pretty_print,RobotCore.pull_status,RobotCore.pull_status_aux,RobotCore.push_command,RobotCore.startup,RobotCore.stop,RobotCore.stow,RobotCore.trigger_motor_sync,RobotCore.trigger_runstop,RobotCore.unpause_transport,RobotCore.wait_command,RobotDynamixelThread.run,RobotJoints.actuator_to_aperture,RobotJoints.actuator_to_command,RobotJoints.actuator_to_command_velocity,RobotJoints.actuator_to_normalized,RobotJoints.actuator_to_urdf,RobotJoints.actuator_to_urdf_velocity,RobotJoints.aperture_to_actuator,RobotJoints.aperture_to_normalized,RobotJoints.aperture_to_urdf,RobotJoints.command_to_actuator,RobotJoints.command_to_actuator_velocity,RobotJoints.command_to_urdf,RobotJoints.command_to_urdf_velocity,RobotJoints.conversion_gain,RobotJoints.convert_delta,RobotJoints.get_base_params,RobotJoints.get_gripper,RobotJoints.get_gripper_model,RobotJoints.get_joint_params,RobotJoints.gripper_name,RobotJoints.normalized_to_actuator,RobotJoints.normalized_to_aperture,RobotJoints.normalized_to_urdf,RobotJoints.position_independent_velocity_limit,RobotJoints.raise_joint_specific_warning,RobotJoints.to_subsystem_units,RobotJoints.urdf_to_actuator,RobotJoints.urdf_to_actuator_velocity,RobotJoints.urdf_to_aperture,RobotJoints.urdf_to_command,RobotJoints.urdf_to_command_velocity,RobotJoints.urdf_to_normalized,RobotJoints.velocity_limit,RobotModel.get_config,RobotModel.get_dof,RobotModel.get_footprint,RobotModel.set_camera_to_head,RobotModel.set_config,RobotModel.set_head_config,RobotMonitor.monitor_base_bump_event,RobotMonitor.monitor_base_cliff_event,RobotMonitor.monitor_current,RobotMonitor.monitor_dynamixel_flags,RobotMonitor.monitor_guarded_contact,RobotMonitor.monitor_over_tilt_alert,",
    ",RobotMonitor.monitor_runstop,RobotMonitor.monitor_voltage,RobotMonitor.monitor_wrist_single_tap,RobotMonitor.startup,RobotMonitor.step,RobotMovementController.start_movement,RobotMovementController.stop,RobotPose.to_dict,RobotSentry.startup,RobotSentry.step,RobotServer.cb_routine_update_controller,RobotServer.is_homed,RobotServer.pause_sentry,RobotServer.publish_status_msg,RobotServer.run_controller,RobotServer.startup,RobotServer.stop,RobotServer.unpause_sentry,RobotServer.update_cpu_status,RobotThread.run,RobotTrace.add_trace_callback,RobotTrace.cleanup,RobotTrace.default_trace,RobotTrace.get_trace,RobotTrace.step,RoutineEndOfArmHome.cancel,RoutineRobotHome.cancel,RoutineRobotStow.run,SentryOmniBaseGuardedContact.step,Stepper.board_reset,Stepper.current_to_effort,Stepper.current_to_torque,Stepper.disable_guarded_mode,Stepper.disable_runstop,Stepper.disable_sync_mode,Stepper.effort_to_current,Stepper.enable_current,Stepper.enable_freewheel,Stepper.enable_guarded_mode,Stepper.enable_hold,Stepper.enable_pos_pid,Stepper.enable_pos_traj,Stepper.enable_pos_traj_incr,Stepper.enable_runstop,Stepper.enable_safety,Stepper.enable_sync_mode,Stepper.enable_vel_pid,Stepper.enable_vel_traj,Stepper.expand_protocol_methods,Stepper.get_chip_id,Stepper.mark_position,Stepper.menu_transaction,Stepper.pack_command,Stepper.pack_gains,Stepper.pack_motion_limits,Stepper.pack_trigger,Stepper.pretty_print,Stepper.print_menu,Stepper.pull_status,Stepper.push_command,Stepper.read_encoder_calibration_from_YAML,Stepper.read_encoder_calibration_from_flash,Stepper.read_gains_from_flash,Stepper.reset_motion_gen,Stepper.reset_pos_calibrated,Stepper.rpc_board_info_reply,Stepper.rpc_command_reply,Stepper.rpc_enc_calib_reply,Stepper.rpc_gains_reply,Stepper.rpc_load_test_reply,Stepper.rpc_menu_on_reply,",
    ",Stepper.rpc_motion_limits_reply,Stepper.rpc_read_gains_from_flash_reply,Stepper.rpc_status_reply,Stepper.rpc_trigger_reply,Stepper.set_command,Stepper.set_gains,Stepper.set_load_test,Stepper.set_motion_limits,Stepper.set_pos_calibrated,Stepper.startup,Stepper.step_sentry,Stepper.stop,Stepper.torque_to_current,Stepper.turn_menu_interface_on,Stepper.turn_rpc_interface_on,Stepper.unpack_board_info,Stepper.unpack_gains,Stepper.unpack_status,Stepper.wait_until_at_setpoint,Stepper.write_encoder_calibration_to_YAML,Stepper.write_encoder_calibration_to_flash,Stepper.write_gains_to_YAML,Stepper.write_gains_to_flash,StepperAux.pull_load_test,StepperAux.pull_status_aux,StepperAux.push_load_test,StepperBase.board_reset,StepperBase.check_nan_value,StepperBase.current_to_effort,StepperBase.current_to_effort_pct,StepperBase.current_to_effort_ticks,StepperBase.current_to_torque,StepperBase.disable_firmware_trace,StepperBase.disable_guarded_mode,StepperBase.disable_runstop,StepperBase.disable_sync_mode,StepperBase.effort_pct_to_current,StepperBase.effort_ticks_to_current,StepperBase.effort_to_current,StepperBase.enable_current,StepperBase.enable_firmware_trace,StepperBase.enable_freewheel,StepperBase.enable_guarded_mode,StepperBase.enable_hold,StepperBase.enable_pos_pid,StepperBase.enable_pos_traj,StepperBase.enable_pos_traj_incr,StepperBase.enable_pos_traj_waypoint,StepperBase.enable_rate_logging,StepperBase.enable_runstop,StepperBase.enable_safety,StepperBase.enable_sync_mode,StepperBase.enable_vel_pid,StepperBase.enable_vel_traj,StepperBase.get_chip_id,StepperBase.get_rate_log,StepperBase.get_stepper_type,StepperBase.is_sync_required,StepperBase.load_rpc_results,StepperBase.mark_position,StepperBase.mark_position_on_contact,StepperBase.menu_transaction,StepperBase.pack_command,",
    ",StepperBase.pack_gains,StepperBase.pack_motion_limits,StepperBase.pack_trajectory_segment,StepperBase.pack_trigger,StepperBase.pause_transport,StepperBase.pretty_print,StepperBase.print_menu,StepperBase.pull_load_test,StepperBase.pull_status,StepperBase.pull_status_async,StepperBase.pull_status_aux,StepperBase.push_command,StepperBase.push_command_async,StepperBase.push_load_test,StepperBase.read_encoder_calibration_from_YAML,StepperBase.read_encoder_calibration_from_flash,StepperBase.read_gains_from_flash,StepperBase.read_stepper_type_from_flash,StepperBase.reset_mark_position_on_contact,StepperBase.reset_motion_gen,StepperBase.reset_pos_calibrated,StepperBase.rpc_board_info_reply,StepperBase.rpc_command_reply,StepperBase.rpc_enc_calib_reply,StepperBase.rpc_gains_reply,StepperBase.rpc_load_test_reply,StepperBase.rpc_menu_on_reply,StepperBase.rpc_motion_limits_reply,StepperBase.rpc_read_firmware_trace_reply,StepperBase.rpc_read_gains_from_flash_reply,StepperBase.rpc_reset_traj_reply,StepperBase.rpc_set_next_traj_seg_reply,StepperBase.rpc_start_new_traj_reply,StepperBase.rpc_status_reply,StepperBase.rpc_trigger_reply,StepperBase.set_command,StepperBase.set_gains,StepperBase.set_load_test,StepperBase.set_motion_limits,StepperBase.set_next_trajectory_segment,StepperBase.set_pos_calibrated,StepperBase.start_waypoint_trajectory,StepperBase.startup,StepperBase.step_sentry,StepperBase.stop,StepperBase.stop_waypoint_trajectory,StepperBase.torque_to_current,StepperBase.turn_menu_interface_on,StepperBase.turn_rpc_interface_on,StepperBase.unpack_board_info,StepperBase.unpack_gains,StepperBase.unpack_status,StepperBase.unpause_transport,StepperBase.wait_until_at_setpoint,StepperBase.wait_while_is_moving,StepperBase.write_encoder_calibration_to_YAML,",
    ",StepperBase.write_encoder_calibration_to_flash,StepperBase.write_gains_to_YAML,StepperBase.write_gains_to_flash,StepperBase.write_stepper_type_to_flash,StepperCalibration.get_chip_id,StepperCalibration.menu_transaction,StepperCalibration.print_menu,StepperCalibration.read_encoder_calibration_from_YAML,StepperCalibration.read_encoder_calibration_from_flash,StepperCalibration.turn_menu_interface_on,StepperCalibration.turn_rpc_interface_on,StepperCalibration.write_encoder_calibration_to_YAML,StepperCalibration.write_encoder_calibration_to_flash,StepperHelpers.check_nan_value,StepperHelpers.current_to_effort_pct,StepperHelpers.current_to_effort_ticks,StepperHelpers.effort_pct_to_current,StepperHelpers.effort_ticks_to_current,StepperHelpers.get_decay_mode,StepperHelpers.get_stepper_type,StepperHelpers.get_temperature,StepperHelpers.get_toff_time,StepperHelpers.get_voltage,StepperHelpers.read_stepper_type_from_flash,StepperHelpers.write_stepper_type_to_flash,StepperMotion.disable_guarded_mode,StepperMotion.disable_runstop,StepperMotion.disable_sync_mode,StepperMotion.enable_current,StepperMotion.enable_freewheel,StepperMotion.enable_guarded_mode,StepperMotion.enable_hold,StepperMotion.enable_pos_pid,StepperMotion.enable_pos_traj,StepperMotion.enable_pos_traj_incr,StepperMotion.enable_runstop,StepperMotion.enable_safety,StepperMotion.enable_sync_mode,StepperMotion.enable_vel_pid,StepperMotion.enable_vel_traj,StepperMotion.is_sync_required,StepperMotion.set_command,StepperMotion.set_guarded_contact_sensitivity,StepperMotion.set_motion_limits,StepperMotion.step_sentry,StepperMotion.wait_until_at_setpoint,StepperMotion.wait_while_is_moving,StepperTrace.disable_firmware_trace,StepperTrace.enable_firmware_trace,StepperTrace.read_firmware_trace,Stepper_Protocol_P0.pretty_print,",
    ",Stepper_Protocol_P0.unpack_status,Stepper_Protocol_P1.disable_firmware_trace,Stepper_Protocol_P1.enable_firmware_trace,Stepper_Protocol_P1.enable_pos_traj_waypoint,Stepper_Protocol_P1.pack_trajectory_segment,Stepper_Protocol_P1.pretty_print,Stepper_Protocol_P1.read_firmware_trace,Stepper_Protocol_P1.rpc_read_firmware_trace_reply,Stepper_Protocol_P1.rpc_reset_traj_reply,Stepper_Protocol_P1.rpc_set_next_traj_seg_reply,Stepper_Protocol_P1.rpc_start_new_traj_reply,Stepper_Protocol_P1.set_next_trajectory_segment,Stepper_Protocol_P1.start_waypoint_trajectory,Stepper_Protocol_P1.stop_waypoint_trajectory,Stepper_Protocol_P1.unpack_debug_trace,Stepper_Protocol_P1.unpack_status,Stepper_Protocol_P2.disable_firmware_trace,Stepper_Protocol_P2.enable_firmware_trace,Stepper_Protocol_P2.read_firmware_trace,Stepper_Protocol_P2.rpc_read_firmware_trace_reply,Stepper_Protocol_P2.unpack_debug_trace,Stepper_Protocol_P2.unpack_print_trace,Stepper_Protocol_P2.unpack_status,Stepper_Protocol_P3.pull_load_test,Stepper_Protocol_P3.pull_status_aux,Stepper_Protocol_P3.push_load_test,Stepper_Protocol_P3.rpc_command_reply,Stepper_Protocol_P3.rpc_load_test_pull_reply,Stepper_Protocol_P3.rpc_load_test_push_reply,Stepper_Protocol_P3.rpc_set_next_traj_seg_reply,Stepper_Protocol_P3.rpc_start_new_traj_reply,Stepper_Protocol_P3.rpc_status_aux_reply,Stepper_Protocol_P3.unpack_command_reply,Stepper_Protocol_P3.unpack_status_aux,Stepper_Protocol_P4.get_voltage,Stepper_Protocol_P4.pack_gains,Stepper_Protocol_P4.unpack_gains,Stepper_Protocol_P4.unpack_status,Stepper_Protocol_P5.read_stepper_type_from_flash,Stepper_Protocol_P5.rpc_read_stepper_type_from_flash_reply,Stepper_Protocol_P5.rpc_write_stepper_type_to_flash_reply,Stepper_Protocol_P5.write_stepper_type_to_flash,Stepper_Protocol_P7.foo,",
    ",Stepper_Protocol_P8.set_command,StretchGripper.home,StretchGripper.move_by,StretchGripper.move_to,StretchGripper.pct_to_world_rad,StretchGripper.pose,StretchGripper.pretty_print,StretchGripper.pull_status,StretchGripper.set_velocity,StretchGripper.startup,StretchGripper.step_sentry,StretchGripper.world_rad_to_pct,StretchGripper3Pro.home,StretchGripper3Pro.pull_status,StretchGripper3Pro.step_sentry,StretchGripperMetadata.actuator_to_aperture,StretchGripperMetadata.actuator_to_command,StretchGripperMetadata.aperture_to_actuator,StretchGripperMetadata.client_class,StretchGripperMetadata.command_to_actuator,StretchGripperMetadata.command_to_urdf,StretchGripperMetadata.status_to_metadata,StretchGripperMetadata.urdf_to_command,ToolStretchGripper.get_joint_configuration,ToolStretchGripper.stow,Wacc.board_reset,Wacc.pack_command,Wacc.pack_config,Wacc.pretty_print,Wacc.pull_status,Wacc.push_command,Wacc.rpc_board_info_reply,Wacc.rpc_command_reply,Wacc.rpc_config_reply,Wacc.rpc_status_reply,Wacc.set_D2,Wacc.set_D3,Wacc.startup,Wacc.stop,Wacc.unpack_board_info,Wacc.unpack_status,WaccBase.board_reset,WaccBase.disable_firmware_trace,WaccBase.enable_firmware_trace,WaccBase.pack_command,WaccBase.pack_config,WaccBase.pretty_print,WaccBase.pull_load_test,WaccBase.pull_status,WaccBase.pull_status_async,WaccBase.push_command,WaccBase.push_command_async,WaccBase.push_load_test,WaccBase.read_firmware_trace,WaccBase.rpc_board_info_reply,WaccBase.rpc_command_reply,WaccBase.rpc_config_reply,WaccBase.rpc_enable_transport_v1_reply,WaccBase.rpc_read_firmware_trace_reply,WaccBase.rpc_status_reply,WaccBase.set_D2,WaccBase.set_D3,WaccBase.startup,WaccBase.stop,WaccBase.unpack_board_info,WaccBase.unpack_status,Wacc_Protocol_P0.unpack_status,Wacc_Protocol_P1.disable_firmware_trace,",
    ",Wacc_Protocol_P1.enable_firmware_trace,Wacc_Protocol_P1.read_firmware_trace,Wacc_Protocol_P1.rpc_read_firmware_trace_reply,Wacc_Protocol_P1.unpack_status,Wacc_Protocol_P2.disable_firmware_trace,Wacc_Protocol_P2.enable_firmware_trace,Wacc_Protocol_P2.read_firmware_trace,Wacc_Protocol_P2.rpc_read_firmware_trace_reply,Wacc_Protocol_P2.unpack_debug_trace,Wacc_Protocol_P2.unpack_print_trace,Wacc_Protocol_P2.unpack_status,Wacc_Protocol_P3.pull_load_test,Wacc_Protocol_P3.push_load_test,Wacc_Protocol_P3.rpc_load_test_pull_reply,Wacc_Protocol_P3.rpc_load_test_push_reply,",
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
    MujocoJoint             = "joint_head_pan"
    MujocoActuator          = "head_pan"
    MujocoActuation         = "actuator"
    MujocoNq                = 31
    MujocoNv                = 29
    MujocoNu                = 8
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
