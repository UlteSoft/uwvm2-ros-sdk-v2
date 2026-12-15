//go:build wasm

package robot

import (
    "math"
    "strings"
    "unsafe"
    "github.com/UlteSoft/uwvm2-ros-sdk-v2/dobot/observation"
)

const (
    ExtensionModule  = "uwvm_ros_v2.platform_extension.dobot.v1"
    DefaultVersion   = uint32(263685)
    DefaultProfileID = uint32(1184024337)
    HasProfile       = true
    HasRT            = false
    BigEndianCDRFlag = uint64(1) << 32
    RMWBufferFlag    = uint64(1) << 33
    ProfileCount          = 14
    WireTypeCount         = 294
    OfficialRecordCount   = 294
    OfficialConstantCount = 40
    RouteCount            = 1206
    RouteSampleCount      = 16
    FeedbackRouteCount    = 72
    CommandRouteCount     = 1134
    RtOpCount             = 0
    NativeMethodCount     = 16
    PROFILEATOMSDK000 = uint32(1904563625)
    PROFILEATOM000 = uint32(2995682040)
    PROFILEM1PRO100 = uint32(2937013493)
    PROFILEMAGICIAN000 = uint32(3043431004)
    PROFILEMG400100 = uint32(1144540664)
    PROFILEROS1V3100 = uint32(1268151081)
    PROFILEROS1V4100 = uint32(2738483588)
    PROFILEROS2V3000 = uint32(570730689)
    PROFILEROS2V4SDK465 = uint32(200654840)
    PROFILEROS2V4465 = uint32(1184024337)
    PROFILETCP4100 = uint32(29948543)
    PROFILETCP6V3100 = uint32(928681657)
    PROFILETCP6V4465 = uint32(203463102)
    PROFILEVISION000 = uint32(1097253777)
    WIRETYPEDOBOTMSGSV4SRVDOREQUEST = uint32(9043073)
    WIRETYPESENSORMSGSMSGMULTIDOFJOINTSTATE = uint32(28441470)
    WIRETYPEDOBOTMSGSV4SRVRUNSCRIPTREQUEST = uint32(32177694)
    WIRETYPEDOBOTMSGSV4SRVGETINREGSREQUEST = uint32(48299780)
    WIRETYPEDOBOTMSGSV4SRVFCSETFORCERESPONSE = uint32(55283760)
    WIRETYPEDOBOTMSGSV4SRVSETCOILSRESPONSE = uint32(61836880)
    WIRETYPEDOBOTMSGSV4SRVCIRCLEREQUEST = uint32(63733464)
    WIRETYPEDOBOTMSGSV4SRVDIREQUEST = uint32(69891711)
    WIRETYPEDOBOTMSGSV4SRVSETOUTPUTINTREQUEST = uint32(78753926)
    WIRETYPEDOBOTMSGSV4SRVRELJOINTMOVJREQUEST = uint32(80366653)
    WIRETYPEDOBOTMSGSV4SRVSERVOJREQUEST = uint32(81295057)
    WIRETYPEACTIONMSGSMSGGOALSTATUS = uint32(120001644)
    WIRETYPEDOBOTMSGSV4SRVGETCOILSREQUEST = uint32(144369512)
    WIRETYPEDOBOTMSGSV4SRVAIREQUEST = uint32(172943906)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYRESULT = uint32(190631043)
    WIRETYPEDOBOTMSGSV4SRVARCREQUEST = uint32(192690684)
    WIRETYPEDOBOTMSGSV4SRVSTOPREQUEST = uint32(195063432)
    WIRETYPEDOBOTMSGSV4SRVCHECKODDMOVJRESPONSE = uint32(217152823)
    WIRETYPEDOBOTMSGSV4SRVGETOUTPUTINTRESPONSE = uint32(272336390)
    WIRETYPEDOBOTMSGSV4SRVCONTINUERESPONSE = uint32(291894339)
    WIRETYPEDOBOTMSGSV4SRVEMERGENCYSTOPREQUEST = uint32(306691645)
    WIRETYPEDOBOTMSGSV4SRVMOVJRESPONSE = uint32(307830680)
    WIRETYPEGEOMETRYMSGSMSGVECTOR3 = uint32(330273489)
    WIRETYPEDOBOTMSGSV4SRVACCLRESPONSE = uint32(335992133)
    WIRETYPEDOBOTMSGSV4SRVSTARTPATHRESPONSE = uint32(355208381)
    WIRETYPEDOBOTMSGSV4SRVRELMOVLUSERRESPONSE = uint32(378281934)
    WIRETYPEDOBOTMSGSV4SRVGETPOSEREQUEST = uint32(387314565)
    WIRETYPEDOBOTMSGSV4SRVSETBACKDISTANCEREQUEST = uint32(388774708)
    WIRETYPEDOBOTMSGSV4SRVSETUSERRESPONSE = uint32(407189145)
    WIRETYPEDOBOTMSGSV4SRVRELMOVLTOOLREQUEST = uint32(431419619)
    WIRETYPEOBJECTRECOGNITIONMSGSMSGOBJECTTYPE = uint32(457600839)
    WIRETYPEDOBOTMSGSV4SRVFCSETMASSREQUEST = uint32(477373489)
    WIRETYPEDOBOTMSGSV4SRVSERVOJRESPONSE = uint32(522320911)
    WIRETYPEDOBOTMSGSV4SRVVELLRESPONSE = uint32(531008595)
    WIRETYPEDOBOTMSGSV4SRVMOVJIOREQUEST = uint32(539761604)
    WIRETYPEDOBOTMSGSV4SRVGETINPUTFLOATRESPONSE = uint32(553559182)
    WIRETYPEDOBOTMSGSV4SRVCPRESPONSE = uint32(565522125)
    WIRETYPEDOBOTMSGSV4SRVPOWERONRESPONSE = uint32(570664824)
    WIRETYPEDOBOTMSGSV4SRVGETAORESPONSE = uint32(576706944)
    WIRETYPEDOBOTMSGSV4SRVSETSAFESKINREQUEST = uint32(595472316)
    WIRETYPEDOBOTMSGSV4SRVGETANGLERESPONSE = uint32(596949737)
    WIRETYPEDOBOTMSGSV4SRVGETCOILSRESPONSE = uint32(610203524)
    WIRETYPEDOBOTMSGSV4SRVSIXFORCEHOMEREQUEST = uint32(617552712)
    WIRETYPEDOBOTMSGSV4SRVGETERRORIDREQUEST = uint32(621259579)
    WIRETYPEDOBOTMSGSV4SRVSETTOOLMODERESPONSE = uint32(622616391)
    WIRETYPEDOBOTMSGSV4SRVGETTOOLDORESPONSE = uint32(631505717)
    WIRETYPEDOBOTMSGSV4SRVGETOUTPUTBOOLREQUEST = uint32(633691301)
    WIRETYPEDOBOTMSGSV4SRVGETINPUTINTREQUEST = uint32(654381005)
    WIRETYPEDOBOTMSGSV4SRVROBOTMODERESPONSE = uint32(660950545)
    WIRETYPEDOBOTMSGSV4SRVUSERRESPONSE = uint32(669448377)
    WIRETYPEDOBOTMSGSV4SRVGETCURRENTCOMMANDIDREQUEST = uint32(673189959)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYSENDGOALRESPONSE = uint32(674125851)
    WIRETYPEDOBOTMSGSV4SRVSTARTPATHREQUEST = uint32(717149479)
    WIRETYPEDOBOTMSGSV4SRVSETSAFEWALLENABLEREQUEST = uint32(724304046)
    WIRETYPEDOBOTMSGSV4SRVAOINSTANTRESPONSE = uint32(748835491)
    WIRETYPEDOBOTMSGSV4SRVCHECKODDMOVJREQUEST = uint32(749372105)
    WIRETYPEDOBOTMSGSV4SRVPAUSEREQUEST = uint32(788419742)
    WIRETYPEDOBOTMSGSV4SRVBRAKECONTROLREQUEST = uint32(791894204)
    WIRETYPEDOBOTMSGSV4SRVTOOLRESPONSE = uint32(824773546)
    WIRETYPECONTROLMSGSMSGJOINTCOMPONENTTOLERANCE = uint32(856739846)
    WIRETYPEDOBOTMSGSV4SRVSETPAYLOADRESPONSE = uint32(863656534)
    WIRETYPEDOBOTMSGSV4SRVSETTOOLPOWERRESPONSE = uint32(881352601)
    WIRETYPEDOBOTMSGSV4SRVSERVOPREQUEST = uint32(887424747)
    WIRETYPEDOBOTMSGSV4SRVTOOLAIREQUEST = uint32(897404920)
    WIRETYPEDOBOTMSGSV4SRVTOOLDOINSTANTRESPONSE = uint32(898549084)
    WIRETYPEDOBOTMSGSV4SRVACCJRESPONSE = uint32(970398271)
    WIRETYPEDOBOTMSGSV4SRVTCPDASHBOARDRESPONSE = uint32(1001678167)
    WIRETYPEDOBOTMSGSV4SRVCALCUSERRESPONSE = uint32(1044055650)
    WIRETYPESTDMSGSMSGHEADER = uint32(1051438685)
    WIRETYPEDOBOTMSGSV4SRVACCLREQUEST = uint32(1053991615)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYSENDGOALREQUEST = uint32(1082430533)
    WIRETYPEDOBOTMSGSV4SRVDIGROUPDECRESPONSE = uint32(1086332206)
    WIRETYPEDOBOTMSGSV4SRVGETINBITSRESPONSE = uint32(1094423857)
    WIRETYPEDOBOTMSGSV4SRVGETDOGROUPDECREQUEST = uint32(1100001144)
    WIRETYPEDOBOTMSGSV4SRVFCOFFRESPONSE = uint32(1112379804)
    WIRETYPEDOBOTMSGSV4SRVFCSETDAMPINGREQUEST = uint32(1122697913)
    WIRETYPEACTIONMSGSSRVCANCELGOALRESPONSE = uint32(1127843338)
    WIRETYPEDOBOTMSGSV4SRVENABLEFTSENSORRESPONSE = uint32(1157711681)
    WIRETYPEDOBOTMSGSV4SRVGETINPUTFLOATREQUEST = uint32(1186745506)
    WIRETYPEDOBOTMSGSV4SRVGETHOLDREGSRESPONSE = uint32(1190505230)
    WIRETYPEDOBOTMSGSV4SRVSETTOOL485RESPONSE = uint32(1211896151)
    WIRETYPEDOBOTMSGSV4SRVGETOUTPUTFLOATREQUEST = uint32(1215205333)
    WIRETYPEDOBOTMSGSV4SRVGETINPUTINTRESPONSE = uint32(1241001267)
    WIRETYPEDOBOTMSGSV4SRVRELJOINTMOVJRESPONSE = uint32(1245612131)
    WIRETYPEDOBOTMSGSV4SRVINVERSEKINRESPONSE = uint32(1249941950)
    WIRETYPEDOBOTMSGSV4SRVTOOLDIRESPONSE = uint32(1262288411)
    WIRETYPEDOBOTMSGSV4SRVMODBUSCREATEREQUEST = uint32(1274269094)
    WIRETYPEDOBOTMSGSV4SRVSETFCCOLLISIONREQUEST = uint32(1325792849)
    WIRETYPEDOBOTMSGSV4SRVCALCUSERREQUEST = uint32(1336031518)
    WIRETYPEDOBOTMSGSV4SRVSTOPDRAGRESPONSE = uint32(1344260786)
    WIRETYPEMOVEITMSGSMSGCOLLISIONOBJECT = uint32(1358257962)
    WIRETYPEDOBOTMSGSV4SRVSTOPDRAGREQUEST = uint32(1378552686)
    WIRETYPEDOBOTMSGSV4SRVFORCEDRIVEMODERESPONSE = uint32(1383486770)
    WIRETYPECONTROLMSGSMSGJOINTTOLERANCE = uint32(1385888647)
    WIRETYPEGEOMETRYMSGSMSGPOSE = uint32(1403995258)
    WIRETYPEDOBOTMSGSV4SRVTCPDASHBOARDREQUEST = uint32(1440058985)
    WIRETYPEDOBOTMSGSV4SRVGETHOLDREGSREQUEST = uint32(1460091938)
    WIRETYPEDOBOTMSGSV4SRVGETINBITSREQUEST = uint32(1465285635)
    WIRETYPETRAJECTORYMSGSMSGJOINTTRAJECTORY = uint32(1468727807)
    WIRETYPEDOBOTMSGSV4SRVMOVEJOGREQUEST = uint32(1475307339)
    WIRETYPEDOBOTMSGSV4SRVSPEEDFACTORRESPONSE = uint32(1478768800)
    WIRETYPEDOBOTMSGSV4SRVDIGROUPDECREQUEST = uint32(1512921026)
    WIRETYPEDOBOTMSGSV4SRVGETDOGROUPREQUEST = uint32(1520258264)
    WIRETYPEDOBOTMSGSV4SRVAOINSTANTREQUEST = uint32(1526631293)
    WIRETYPEDOBOTMSGSV4SRVPAUSERESPONSE = uint32(1547325666)
    WIRETYPEDOBOTMSGSV4SRVSETTOOLMODEREQUEST = uint32(1567373401)
    WIRETYPEGEOMETRYMSGSMSGPOINT = uint32(1571244019)
    WIRETYPEDOBOTMSGSV4SRVDRAGSENSIVITYRESPONSE = uint32(1574980082)
    WIRETYPEDOBOTMSGSV4SRVFCFORCEMODERESPONSE = uint32(1584015239)
    WIRETYPEDOBOTMSGSV4SRVSETCOILSREQUEST = uint32(1602959164)
    WIRETYPEDOBOTMSGSV4SRVDIGROUPRESPONSE = uint32(1613852214)
    WIRETYPEDOBOTMSGSV4SRVGETERRORIDRESPONSE = uint32(1656648377)
    WIRETYPEDOBOTMSGSV4SRVDOGROUPDECRESPONSE = uint32(1659579408)
    WIRETYPEDOBOTMSGSV4SRVGETOUTPUTFLOATRESPONSE = uint32(1661069995)
    WIRETYPEGEOMETRYMSGSMSGPOINT32 = uint32(1666071670)
    WIRETYPEDOBOTMSGSV4SRVGETDOGROUPDECRESPONSE = uint32(1674196052)
    WIRETYPEDOBOTMSGSV4SRVTOOLDOREQUEST = uint32(1689337323)
    WIRETYPEDOBOTMSGSV4SRVSETFCCOLLISIONRESPONSE = uint32(1691241103)
    WIRETYPEMOVEITMSGSMSGROBOTSTATE = uint32(1706268826)
    WIRETYPEDOBOTMSGSV4SRVPOSITIVEKINRESPONSE = uint32(1708474781)
    WIRETYPEDOBOTMSGSV4SRVRELMOVJUSERRESPONSE = uint32(1724298780)
    WIRETYPEDOBOTMSGSV4SRVSETTOOLREQUEST = uint32(1726949814)
    WIRETYPEDOBOTMSGSV4SRVACCJREQUEST = uint32(1730998721)
    WIRETYPEDOBOTMSGSV4SRVMODBUSCLOSEREQUEST = uint32(1741538374)
    WIRETYPEDOBOTMSGSV4SRVGETPOSERESPONSE = uint32(1765842779)
    WIRETYPEDOBOTMSGSV4SRVGETSTARTPOSEREQUEST = uint32(1766476325)
    WIRETYPEDOBOTMSGSV4SRVBRAKECONTROLRESPONSE = uint32(1767656144)
    WIRETYPEDOBOTMSGSV4SRVMOVLIORESPONSE = uint32(1768452774)
    WIRETYPEDOBOTMSGSV4SRVFCSETSTIFFNESSREQUEST = uint32(1816824210)
    WIRETYPEDOBOTMSGSV4SRVDOINSTANTREQUEST = uint32(1820942438)
    WIRETYPEDOBOTMSGSV4SRVVELLREQUEST = uint32(1884994413)
    WIRETYPEDOBOTMSGSV4SRVCHECKODDMOVCRESPONSE = uint32(1909381618)
    WIRETYPEDOBOTMSGSV4SRVGETINREGSRESPONSE = uint32(1938841576)
    WIRETYPEDOBOTMSGSV4SRVCONTINUEREQUEST = uint32(1952075933)
    WIRETYPEDOBOTMSGSV4SRVGETDORESPONSE = uint32(1990999323)
    WIRETYPEDOBOTMSGSV4SRVCHECKODDMOVLREQUEST = uint32(2027839431)
    WIRETYPEDOBOTMSGSV4SRVENDRTOFFSETRESPONSE = uint32(2048151568)
    WIRETYPEDOBOTMSGSV4SRVMOVJIORESPONSE = uint32(2056258728)
    WIRETYPETRAJECTORYMSGSMSGMULTIDOFJOINTTRAJECTORYPOINT = uint32(2062206021)
    WIRETYPEBUILTININTERFACESMSGDURATION = uint32(2076999440)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYGETRESULTREQUEST = uint32(2078656193)
    WIRETYPEDOBOTMSGSV4SRVSTARTRTOFFSETRESPONSE = uint32(2097204487)
    WIRETYPEDOBOTMSGSV4SRVENABLEROBOTRESPONSE = uint32(2097344339)
    WIRETYPEDOBOTMSGSV4SRVSETOUTPUTINTRESPONSE = uint32(2115233882)
    WIRETYPEDOBOTMSGSV4SRVSETHOLDREGSREQUEST = uint32(2149806870)
    WIRETYPEDOBOTMSGSV4SRVAIRESPONSE = uint32(2160891150)
    WIRETYPEDOBOTMSGSV4SRVMODBUSCLOSERESPONSE = uint32(2170570010)
    WIRETYPETRAJECTORYMSGSMSGMULTIDOFJOINTTRAJECTORY = uint32(2170580265)
    WIRETYPEDOBOTMSGSV4SRVPOWERONREQUEST = uint32(2172559764)
    WIRETYPEDOBOTMSGSV4SRVSERVOPRESPONSE = uint32(2197258601)
    WIRETYPEDOBOTMSGSV4SRVSETPAYLOADREQUEST = uint32(2212243130)
    WIRETYPEDOBOTMSGSV4SRVTOOLDIREQUEST = uint32(2256213573)
    WIRETYPEDOBOTMSGSV4SRVEMERGENCYSTOPRESPONSE = uint32(2260270691)
    WIRETYPEDOBOTMSGSV4SRVENDRTOFFSETREQUEST = uint32(2268780028)
    WIRETYPEDOBOTMSGSV4SRVDIGROUPREQUEST = uint32(2285739546)
    WIRETYPEGEOMETRYMSGSMSGWRENCH = uint32(2294980202)
    WIRETYPEDOBOTMSGSV4MSGTOOLVECTORACTUAL = uint32(2310183869)
    WIRETYPEDOBOTMSGSV4SRVCHECKODDMOVLRESPONSE = uint32(2317326045)
    WIRETYPEDOBOTMSGSV4SRVGETSTARTPOSERESPONSE = uint32(2321442939)
    WIRETYPEDOBOTMSGSV4SRVSETPOSTCOLLISIONMODERESPONSE = uint32(2330308279)
    WIRETYPEDOBOTMSGSV4SRVGETOUTPUTINTREQUEST = uint32(2338105386)
    WIRETYPEDOBOTMSGSV4SRVINVERSESOLUTIONREQUEST = uint32(2338118335)
    WIRETYPESHAPEMSGSMSGMESH = uint32(2377203833)
    WIRETYPEDOBOTMSGSV4SRVGETERRORRESPONSE = uint32(2433970742)
    WIRETYPEDOBOTMSGSV4SRVINVERSESOLUTIONRESPONSE = uint32(2442984773)
    WIRETYPEDOBOTMSGSV4SRVTOOLDOINSTANTREQUEST = uint32(2449005200)
    WIRETYPEDOBOTMSGSV4SRVGETTOOLDOREQUEST = uint32(2450281071)
    WIRETYPEDOBOTMSGSV4SRVRESETROBOTRESPONSE = uint32(2494782935)
    WIRETYPEDOBOTMSGSV4SRVCLEARERRORREQUEST = uint32(2499307893)
    WIRETYPEDOBOTMSGSV4SRVDRAGSENSIVITYREQUEST = uint32(2499772590)
    WIRETYPEDOBOTMSGSV4SRVSETWORKZONEENABLERESPONSE = uint32(2552830760)
    WIRETYPEDOBOTMSGSV4SRVINVERSEKINREQUEST = uint32(2564378642)
    WIRETYPEDOBOTMSGSV4SRVGETFORCERESPONSE = uint32(2564527705)
    WIRETYPEDOBOTMSGSV4SRVGETINPUTBOOLRESPONSE = uint32(2580312184)
    WIRETYPEDOBOTMSGSV4SRVVELJREQUEST = uint32(2586170131)
    WIRETYPEDOBOTMSGSV4SRVGETERRORREQUEST = uint32(2586184218)
    WIRETYPEDOBOTMSGSV4SRVSETOUTPUTFLOATRESPONSE = uint32(2593188527)
    WIRETYPEDOBOTMSGSV4SRVSTARTRTOFFSETREQUEST = uint32(2639549209)
    WIRETYPEDOBOTMSGSV4SRVSTARTDRAGRESPONSE = uint32(2645227634)
    WIRETYPEDOBOTMSGSV4SRVSTOPMOVEJOGREQUEST = uint32(2658292627)
    WIRETYPEDOBOTMSGSV4SRVRELMOVLTOOLRESPONSE = uint32(2659155601)
    WIRETYPEDOBOTMSGSV4SRVGETDOGROUPRESPONSE = uint32(2665834548)
    WIRETYPEDOBOTMSGSV4SRVSETTOOLPOWERREQUEST = uint32(2667727771)
    WIRETYPEDOBOTMSGSV4SRVFORCEDRIVEMODEREQUEST = uint32(2673534702)
    WIRETYPEDOBOTMSGSV4SRVENABLEFTSENSORREQUEST = uint32(2704127891)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYGOAL = uint32(2709551861)
    WIRETYPEDOBOTMSGSV4SRVSETTOOLRESPONSE = uint32(2719163274)
    WIRETYPEGEOMETRYMSGSMSGTWIST = uint32(2728878210)
    WIRETYPEDOBOTMSGSV4SRVREQUESTCONTROLREQUEST = uint32(2743120866)
    WIRETYPEDOBOTMSGSV4SRVDOGROUPDECREQUEST = uint32(2747402748)
    WIRETYPEBUILTININTERFACESMSGTIME = uint32(2749373673)
    WIRETYPEMOVEITMSGSMSGATTACHEDCOLLISIONOBJECT = uint32(2766414990)
    WIRETYPEDOBOTMSGSV4SRVSETCOLLISIONLEVELREQUEST = uint32(2772469970)
    WIRETYPEDOBOTMSGSV4SRVFCSETSTIFFNESSRESPONSE = uint32(2780700222)
    WIRETYPEDOBOTMSGSV4SRVSETBACKDISTANCERESPONSE = uint32(2806212504)
    WIRETYPEDOBOTMSGSV4SRVCPREQUEST = uint32(2808828535)
    WIRETYPESENSORMSGSMSGJOINTSTATE = uint32(2818941008)
    WIRETYPEDOBOTMSGSV4SRVDOGROUPRESPONSE = uint32(2834269640)
    WIRETYPEDOBOTMSGSV4SRVGETFORCEREQUEST = uint32(2858169947)
    WIRETYPEDOBOTMSGSV4SRVSIXFORCEHOMERESPONSE = uint32(2861265636)
    WIRETYPEDOBOTMSGSV4SRVARCRESPONSE = uint32(2902768656)
    WIRETYPEDOBOTMSGSV4SRVSETUSERREQUEST = uint32(2943645851)
    WIRETYPEMOVEITMSGSMSGDISPLAYTRAJECTORY = uint32(2960653970)
    WIRETYPEDOBOTMSGSV4SRVDISABLEROBOTREQUEST = uint32(2967690644)
    WIRETYPEACTIONMSGSSRVCANCELGOALREQUEST = uint32(2975255862)
    WIRETYPEDOBOTMSGSV4SRVFCSETDEVIATIONRESPONSE = uint32(2980966252)
    WIRETYPEDOBOTMSGSV4SRVFORCEDRIVESPEEDRESPONSE = uint32(3004001984)
    WIRETYPEDOBOTMSGSV4SRVVELJRESPONSE = uint32(3012858305)
    WIRETYPEDOBOTMSGSV4SRVMOVEJOGRESPONSE = uint32(3044920649)
    WIRETYPESHAPEMSGSMSGMESHTRIANGLE = uint32(3059935537)
    WIRETYPEDOBOTMSGSV4SRVPOSITIVEKINREQUEST = uint32(3086772871)
    WIRETYPEDOBOTMSGSV4SRVRUNTOREQUEST = uint32(3086855492)
    WIRETYPEDOBOTMSGSV4SRVFCFORCEMODEREQUEST = uint32(3123191449)
    WIRETYPEDOBOTMSGSV4SRVCLEARERRORRESPONSE = uint32(3138216395)
    WIRETYPEDOBOTMSGSV4SRVFCSETFORCELIMITRESPONSE = uint32(3163264105)
    WIRETYPEDOBOTMSGSV4SRVDISABLEROBOTRESPONSE = uint32(3180829560)
    WIRETYPESHAPEMSGSMSGSOLIDPRIMITIVE = uint32(3186201064)
    WIRETYPEDOBOTMSGSV4SRVFORCEDRIVESPEEDREQUEST = uint32(3201024812)
    WIRETYPEDOBOTMSGSV4SRVGETOUTPUTBOOLRESPONSE = uint32(3223095291)
    WIRETYPEDOBOTMSGSV4SRVSETOUTPUTBOOLRESPONSE = uint32(3242965471)
    WIRETYPEDOBOTMSGSV4SRVGETANGLEREQUEST = uint32(3244087147)
    WIRETYPEDOBOTMSGSV4SRVTOOLDORESPONSE = uint32(3245479529)
    WIRETYPEDOBOTMSGSV4SRVGETAOREQUEST = uint32(3248632812)
    WIRETYPEDOBOTMSGSV4SRVFCOFFREQUEST = uint32(3249660112)
    WIRETYPEDOBOTMSGSV4SRVFCSETFORCESPEEDLIMITRESPONSE = uint32(3251624470)
    WIRETYPEDOBOTMSGSV4SRVRELMOVJTOOLRESPONSE = uint32(3265482511)
    WIRETYPEDOBOTMSGSV4SRVRELMOVJUSERREQUEST = uint32(3267164752)
    WIRETYPEDOBOTMSGSV4SRVCALCTOOLRESPONSE = uint32(3278885493)
    WIRETYPEDOBOTMSGSV4SRVGETDOREQUEST = uint32(3281140549)
    WIRETYPEDOBOTMSGSV4SRVCHECKODDMOVCREQUEST = uint32(3299913902)
    WIRETYPEDOBOTMSGSV4SRVENABLESAFESKINREQUEST = uint32(3302257723)
    WIRETYPEDOBOTMSGSV4SRVSETTOOL485REQUEST = uint32(3316298345)
    WIRETYPEDOBOTMSGSV4SRVSETSAFEWALLENABLERESPONSE = uint32(3320695282)
    WIRETYPEDOBOTMSGSV4MSGROBOTSTATUS = uint32(3359732348)
    WIRETYPEDOBOTMSGSV4SRVMOVLIOREQUEST = uint32(3387583818)
    WIRETYPEDOBOTMSGSV4SRVCALCTOOLREQUEST = uint32(3397373359)
    WIRETYPEDOBOTMSGSV4SRVMOVLREQUEST = uint32(3452729374)
    WIRETYPEMOVEITMSGSMSGROBOTTRAJECTORY = uint32(3463828636)
    WIRETYPEDOBOTMSGSV4SRVAORESPONSE = uint32(3474546060)
    WIRETYPEDOBOTMSGSV4SRVFCSETMASSRESPONSE = uint32(3488061935)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYFEEDBACKMESSAGE = uint32(3490289368)
    WIRETYPEDOBOTMSGSV4SRVMODBUSCREATERESPONSE = uint32(3501400826)
    WIRETYPEGEOMETRYMSGSMSGPOLYGON = uint32(3525738587)
    WIRETYPEDOBOTMSGSV4SRVMOVJREQUEST = uint32(3526533940)
    WIRETYPEGEOMETRYMSGSMSGQUATERNION = uint32(3542516987)
    WIRETYPEDOBOTMSGSV4SRVENABLEROBOTREQUEST = uint32(3583421549)
    WIRETYPEDOBOTMSGSV4SRVSETHOLDREGSRESPONSE = uint32(3591787882)
    WIRETYPEDOBOTMSGSV4SRVFCSETFORCESPEEDLIMITREQUEST = uint32(3603617658)
    WIRETYPEACTIONMSGSMSGGOALINFO = uint32(3610239674)
    WIRETYPEDOBOTMSGSV4SRVDOINSTANTRESPONSE = uint32(3610316730)
    WIRETYPEDOBOTMSGSV4SRVFCSETDEVIATIONREQUEST = uint32(3626445536)
    WIRETYPEGEOMETRYMSGSMSGTRANSFORM = uint32(3634546013)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYGETRESULTRESPONSE = uint32(3637406015)
    WIRETYPEDOBOTMSGSV4SRVSTOPRESPONSE = uint32(3640960548)
    WIRETYPEDOBOTMSGSV4SRVGETINPUTBOOLREQUEST = uint32(3648279700)
    WIRETYPEDOBOTMSGSV4SRVMOVLRESPONSE = uint32(3669767010)
    WIRETYPEDOBOTMSGSV4SRVSETOUTPUTFLOATREQUEST = uint32(3677599985)
    WIRETYPEACTIONMSGSMSGGOALSTATUSARRAY = uint32(3690838273)
    WIRETYPEDOBOTMSGSV4SRVFCCOLLISIONSWITCHREQUEST = uint32(3723914641)
    WIRETYPETRAJECTORYMSGSMSGJOINTTRAJECTORYPOINT = uint32(3732943991)
    WIRETYPEDOBOTMSGSV4SRVRESETROBOTREQUEST = uint32(3761767401)
    WIRETYPEDOBOTMSGSV4SRVFCCOLLISIONSWITCHRESPONSE = uint32(3775785935)
    WIRETYPEDOBOTMSGSV4SRVSTARTDRAGREQUEST = uint32(3775997998)
    WIRETYPEDOBOTMSGSV4SRVTOOLAIRESPONSE = uint32(3779780052)
    WIRETYPEDOBOTMSGSV4SRVFCSETDAMPINGRESPONSE = uint32(3790544423)
    WIRETYPEDOBOTMSGSV4SRVSETOUTPUTBOOLREQUEST = uint32(3824995553)
    WIRETYPEDOBOTMSGSV4SRVRUNSCRIPTRESPONSE = uint32(3871941986)
    WIRETYPEDOBOTMSGSV4SRVSETCOLLISIONLEVELRESPONSE = uint32(3879407998)
    WIRETYPEDOBOTMSGSV4SRVDORESPONSE = uint32(3880767487)
    WIRETYPEDOBOTMSGSV4SRVSETWORKZONEENABLEREQUEST = uint32(3956718404)
    WIRETYPEDOBOTMSGSV4SRVTOOLREQUEST = uint32(3957377878)
    WIRETYPEDOBOTMSGSV4SRVAOREQUEST = uint32(3975267712)
    WIRETYPEDOBOTMSGSV4SRVGETCURRENTCOMMANDIDRESPONSE = uint32(4001919069)
    WIRETYPEUNIQUEIDENTIFIERMSGSMSGUUID = uint32(4013926049)
    WIRETYPEDOBOTMSGSV4SRVUSERREQUEST = uint32(4029205819)
    WIRETYPEDOBOTMSGSV4SRVENABLESAFESKINRESPONSE = uint32(4062109113)
    WIRETYPEDOBOTMSGSV4SRVRELMOVJTOOLREQUEST = uint32(4063344593)
    WIRETYPEDOBOTMSGSV4SRVMODBUSRTUCREATERESPONSE = uint32(4069416757)
    WIRETYPEDOBOTMSGSV4SRVCIRCLERESPONSE = uint32(4096859700)
    WIRETYPEDOBOTMSGSV4SRVMODBUSRTUCREATEREQUEST = uint32(4100064879)
    WIRETYPESHAPEMSGSMSGPLANE = uint32(4102875366)
    WIRETYPECONTROLMSGSACTIONFOLLOWJOINTTRAJECTORYFEEDBACK = uint32(4103457345)
    WIRETYPEDOBOTMSGSV4SRVSETPOSTCOLLISIONMODEREQUEST = uint32(4138367817)
    WIRETYPEDOBOTMSGSV4SRVSPEEDFACTORREQUEST = uint32(4143945356)
    WIRETYPEDOBOTMSGSV4SRVSTOPMOVEJOGRESPONSE = uint32(4160936769)
    WIRETYPEDOBOTMSGSV4SRVRUNTORESPONSE = uint32(4185395496)
    WIRETYPEDOBOTMSGSV4SRVRELMOVLUSERREQUEST = uint32(4193700834)
    WIRETYPEDOBOTMSGSV4SRVROBOTMODEREQUEST = uint32(4193882979)
    WIRETYPEDOBOTMSGSV4SRVFCSETFORCELIMITREQUEST = uint32(4204300267)
    WIRETYPEDOBOTMSGSV4SRVREQUESTCONTROLRESPONSE = uint32(4205074382)
    WIRETYPEDOBOTMSGSV4SRVDOGROUPREQUEST = uint32(4212686692)
    WIRETYPEDOBOTMSGSV4SRVSETSAFESKINRESPONSE = uint32(4214013904)
    WIRETYPEDOBOTMSGSV4SRVFCSETFORCEREQUEST = uint32(4231576732)
    WIRETYPEDOBOTMSGSV4SRVDIRESPONSE = uint32(4249379589)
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
    CONSTMOVEITMSGSMSGCOLLISIONOBJECTADD = int32(0)
    CONSTMOVEITMSGSMSGCOLLISIONOBJECTAPPEND = int32(2)
    CONSTMOVEITMSGSMSGCOLLISIONOBJECTMOVE = int32(3)
    CONSTMOVEITMSGSMSGCOLLISIONOBJECTREMOVE = int32(1)
    CONSTSHAPEMSGSMSGSOLIDPRIMITIVEBOX = int32(1)
    CONSTSHAPEMSGSMSGSOLIDPRIMITIVEBOXX = int32(0)
    CONSTSHAPEMSGSMSGSOLIDPRIMITIVEBOXY = int32(1)
    CONSTSHAPEMSGSMSGSOLIDPRIMITIVEBOXZ = int32(2)
    CONSTSHAPEMSGSMSGSOLIDPRIMITIVECONE = int32(4)
    CONSTSHAPEMSGSMSGSOLIDPRIMITIVECONEHEIGHT = int32(0)
    CONSTSHAPEMSGSMSGSOLIDPRIMITIVECONERADIUS = int32(1)
    CONSTSHAPEMSGSMSGSOLIDPRIMITIVECYLINDER = int32(3)
    CONSTSHAPEMSGSMSGSOLIDPRIMITIVECYLINDERHEIGHT = int32(0)
    CONSTSHAPEMSGSMSGSOLIDPRIMITIVECYLINDERRADIUS = int32(1)
    CONSTSHAPEMSGSMSGSOLIDPRIMITIVEPRISM = int32(5)
    CONSTSHAPEMSGSMSGSOLIDPRIMITIVEPRISMHEIGHT = int32(0)
    CONSTSHAPEMSGSMSGSOLIDPRIMITIVESPHERE = int32(2)
    CONSTSHAPEMSGSMSGSOLIDPRIMITIVESPHERERADIUS = int32(0)
)

var sampleFrameBytes = []byte{0x00, 0x01, 0x00, 0x00, 0x00, 0x01}

func SampleFrame() []byte {
    cp := make([]byte, len(sampleFrameBytes))
    copy(cp, sampleFrameBytes)
    return cp
}

type ObservationRecord struct {
    wire []byte
    positions [2]int
    IsEnable bool
    IsConnected bool
}

func SampleObservation() ObservationRecord {
    return ObservationRecord{
        IsEnable: false,
        IsConnected: true,
    }
}

var sampleObsReqs = [][2]int{{0, 0}, {1, 0}}

func DecodeObservation(data []byte) (ObservationRecord, bool) {
    var rec ObservationRecord
    var bits [2]uint64
    data = append([]byte(nil), data...)
    if !observation.ProjectBatchAt(data, 1, sampleObsReqs, bits[:], rec.positions[:]) { return rec, false }
    rec.wire = data
    rec.IsEnable = bits[0] != 0
    rec.IsConnected = bits[1] != 0
    return rec, true
}

func (rec ObservationRecord) Encode(out []byte) (int, bool) {
    wire := rec.wire
    if wire == nil { wire = sampleFrameBytes }
    if len(out) < len(wire) { return 0, false }
    copy(out, wire)
    at0 := 4
    if rec.wire != nil { at0 = rec.positions[0] }
    if rec.IsEnable { out[at0] = 1 } else { out[at0] = 0 }
    at1 := 5
    if rec.wire != nil { at1 = rec.positions[1] }
    if rec.IsConnected { out[at1] = 1 } else { out[at1] = 0 }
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
    ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,dobot_msgs_v4/msg/RobotStatus,dobot_msgs_v4/msg/ToolVectorActual,dobot_msgs_v4/srv/AI_Request,dobot_msgs_v4/srv/AI_Response,dobot_msgs_v4/srv/AOInstant_Request,dobot_msgs_v4/srv/AOInstant_Response,dobot_msgs_v4/srv/AO_Request,dobot_msgs_v4/srv/AO_Response,dobot_msgs_v4/srv/AccJ_Request,dobot_msgs_v4/srv/AccJ_Response,dobot_msgs_v4/srv/AccL_Request,dobot_msgs_v4/srv/AccL_Response,dobot_msgs_v4/srv/Arc_Request,dobot_msgs_v4/srv/Arc_Response,dobot_msgs_v4/srv/BrakeControl_Request,dobot_msgs_v4/srv/BrakeControl_Response,dobot_msgs_v4/srv/CP_Request,dobot_msgs_v4/srv/CP_Response,dobot_msgs_v4/srv/CalcTool_Request,dobot_msgs_v4/srv/CalcTool_Response,dobot_msgs_v4/srv/CalcUser_Request,dobot_msgs_v4/srv/CalcUser_Response,dobot_msgs_v4/srv/CheckOddMovC_Request,dobot_msgs_v4/srv/CheckOddMovC_Response,dobot_msgs_v4/srv/CheckOddMovJ_Request,dobot_msgs_v4/srv/CheckOddMovJ_Response,dobot_msgs_v4/srv/CheckOddMovL_Request,dobot_msgs_v4/srv/CheckOddMovL_Response,dobot_msgs_v4/srv/Circle_Request,dobot_msgs_v4/srv/Circle_Response,dobot_msgs_v4/srv/ClearError_Request,",
    ",dobot_msgs_v4/srv/ClearError_Response,dobot_msgs_v4/srv/Continue_Request,dobot_msgs_v4/srv/Continue_Response,dobot_msgs_v4/srv/DIGroupDEC_Request,dobot_msgs_v4/srv/DIGroupDEC_Response,dobot_msgs_v4/srv/DIGroup_Request,dobot_msgs_v4/srv/DIGroup_Response,dobot_msgs_v4/srv/DI_Request,dobot_msgs_v4/srv/DI_Response,dobot_msgs_v4/srv/DOGroupDEC_Request,dobot_msgs_v4/srv/DOGroupDEC_Response,dobot_msgs_v4/srv/DOGroup_Request,dobot_msgs_v4/srv/DOGroup_Response,dobot_msgs_v4/srv/DOInstant_Request,dobot_msgs_v4/srv/DOInstant_Response,dobot_msgs_v4/srv/DO_Request,dobot_msgs_v4/srv/DO_Response,dobot_msgs_v4/srv/DisableRobot_Request,dobot_msgs_v4/srv/DisableRobot_Response,dobot_msgs_v4/srv/DragSensivity_Request,dobot_msgs_v4/srv/DragSensivity_Response,dobot_msgs_v4/srv/EmergencyStop_Request,dobot_msgs_v4/srv/EmergencyStop_Response,dobot_msgs_v4/srv/EnableFTSensor_Request,dobot_msgs_v4/srv/EnableFTSensor_Response,dobot_msgs_v4/srv/EnableRobot_Request,dobot_msgs_v4/srv/EnableRobot_Response,dobot_msgs_v4/srv/EnableSafeSkin_Request,dobot_msgs_v4/srv/EnableSafeSkin_Response,dobot_msgs_v4/srv/EndRTOffset_Request,dobot_msgs_v4/srv/EndRTOffset_Response,dobot_msgs_v4/srv/FCCollisionSwitch_Request,dobot_msgs_v4/srv/FCCollisionSwitch_Response,dobot_msgs_v4/srv/FCForceMode_Request,dobot_msgs_v4/srv/FCForceMode_Response,dobot_msgs_v4/srv/FCOff_Request,dobot_msgs_v4/srv/FCOff_Response,dobot_msgs_v4/srv/FCSetDamping_Request,dobot_msgs_v4/srv/FCSetDamping_Response,dobot_msgs_v4/srv/FCSetDeviation_Request,dobot_msgs_v4/srv/FCSetDeviation_Response,dobot_msgs_v4/srv/FCSetForceLimit_Request,dobot_msgs_v4/srv/FCSetForceLimit_Response,dobot_msgs_v4/srv/FCSetForceSpeedLimit_Request,dobot_msgs_v4/srv/FCSetForceSpeedLimit_Response,dobot_msgs_v4/srv/FCSetForce_Request,dobot_msgs_v4/srv/FCSetForce_Response,",
    ",dobot_msgs_v4/srv/FCSetMass_Request,dobot_msgs_v4/srv/FCSetMass_Response,dobot_msgs_v4/srv/FCSetStiffness_Request,dobot_msgs_v4/srv/FCSetStiffness_Response,dobot_msgs_v4/srv/ForceDriveMode_Request,dobot_msgs_v4/srv/ForceDriveMode_Response,dobot_msgs_v4/srv/ForceDriveSpeed_Request,dobot_msgs_v4/srv/ForceDriveSpeed_Response,dobot_msgs_v4/srv/GetAO_Request,dobot_msgs_v4/srv/GetAO_Response,dobot_msgs_v4/srv/GetAngle_Request,dobot_msgs_v4/srv/GetAngle_Response,dobot_msgs_v4/srv/GetCoils_Request,dobot_msgs_v4/srv/GetCoils_Response,dobot_msgs_v4/srv/GetCurrentCommandId_Request,dobot_msgs_v4/srv/GetCurrentCommandId_Response,dobot_msgs_v4/srv/GetDOGroupDEC_Request,dobot_msgs_v4/srv/GetDOGroupDEC_Response,dobot_msgs_v4/srv/GetDOGroup_Request,dobot_msgs_v4/srv/GetDOGroup_Response,dobot_msgs_v4/srv/GetDO_Request,dobot_msgs_v4/srv/GetDO_Response,dobot_msgs_v4/srv/GetErrorID_Request,dobot_msgs_v4/srv/GetErrorID_Response,dobot_msgs_v4/srv/GetError_Request,dobot_msgs_v4/srv/GetError_Response,dobot_msgs_v4/srv/GetForce_Request,dobot_msgs_v4/srv/GetForce_Response,dobot_msgs_v4/srv/GetHoldRegs_Request,dobot_msgs_v4/srv/GetHoldRegs_Response,dobot_msgs_v4/srv/GetInBits_Request,dobot_msgs_v4/srv/GetInBits_Response,dobot_msgs_v4/srv/GetInRegs_Request,dobot_msgs_v4/srv/GetInRegs_Response,dobot_msgs_v4/srv/GetInputBool_Request,dobot_msgs_v4/srv/GetInputBool_Response,dobot_msgs_v4/srv/GetInputFloat_Request,dobot_msgs_v4/srv/GetInputFloat_Response,dobot_msgs_v4/srv/GetInputInt_Request,dobot_msgs_v4/srv/GetInputInt_Response,dobot_msgs_v4/srv/GetOutputBool_Request,dobot_msgs_v4/srv/GetOutputBool_Response,dobot_msgs_v4/srv/GetOutputFloat_Request,dobot_msgs_v4/srv/GetOutputFloat_Response,dobot_msgs_v4/srv/GetOutputInt_Request,dobot_msgs_v4/srv/GetOutputInt_Response,dobot_msgs_v4/srv/GetPose_Request,",
    ",dobot_msgs_v4/srv/GetPose_Response,dobot_msgs_v4/srv/GetStartPose_Request,dobot_msgs_v4/srv/GetStartPose_Response,dobot_msgs_v4/srv/GetToolDO_Request,dobot_msgs_v4/srv/GetToolDO_Response,dobot_msgs_v4/srv/InverseKin_Request,dobot_msgs_v4/srv/InverseKin_Response,dobot_msgs_v4/srv/InverseSolution_Request,dobot_msgs_v4/srv/InverseSolution_Response,dobot_msgs_v4/srv/ModbusClose_Request,dobot_msgs_v4/srv/ModbusClose_Response,dobot_msgs_v4/srv/ModbusCreate_Request,dobot_msgs_v4/srv/ModbusCreate_Response,dobot_msgs_v4/srv/ModbusRTUCreate_Request,dobot_msgs_v4/srv/ModbusRTUCreate_Response,dobot_msgs_v4/srv/MovJIO_Request,dobot_msgs_v4/srv/MovJIO_Response,dobot_msgs_v4/srv/MovJ_Request,dobot_msgs_v4/srv/MovJ_Response,dobot_msgs_v4/srv/MovLIO_Request,dobot_msgs_v4/srv/MovLIO_Response,dobot_msgs_v4/srv/MovL_Request,dobot_msgs_v4/srv/MovL_Response,dobot_msgs_v4/srv/MoveJog_Request,dobot_msgs_v4/srv/MoveJog_Response,dobot_msgs_v4/srv/Pause_Request,dobot_msgs_v4/srv/Pause_Response,dobot_msgs_v4/srv/PositiveKin_Request,dobot_msgs_v4/srv/PositiveKin_Response,dobot_msgs_v4/srv/PowerOn_Request,dobot_msgs_v4/srv/PowerOn_Response,dobot_msgs_v4/srv/RelJointMovJ_Request,dobot_msgs_v4/srv/RelJointMovJ_Response,dobot_msgs_v4/srv/RelMovJTool_Request,dobot_msgs_v4/srv/RelMovJTool_Response,dobot_msgs_v4/srv/RelMovJUser_Request,dobot_msgs_v4/srv/RelMovJUser_Response,dobot_msgs_v4/srv/RelMovLTool_Request,dobot_msgs_v4/srv/RelMovLTool_Response,dobot_msgs_v4/srv/RelMovLUser_Request,dobot_msgs_v4/srv/RelMovLUser_Response,dobot_msgs_v4/srv/RequestControl_Request,dobot_msgs_v4/srv/RequestControl_Response,dobot_msgs_v4/srv/ResetRobot_Request,dobot_msgs_v4/srv/ResetRobot_Response,dobot_msgs_v4/srv/RobotMode_Request,dobot_msgs_v4/srv/RobotMode_Response,dobot_msgs_v4/srv/RunScript_Request,",
    ",dobot_msgs_v4/srv/RunScript_Response,dobot_msgs_v4/srv/RunTo_Request,dobot_msgs_v4/srv/RunTo_Response,dobot_msgs_v4/srv/ServoJ_Request,dobot_msgs_v4/srv/ServoJ_Response,dobot_msgs_v4/srv/ServoP_Request,dobot_msgs_v4/srv/ServoP_Response,dobot_msgs_v4/srv/SetBackDistance_Request,dobot_msgs_v4/srv/SetBackDistance_Response,dobot_msgs_v4/srv/SetCoils_Request,dobot_msgs_v4/srv/SetCoils_Response,dobot_msgs_v4/srv/SetCollisionLevel_Request,dobot_msgs_v4/srv/SetCollisionLevel_Response,dobot_msgs_v4/srv/SetFCCollision_Request,dobot_msgs_v4/srv/SetFCCollision_Response,dobot_msgs_v4/srv/SetHoldRegs_Request,dobot_msgs_v4/srv/SetHoldRegs_Response,dobot_msgs_v4/srv/SetOutputBool_Request,dobot_msgs_v4/srv/SetOutputBool_Response,dobot_msgs_v4/srv/SetOutputFloat_Request,dobot_msgs_v4/srv/SetOutputFloat_Response,dobot_msgs_v4/srv/SetOutputInt_Request,dobot_msgs_v4/srv/SetOutputInt_Response,dobot_msgs_v4/srv/SetPayload_Request,dobot_msgs_v4/srv/SetPayload_Response,dobot_msgs_v4/srv/SetPostCollisionMode_Request,dobot_msgs_v4/srv/SetPostCollisionMode_Response,dobot_msgs_v4/srv/SetSafeSkin_Request,dobot_msgs_v4/srv/SetSafeSkin_Response,dobot_msgs_v4/srv/SetSafeWallEnable_Request,dobot_msgs_v4/srv/SetSafeWallEnable_Response,dobot_msgs_v4/srv/SetTool485_Request,dobot_msgs_v4/srv/SetTool485_Response,dobot_msgs_v4/srv/SetToolMode_Request,dobot_msgs_v4/srv/SetToolMode_Response,dobot_msgs_v4/srv/SetToolPower_Request,dobot_msgs_v4/srv/SetToolPower_Response,dobot_msgs_v4/srv/SetTool_Request,dobot_msgs_v4/srv/SetTool_Response,dobot_msgs_v4/srv/SetUser_Request,dobot_msgs_v4/srv/SetUser_Response,dobot_msgs_v4/srv/SetWorkZoneEnable_Request,dobot_msgs_v4/srv/SetWorkZoneEnable_Response,dobot_msgs_v4/srv/SixForceHome_Request,dobot_msgs_v4/srv/SixForceHome_Response,dobot_msgs_v4/srv/SpeedFactor_Request,",
    ",dobot_msgs_v4/srv/SpeedFactor_Response,dobot_msgs_v4/srv/StartDrag_Request,dobot_msgs_v4/srv/StartDrag_Response,dobot_msgs_v4/srv/StartPath_Request,dobot_msgs_v4/srv/StartPath_Response,dobot_msgs_v4/srv/StartRTOffset_Request,dobot_msgs_v4/srv/StartRTOffset_Response,dobot_msgs_v4/srv/StopDrag_Request,dobot_msgs_v4/srv/StopDrag_Response,dobot_msgs_v4/srv/StopMoveJog_Request,dobot_msgs_v4/srv/StopMoveJog_Response,dobot_msgs_v4/srv/Stop_Request,dobot_msgs_v4/srv/Stop_Response,dobot_msgs_v4/srv/TcpDashboard_Request,dobot_msgs_v4/srv/TcpDashboard_Response,dobot_msgs_v4/srv/ToolAI_Request,dobot_msgs_v4/srv/ToolAI_Response,dobot_msgs_v4/srv/ToolDI_Request,dobot_msgs_v4/srv/ToolDI_Response,dobot_msgs_v4/srv/ToolDOInstant_Request,dobot_msgs_v4/srv/ToolDOInstant_Response,dobot_msgs_v4/srv/ToolDO_Request,dobot_msgs_v4/srv/ToolDO_Response,dobot_msgs_v4/srv/Tool_Request,dobot_msgs_v4/srv/Tool_Response,dobot_msgs_v4/srv/User_Request,dobot_msgs_v4/srv/User_Response,dobot_msgs_v4/srv/VelJ_Request,dobot_msgs_v4/srv/VelJ_Response,dobot_msgs_v4/srv/VelL_Request,dobot_msgs_v4/srv/VelL_Response,geometry_msgs/msg/Point,geometry_msgs/msg/Point32,geometry_msgs/msg/Polygon,geometry_msgs/msg/Pose,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/Vector3,geometry_msgs/msg/Wrench,moveit_msgs/msg/AttachedCollisionObject,moveit_msgs/msg/CollisionObject,moveit_msgs/msg/DisplayTrajectory,moveit_msgs/msg/RobotState,moveit_msgs/msg/RobotTrajectory,object_recognition_msgs/msg/ObjectType,sensor_msgs/msg/JointState,sensor_msgs/msg/MultiDOFJointState,shape_msgs/msg/Mesh,shape_msgs/msg/MeshTriangle,shape_msgs/msg/Plane,shape_msgs/msg/SolidPrimitive,std_msgs/msg/Header,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,",
    ",trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,",
}
var routeChunks = []string{
    ",/amr/state,/emergency/state,/hands/state,/lower/state,/main/nodes/state,/posctl/state,/algs/GetFsmId,/algs/ReloadArmSkillsData,/algs/SendActionMapping,/algs/SetControlMode,/algs/SetFsmId,/algs/SetVel,/algs/executeAction,/gcontrol/AMRNavigateToTag,/amr/cmd,/clear/errors,",
}
var feedbackRouteChunks = []string{
    ",/amr/state,/emergency/state,/hands/state,/lower/state,/main/nodes/state,/posctl/state,",
}
var commandRouteChunks = []string{
    ",/algs/GetFsmId,/algs/ReloadArmSkillsData,/algs/SendActionMapping,/algs/SetControlMode,/algs/SetFsmId,/algs/SetVel,/algs/executeAction,/gcontrol/AMRNavigateToTag,/amr/cmd,/clear/errors,",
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
    DOBOT_MODE_INIT int32 = 1
    DOBOT_MODE_BRAKE_OPEN int32 = 2
    DOBOT_MODE_POWEROFF int32 = 3
    DOBOT_MODE_DISABLED int32 = 4
    DOBOT_MODE_ENABLE int32 = 5
    DOBOT_MODE_RUNNING int32 = 7
    DOBOT_MODE_ERROR int32 = 9
    DOBOT_SERVOJ_READY int32 = 1
)

func wrosReadI32Le(b []byte, off int) int32 {
    u := uint32(b[off]) | (uint32(b[off+1]) << 8) | (uint32(b[off+2]) << 16) | (uint32(b[off+3]) << 24)
    return int32(u)
}
func wrosWriteI32Le(b []byte, off int, v int32) {
    u := uint32(v)
    b[off] = byte(u); b[off+1] = byte(u >> 8); b[off+2] = byte(u >> 16); b[off+3] = byte(u >> 24)
}

const DobotDashboardModeCmdMagic int32 = 1464993793
type DobotDashboardModeCmd struct {
    DashboardOpCode int32
    SpeedFactorPct int32
    PayloadG int32
    UserFrameIdx int32
    ClearAlarmBit int32
}
func SampleDobotDashboardModeCmd() DobotDashboardModeCmd {
    return DobotDashboardModeCmd{ DashboardOpCode: 5, SpeedFactorPct: 60, PayloadG: 1500, UserFrameIdx: 0, ClearAlarmBit: 1 }
}
func (r DobotDashboardModeCmd) Validate() bool {
    if r.DashboardOpCode < 1 || r.DashboardOpCode > 11 { return false }
    if r.SpeedFactorPct < 1 || r.SpeedFactorPct > 100 { return false }
    if r.PayloadG < 0 || r.PayloadG > 20000 { return false }
    if r.UserFrameIdx < 0 || r.UserFrameIdx > 9 { return false }
    if r.ClearAlarmBit < 0 || r.ClearAlarmBit > 1 { return false }
    return true
}
func (r DobotDashboardModeCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, DobotDashboardModeCmdMagic)
    wrosWriteI32Le(out, 4, r.DashboardOpCode)
    wrosWriteI32Le(out, 8, r.SpeedFactorPct)
    wrosWriteI32Le(out, 12, r.PayloadG)
    wrosWriteI32Le(out, 16, r.UserFrameIdx)
    wrosWriteI32Le(out, 20, r.ClearAlarmBit)
    return 24
}
func DecodeDobotDashboardModeCmd(data []byte) (DobotDashboardModeCmd, bool) {
    var r DobotDashboardModeCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != DobotDashboardModeCmdMagic { return r, false }
    r.DashboardOpCode = wrosReadI32Le(data, 4)
    r.SpeedFactorPct = wrosReadI32Le(data, 8)
    r.PayloadG = wrosReadI32Le(data, 12)
    r.UserFrameIdx = wrosReadI32Le(data, 16)
    r.ClearAlarmBit = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const DobotMovJServoCmdMagic int32 = 1464993794
type DobotMovJServoCmd struct {
    MotionCmdCode int32
    AxisIndex int32
    TargetMdeg int32
    VelRatioPct int32
    AccRatioPct int32
}
func SampleDobotMovJServoCmd() DobotMovJServoCmd {
    return DobotMovJServoCmd{ MotionCmdCode: 1, AxisIndex: 1, TargetMdeg: 30000, VelRatioPct: 50, AccRatioPct: 45 }
}
func (r DobotMovJServoCmd) Validate() bool {
    if r.MotionCmdCode < 0 || r.MotionCmdCode > 5 { return false }
    if r.AxisIndex < 0 || r.AxisIndex > 5 { return false }
    if r.TargetMdeg < -360000 || r.TargetMdeg > 360000 { return false }
    if r.VelRatioPct < 1 || r.VelRatioPct > 100 { return false }
    if r.AccRatioPct < 1 || r.AccRatioPct > 100 { return false }
    return true
}
func (r DobotMovJServoCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, DobotMovJServoCmdMagic)
    wrosWriteI32Le(out, 4, r.MotionCmdCode)
    wrosWriteI32Le(out, 8, r.AxisIndex)
    wrosWriteI32Le(out, 12, r.TargetMdeg)
    wrosWriteI32Le(out, 16, r.VelRatioPct)
    wrosWriteI32Le(out, 20, r.AccRatioPct)
    return 24
}
func DecodeDobotMovJServoCmd(data []byte) (DobotMovJServoCmd, bool) {
    var r DobotMovJServoCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != DobotMovJServoCmdMagic { return r, false }
    r.MotionCmdCode = wrosReadI32Le(data, 4)
    r.AxisIndex = wrosReadI32Le(data, 8)
    r.TargetMdeg = wrosReadI32Le(data, 12)
    r.VelRatioPct = wrosReadI32Le(data, 16)
    r.AccRatioPct = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const DobotToolIoCmdMagic int32 = 1464993795
type DobotToolIoCmd struct {
    ToolDoIdx int32
    ToolDoState int32
    ToolAoMv int32
    CollisionLvl int32
    SuctionEnableBit int32
}
func SampleDobotToolIoCmd() DobotToolIoCmd {
    return DobotToolIoCmd{ ToolDoIdx: 1, ToolDoState: 1, ToolAoMv: 5000, CollisionLvl: 3, SuctionEnableBit: 1 }
}
func (r DobotToolIoCmd) Validate() bool {
    if r.ToolDoIdx < 0 || r.ToolDoIdx > 15 { return false }
    if r.ToolDoState < 0 || r.ToolDoState > 1 { return false }
    if r.ToolAoMv < 0 || r.ToolAoMv > 10000 { return false }
    if r.CollisionLvl < 0 || r.CollisionLvl > 5 { return false }
    if r.SuctionEnableBit < 0 || r.SuctionEnableBit > 1 { return false }
    return true
}
func (r DobotToolIoCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, DobotToolIoCmdMagic)
    wrosWriteI32Le(out, 4, r.ToolDoIdx)
    wrosWriteI32Le(out, 8, r.ToolDoState)
    wrosWriteI32Le(out, 12, r.ToolAoMv)
    wrosWriteI32Le(out, 16, r.CollisionLvl)
    wrosWriteI32Le(out, 20, r.SuctionEnableBit)
    return 24
}
func DecodeDobotToolIoCmd(data []byte) (DobotToolIoCmd, bool) {
    var r DobotToolIoCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != DobotToolIoCmdMagic { return r, false }
    r.ToolDoIdx = wrosReadI32Le(data, 4)
    r.ToolDoState = wrosReadI32Le(data, 8)
    r.ToolAoMv = wrosReadI32Le(data, 12)
    r.CollisionLvl = wrosReadI32Le(data, 16)
    r.SuctionEnableBit = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const DobotRealtimeTelemetryMagic int32 = 1464993796
type DobotRealtimeTelemetry struct {
    RobotModeCode int32
    ErrorStatusFlag int32
    SpeedScalingPct int32
    ActualQMdeg int32
    ToolDiMask int32
}
func SampleDobotRealtimeTelemetry() DobotRealtimeTelemetry {
    return DobotRealtimeTelemetry{ RobotModeCode: 5, ErrorStatusFlag: 0, SpeedScalingPct: 60, ActualQMdeg: 29980, ToolDiMask: 3 }
}
func (r DobotRealtimeTelemetry) Validate() bool {
    if r.RobotModeCode < 1 || r.RobotModeCode > 11 { return false }
    if r.ErrorStatusFlag < 0 || r.ErrorStatusFlag > 1 { return false }
    if r.SpeedScalingPct < 0 || r.SpeedScalingPct > 100 { return false }
    if r.ActualQMdeg < -360000 || r.ActualQMdeg > 360000 { return false }
    if r.ToolDiMask < 0 || r.ToolDiMask > 255 { return false }
    return true
}
func (r DobotRealtimeTelemetry) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, DobotRealtimeTelemetryMagic)
    wrosWriteI32Le(out, 4, r.RobotModeCode)
    wrosWriteI32Le(out, 8, r.ErrorStatusFlag)
    wrosWriteI32Le(out, 12, r.SpeedScalingPct)
    wrosWriteI32Le(out, 16, r.ActualQMdeg)
    wrosWriteI32Le(out, 20, r.ToolDiMask)
    return 24
}
func DecodeDobotRealtimeTelemetry(data []byte) (DobotRealtimeTelemetry, bool) {
    var r DobotRealtimeTelemetry
    if len(data) != 24 || wrosReadI32Le(data, 0) != DobotRealtimeTelemetryMagic { return r, false }
    r.RobotModeCode = wrosReadI32Le(data, 4)
    r.ErrorStatusFlag = wrosReadI32Le(data, 8)
    r.SpeedScalingPct = wrosReadI32Le(data, 12)
    r.ActualQMdeg = wrosReadI32Le(data, 16)
    r.ToolDiMask = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

type DobotDashboardClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewDobotDashboardClient(c RobotClient) *DobotDashboardClient {
    return &DobotDashboardClient{Client: c, NextSeq: 1}
}
func (s *DobotDashboardClient) EnableAndClearError(cmd DobotDashboardModeCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type DobotMotionMoveClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewDobotMotionMoveClient(c RobotClient) *DobotMotionMoveClient {
    return &DobotMotionMoveClient{Client: c, NextSeq: 1}
}
func (s *DobotMotionMoveClient) SendMovJOrServoJ(cmd DobotMovJServoCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type DobotToolIoGripperClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewDobotToolIoGripperClient(c RobotClient) *DobotToolIoGripperClient {
    return &DobotToolIoGripperClient{Client: c, NextSeq: 1}
}
func (s *DobotToolIoGripperClient) SetToolDigitalOutput(cmd DobotToolIoCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type DobotRealtimeTelemetryClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewDobotRealtimeTelemetryClient(c RobotClient) *DobotRealtimeTelemetryClient {
    return &DobotRealtimeTelemetryClient{Client: c, NextSeq: 1}
}
func (s *DobotRealtimeTelemetryClient) ReadRobotStatusPacket(cmd DobotRealtimeTelemetry, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitFeedbackSeq(seq, wire[:], dst)
}

var nativeMethodChunks = []string{
    ",DobotDashboard::EnableRobot,DobotDashboard::DisableRobot,DobotDashboard::ClearError,DobotDashboard::ResetRobot,DobotDashboard::SpeedFactor,DobotDashboard::SetPayload,DobotDashboard::EmergencyStop,DobotDashboard::RobotMode,DobotMotion::MovJ,DobotMotion::MovL,DobotMotion::ServoJ,DobotMotion::ServoP,DobotMotion::Sync,DobotIO::ToolDO,DobotIO::DO,DobotFeed::GetFeedBackStatus,",
}
var nativeGroupChunks = []string{
    ",dobot_msgs_v4,dobot_tcp4,dobot_tcp6,",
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
    MujocoModel             = "urdf/cr16_robot.urdf"
    MujocoJoint             = "joint1"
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
