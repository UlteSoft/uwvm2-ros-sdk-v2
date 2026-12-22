//go:build wasm

package robot

import (
    "math"
    "strings"
    "unsafe"
    "github.com/UlteSoft/uwvm2-ros-sdk-v2/franka/observation"
)

const (
    ExtensionModule  = "uwvm_ros_v2.platform_extension.franka.v1"
    DefaultVersion   = uint32(198145)
    DefaultProfileID = uint32(2696821091)
    HasProfile       = true
    HasRT            = true
    BigEndianCDRFlag = uint64(1) << 32
    RMWBufferFlag    = uint64(1) << 33
    ProfileCount          = 121
    WireTypeCount         = 172
    OfficialRecordCount   = 200
    OfficialConstantCount = 89
    RouteCount            = 13431
    RouteSampleCount      = 16
    FeedbackRouteCount    = 2039
    CommandRouteCount     = 11392
    RtOpCount             = 14
    NativeMethodCount     = 122
    PROFILELIBFRANKA010 = uint32(3150428748)
    PROFILELIBFRANKA0100 = uint32(2160523800)
    PROFILELIBFRANKA0110 = uint32(1738811519)
    PROFILELIBFRANKA0120 = uint32(2860076366)
    PROFILELIBFRANKA0121 = uint32(2876853985)
    PROFILELIBFRANKA0130 = uint32(290828853)
    PROFILELIBFRANKA0131 = uint32(274051234)
    PROFILELIBFRANKA0132 = uint32(257273615)
    PROFILELIBFRANKA0133 = uint32(240495996)
    PROFILELIBFRANKA0134 = uint32(223718377)
    PROFILELIBFRANKA0135 = uint32(206940758)
    PROFILELIBFRANKA0136 = uint32(190163139)
    PROFILELIBFRANKA0140 = uint32(2893388428)
    PROFILELIBFRANKA0141 = uint32(2910166047)
    PROFILELIBFRANKA0142 = uint32(2926943666)
    PROFILELIBFRANKA0150 = uint32(313798323)
    PROFILELIBFRANKA0151 = uint32(297020704)
    PROFILELIBFRANKA0152 = uint32(347353561)
    PROFILELIBFRANKA0153 = uint32(330575942)
    PROFILELIBFRANKA0160 = uint32(3587718114)
    PROFILELIBFRANKA0161 = uint32(3604495733)
    PROFILELIBFRANKA0170 = uint32(3166005833)
    PROFILELIBFRANKA0180 = uint32(1473598112)
    PROFILELIBFRANKA0181 = uint32(1490375731)
    PROFILELIBFRANKA0182 = uint32(1507153350)
    PROFILELIBFRANKA0190 = uint32(1583546759)
    PROFILELIBFRANKA020 = uint32(3423046153)
    PROFILELIBFRANKA0200 = uint32(248562299)
    PROFILELIBFRANKA0201 = uint32(231784680)
    PROFILELIBFRANKA0202 = uint32(282117537)
    PROFILELIBFRANKA0203 = uint32(265339918)
    PROFILELIBFRANKA0204 = uint32(315672775)
    PROFILELIBFRANKA0205 = uint32(298895156)
    PROFILELIBFRANKA0210 = uint32(670274580)
    PROFILELIBFRANKA0211 = uint32(687052199)
    PROFILELIBFRANKA0212 = uint32(703829818)
    PROFILELIBFRANKA0213 = uint32(720607437)
    PROFILELIBFRANKA030 = uint32(3844758434)
    PROFILELIBFRANKA040 = uint32(1995851839)
    PROFILELIBFRANKA050 = uint32(2417564120)
    PROFILELIBFRANKA060 = uint32(547869173)
    PROFILELIBFRANKA070 = uint32(3117116686)
    PROFILELIBFRANKA071 = uint32(3133894305)
    PROFILELIBFRANKA080 = uint32(2568228827)
    PROFILELIBFRANKA090 = uint32(842509044)
    PROFILELIBFRANKA091 = uint32(859286663)
    PROFILELIBFRANKA092 = uint32(876064282)
    PROFILEPYLIBFRANKA0202 = uint32(338020798)
    PROFILEPYLIBFRANKA0203 = uint32(354798417)
    PROFILEPYLIBFRANKA0204 = uint32(371576036)
    PROFILEPYLIBFRANKA0205 = uint32(388353655)
    PROFILEPYLIBFRANKA0211 = uint32(4160942956)
    PROFILEPYLIBFRANKA0212 = uint32(4211275813)
    PROFILEPYLIBFRANKA0213 = uint32(4194498194)
    PROFILEROS1010 = uint32(207590073)
    PROFILEROS1011 = uint32(190812454)
    PROFILEROS1012 = uint32(174034835)
    PROFILEROS10100 = uint32(1183551211)
    PROFILEROS10101 = uint32(1166773592)
    PROFILEROS10102 = uint32(1217106449)
    PROFILEROS1020 = uint32(2061719548)
    PROFILEROS1021 = uint32(2078497167)
    PROFILEROS1022 = uint32(2095274786)
    PROFILEROS1030 = uint32(1640007267)
    PROFILEROS1040 = uint32(2038750078)
    PROFILEROS1041 = uint32(2055527697)
    PROFILEROS1050 = uint32(3774915621)
    PROFILEROS1060 = uint32(3486732744)
    PROFILEROS1070 = uint32(907142639)
    PROFILEROS1071 = uint32(890365020)
    PROFILEROS1080 = uint32(484483354)
    PROFILEROS1081 = uint32(501260973)
    PROFILEROS1082 = uint32(450928116)
    PROFILEROS1090 = uint32(52325313)
    PROFILEROS1091 = uint32(35547694)
    PROFILEROS2010 = uint32(1271179488)
    PROFILEROS20110 = uint32(479725433)
    PROFILEROS20111 = uint32(462947814)
    PROFILEROS20112 = uint32(446170195)
    PROFILEROS20113 = uint32(429392576)
    PROFILEROS20115 = uint32(530058290)
    PROFILEROS2013 = uint32(1321512345)
    PROFILEROS2014 = uint32(1338289964)
    PROFILEROS2015 = uint32(1355067583)
    PROFILEROS2016 = uint32(1371845202)
    PROFILEROS2017 = uint32(1388622821)
    PROFILEROS2018 = uint32(1405400440)
    PROFILEROS2019 = uint32(1422178059)
    PROFILEROS2100 = uint32(3676036820)
    PROFILEROS2101 = uint32(3692814439)
    PROFILEROS2102 = uint32(3709592058)
    PROFILEROS2110 = uint32(3254324539)
    PROFILEROS2200 = uint32(222466029)
    PROFILEROS2201 = uint32(205688410)
    PROFILEROS2202 = uint32(188910791)
    PROFILEROS2203 = uint32(172133172)
    PROFILEROS2204 = uint32(155355553)
    PROFILEROS2210 = uint32(107294502)
    PROFILEROS2220 = uint32(1665225815)
    PROFILEROS2230 = uint32(1555277168)
    PROFILEROS2240 = uint32(3113208481)
    PROFILEROS2250 = uint32(1377042938)
    PROFILEROS2251 = uint32(1393820557)
    PROFILEROS2260 = uint32(2392867563)
    PROFILEROS2270 = uint32(2825025604)
    PROFILEROS2271 = uint32(2841803223)
    PROFILEROS2300 = uint32(2522597594)
    PROFILEROS2310 = uint32(2090439553)
    PROFILEROS2311 = uint32(2073661934)
    PROFILEROS2320 = uint32(1802256676)
    PROFILEROS2321 = uint32(1819034295)
    PROFILEROS2322 = uint32(1835811914)
    PROFILEROS2330 = uint32(3538422219)
    PROFILEROS2340 = uint32(1252849158)
    PROFILEROS2341 = uint32(1269626777)
    PROFILEROS2350 = uint32(3515452749)
    PROFILEROS2351 = uint32(3498675130)
    PROFILEROS2352 = uint32(3481897511)
    PROFILEROS2353 = uint32(3465119892)
    PROFILEROS2360 = uint32(2680043472)
    PROFILEROS2361 = uint32(2696821091)
    WIRETYPEFRANKAMSGSACTIONHOMINGSENDGOALREQUEST = uint32(26861737)
    WIRETYPEFRANKAFCIMSGINVOKEBATTERYAPICLIENTGETSYSTEMSTATES9DD3F8A317F8REQUEST = uint32(28580658)
    WIRETYPESENSORMSGSMSGBATTERYSTATE = uint32(92045115)
    WIRETYPEACTIONMSGSMSGGOALSTATUS = uint32(120001644)
    WIRETYPEFRANKASPINEMSGSACTIONMOVEABSOLUTERESULT = uint32(169612047)
    WIRETYPEFRANKAFCIMSGINVOKEBATTERYAPICLIENTGETSYSTEMINFO1DE64150D95ERESPONSE = uint32(174931075)
    WIRETYPEFRANKAMSGSSRVSETTCPFRAMEREQUEST = uint32(179576370)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYRESULT = uint32(190631043)
    WIRETYPEFRANKASPINEMSGSSRVGETSPINESTATERESPONSE = uint32(202607566)
    WIRETYPEFRANKAMSGSSRVSETTCPFRAMERESPONSE = uint32(222037854)
    WIRETYPEFRANKASPINEMSGSMSGSPINESTATE = uint32(229149636)
    WIRETYPECONTROLMSGSACTIONGRIPPERCOMMANDFEEDBACKMESSAGE = uint32(233314272)
    WIRETYPEFRANKAMSGSACTIONGRASPGETRESULTREQUEST = uint32(235347292)
    WIRETYPEFRANKAMSGSACTIONGRASPRESULT = uint32(277953604)
    WIRETYPEFRANKASPINEMSGSSRVSWITCHONRESPONSE = uint32(280592501)
    WIRETYPEGEOMETRYMSGSMSGVECTOR3 = uint32(330273489)
    WIRETYPEFRANKASPINEMSGSSRVHALTRESPONSE = uint32(380105111)
    WIRETYPECONTROLMSGSMSGGRIPPERCOMMAND = uint32(386927652)
    WIRETYPEGEOMETRYMSGSMSGTWISTSTAMPED = uint32(400168000)
    WIRETYPEFRANKAMSGSACTIONPTPMOTIONSENDGOALREQUEST = uint32(404153913)
    WIRETYPECONTROLMSGSACTIONGRIPPERCOMMANDGOAL = uint32(406361709)
    WIRETYPEFRANKAMSGSSRVSETFULLCOLLISIONBEHAVIORREQUEST = uint32(448457499)
    WIRETYPEFRANKAMSGSACTIONMOVESENDGOALRESPONSE = uint32(481395734)
    WIRETYPECONTROLMSGSACTIONGRIPPERCOMMANDGETRESULTRESPONSE = uint32(504552599)
    WIRETYPEFRANKAMSGSACTIONERRORRECOVERYGETRESULTREQUEST = uint32(542806126)
    WIRETYPEFRANKAFCIMSGINVOKEBATTERYAPICLIENTGETISCHARGING738335E09B6DREQUEST = uint32(614564063)
    WIRETYPEFRANKAMSGSACTIONGRASPFEEDBACK = uint32(627255842)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYSENDGOALRESPONSE = uint32(674125851)
    WIRETYPEFRANKAMSGSACTIONHOMINGGETRESULTRESPONSE = uint32(703391163)
    WIRETYPEFRANKAFCIMSGINVOKEBATTERYAPICLIENTGETISCHARGING738335E09B6DRESPONSE = uint32(757954533)
    WIRETYPEFRANKASPINEMSGSSRVGETPARAMETERSREQUEST = uint32(765262326)
    WIRETYPEFRANKAFCIMSGINVOKESPINEAPICLIENTGETSTATEBAD36672C921RESPONSE = uint32(771025729)
    WIRETYPEFRANKASPINEMSGSSRVSWITCHONREQUEST = uint32(810821551)
    WIRETYPEFRANKAFCIMSGINVOKESPINEAPICLIENTSWITCHOFFF66705E962B5RESPONSE = uint32(844970356)
    WIRETYPECONTROLMSGSMSGJOINTCOMPONENTTOLERANCE = uint32(856739846)
    WIRETYPEFRANKAMSGSACTIONGRASPSENDGOALREQUEST = uint32(1025597306)
    WIRETYPEFRANKAMSGSACTIONGRASPGOAL = uint32(1039016086)
    WIRETYPESTDMSGSMSGHEADER = uint32(1051438685)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYSENDGOALREQUEST = uint32(1082430533)
    WIRETYPEFRANKAMSGSSRVSETLOADREQUEST = uint32(1103391130)
    WIRETYPEACTIONMSGSSRVCANCELGOALRESPONSE = uint32(1127843338)
    WIRETYPEFRANKAMSGSACTIONHOMINGRESULT = uint32(1139690655)
    WIRETYPEFRANKAFCIMSGINVOKEBATTERYAPICLIENTGETSYSTEMINFO1DE64150D95EREQUEST = uint32(1169489373)
    WIRETYPEFRANKASPINEMSGSSRVSWITCHOFFRESPONSE = uint32(1170734897)
    WIRETYPEFRANKAMSGSACTIONMOVEFEEDBACKMESSAGE = uint32(1225660329)
    WIRETYPEFRANKAMSGSACTIONMOVERESULT = uint32(1226830404)
    WIRETYPEFRANKAMSGSACTIONHOMINGFEEDBACKMESSAGE = uint32(1246216812)
    WIRETYPEFRANKAFCIMSGINVOKEBATTERYAPICLIENTTRYSTARTWIRELESSCHARGINGD8926E99DEFCREQUEST = uint32(1315100854)
    WIRETYPEFRANKAMSGSACTIONMOVEGETRESULTREQUEST = uint32(1320202076)
    WIRETYPEFRANKAMSGSACTIONPTPMOTIONGETRESULTREQUEST = uint32(1327966933)
    WIRETYPEFRANKAFCIMSGINVOKESPINEAPICLIENTSTARTMOTION7B3126579025REQUEST = uint32(1334204997)
    WIRETYPEFRANKAMSGSACTIONERRORRECOVERYSENDGOALRESPONSE = uint32(1352355064)
    WIRETYPEFRANKAFCIMSGINVOKESPINEAPICLIENTGETPARAMETERSE7423205C996REQUEST = uint32(1370595381)
    WIRETYPECONTROLMSGSMSGJOINTTOLERANCE = uint32(1385888647)
    WIRETYPEGEOMETRYMSGSMSGPOSE = uint32(1403995258)
    WIRETYPEFRANKAFCIMSGINVOKESPINEAPICLIENTGETSTATEBAD36672C921REQUEST = uint32(1413612435)
    WIRETYPEGEOMETRYMSGSMSGACCEL = uint32(1445393477)
    WIRETYPEFRANKAFCIMSGINVOKESPINEAPICLIENTSWITCHON63FC65457FC0RESPONSE = uint32(1461439035)
    WIRETYPEFRANKAMSGSACTIONHOMINGGETRESULTREQUEST = uint32(1468558181)
    WIRETYPETRAJECTORYMSGSMSGJOINTTRAJECTORY = uint32(1468727807)
    WIRETYPEFRANKAMSGSACTIONERRORRECOVERYSENDGOALREQUEST = uint32(1497749012)
    WIRETYPEFRANKASPINEMSGSACTIONMOVEABSOLUTEGETRESULTREQUEST = uint32(1553841429)
    WIRETYPEGEOMETRYMSGSMSGPOINT = uint32(1571244019)
    WIRETYPEGEOMETRYMSGSMSGINERTIA = uint32(1593484027)
    WIRETYPEFRANKAMSGSACTIONPTPMOTIONRESULT = uint32(1621096399)
    WIRETYPEFRANKASPINEMSGSMSGSPINEPARAMETERS = uint32(1625496971)
    WIRETYPEFRANKAMSGSACTIONGRASPFEEDBACKMESSAGE = uint32(1628919209)
    WIRETYPEFRANKAMSGSSRVSETSTIFFNESSFRAMEREQUEST = uint32(1706587520)
    WIRETYPEFRANKAMSGSACTIONMOVESENDGOALREQUEST = uint32(1721025914)
    WIRETYPEFRANKAFCIMSGINVOKESPINEAPICLIENTSWITCHOFFF66705E962B5REQUEST = uint32(1727757592)
    WIRETYPEFRANKASPINEMSGSSRVHALTREQUEST = uint32(1759063465)
    WIRETYPEFRANKAFCIMSGINVOKESPINEAPICLIENTFAULTRESET6A1356635B6DREQUEST = uint32(1782591349)
    WIRETYPEFRANKASPINEMSGSSRVGETSPINESTATEREQUEST = uint32(1805987810)
    WIRETYPEFRANKASPINEMSGSSRVFAULTRESETREQUEST = uint32(1862482225)
    WIRETYPETF2MSGSMSGTFMESSAGE = uint32(1872740098)
    WIRETYPEFRANKAMSGSACTIONPTPMOTIONGOAL = uint32(1888508601)
    WIRETYPENAVMSGSMSGODOMETRY = uint32(1939916691)
    WIRETYPEFRANKAMSGSMSGELBOW = uint32(1941384227)
    WIRETYPEFRANKAMSGSMSGERRORS = uint32(1968888547)
    WIRETYPEFRANKAFCIMSGINVOKEBATTERYAPICLIENTSTOPWIRELESSCHARGING0D3AD4E1A831REQUEST = uint32(1970925239)
    WIRETYPEFRANKAMSGSSRVSETFULLCOLLISIONBEHAVIORRESPONSE = uint32(2016114201)
    WIRETYPEFRANKAMSGSSRVSETFORCETORQUECOLLISIONBEHAVIORRESPONSE = uint32(2055112269)
    WIRETYPETRAJECTORYMSGSMSGMULTIDOFJOINTTRAJECTORYPOINT = uint32(2062206021)
    WIRETYPEFRANKAFCIMSGINVOKESPINEAPICLIENTFAULTRESET6A1356635B6DRESPONSE = uint32(2064257995)
    WIRETYPEBUILTININTERFACESMSGDURATION = uint32(2076999440)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYGETRESULTREQUEST = uint32(2078656193)
    WIRETYPECONTROLMSGSACTIONGRIPPERCOMMANDRESULT = uint32(2159287147)
    WIRETYPECONTROLMSGSACTIONGRIPPERCOMMANDGETRESULTREQUEST = uint32(2164356777)
    WIRETYPETRAJECTORYMSGSMSGMULTIDOFJOINTTRAJECTORY = uint32(2170580265)
    WIRETYPEFRANKASPINEMSGSACTIONMOVEABSOLUTEFEEDBACK = uint32(2217820413)
    WIRETYPEFRANKASPINEMSGSSRVGETPOSITIONRESPONSE = uint32(2232704643)
    WIRETYPEFRANKAMSGSACTIONMOVEGETRESULTRESPONSE = uint32(2284089328)
    WIRETYPEFRANKAFCIMSGINVOKESPINEAPICLIENTHALTMOTIONFB10785DD57BRESPONSE = uint32(2287607014)
    WIRETYPEGEOMETRYMSGSMSGWRENCH = uint32(2294980202)
    WIRETYPEFRANKASPINEMSGSACTIONMOVEABSOLUTESENDGOALREQUEST = uint32(2355596921)
    WIRETYPEFRANKAMSGSACTIONHOMINGSENDGOALRESPONSE = uint32(2382477975)
    WIRETYPEFRANKAFCIMSGINVOKEBATTERYAPICLIENTGETMOBILECHARGINGSYSTEMSTATUS1E3031166947REQUEST = uint32(2407245185)
    WIRETYPEGEOMETRYMSGSMSGTWISTWITHCOVARIANCE = uint32(2430634955)
    WIRETYPECONTROLMSGSACTIONGRIPPERCOMMANDFEEDBACK = uint32(2443909577)
    WIRETYPECONTROLMSGSACTIONGRIPPERCOMMANDSENDGOALREQUEST = uint32(2481692989)
    WIRETYPEFRANKAMSGSMSGTARGETSTATUS = uint32(2499705607)
    WIRETYPEFRANKAMSGSACTIONHOMINGFEEDBACK = uint32(2508624141)
    WIRETYPEGEOMETRYMSGSMSGINERTIASTAMPED = uint32(2560675523)
    WIRETYPEFRANKAMSGSACTIONERRORRECOVERYFEEDBACK = uint32(2564137944)
    WIRETYPEGEOMETRYMSGSMSGACCELSTAMPED = uint32(2583135253)
    WIRETYPECONTROLMSGSACTIONGRIPPERCOMMANDSENDGOALRESPONSE = uint32(2612483939)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYGOAL = uint32(2709551861)
    WIRETYPEGEOMETRYMSGSMSGTWIST = uint32(2728878210)
    WIRETYPEBUILTININTERFACESMSGTIME = uint32(2749373673)
    WIRETYPEFRANKASPINEMSGSSRVGETPOSITIONREQUEST = uint32(2783876061)
    WIRETYPEFRANKAFCIMSGINVOKESPINEAPICLIENTGETPOSITION31BECD8DDFFCRESPONSE = uint32(2792830924)
    WIRETYPESENSORMSGSMSGJOINTSTATE = uint32(2818941008)
    WIRETYPEGEOMETRYMSGSMSGVECTOR3STAMPED = uint32(2824307337)
    WIRETYPEGEOMETRYMSGSMSGPOSESTAMPED = uint32(2848275800)
    WIRETYPEFRANKAMSGSMSGCOLLISIONINDICATORS = uint32(2867622930)
    WIRETYPEGEOMETRYMSGSMSGWRENCHSTAMPED = uint32(2868157576)
    WIRETYPESTDMSGSMSGBOOL = uint32(2889004680)
    WIRETYPEFRANKAFCIMSGINVOKESPINEAPICLIENTGETPARAMETERSE7423205C996RESPONSE = uint32(2967587723)
    WIRETYPEFRANKASPINEMSGSSRVGETPARAMETERSRESPONSE = uint32(2972935882)
    WIRETYPEACTIONMSGSSRVCANCELGOALREQUEST = uint32(2975255862)
    WIRETYPEFRANKAMSGSACTIONMOVEGOAL = uint32(2979292822)
    WIRETYPEFRANKAMSGSACTIONERRORRECOVERYRESULT = uint32(3038253594)
    WIRETYPEFRANKAMSGSSRVSETFORCETORQUECOLLISIONBEHAVIORREQUEST = uint32(3062975735)
    WIRETYPEFRANKAMSGSMSGFRANKAROBOTSTATE = uint32(3092262346)
    WIRETYPEFRANKAFCIMSGINVOKESPINEAPICLIENTHALTMOTIONFB10785DD57BREQUEST = uint32(3102730890)
    WIRETYPEFRANKAMSGSACTIONERRORRECOVERYGOAL = uint32(3110734428)
    WIRETYPEFRANKASPINEMSGSACTIONMOVEABSOLUTEGETRESULTRESPONSE = uint32(3171409643)
    WIRETYPEFRANKAMSGSACTIONGRASPGETRESULTRESPONSE = uint32(3174275568)
    WIRETYPEFRANKAMSGSSRVSETCARTESIANSTIFFNESSRESPONSE = uint32(3196941331)
    WIRETYPEFRANKASPINEMSGSMSGUSERLIMITS = uint32(3214075491)
    WIRETYPEFRANKAMSGSACTIONMOVEFEEDBACK = uint32(3332886562)
    WIRETYPEFRANKASPINEMSGSSRVFAULTRESETRESPONSE = uint32(3341134063)
    WIRETYPEFRANKAFCIMSGINVOKESPINEAPICLIENTGETPOSITION31BECD8DDFFCREQUEST = uint32(3351620800)
    WIRETYPEFRANKAFCIMSGINVOKESPINEAPICLIENTSTARTMOTION7B3126579025RESPONSE = uint32(3354987035)
    WIRETYPEFRANKAMSGSSRVSETCARTESIANSTIFFNESSREQUEST = uint32(3363372077)
    WIRETYPEFRANKASPINEMSGSACTIONMOVEABSOLUTEGOAL = uint32(3366687993)
    WIRETYPEFRANKAFCIMSGINVOKEBATTERYAPICLIENTSTOPWIRELESSCHARGING0D3AD4E1A831RESPONSE = uint32(3459683853)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYFEEDBACKMESSAGE = uint32(3490289368)
    WIRETYPEFRANKAMSGSMSGGRASPEPSILON = uint32(3494655707)
    WIRETYPESTDSRVSSRVTRIGGERRESPONSE = uint32(3505427558)
    WIRETYPEFRANKASPINEMSGSACTIONMOVEABSOLUTEFEEDBACKMESSAGE = uint32(3536423228)
    WIRETYPEGEOMETRYMSGSMSGQUATERNION = uint32(3542516987)
    WIRETYPEACTIONMSGSMSGGOALINFO = uint32(3610239674)
    WIRETYPEGEOMETRYMSGSMSGPOSEWITHCOVARIANCE = uint32(3617021779)
    WIRETYPEGEOMETRYMSGSMSGTRANSFORM = uint32(3634546013)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYGETRESULTRESPONSE = uint32(3637406015)
    WIRETYPEFRANKAMSGSACTIONPTPMOTIONFEEDBACKMESSAGE = uint32(3679247612)
    WIRETYPEACTIONMSGSMSGGOALSTATUSARRAY = uint32(3690838273)
    WIRETYPEFRANKAMSGSACTIONGRASPSENDGOALRESPONSE = uint32(3691508246)
    WIRETYPETRAJECTORYMSGSMSGJOINTTRAJECTORYPOINT = uint32(3732943991)
    WIRETYPEGEOMETRYMSGSMSGTRANSFORMSTAMPED = uint32(3741478445)
    WIRETYPEFRANKAMSGSACTIONERRORRECOVERYFEEDBACKMESSAGE = uint32(3748546959)
    WIRETYPEFRANKAMSGSSRVSETJOINTSTIFFNESSREQUEST = uint32(3750995219)
    WIRETYPEFRANKAFCIMSGINVOKEBATTERYAPICLIENTGETSYSTEMSTATES9DD3F8A317F8RESPONSE = uint32(3795275358)
    WIRETYPEFRANKAMSGSACTIONHOMINGGOAL = uint32(3835670089)
    WIRETYPEFRANKAMSGSACTIONERRORRECOVERYGETRESULTRESPONSE = uint32(3840813490)
    WIRETYPEFRANKAFCIMSGINVOKESPINEAPICLIENTSWITCHON63FC65457FC0REQUEST = uint32(3852387557)
    WIRETYPEFRANKAMSGSACTIONPTPMOTIONFEEDBACK = uint32(3910217405)
    WIRETYPEFRANKAFCIMSGINVOKEBATTERYAPICLIENTGETMOBILECHARGINGSYSTEMSTATUS1E3031166947RESPONSE = uint32(3988577023)
    WIRETYPEUNIQUEIDENTIFIERMSGSMSGUUID = uint32(4013926049)
    WIRETYPEFRANKAMSGSSRVSETLOADRESPONSE = uint32(4016294070)
    WIRETYPEFRANKAMSGSSRVSETSTIFFNESSFRAMERESPONSE = uint32(4024462732)
    WIRETYPEFRANKAFCIMSGHTTPREPLY = uint32(4048259678)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYFEEDBACK = uint32(4103457345)
    WIRETYPESTDSRVSSRVTRIGGERREQUEST = uint32(4123542794)
    WIRETYPEFRANKAMSGSACTIONPTPMOTIONSENDGOALRESPONSE = uint32(4127604903)
    WIRETYPEFRANKAMSGSACTIONPTPMOTIONGETRESULTRESPONSE = uint32(4154321835)
    WIRETYPEFRANKASPINEMSGSMSGSPINEPOSITION = uint32(4232383136)
    WIRETYPEFRANKASPINEMSGSSRVSWITCHOFFREQUEST = uint32(4236421635)
    WIRETYPEFRANKAFCIMSGINVOKEBATTERYAPICLIENTTRYSTARTWIRELESSCHARGINGD8926E99DEFCRESPONSE = uint32(4247756938)
    WIRETYPEFRANKASPINEMSGSACTIONMOVEABSOLUTESENDGOALRESPONSE = uint32(4248762343)
    WIRETYPEFRANKAMSGSSRVSETJOINTSTIFFNESSRESPONSE = uint32(4285933505)
    CONSTACTIONMSGSMSGGOALSTATUSSTATUSUNKNOWN = int32(0)
    CONSTACTIONMSGSMSGGOALSTATUSSTATUSACCEPTED = int32(1)
    CONSTACTIONMSGSMSGGOALSTATUSSTATUSEXECUTING = int32(2)
    CONSTACTIONMSGSMSGGOALSTATUSSTATUSCANCELING = int32(3)
    CONSTACTIONMSGSMSGGOALSTATUSSTATUSSUCCEEDED = int32(4)
    CONSTACTIONMSGSMSGGOALSTATUSSTATUSCANCELED = int32(5)
    CONSTACTIONMSGSMSGGOALSTATUSSTATUSABORTED = int32(6)
    CONSTSERVICEMSGSMSGSERVICEEVENTINFOREQUESTSENT = int32(0)
    CONSTSERVICEMSGSMSGSERVICEEVENTINFOREQUESTRECEIVED = int32(1)
    CONSTSERVICEMSGSMSGSERVICEEVENTINFORESPONSESENT = int32(2)
    CONSTSERVICEMSGSMSGSERVICEEVENTINFORESPONSERECEIVED = int32(3)
    CONSTACTIONMSGSSRVCANCELGOALRESPONSEERRORNONE = int32(0)
    CONSTACTIONMSGSSRVCANCELGOALRESPONSEERRORREJECTED = int32(1)
    CONSTACTIONMSGSSRVCANCELGOALRESPONSEERRORUNKNOWNGOALID = int32(2)
    CONSTACTIONMSGSSRVCANCELGOALRESPONSEERRORGOALTERMINATED = int32(3)
    CONSTFRANKAMSGSMSGTARGETSTATUSIDLE = int32(0)
    CONSTFRANKAMSGSMSGTARGETSTATUSEXECUTING = int32(1)
    CONSTFRANKAMSGSMSGTARGETSTATUSTARGETREACHED = int32(2)
    CONSTFRANKAMSGSMSGTARGETSTATUSABORTED = int32(3)
    CONSTFRANKAMSGSMSGFRANKAROBOTSTATEROBOTMODEOTHER = int32(0)
    CONSTFRANKAMSGSMSGFRANKAROBOTSTATEROBOTMODEIDLE = int32(1)
    CONSTFRANKAMSGSMSGFRANKAROBOTSTATEROBOTMODEMOVE = int32(2)
    CONSTFRANKAMSGSMSGFRANKAROBOTSTATEROBOTMODEGUIDING = int32(3)
    CONSTFRANKAMSGSMSGFRANKAROBOTSTATEROBOTMODEREFLEX = int32(4)
    CONSTFRANKAMSGSMSGFRANKAROBOTSTATEROBOTMODEUSERSTOPPED = int32(5)
    CONSTFRANKAMSGSMSGFRANKAROBOTSTATEROBOTMODEAUTOMATICERRORRECOVERY = int32(6)
    CONSTFRANKACONTROLLERMODEKCARTESIANIMPEDANCE = int32(1)
    CONSTFRANKACONTROLLERMODEKJOINTIMPEDANCE = int32(0)
    CONSTFRANKAFRAMEKENDEFFECTOR = int32(8)
    CONSTFRANKAFRAMEKFLANGE = int32(7)
    CONSTFRANKAFRAMEKJOINT1 = int32(0)
    CONSTFRANKAFRAMEKJOINT2 = int32(1)
    CONSTFRANKAFRAMEKJOINT3 = int32(2)
    CONSTFRANKAFRAMEKJOINT4 = int32(3)
    CONSTFRANKAFRAMEKJOINT5 = int32(4)
    CONSTFRANKAFRAMEKJOINT6 = int32(5)
    CONSTFRANKAFRAMEKJOINT7 = int32(6)
    CONSTFRANKAFRAMEKSTIFFNESS = int32(9)
    CONSTFRANKAREALTIMECONFIGKENFORCE = int32(0)
    CONSTFRANKAREALTIMECONFIGKIGNORE = int32(1)
    CONSTFRANKAROBOTMODEKAUTOMATICERRORRECOVERY = int32(6)
    CONSTFRANKAROBOTMODEKGUIDING = int32(3)
    CONSTFRANKAROBOTMODEKIDLE = int32(1)
    CONSTFRANKAROBOTMODEKMOVE = int32(2)
    CONSTFRANKAROBOTMODEKOTHER = int32(0)
    CONSTFRANKAROBOTMODEKREFLEX = int32(4)
    CONSTFRANKAROBOTMODEKUSERSTOPPED = int32(5)
    CONSTFRANKAVACUUMGRIPPERPRODUCTIONSETUPPROFILEKP0 = int32(0)
    CONSTFRANKAVACUUMGRIPPERPRODUCTIONSETUPPROFILEKP1 = int32(1)
    CONSTFRANKAVACUUMGRIPPERPRODUCTIONSETUPPROFILEKP2 = int32(2)
    CONSTFRANKAVACUUMGRIPPERPRODUCTIONSETUPPROFILEKP3 = int32(3)
    CONSTFRANKAVACUUMGRIPPERDEVICESTATUSKGREEN = int32(0)
    CONSTFRANKAVACUUMGRIPPERDEVICESTATUSKORANGE = int32(2)
    CONSTFRANKAVACUUMGRIPPERDEVICESTATUSKRED = int32(3)
    CONSTFRANKAVACUUMGRIPPERDEVICESTATUSKYELLOW = int32(1)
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
)

var sampleFrameBytes = []byte{0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf2, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf0, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe8, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xd0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf0, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xa0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xb0, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xc0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xd0, 0xbf}

func SampleFrame() []byte {
    cp := make([]byte, len(sampleFrameBytes))
    copy(cp, sampleFrameBytes)
    return cp
}

type ObservationRecord struct {
    wire []byte
    positions [5]int
    Position float64
    DesiredPosition float64
    CommandedPosition float64
    CommandedVelocity float64
    CommandedAcceleration float64
}

func SampleObservation() ObservationRecord {
    return ObservationRecord{
        Position: float64(-1.0),
        DesiredPosition: float64(1.0),
        CommandedPosition: float64(-1.0),
        CommandedVelocity: float64(-0.0625),
        CommandedAcceleration: float64(-0.25),
    }
}

var sampleObsReqs = [][2]int{{0, 1}, {1, 1}, {2, 1}, {3, 1}, {4, 1}}

func DecodeObservation(data []byte) (ObservationRecord, bool) {
    var rec ObservationRecord
    var bits [5]uint64
    data = append([]byte(nil), data...)
    if !observation.ProjectBatchAt(data, 1, sampleObsReqs, bits[:], rec.positions[:]) { return rec, false }
    rec.wire = data
    rec.Position = math.Float64frombits(bits[0])
    rec.DesiredPosition = math.Float64frombits(bits[1])
    rec.CommandedPosition = math.Float64frombits(bits[2])
    rec.CommandedVelocity = math.Float64frombits(bits[3])
    rec.CommandedAcceleration = math.Float64frombits(bits[4])
    return rec, true
}

func (rec ObservationRecord) Encode(out []byte) (int, bool) {
    wire := rec.wire
    if wire == nil { wire = sampleFrameBytes }
    if len(out) < len(wire) { return 0, false }
    copy(out, wire)
    at0 := 12
    if rec.wire != nil { at0 = rec.positions[0] }
    { bw := math.Float64bits(rec.Position)
      out[at0+0] = byte(bw >> 0)
      out[at0+1] = byte(bw >> 8)
      out[at0+2] = byte(bw >> 16)
      out[at0+3] = byte(bw >> 24)
      out[at0+4] = byte(bw >> 32)
      out[at0+5] = byte(bw >> 40)
      out[at0+6] = byte(bw >> 48)
      out[at0+7] = byte(bw >> 56)
    }
    if wire[1] == 0 { for a, b := at0, at0+7; a < b; a, b = a+1, b-1 { out[a], out[b] = out[b], out[a] } }
    at1 := 28
    if rec.wire != nil { at1 = rec.positions[1] }
    { bw := math.Float64bits(rec.DesiredPosition)
      out[at1+0] = byte(bw >> 0)
      out[at1+1] = byte(bw >> 8)
      out[at1+2] = byte(bw >> 16)
      out[at1+3] = byte(bw >> 24)
      out[at1+4] = byte(bw >> 32)
      out[at1+5] = byte(bw >> 40)
      out[at1+6] = byte(bw >> 48)
      out[at1+7] = byte(bw >> 56)
    }
    if wire[1] == 0 { for a, b := at1, at1+7; a < b; a, b = a+1, b-1 { out[a], out[b] = out[b], out[a] } }
    at2 := 44
    if rec.wire != nil { at2 = rec.positions[2] }
    { bw := math.Float64bits(rec.CommandedPosition)
      out[at2+0] = byte(bw >> 0)
      out[at2+1] = byte(bw >> 8)
      out[at2+2] = byte(bw >> 16)
      out[at2+3] = byte(bw >> 24)
      out[at2+4] = byte(bw >> 32)
      out[at2+5] = byte(bw >> 40)
      out[at2+6] = byte(bw >> 48)
      out[at2+7] = byte(bw >> 56)
    }
    if wire[1] == 0 { for a, b := at2, at2+7; a < b; a, b = a+1, b-1 { out[a], out[b] = out[b], out[a] } }
    at3 := 60
    if rec.wire != nil { at3 = rec.positions[3] }
    { bw := math.Float64bits(rec.CommandedVelocity)
      out[at3+0] = byte(bw >> 0)
      out[at3+1] = byte(bw >> 8)
      out[at3+2] = byte(bw >> 16)
      out[at3+3] = byte(bw >> 24)
      out[at3+4] = byte(bw >> 32)
      out[at3+5] = byte(bw >> 40)
      out[at3+6] = byte(bw >> 48)
      out[at3+7] = byte(bw >> 56)
    }
    if wire[1] == 0 { for a, b := at3, at3+7; a < b; a, b = a+1, b-1 { out[a], out[b] = out[b], out[a] } }
    at4 := 76
    if rec.wire != nil { at4 = rec.positions[4] }
    { bw := math.Float64bits(rec.CommandedAcceleration)
      out[at4+0] = byte(bw >> 0)
      out[at4+1] = byte(bw >> 8)
      out[at4+2] = byte(bw >> 16)
      out[at4+3] = byte(bw >> 24)
      out[at4+4] = byte(bw >> 32)
      out[at4+5] = byte(bw >> 40)
      out[at4+6] = byte(bw >> 48)
      out[at4+7] = byte(bw >> 56)
    }
    if wire[1] == 0 { for a, b := at4, at4+7; a < b; a, b = a+1, b-1 { out[a], out[b] = out[b], out[a] } }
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

func (c RobotClient) RtCompute(selector uint64, src, dst []byte) (int, uint32) {
    var d1, d2 [1]byte
    var written uint64
    sp, sl := sliceAddr(src, &d1)
    dp, dl := sliceAddr(dst, &d2)
    if c.MemoryIndex != 0 { return 0, 22 }
    st := RawRtCompute(selector, c.MemoryIndex, sp, sl, dp, dl, uint64(uintptr(unsafe.Pointer(&written))))
    wrosKeepAlive(src); wrosKeepAlive(dst); wrosKeepAlive(&d1); wrosKeepAlive(&d2); wrosKeepAlive(&written)
    return int(written), st
}

func (c RobotClient) RtValidate(selector uint64, src, dst []byte) (int, uint32) {
    var d1, d2 [1]byte
    var written uint64
    sp, sl := sliceAddr(src, &d1)
    dp, dl := sliceAddr(dst, &d2)
    if c.MemoryIndex != 0 { return 0, 22 }
    st := RawRtValidate(selector, c.MemoryIndex, sp, sl, dp, dl, uint64(uintptr(unsafe.Pointer(&written))))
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
    ",unique_identifier_msgs/msg/UUID,builtin_interfaces/msg/Time,action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,service_msgs/msg/ServiceEventInfo,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,action_msgs/srv/CancelGoal_Event,franka_msgs/action/ErrorRecovery_Feedback,franka_msgs/action/ErrorRecovery_FeedbackMessage,franka_msgs/action/ErrorRecovery_GetResult_Request,franka_msgs/action/ErrorRecovery_Result,franka_msgs/action/ErrorRecovery_GetResult_Response,franka_msgs/action/ErrorRecovery_GetResult_Event,franka_msgs/action/ErrorRecovery_Goal,franka_msgs/action/ErrorRecovery_SendGoal_Request,franka_msgs/action/ErrorRecovery_SendGoal_Response,franka_msgs/action/ErrorRecovery_SendGoal_Event,franka_msgs/action/Grasp_Feedback,franka_msgs/action/Grasp_FeedbackMessage,franka_msgs/action/Grasp_GetResult_Request,franka_msgs/action/Grasp_Result,franka_msgs/action/Grasp_GetResult_Response,franka_msgs/action/Grasp_GetResult_Event,franka_msgs/msg/GraspEpsilon,franka_msgs/action/Grasp_Goal,franka_msgs/action/Grasp_SendGoal_Request,franka_msgs/action/Grasp_SendGoal_Response,franka_msgs/action/Grasp_SendGoal_Event,franka_msgs/action/Homing_Feedback,franka_msgs/action/Homing_FeedbackMessage,franka_msgs/action/Homing_GetResult_Request,franka_msgs/action/Homing_Result,franka_msgs/action/Homing_GetResult_Response,franka_msgs/action/Homing_GetResult_Event,franka_msgs/action/Homing_Goal,franka_msgs/action/Homing_SendGoal_Request,franka_msgs/action/Homing_SendGoal_Response,franka_msgs/action/Homing_SendGoal_Event,franka_msgs/action/Move_Feedback,franka_msgs/action/Move_FeedbackMessage,franka_msgs/action/Move_GetResult_Request,franka_msgs/action/Move_Result,franka_msgs/action/Move_GetResult_Response,",
    ",franka_msgs/action/Move_GetResult_Event,franka_msgs/action/Move_Goal,franka_msgs/action/Move_SendGoal_Request,franka_msgs/action/Move_SendGoal_Response,franka_msgs/action/Move_SendGoal_Event,franka_msgs/msg/TargetStatus,franka_msgs/action/PTPMotion_Feedback,franka_msgs/action/PTPMotion_FeedbackMessage,franka_msgs/action/PTPMotion_GetResult_Request,franka_msgs/action/PTPMotion_Result,franka_msgs/action/PTPMotion_GetResult_Response,franka_msgs/action/PTPMotion_GetResult_Event,franka_msgs/action/PTPMotion_Goal,franka_msgs/action/PTPMotion_SendGoal_Request,franka_msgs/action/PTPMotion_SendGoal_Response,franka_msgs/action/PTPMotion_SendGoal_Event,geometry_msgs/msg/Vector3,franka_msgs/msg/CollisionIndicators,franka_msgs/msg/Elbow,franka_msgs/msg/Errors,std_msgs/msg/Header,sensor_msgs/msg/JointState,geometry_msgs/msg/Wrench,geometry_msgs/msg/WrenchStamped,geometry_msgs/msg/Inertia,geometry_msgs/msg/InertiaStamped,geometry_msgs/msg/Point,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistStamped,geometry_msgs/msg/Accel,geometry_msgs/msg/AccelStamped,geometry_msgs/msg/Vector3Stamped,franka_msgs/msg/FrankaRobotState,franka_msgs/srv/SetCartesianStiffness_Request,franka_msgs/srv/SetCartesianStiffness_Response,franka_msgs/srv/SetCartesianStiffness_Event,franka_msgs/srv/SetForceTorqueCollisionBehavior_Request,franka_msgs/srv/SetForceTorqueCollisionBehavior_Response,franka_msgs/srv/SetForceTorqueCollisionBehavior_Event,franka_msgs/srv/SetFullCollisionBehavior_Request,franka_msgs/srv/SetFullCollisionBehavior_Response,franka_msgs/srv/SetFullCollisionBehavior_Event,franka_msgs/srv/SetJointStiffness_Request,franka_msgs/srv/SetJointStiffness_Response,franka_msgs/srv/SetJointStiffness_Event,",
    ",franka_msgs/srv/SetLoad_Request,franka_msgs/srv/SetLoad_Response,franka_msgs/srv/SetLoad_Event,franka_msgs/srv/SetStiffnessFrame_Request,franka_msgs/srv/SetStiffnessFrame_Response,franka_msgs/srv/SetStiffnessFrame_Event,franka_msgs/srv/SetTCPFrame_Request,franka_msgs/srv/SetTCPFrame_Response,franka_msgs/srv/SetTCPFrame_Event,franka_spine_msgs/action/MoveAbsolute_Feedback,franka_spine_msgs/action/MoveAbsolute_FeedbackMessage,franka_spine_msgs/action/MoveAbsolute_GetResult_Request,franka_spine_msgs/action/MoveAbsolute_Result,franka_spine_msgs/action/MoveAbsolute_GetResult_Response,franka_spine_msgs/action/MoveAbsolute_GetResult_Event,franka_spine_msgs/action/MoveAbsolute_Goal,franka_spine_msgs/action/MoveAbsolute_SendGoal_Request,franka_spine_msgs/action/MoveAbsolute_SendGoal_Response,franka_spine_msgs/action/MoveAbsolute_SendGoal_Event,franka_spine_msgs/msg/UserLimits,franka_spine_msgs/msg/SpineParameters,franka_spine_msgs/msg/SpinePosition,franka_spine_msgs/msg/SpineState,franka_spine_msgs/srv/FaultReset_Request,franka_spine_msgs/srv/FaultReset_Response,franka_spine_msgs/srv/FaultReset_Event,franka_spine_msgs/srv/GetParameters_Request,franka_spine_msgs/srv/GetParameters_Response,franka_spine_msgs/srv/GetParameters_Event,franka_spine_msgs/srv/GetPosition_Request,franka_spine_msgs/srv/GetPosition_Response,franka_spine_msgs/srv/GetPosition_Event,franka_spine_msgs/srv/GetSpineState_Request,franka_spine_msgs/srv/GetSpineState_Response,franka_spine_msgs/srv/GetSpineState_Event,franka_spine_msgs/srv/Halt_Request,franka_spine_msgs/srv/Halt_Response,franka_spine_msgs/srv/Halt_Event,franka_spine_msgs/srv/SwitchOff_Request,franka_spine_msgs/srv/SwitchOff_Response,franka_spine_msgs/srv/SwitchOff_Event,franka_spine_msgs/srv/SwitchOn_Request,franka_spine_msgs/srv/SwitchOn_Response,",
    ",franka_spine_msgs/srv/SwitchOn_Event,builtin_interfaces/msg/Duration,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/action/GripperCommand_Feedback,control_msgs/action/GripperCommand_FeedbackMessage,control_msgs/action/GripperCommand_GetResult_Request,control_msgs/action/GripperCommand_GetResult_Response,control_msgs/action/GripperCommand_Goal,control_msgs/action/GripperCommand_Result,control_msgs/action/GripperCommand_SendGoal_Request,control_msgs/action/GripperCommand_SendGoal_Response,control_msgs/msg/GripperCommand,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,franka_fci/msg/HttpReply,franka_fci/msg/Invoke_BatteryApiClient_get_is_charging_738335e09b6d_Request,franka_fci/msg/Invoke_BatteryApiClient_get_is_charging_738335e09b6d_Response,franka_fci/msg/Invoke_BatteryApiClient_get_mobile_charging_system_status_1e3031166947_Request,franka_fci/msg/Invoke_BatteryApiClient_get_mobile_charging_system_status_1e3031166947_Response,franka_fci/msg/Invoke_BatteryApiClient_get_system_info_1de64150d95e_Request,franka_fci/msg/Invoke_BatteryApiClient_get_system_info_1de64150d95e_Response,franka_fci/msg/Invoke_BatteryApiClient_get_system_states_9dd3f8a317f8_Request,franka_fci/msg/Invoke_BatteryApiClient_get_system_states_9dd3f8a317f8_Response,franka_fci/msg/Invoke_BatteryApiClient_stop_wireless_charging_0d3ad4e1a831_Request,",
    ",franka_fci/msg/Invoke_BatteryApiClient_stop_wireless_charging_0d3ad4e1a831_Response,franka_fci/msg/Invoke_BatteryApiClient_try_start_wireless_charging_d8926e99defc_Request,franka_fci/msg/Invoke_BatteryApiClient_try_start_wireless_charging_d8926e99defc_Response,franka_fci/msg/Invoke_SpineApiClient_fault_reset_6a1356635b6d_Request,franka_fci/msg/Invoke_SpineApiClient_fault_reset_6a1356635b6d_Response,franka_fci/msg/Invoke_SpineApiClient_get_parameters_e7423205c996_Request,franka_fci/msg/Invoke_SpineApiClient_get_parameters_e7423205c996_Response,franka_fci/msg/Invoke_SpineApiClient_get_position_31becd8ddffc_Request,franka_fci/msg/Invoke_SpineApiClient_get_position_31becd8ddffc_Response,franka_fci/msg/Invoke_SpineApiClient_get_state_bad36672c921_Request,franka_fci/msg/Invoke_SpineApiClient_get_state_bad36672c921_Response,franka_fci/msg/Invoke_SpineApiClient_halt_motion_fb10785dd57b_Request,franka_fci/msg/Invoke_SpineApiClient_halt_motion_fb10785dd57b_Response,franka_fci/msg/Invoke_SpineApiClient_start_motion_7b3126579025_Request,franka_fci/msg/Invoke_SpineApiClient_start_motion_7b3126579025_Response,franka_fci/msg/Invoke_SpineApiClient_switch_off_f66705e962b5_Request,franka_fci/msg/Invoke_SpineApiClient_switch_off_f66705e962b5_Response,franka_fci/msg/Invoke_SpineApiClient_switch_on_63fc65457fc0_Request,franka_fci/msg/Invoke_SpineApiClient_switch_on_63fc65457fc0_Response,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/TwistWithCovariance,nav_msgs/msg/Odometry,sensor_msgs/msg/BatteryState,std_msgs/msg/Bool,std_srvs/srv/Trigger_Request,std_srvs/srv/Trigger_Response,tf2_msgs/msg/TFMessage,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,",
    ",trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,",
}
var routeChunks = []string{
    ",/libfranka/Gripper/readOnce_2f7ea1253d54,/libfranka/Robot/readOnce_5f240c9df64c,/libfranka/Gripper/readOnce_2f7ea1253d54,/libfranka/Robot/readOnce_5f240c9df64c,/libfranka/VacuumGripper/readOnce_9b95285c9264,/libfranka/ActiveControl/readOnce_3abe296b3955,/libfranka/CartesianPose/CartesianPose_12b492039855,/libfranka/CartesianPose/CartesianPose_b6edc0d63b79,/libfranka/CartesianVelocities/CartesianVelocities_450ef02d4cde,/libfranka/CartesianVelocities/CartesianVelocities_8c0c115a49cb,/libfranka/Duration/Duration_277182aaddc0,/libfranka/Gripper/Gripper_eaf72f5aedab,/libfranka/Gripper/grasp_bce9bca8ab5d,/libfranka/Gripper/homing_1a9dc4f35a5b,/libfranka/Gripper/move_18b6a892ca85,/libfranka/Gripper/stop_c19b42c1db00,",
}
var feedbackRouteChunks = []string{
    ",/libfranka/Gripper/readOnce_2f7ea1253d54,/libfranka/Robot/readOnce_5f240c9df64c,/libfranka/VacuumGripper/readOnce_9b95285c9264,/libfranka/ActiveControl/readOnce_3abe296b3955,",
}
var commandRouteChunks = []string{
    ",/libfranka/CartesianPose/CartesianPose_12b492039855,/libfranka/CartesianPose/CartesianPose_b6edc0d63b79,/libfranka/CartesianVelocities/CartesianVelocities_450ef02d4cde,/libfranka/CartesianVelocities/CartesianVelocities_8c0c115a49cb,/libfranka/Duration/Duration_277182aaddc0,/libfranka/Gripper/Gripper_eaf72f5aedab,/libfranka/Gripper/grasp_bce9bca8ab5d,/libfranka/Gripper/homing_1a9dc4f35a5b,/libfranka/Gripper/move_18b6a892ca85,/libfranka/Gripper/stop_c19b42c1db00,",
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
    switch typeID {
    case 1232880649: return "gripper_motion_latch", true
    case 2109818221: return "gripper_motion_latch", true
    case 3009754277: return "gripper_motion_latch", true
    case 4260184489: return "gripper_motion_latch", true
    case 2718100971: return "gripper_motion_latch", true
    case 1522955617: return "gripper_motion_latch", true
    case 3072569626: return "gripper_motion_latch", true
    case 3217916999: return "gripper_motion_latch", true
    case 888183795: return "gripper_motion_latch", true
    case 1540695730: return "gripper_motion_latch", true
    case 1348431311: return "homogeneous_pose_validate", true
    case 3155763269: return "elbow_sign_validate", true
    case 2641506101: return "rate_limit_7dof", true
    case 1874912192: return "lowpass_filter", true
    }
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
    FRANKA_MODE_OTHER int32 = 0
    FRANKA_MODE_IDLE int32 = 1
    FRANKA_MODE_MOVE int32 = 2
    FRANKA_MODE_GUIDING int32 = 3
    FRANKA_MODE_REFLEX int32 = 4
    FRANKA_MODE_RECOVERY int32 = 6
    FRANKA_CTRL_JOINT_IMPEDANCE int32 = 0
    FRANKA_CTRL_CARTESIAN_IMPEDANCE int32 = 1
)

func wrosReadI32Le(b []byte, off int) int32 {
    u := uint32(b[off]) | (uint32(b[off+1]) << 8) | (uint32(b[off+2]) << 16) | (uint32(b[off+3]) << 24)
    return int32(u)
}
func wrosWriteI32Le(b []byte, off int, v int32) {
    u := uint32(v)
    b[off] = byte(u); b[off+1] = byte(u >> 8); b[off+2] = byte(u >> 16); b[off+3] = byte(u >> 24)
}

const FrankaModeCmdMagic int32 = 1464995329
type FrankaModeCmd struct {
    RobotModeReq int32
    ControllerMode int32
    ErrorRecoveryFlag int32
    RtEnforceFlag int32
    CollisionTorqueMnm int32
}
func SampleFrankaModeCmd() FrankaModeCmd {
    return FrankaModeCmd{ RobotModeReq: 2, ControllerMode: 0, ErrorRecoveryFlag: 1, RtEnforceFlag: 1, CollisionTorqueMnm: 20000 }
}
func (r FrankaModeCmd) Validate() bool {
    if r.RobotModeReq < 0 || r.RobotModeReq > 6 { return false }
    if r.ControllerMode < 0 || r.ControllerMode > 3 { return false }
    if r.ErrorRecoveryFlag < 0 || r.ErrorRecoveryFlag > 1 { return false }
    if r.RtEnforceFlag < 0 || r.RtEnforceFlag > 1 { return false }
    if r.CollisionTorqueMnm < 1000 || r.CollisionTorqueMnm > 100000 { return false }
    return true
}
func (r FrankaModeCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, FrankaModeCmdMagic)
    wrosWriteI32Le(out, 4, r.RobotModeReq)
    wrosWriteI32Le(out, 8, r.ControllerMode)
    wrosWriteI32Le(out, 12, r.ErrorRecoveryFlag)
    wrosWriteI32Le(out, 16, r.RtEnforceFlag)
    wrosWriteI32Le(out, 20, r.CollisionTorqueMnm)
    return 24
}
func DecodeFrankaModeCmd(data []byte) (FrankaModeCmd, bool) {
    var r FrankaModeCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != FrankaModeCmdMagic { return r, false }
    r.RobotModeReq = wrosReadI32Le(data, 4)
    r.ControllerMode = wrosReadI32Le(data, 8)
    r.ErrorRecoveryFlag = wrosReadI32Le(data, 12)
    r.RtEnforceFlag = wrosReadI32Le(data, 16)
    r.CollisionTorqueMnm = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const FrankaJointMotionCmdMagic int32 = 1464995330
type FrankaJointMotionCmd struct {
    MotionTypeCode int32
    JointIndex int32
    PosQMrad int32
    VelDqMradS int32
    TorqueTauMnm int32
}
func SampleFrankaJointMotionCmd() FrankaJointMotionCmd {
    return FrankaJointMotionCmd{ MotionTypeCode: 1, JointIndex: 2, PosQMrad: 450, VelDqMradS: 600, TorqueTauMnm: 12000 }
}
func (r FrankaJointMotionCmd) Validate() bool {
    if r.MotionTypeCode < 0 || r.MotionTypeCode > 3 { return false }
    if r.JointIndex < 0 || r.JointIndex > 6 { return false }
    if r.PosQMrad < -2897 || r.PosQMrad > 2897 { return false }
    if r.VelDqMradS < -2175 || r.VelDqMradS > 2175 { return false }
    if r.TorqueTauMnm < -87000 || r.TorqueTauMnm > 87000 { return false }
    return true
}
func (r FrankaJointMotionCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, FrankaJointMotionCmdMagic)
    wrosWriteI32Le(out, 4, r.MotionTypeCode)
    wrosWriteI32Le(out, 8, r.JointIndex)
    wrosWriteI32Le(out, 12, r.PosQMrad)
    wrosWriteI32Le(out, 16, r.VelDqMradS)
    wrosWriteI32Le(out, 20, r.TorqueTauMnm)
    return 24
}
func DecodeFrankaJointMotionCmd(data []byte) (FrankaJointMotionCmd, bool) {
    var r FrankaJointMotionCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != FrankaJointMotionCmdMagic { return r, false }
    r.MotionTypeCode = wrosReadI32Le(data, 4)
    r.JointIndex = wrosReadI32Le(data, 8)
    r.PosQMrad = wrosReadI32Le(data, 12)
    r.VelDqMradS = wrosReadI32Le(data, 16)
    r.TorqueTauMnm = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const FrankaGripperGraspCmdMagic int32 = 1464995331
type FrankaGripperGraspCmd struct {
    GripperOpCode int32
    TargetWidthUm int32
    SpeedUmS int32
    GraspForceMn int32
    EpsOuterUm int32
}
func SampleFrankaGripperGraspCmd() FrankaGripperGraspCmd {
    return FrankaGripperGraspCmd{ GripperOpCode: 2, TargetWidthUm: 40000, SpeedUmS: 35000, GraspForceMn: 25000, EpsOuterUm: 2000 }
}
func (r FrankaGripperGraspCmd) Validate() bool {
    if r.GripperOpCode < 0 || r.GripperOpCode > 3 { return false }
    if r.TargetWidthUm < 0 || r.TargetWidthUm > 80000 { return false }
    if r.SpeedUmS < 1000 || r.SpeedUmS > 100000 { return false }
    if r.GraspForceMn < 1000 || r.GraspForceMn > 140000 { return false }
    if r.EpsOuterUm < 0 || r.EpsOuterUm > 10000 { return false }
    return true
}
func (r FrankaGripperGraspCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, FrankaGripperGraspCmdMagic)
    wrosWriteI32Le(out, 4, r.GripperOpCode)
    wrosWriteI32Le(out, 8, r.TargetWidthUm)
    wrosWriteI32Le(out, 12, r.SpeedUmS)
    wrosWriteI32Le(out, 16, r.GraspForceMn)
    wrosWriteI32Le(out, 20, r.EpsOuterUm)
    return 24
}
func DecodeFrankaGripperGraspCmd(data []byte) (FrankaGripperGraspCmd, bool) {
    var r FrankaGripperGraspCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != FrankaGripperGraspCmdMagic { return r, false }
    r.GripperOpCode = wrosReadI32Le(data, 4)
    r.TargetWidthUm = wrosReadI32Le(data, 8)
    r.SpeedUmS = wrosReadI32Le(data, 12)
    r.GraspForceMn = wrosReadI32Le(data, 16)
    r.EpsOuterUm = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const FrankaModelTelemetryMagic int32 = 1464995332
type FrankaModelTelemetry struct {
    RobotModeState int32
    ControlRatePct int32
    MeasQMrad int32
    ExtTauMnm int32
    ContactFlagMask int32
}
func SampleFrankaModelTelemetry() FrankaModelTelemetry {
    return FrankaModelTelemetry{ RobotModeState: 2, ControlRatePct: 99, MeasQMrad: 448, ExtTauMnm: 850, ContactFlagMask: 0 }
}
func (r FrankaModelTelemetry) Validate() bool {
    if r.RobotModeState < 0 || r.RobotModeState > 6 { return false }
    if r.ControlRatePct < 0 || r.ControlRatePct > 100 { return false }
    if r.MeasQMrad < -2897 || r.MeasQMrad > 2897 { return false }
    if r.ExtTauMnm < -87000 || r.ExtTauMnm > 87000 { return false }
    if r.ContactFlagMask < 0 || r.ContactFlagMask > 127 { return false }
    return true
}
func (r FrankaModelTelemetry) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, FrankaModelTelemetryMagic)
    wrosWriteI32Le(out, 4, r.RobotModeState)
    wrosWriteI32Le(out, 8, r.ControlRatePct)
    wrosWriteI32Le(out, 12, r.MeasQMrad)
    wrosWriteI32Le(out, 16, r.ExtTauMnm)
    wrosWriteI32Le(out, 20, r.ContactFlagMask)
    return 24
}
func DecodeFrankaModelTelemetry(data []byte) (FrankaModelTelemetry, bool) {
    var r FrankaModelTelemetry
    if len(data) != 24 || wrosReadI32Le(data, 0) != FrankaModelTelemetryMagic { return r, false }
    r.RobotModeState = wrosReadI32Le(data, 4)
    r.ControlRatePct = wrosReadI32Le(data, 8)
    r.MeasQMrad = wrosReadI32Le(data, 12)
    r.ExtTauMnm = wrosReadI32Le(data, 16)
    r.ContactFlagMask = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

type FrankaModeRecoveryClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewFrankaModeRecoveryClient(c RobotClient) *FrankaModeRecoveryClient {
    return &FrankaModeRecoveryClient{Client: c, NextSeq: 1}
}
func (s *FrankaModeRecoveryClient) RecoverAndSetCollision(cmd FrankaModeCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type FrankaArmMotionClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewFrankaArmMotionClient(c RobotClient) *FrankaArmMotionClient {
    return &FrankaArmMotionClient{Client: c, NextSeq: 1}
}
func (s *FrankaArmMotionClient) SendRtJointCommand(cmd FrankaJointMotionCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type FrankaGripperClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewFrankaGripperClient(c RobotClient) *FrankaGripperClient {
    return &FrankaGripperClient{Client: c, NextSeq: 1}
}
func (s *FrankaGripperClient) ExecuteGraspAction(cmd FrankaGripperGraspCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type FrankaModelTelemetryClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewFrankaModelTelemetryClient(c RobotClient) *FrankaModelTelemetryClient {
    return &FrankaModelTelemetryClient{Client: c, NextSeq: 1}
}
func (s *FrankaModelTelemetryClient) DecodeRobotStateAndElbow(cmd FrankaModelTelemetry, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitFeedbackSeq(seq, wire[:], dst)
}

var nativeMethodChunks = []string{
    ",franka::Torques::Torques,franka::JointPositions::JointPositions,franka::JointVelocities::JointVelocities,franka::CartesianPose::CartesianPose,franka::CartesianVelocities::CartesianVelocities,franka::MotionFinished,franka::Duration::Duration,franka::Duration::toSec,franka::Duration::toMSec,franka::Errors::Errors,franka::Gripper::Gripper,franka::Gripper::homing,franka::Gripper::grasp,franka::Gripper::move,franka::Gripper::stop,franka::Gripper::readOnce,franka::Gripper::serverVersion,franka::Robot::Robot,franka::Robot::control,franka::Robot::read,franka::Robot::readOnce,franka::Robot::getVirtualWall,franka::Robot::setCollisionBehavior,franka::Robot::setJointImpedance,franka::Robot::setCartesianImpedance,franka::Robot::setGuidingMode,franka::Robot::setK,franka::Robot::setEE,franka::Robot::setLoad,franka::Robot::automaticErrorRecovery,franka::Robot::stop,franka::Robot::loadModel,franka::Robot::serverVersion,franka::Model::Model,franka::Model::pose,franka::Model::bodyJacobian,franka::Model::zeroJacobian,franka::Model::mass,franka::Model::coriolis,franka::Model::gravity,franka::isValidElbow,franka::isHomogeneousTransformation,franka::hasRealtimeKernel,franka::setCurrentThreadToHighestSchedulerPriority,franka::CartesianPose::hasElbow,franka::CartesianVelocities::hasElbow,franka::logToCSV,franka::IncompatibleVersionException::IncompatibleVersionException,franka::ControlException::ControlException,franka::lowpassFilter,franka::cartesianLowpassFilter,franka::limitRate,franka::VacuumGripper::VacuumGripper,franka::VacuumGripper::vacuum,franka::VacuumGripper::dropOff,franka::VacuumGripper::stop,franka::VacuumGripper::readOnce,franka::VacuumGripper::serverVersion,franka::Robot::startTorqueControl,franka::ActiveControl::writeOnce,franka::ActiveControl::readOnce,",
    ",franka::computeUpperLimitsJointVelocity,franka::computeLowerLimitsJointVelocity,franka::Robot::startJointPositionControl,franka::Robot::startJointVelocityControl,franka::Robot::startCartesianPositionControl,franka::Robot::startCartesianVelocityControl,franka::ActiveTorqueControl::writeOnce,franka::checkMatrix,franka::checkElbow,franka::ActiveControlBase::readOnce,franka::ActiveControlBase::writeOnce,franka::Robot::startCartesianPoseControl,franka::Robot::getRobotModel,franka::RobotModel::RobotModel,franka::RobotModel::coriolis,franka::RobotModel::gravity,franka::RobotModel::mass,franka::LoggingSinkInterface::getName,franka::LoggingSinkInterface::logInfo,franka::LoggingSinkInterface::logWarn,franka::LoggingSinkInterface::logError,franka::CoutLoggingSink::getName,franka::CoutLoggingSink::logInfo,franka::CoutLoggingSink::logWarn,franka::CoutLoggingSink::logError,franka::logging::addLogger,franka::logging::removeLogger,franka::logging::removeAllLoggers,franka::logging::logInfo,franka::logging::logWarn,franka::logging::logError,franka::Robot::getUpperJointVelocityLimits,franka::Robot::getLowerJointVelocityLimits,franka::Robot::startAsyncJointPositionControl,franka::PositionBasedJointVelocityLimitConstants::PositionBasedJointVelocityLimitConstants,franka::JointVelocityLimitsConfig::JointVelocityLimitsConfig,franka::JointVelocityLimitsConfig::getJointParams,franka::JointVelocityLimitsConfig::getUpperJointVelocityLimits,franka::JointVelocityLimitsConfig::getLowerJointVelocityLimits,franka::RobotModel::pose,franka::RobotModel::poseEe,franka::RobotModel::poseFlange,franka::RobotModel::poseStiffness,franka::RobotModel::bodyJacobian,franka::RobotModel::bodyJacobianFlange,franka::RobotModel::bodyJacobianEe,franka::RobotModel::bodyJacobianStiffness,franka::RobotModel::zeroJacobian,",
    ",franka::RobotModel::zeroJacobianFlange,franka::RobotModel::zeroJacobianEe,franka::RobotModel::zeroJacobianStiffness,franka::AsyncPositionControlHandler::configure,franka::AsyncPositionControlHandler::setJointPositionTarget,franka::AsyncPositionControlHandler::getTargetFeedback,franka::AsyncPositionControlHandler::stopControl,franka::CartesianPose::hasValidElbow,franka::CartesianVelocities::hasValidElbow,franka::Robot::setFilters,franka::Robot::isMobileRobot,franka::MobileModel::MobileModel,franka::MobileModel::pose,",
}
var nativeGroupChunks = []string{
    ",franka::ControllerMode,franka::Frame,franka::RealtimeConfig,franka::RobotMode,franka::VacuumGripper::ProductionSetupProfile,franka::VacuumGripperDeviceStatus,libfranka::Robot,libfranka::Gripper,libfranka::VacuumGripper,",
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
    MujocoNq                = 9
    MujocoNv                = 9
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
