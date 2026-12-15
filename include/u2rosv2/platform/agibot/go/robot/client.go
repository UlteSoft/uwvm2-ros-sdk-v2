//go:build wasm

package robot

import (
    "math"
    "strings"
    "unsafe"
    "github.com/UlteSoft/uwvm2-ros-sdk-v2/agibot/observation"
)

const (
    ExtensionModule  = "uwvm_ros_v2.platform_extension.agibot.v1"
    DefaultVersion   = uint32(65536)
    DefaultProfileID = uint32(0)
    HasProfile       = false
    HasRT            = false
    BigEndianCDRFlag = uint64(1) << 32
    RMWBufferFlag    = uint64(1) << 33
    ProfileCount          = 5
    WireTypeCount         = 133
    OfficialRecordCount   = 133
    OfficialConstantCount = 176
    RouteCount            = 358
    RouteSampleCount      = 16
    FeedbackRouteCount    = 200
    CommandRouteCount     = 158
    RtOpCount             = 0
    NativeMethodCount     = 18
    PROFILEN081 = uint32(2049)
    PROFILEN082 = uint32(2050)
    PROFILEN090 = uint32(2304)
    PROFILEN100 = uint32(65536)
    PROFILEN110 = uint32(65792)
    WIRETYPEAIMDKMSGSMSGREGION = uint32(29535449)
    WIRETYPEAIMDKMSGSMSGROBOTRESOURCE = uint32(59207127)
    WIRETYPEAIMDKMSGSSRVGETMCACTIONRESPONSE = uint32(71421425)
    WIRETYPEAIMDKMSGSSRVPLAYVIDEOGROUPRESPONSE = uint32(75493749)
    WIRETYPEAIMDKMSGSMSGFOCUSRESPONSE = uint32(79372236)
    WIRETYPEAIMDKMSGSSRVGETALLJOINTSTATERESPONSE = uint32(140454523)
    WIRETYPEAIMDKMSGSMSGMCINPUTACTION = uint32(199554265)
    WIRETYPEAIMDKMSGSMSGPMUSTATE = uint32(204132558)
    WIRETYPEAIMDKMSGSSRVGETVOLUMERESPONSE = uint32(209411637)
    WIRETYPEAIMDKMSGSSRVPLAYEMOJIRESPONSE = uint32(227481519)
    WIRETYPESENSORMSGSMSGIMAGE = uint32(232456162)
    WIRETYPEAIMDKMSGSSRVMIGRATESYSTEMSTATEREQUEST = uint32(244023954)
    WIRETYPEAIMDKMSGSSRVSETMCPRESETMOTIONREQUEST = uint32(299800460)
    WIRETYPEAIMDKMSGSSRVMIGRATESYSTEMSTATERESPONSE = uint32(302389566)
    WIRETYPEGEOMETRYMSGSMSGVECTOR3 = uint32(330273489)
    WIRETYPEAIMDKMSGSSRVGETALLJOINTSTATEREQUEST = uint32(524795941)
    WIRETYPEAIMDKMSGSSRVSETAGENTPROPERTIESREQUESTRESPONSE = uint32(534944956)
    WIRETYPEAIMDKMSGSSRVPLAYVIDEORESPONSE = uint32(538721688)
    WIRETYPEAIMDKMSGSMSGQRPOINT = uint32(567892440)
    WIRETYPEAIMDKMSGSSRVEXECUTEACTIONRESOURCEREQUEST = uint32(646080136)
    WIRETYPEAIMDKMSGSMSGHANDCOMMANDARRAY = uint32(650602102)
    WIRETYPEAIMDKMSGSSRVPLAYAUDIOFILERESPONSE = uint32(657390085)
    WIRETYPEAIMDKMSGSSRVGETSTOREDMAPBYNAMERESPONSE = uint32(704737534)
    WIRETYPEAIMDKMSGSSRVEXECUTEACTIONRESOURCERESPONSE = uint32(717098532)
    WIRETYPEAIMDKMSGSMSGCOMMONTASKRESPONSE = uint32(822121622)
    WIRETYPEAIMDKMSGSMSGHANDSTATE = uint32(917867841)
    WIRETYPEAIMDKMSGSMSGMCPRESETMOTION = uint32(954120620)
    WIRETYPEAIMDKMSGSMSGAUDIOINFO = uint32(975053605)
    WIRETYPEAIMDKMSGSMSGJOINTSTATEARRAY = uint32(1023290089)
    WIRETYPESTDMSGSMSGHEADER = uint32(1051438685)
    WIRETYPEAIMDKMSGSSRVGETMUTEREQUEST = uint32(1124432708)
    WIRETYPEAIMDKMSGSSRVPLAYVIDEOREQUEST = uint32(1129172276)
    WIRETYPEAIMDKMSGSMSGSYSTEMSTATUS = uint32(1144187586)
    WIRETYPESTDMSGSMSGSTRING = uint32(1195749121)
    WIRETYPEAIMDKMSGSMSGRESPONSEHEADER = uint32(1215259315)
    WIRETYPEAIMDKMSGSSRVGETSYSTEMSTATEREQUEST = uint32(1231454909)
    WIRETYPEAIMDKMSGSMSGMCACTIONINFO = uint32(1255583339)
    WIRETYPESENSORMSGSMSGCAMERAINFO = uint32(1264000006)
    WIRETYPEAIMDKMSGSSRVGETMCACTIONREQUEST = uint32(1281697475)
    WIRETYPEGEOMETRYMSGSMSGPOSE = uint32(1403995258)
    WIRETYPEAIMDKMSGSMSGSLAVEDEVICE = uint32(1433127574)
    WIRETYPENAVMSGSMSGMAPMETADATA = uint32(1471549179)
    WIRETYPEAIMDKMSGSMSGDOMAINERRORSTATE = uint32(1490444202)
    WIRETYPEAIMDKMSGSMSGHANDTOUCHSENSORDATA = uint32(1500866717)
    WIRETYPESENSORMSGSMSGPOINTCLOUD2 = uint32(1505041768)
    WIRETYPEAIMDKMSGSMSGMCINPUTSOURCE = uint32(1511014142)
    WIRETYPEAIMDKMSGSSRVPLAYVIDEOGROUPREQUEST = uint32(1535021743)
    WIRETYPEAIMDKMSGSSRVSETMICSOURCEREQUESTRESPONSE = uint32(1541351402)
    WIRETYPEGEOMETRYMSGSMSGPOINT = uint32(1571244019)
    WIRETYPEAIMDKMSGSMSGAUDIOVADSTATETYPE = uint32(1619176545)
    WIRETYPEGEOMETRYMSGSMSGPOINT32 = uint32(1666071670)
    WIRETYPESENSORMSGSMSGIMU = uint32(1719955074)
    WIRETYPEAIMDKMSGSSRVPLAYEMOJIREQUEST = uint32(1796012017)
    WIRETYPEAIMDKMSGSMSGFOCUSREQUESTER = uint32(1854586807)
    WIRETYPEAIMDKMSGSSRVPLAYTTSRESPONSE = uint32(1916496670)
    WIRETYPENAVMSGSMSGODOMETRY = uint32(1939916691)
    WIRETYPEAIMDKMSGSSRVGETSTOREDMAPBYNAMEREQUEST = uint32(1991924562)
    WIRETYPEAIMDKMSGSSRVGETROBOTRESOURCESRESPONSE = uint32(2008906820)
    WIRETYPEAIMDKMSGSMSGMCLOCOMOTIONVELOCITY = uint32(2055449551)
    WIRETYPEAIMDKMSGSMSGPROCESSEDAUDIOOUTPUT = uint32(2078619638)
    WIRETYPEAIMDKMSGSMSGPLAYTTSREQUEST = uint32(2174867189)
    WIRETYPEAIMDKMSGSMSGNAVIPOINT = uint32(2202565801)
    WIRETYPEAIMDKMSGSSRVGETROBOTRESOURCESREQUEST = uint32(2250876200)
    WIRETYPEAIMDKMSGSMSGPATH = uint32(2276519290)
    WIRETYPEAIMDKMSGSMSGTTSPRIORITYLEVEL = uint32(2338832216)
    WIRETYPESENSORMSGSMSGREGIONOFINTEREST = uint32(2356305858)
    WIRETYPEAIMDKMSGSSRVSETMCACTIONREQUEST = uint32(2360957751)
    WIRETYPEAIMDKMSGSMSGMESSAGEHEADER = uint32(2385040157)
    WIRETYPEAIMDKMSGSMSGMCACTIONCOMMAND = uint32(2400132796)
    WIRETYPEAIMDKMSGSSRVSETMUTERESPONSE = uint32(2408898420)
    WIRETYPEGEOMETRYMSGSMSGTWISTWITHCOVARIANCE = uint32(2430634955)
    WIRETYPEAIMDKMSGSMSGHANDTYPE = uint32(2443046388)
    WIRETYPEAIMDKMSGSMSGHRPOINT = uint32(2468348579)
    WIRETYPEAIMDKMSGSMSGREQUESTHEADER = uint32(2542151319)
    WIRETYPEAIMDKMSGSSRVGETHANDTYPERESPONSE = uint32(2549948024)
    WIRETYPEAIMDKMSGSSRVGETMICSOURCEREQUESTREQUEST = uint32(2615930930)
    WIRETYPEAIMDKMSGSMSGCOMMONREQUEST = uint32(2631304329)
    WIRETYPEAIMDKMSGSSRVSETMICSOURCEREQUESTREQUEST = uint32(2661607062)
    WIRETYPEAIMDKMSGSMSGMCACTION = uint32(2664722207)
    WIRETYPEAIMDKMSGSSRVABANDONAUDIOFOCUSREQUEST = uint32(2688115674)
    WIRETYPEGEOMETRYMSGSMSGTWIST = uint32(2728878210)
    WIRETYPEBUILTININTERFACESMSGTIME = uint32(2749373673)
    WIRETYPEAIMDKMSGSSRVSETMCPRESETMOTIONRESPONSE = uint32(2771569568)
    WIRETYPEAIMDKMSGSMSGTOUCHSTATE = uint32(2782404985)
    WIRETYPEAIMDKMSGSSRVPLAYAUDIOFILEREQUEST = uint32(2799952767)
    WIRETYPEAIMDKMSGSSRVSETPMULEDREQUEST = uint32(2810698406)
    WIRETYPEAIMDKMSGSSRVGETMICSOURCEREQUESTRESPONSE = uint32(2820382046)
    WIRETYPESENSORMSGSMSGCOMPRESSEDIMAGE = uint32(2849356969)
    WIRETYPEAIMDKMSGSSRVSETVOLUMEREQUEST = uint32(2940996771)
    WIRETYPEAIMDKMSGSMSGCURRENTVERSION = uint32(2986673378)
    WIRETYPEAIMDKMSGSMSGCOMMONRESPONSE = uint32(3049146615)
    WIRETYPEAIMDKMSGSMSGPLAYSTATECHANGE = uint32(3053830960)
    WIRETYPEAIMDKMSGSMSGJOINTSTATE = uint32(3065066612)
    WIRETYPEAIMDKMSGSSRVGETHANDTYPEREQUEST = uint32(3072700052)
    WIRETYPEAIMDKMSGSMSGJOINTCOMMANDARRAY = uint32(3098650221)
    WIRETYPEAIMDKMSGSSRVABANDONAUDIOFOCUSRESPONSE = uint32(3124937206)
    WIRETYPEAIMDKMSGSSRVPLAYTTSREQUEST = uint32(3172073970)
    WIRETYPEAIMDKMSGSSRVSETAGENTPROPERTIESREQUESTREQUEST = uint32(3173321840)
    WIRETYPEAIMDKMSGSSRVREQUESTAUDIOFOCUSREQUEST = uint32(3293174382)
    WIRETYPEAIMDKMSGSSRVSETMUTEREQUEST = uint32(3351576344)
    WIRETYPEAIMDKMSGSMSGAGENTPROPERTIESVALUE = uint32(3364410748)
    WIRETYPEAIMDKMSGSMSGPLAYTTSRESPONSE = uint32(3385115211)
    WIRETYPEAIMDKMSGSSRVGETSYSTEMSTATERESPONSE = uint32(3425194979)
    WIRETYPESENSORMSGSMSGPOINTFIELD = uint32(3512663715)
    WIRETYPEAIMDKMSGSSRVGETCURRENTINPUTSOURCERESPONSE = uint32(3515973165)
    WIRETYPEGEOMETRYMSGSMSGPOLYGON = uint32(3525738587)
    WIRETYPEAIMDKMSGSSRVSETMCINPUTSOURCERESPONSE = uint32(3528953586)
    WIRETYPEGEOMETRYMSGSMSGQUATERNION = uint32(3542516987)
    WIRETYPEAIMDKMSGSSRVSETMCINPUTSOURCEREQUEST = uint32(3549054894)
    WIRETYPEAIMDKMSGSMSGAUDIOFILE = uint32(3579081571)
    WIRETYPEGEOMETRYMSGSMSGPOSE2D = uint32(3590124308)
    WIRETYPEAIMDKMSGSSRVGETMUTERESPONSE = uint32(3602996008)
    WIRETYPEAIMDKMSGSMSGAGENTPROPERTIES = uint32(3612583815)
    WIRETYPEGEOMETRYMSGSMSGPOSEWITHCOVARIANCE = uint32(3617021779)
    WIRETYPEAIMDKMSGSMSGMCCONTROLAREA = uint32(3651527387)
    WIRETYPEAIMDKMSGSMSGPLAYSTATETYPE = uint32(3835341712)
    WIRETYPEAIMDKMSGSSRVGETCURRENTINPUTSOURCEREQUEST = uint32(3848593751)
    WIRETYPEAIMDKMSGSSRVSETMCACTIONRESPONSE = uint32(3876479885)
    WIRETYPEAIMDKMSGSMSGAUDIODATA = uint32(3918444229)
    WIRETYPEAIMDKMSGSMSGAGENTPROPERTYIDTYPE = uint32(3921713298)
    WIRETYPEAIMDKMSGSMSGFACEEMOJISTATUS = uint32(3927029944)
    WIRETYPEAIMDKMSGSMSGAUDIOPLAYBACK = uint32(3933543948)
    WIRETYPEAIMDKMSGSSRVSETVOLUMERESPONSE = uint32(3968781137)
    WIRETYPEAIMDKMSGSMSGCOMMONSTATE = uint32(3995007133)
    WIRETYPEAIMDKMSGSMSGHANDSTATEARRAY = uint32(4010840554)
    WIRETYPEAIMDKMSGSMSGHANDCOMMAND = uint32(4083234805)
    WIRETYPEAIMDKMSGSMSGJOINTCOMMAND = uint32(4090886800)
    WIRETYPEAIMDKMSGSSRVREQUESTAUDIOFOCUSRESPONSE = uint32(4137658290)
    WIRETYPEAIMDKMSGSMSGQRCODE = uint32(4199916347)
    WIRETYPEAIMDKMSGSSRVSETPMULEDRESPONSE = uint32(4207122938)
    WIRETYPEAIMDKMSGSMSGAUDIOCAPTURE = uint32(4228398433)
    WIRETYPEAIMDKMSGSSRVGETVOLUMEREQUEST = uint32(4271663983)
    WIRETYPEAIMDKMSGSMSGMCACTIONSTATUS = uint32(4286400681)
    CONSTAIMDKMSGSMSGAGENTPROPERTYIDTYPEAGENTPROPERTYDUPLEXTIMEOUT = int32(5)
    CONSTAIMDKMSGSMSGAGENTPROPERTYIDTYPEAGENTPROPERTYENVIRONMENTSWITCH = int32(6)
    CONSTAIMDKMSGSMSGAGENTPROPERTYIDTYPEAGENTPROPERTYGREET = int32(3)
    CONSTAIMDKMSGSMSGAGENTPROPERTYIDTYPEAGENTPROPERTYHEADFOLLOW = int32(4)
    CONSTAIMDKMSGSMSGAGENTPROPERTYIDTYPEAGENTPROPERTYLANGUAGE = int32(1)
    CONSTAIMDKMSGSMSGAGENTPROPERTYIDTYPEAGENTPROPERTYLANGUAGELIST = int32(9)
    CONSTAIMDKMSGSMSGAGENTPROPERTYIDTYPEAGENTPROPERTYRUNMODE = int32(2)
    CONSTAIMDKMSGSMSGAGENTPROPERTYIDTYPEAGENTPROPERTYSITESWITCH = int32(8)
    CONSTAIMDKMSGSMSGAGENTPROPERTYIDTYPEAGENTPROPERTYUNDEFINED = int32(0)
    CONSTAIMDKMSGSMSGAGENTPROPERTYIDTYPEAGENTPROPERTYWELCOMESTATUS = int32(7)
    CONSTAIMDKMSGSMSGAUDIOVADSTATETYPEAUDIOVADSTATEBEGIN = int32(1)
    CONSTAIMDKMSGSMSGAUDIOVADSTATETYPEAUDIOVADSTATEEND = int32(3)
    CONSTAIMDKMSGSMSGAUDIOVADSTATETYPEAUDIOVADSTATENONE = int32(0)
    CONSTAIMDKMSGSMSGAUDIOVADSTATETYPEAUDIOVADSTATEPROCESSING = int32(2)
    CONSTAIMDKMSGSMSGCOMMONSTATEABORTED = int32(3)
    CONSTAIMDKMSGSMSGCOMMONSTATECREATED = int32(300)
    CONSTAIMDKMSGSMSGCOMMONSTATEFAILURE = int32(2)
    CONSTAIMDKMSGSMSGCOMMONSTATEINVALID = int32(5)
    CONSTAIMDKMSGSMSGCOMMONSTATEINMANUAL = int32(6)
    CONSTAIMDKMSGSMSGCOMMONSTATENOTREADY = int32(100)
    CONSTAIMDKMSGSMSGCOMMONSTATEPENDING = int32(200)
    CONSTAIMDKMSGSMSGCOMMONSTATERUNNING = int32(400)
    CONSTAIMDKMSGSMSGCOMMONSTATESUCCESS = int32(1)
    CONSTAIMDKMSGSMSGCOMMONSTATETIMEOUT = int32(4)
    CONSTAIMDKMSGSMSGCOMMONSTATEUNKNOWN = int32(0)
    CONSTAIMDKMSGSMSGDOMAINERRORSTATEDAMPING = int32(1)
    CONSTAIMDKMSGSMSGDOMAINERRORSTATEDISABLE = int32(3)
    CONSTAIMDKMSGSMSGDOMAINERRORSTATEDISCONNECT = int32(4)
    CONSTAIMDKMSGSMSGDOMAINERRORSTATENONE = int32(0)
    CONSTAIMDKMSGSMSGDOMAINERRORSTATEPOWERDOWN = int32(2)
    CONSTAIMDKMSGSMSGFACEEMOJISTATUSSTATUSFINISHED = int32(3)
    CONSTAIMDKMSGSMSGFACEEMOJISTATUSSTATUSIDLE = int32(0)
    CONSTAIMDKMSGSMSGFACEEMOJISTATUSSTATUSRUNNING = int32(2)
    CONSTAIMDKMSGSMSGFACEEMOJISTATUSSTATUSSTART = int32(1)
    CONSTAIMDKMSGSMSGFACEEMOJISTATUSSTATUSSTOPPED = int32(4)
    CONSTAIMDKMSGSMSGHANDTYPECLAW = int32(2)
    CONSTAIMDKMSGSMSGHANDTYPEERROR = int32(255)
    CONSTAIMDKMSGSMSGHANDTYPELEISAINIMBLEHANDS = int32(3)
    CONSTAIMDKMSGSMSGHANDTYPENIMBLEHANDS = int32(1)
    CONSTAIMDKMSGSMSGHANDTYPENONE = int32(0)
    CONSTAIMDKMSGSMSGMCACTIONASCENDSTAIRS = int32(2006)
    CONSTAIMDKMSGSMSGMCACTIONCROUCHDOWNDEFAULT = int32(2002)
    CONSTAIMDKMSGSMSGMCACTIONDAMPINGDEFAULT = int32(3)
    CONSTAIMDKMSGSMSGMCACTIONDESCENDSTAIRS = int32(2008)
    CONSTAIMDKMSGSMSGMCACTIONJOINTDEFAULT = int32(100)
    CONSTAIMDKMSGSMSGMCACTIONJOINTFREEZE = int32(101)
    CONSTAIMDKMSGSMSGMCACTIONLIEDOWNDEFAULT = int32(2004)
    CONSTAIMDKMSGSMSGMCACTIONLOCOMOTIONDEFAULT = int32(300)
    CONSTAIMDKMSGSMSGMCACTIONLOCOMOTIONSTEP = int32(302)
    CONSTAIMDKMSGSMSGMCACTIONPASSIVEDEFAULT = int32(1)
    CONSTAIMDKMSGSMSGMCACTIONRUNDEFAULT = int32(301)
    CONSTAIMDKMSGSMSGMCACTIONSITDOWNDEFAULT = int32(2000)
    CONSTAIMDKMSGSMSGMCACTIONSOFTEMERGENCYSTOP = int32(2)
    CONSTAIMDKMSGSMSGMCACTIONSTANDBODYCONTROL = int32(201)
    CONSTAIMDKMSGSMSGMCACTIONSTANDDEFAULT = int32(200)
    CONSTAIMDKMSGSMSGMCACTIONSTANDUPDEFAULT = int32(2005)
    CONSTAIMDKMSGSMSGMCACTIONVRREMOTECONTROLLER = int32(400)
    CONSTAIMDKMSGSMSGMCACTIONZEROTORQUEDEFAULT = int32(4)
    CONSTAIMDKMSGSMSGMCACTIONSTATUSIDLE = int32(0)
    CONSTAIMDKMSGSMSGMCACTIONSTATUSRUNNING = int32(100)
    CONSTAIMDKMSGSMSGMCACTIONSTATUSTRANSITION = int32(200)
    CONSTAIMDKMSGSMSGMCCONTROLAREAHEAD = int32(4)
    CONSTAIMDKMSGSMSGMCCONTROLAREALEFTHAND = int32(1)
    CONSTAIMDKMSGSMSGMCCONTROLAREANONE = int32(0)
    CONSTAIMDKMSGSMSGMCCONTROLAREARIGHTHAND = int32(2)
    CONSTAIMDKMSGSMSGMCCONTROLAREAWAIST = int32(8)
    CONSTAIMDKMSGSMSGMCINPUTACTIONINPUTACTIONADD = int32(1001)
    CONSTAIMDKMSGSMSGMCINPUTACTIONINPUTACTIONDELETE = int32(1003)
    CONSTAIMDKMSGSMSGMCINPUTACTIONINPUTACTIONDISABLE = int32(2002)
    CONSTAIMDKMSGSMSGMCINPUTACTIONINPUTACTIONENABLE = int32(2001)
    CONSTAIMDKMSGSMSGMCINPUTACTIONINPUTACTIONMODIFY = int32(1002)
    CONSTAIMDKMSGSMSGMCPRESETMOTIONCLAPHAND = int32(1008)
    CONSTAIMDKMSGSMSGMCPRESETMOTIONCLIPFIST = int32(1009)
    CONSTAIMDKMSGSMSGMCPRESETMOTIONFLYINGKISSHAND = int32(1004)
    CONSTAIMDKMSGSMSGMCPRESETMOTIONHITCLAP = int32(3015)
    CONSTAIMDKMSGSMSGMCPRESETMOTIONINTERACTIONBASSDANCE1 = int32(3013)
    CONSTAIMDKMSGSMSGMCPRESETMOTIONINTERACTIONBASSDANCE2 = int32(3014)
    CONSTAIMDKMSGSMSGMCPRESETMOTIONINTERACTIONBLOWKISS = int32(3012)
    CONSTAIMDKMSGSMSGMCPRESETMOTIONINTERACTIONBOW = int32(3001)
    CONSTAIMDKMSGSMSGMCPRESETMOTIONINTERACTIONCHEER = int32(3011)
    CONSTAIMDKMSGSMSGMCPRESETMOTIONINTERACTIONCHESTWAVE = int32(3010)
    CONSTAIMDKMSGSMSGMCPRESETMOTIONINTERACTIONHANDX = int32(3009)
    CONSTAIMDKMSGSMSGMCPRESETMOTIONINTERACTIONHUG = int32(3008)
    CONSTAIMDKMSGSMSGMCPRESETMOTIONINTERACTIONLIGHTWAVE = int32(3007)
    CONSTAIMDKMSGSMSGMCPRESETMOTIONINTERACTIONLIKE = int32(3002)
    CONSTAIMDKMSGSMSGMCPRESETMOTIONINTERACTIONPHOTOPOSTURE = int32(3018)
    CONSTAIMDKMSGSMSGMCPRESETMOTIONINTERACTIONPHOTOTRIPPLEPOSTURE = int32(3019)
    CONSTAIMDKMSGSMSGMCPRESETMOTIONINTERACTIONSAD = int32(3006)
    CONSTAIMDKMSGSMSGMCPRESETMOTIONINTERACTIONSPEAK = int32(3016)
    CONSTAIMDKMSGSMSGMCPRESETMOTIONINTERACTIONSWEATHEART = int32(3004)
    CONSTAIMDKMSGSMSGMCPRESETMOTIONINTERACTIONYE = int32(3003)
    CONSTAIMDKMSGSMSGMCPRESETMOTIONPOINTHEAD = int32(4001)
    CONSTAIMDKMSGSMSGMCPRESETMOTIONRAISEHAND = int32(1001)
    CONSTAIMDKMSGSMSGMCPRESETMOTIONSALUTE = int32(1013)
    CONSTAIMDKMSGSMSGMCPRESETMOTIONSHAKEHAND = int32(1003)
    CONSTAIMDKMSGSMSGMCPRESETMOTIONSHAKEHEAD = int32(4002)
    CONSTAIMDKMSGSMSGMCPRESETMOTIONTURNWAVEHAND = int32(2001)
    CONSTAIMDKMSGSMSGMCPRESETMOTIONWAVEHAND = int32(1002)
    CONSTAIMDKMSGSMSGPLAYSTATETYPEPLAYERSTATECLOSED = int32(0)
    CONSTAIMDKMSGSMSGPLAYSTATETYPEPLAYERSTATEPLAYING = int32(1)
    CONSTAIMDKMSGSMSGPLAYSTATETYPEPLAYERSTATESTOPED = int32(2)
    CONSTAIMDKMSGSMSGREGIONREGIONDRAWINGCLOSURE = int32(1)
    CONSTAIMDKMSGSMSGREGIONREGIONDRAWINGLINES = int32(2)
    CONSTAIMDKMSGSMSGREGIONREGIONDRAWINGUNDEFINED = int32(0)
    CONSTAIMDKMSGSMSGREGIONREGIONUNDEFINED = int32(0)
    CONSTAIMDKMSGSMSGREGIONREGIONVIRTUALWALL = int32(2)
    CONSTAIMDKMSGSMSGREGIONREGIONWORKINGSPACE = int32(1)
    CONSTAIMDKMSGSMSGSYSTEMSTATUSINFALLBACK = int32(4)
    CONSTAIMDKMSGSMSGSYSTEMSTATUSINFALLBACKMOVE = int32(5)
    CONSTAIMDKMSGSMSGSYSTEMSTATUSININITIAL = int32(0)
    CONSTAIMDKMSGSMSGSYSTEMSTATUSINMOVE = int32(2)
    CONSTAIMDKMSGSMSGSYSTEMSTATUSINREADY = int32(1)
    CONSTAIMDKMSGSMSGSYSTEMSTATUSINROLLBACK = int32(3)
    CONSTAIMDKMSGSMSGTOUCHSTATEIDLE = int32(1)
    CONSTAIMDKMSGSMSGTOUCHSTATEPATONCE = int32(4)
    CONSTAIMDKMSGSMSGTOUCHSTATEPATTRIPLE = int32(6)
    CONSTAIMDKMSGSMSGTOUCHSTATEPATTWICE = int32(5)
    CONSTAIMDKMSGSMSGTOUCHSTATESLIDE = int32(3)
    CONSTAIMDKMSGSMSGTOUCHSTATETOUCH = int32(2)
    CONSTAIMDKMSGSMSGTOUCHSTATEUNKNOWN = int32(0)
    CONSTAIMDKMSGSMSGTTSPRIORITYLEVELBACKGROUNDL1 = int32(1)
    CONSTAIMDKMSGSMSGTTSPRIORITYLEVELINTERACTIONL6 = int32(6)
    CONSTAIMDKMSGSMSGTTSPRIORITYLEVELMISSIONL4 = int32(4)
    CONSTAIMDKMSGSMSGTTSPRIORITYLEVELSAFETYL10 = int32(10)
    CONSTAIMDKMSGSMSGTTSPRIORITYLEVELSERVICEL2 = int32(2)
    CONSTAIMDKMSGSMSGTTSPRIORITYLEVELSYSTEML7 = int32(7)
    CONSTAIMDKMSGSMSGTTSPRIORITYLEVELUNKNOWN = int32(0)
    CONSTAIMDKMSGSMSGTTSPRIORITYLEVELWARNINGL8 = int32(8)
    CONSTAIMDKMSGSSRVPLAYEMOJIREQUESTEMOTIONEYEABNORMAL = int32(70)
    CONSTAIMDKMSGSSRVPLAYEMOJIREQUESTEMOTIONEYEACTCUTE = int32(150)
    CONSTAIMDKMSGSSRVPLAYEMOJIREQUESTEMOTIONEYEADORE = int32(200)
    CONSTAIMDKMSGSSRVPLAYEMOJIREQUESTEMOTIONEYEANGRY = int32(180)
    CONSTAIMDKMSGSSRVPLAYEMOJIREQUESTEMOTIONEYEBORING1 = int32(60)
    CONSTAIMDKMSGSSRVPLAYEMOJIREQUESTEMOTIONEYECHARGE = int32(220)
    CONSTAIMDKMSGSSRVPLAYEMOJIREQUESTEMOTIONEYECLOSE = int32(40)
    CONSTAIMDKMSGSSRVPLAYEMOJIREQUESTEMOTIONEYECONFUSE = int32(130)
    CONSTAIMDKMSGSSRVPLAYEMOJIREQUESTEMOTIONEYEEXTREMEADORE = int32(210)
    CONSTAIMDKMSGSSRVPLAYEMOJIREQUESTEMOTIONEYEEXTREMEANGRY = int32(190)
    CONSTAIMDKMSGSSRVPLAYEMOJIREQUESTEMOTIONEYEEXTREMEHAPPY1 = int32(100)
    CONSTAIMDKMSGSSRVPLAYEMOJIREQUESTEMOTIONEYEEXTREMEHAPPY2 = int32(101)
    CONSTAIMDKMSGSSRVPLAYEMOJIREQUESTEMOTIONEYEHAPPY = int32(90)
    CONSTAIMDKMSGSSRVPLAYEMOJIREQUESTEMOTIONEYEOPEN = int32(50)
    CONSTAIMDKMSGSSRVPLAYEMOJIREQUESTEMOTIONEYESAD = int32(110)
    CONSTAIMDKMSGSSRVPLAYEMOJIREQUESTEMOTIONEYESERIOUS = int32(160)
    CONSTAIMDKMSGSSRVPLAYEMOJIREQUESTEMOTIONEYESHOCK = int32(140)
    CONSTAIMDKMSGSSRVPLAYEMOJIREQUESTEMOTIONEYESLEEPY = int32(80)
    CONSTAIMDKMSGSSRVPLAYEMOJIREQUESTEMOTIONEYESYMPATHY = int32(120)
    CONSTAIMDKMSGSSRVPLAYEMOJIREQUESTEMOTIONEYETHINKING = int32(170)
    CONSTAIMDKMSGSSRVPLAYEMOJIREQUESTEMOTIONIDLEBLINK = int32(1)
    CONSTAIMDKMSGSSRVPLAYEMOJIREQUESTEMOTIONIDLECALM1 = int32(10)
    CONSTAIMDKMSGSSRVPLAYEMOJIREQUESTEMOTIONIDLECALM2 = int32(11)
    CONSTAIMDKMSGSSRVPLAYEMOJIREQUESTEMOTIONIDLECUTE1 = int32(30)
    CONSTAIMDKMSGSSRVPLAYEMOJIREQUESTEMOTIONIDLECUTE2 = int32(31)
    CONSTAIMDKMSGSSRVPLAYEMOJIREQUESTEMOTIONIDLECUTE3 = int32(32)
    CONSTAIMDKMSGSSRVPLAYEMOJIREQUESTEMOTIONIDLECUTE4 = int32(33)
    CONSTAIMDKMSGSSRVPLAYEMOJIREQUESTEMOTIONIDLEGAME = int32(20)
    CONSTAIMDKMSGSSRVPLAYEMOJIREQUESTEMOTIONMODELOOP = int32(2)
    CONSTAIMDKMSGSSRVPLAYEMOJIREQUESTEMOTIONMODEONCE = int32(1)
    CONSTAIMDKMSGSSRVPLAYEMOJIREQUESTEMOTIONUNKNOWN = int32(0)
    CONSTAIMDKMSGSSRVPLAYVIDEOGROUPREQUESTEMOTIONMODELOOP = int32(2)
    CONSTAIMDKMSGSSRVPLAYVIDEOGROUPREQUESTEMOTIONMODEONCE = int32(1)
    CONSTAIMDKMSGSSRVPLAYVIDEOREQUESTEMOTIONMODELOOP = int32(2)
    CONSTAIMDKMSGSSRVPLAYVIDEOREQUESTEMOTIONMODEONCE = int32(1)
    CONSTAIMDKMSGSSRVSETPMULEDREQUESTLEDSTRIPMODEBREATH = int32(1)
    CONSTAIMDKMSGSSRVSETPMULEDREQUESTLEDSTRIPMODECONSTANT = int32(0)
    CONSTAIMDKMSGSSRVSETPMULEDREQUESTLEDSTRIPMODEFLASH = int32(2)
    CONSTAIMDKMSGSSRVSETPMULEDREQUESTLEDSTRIPMODEFLOW = int32(3)
    CONSTAIMDKMSGSSRVSETPMULEDREQUESTLEDSTRIPMODEMAX = int32(4)
    CONSTSENSORMSGSMSGPOINTFIELDFLOAT32 = int32(7)
    CONSTSENSORMSGSMSGPOINTFIELDFLOAT64 = int32(8)
    CONSTSENSORMSGSMSGPOINTFIELDINT16 = int32(3)
    CONSTSENSORMSGSMSGPOINTFIELDINT32 = int32(5)
    CONSTSENSORMSGSMSGPOINTFIELDINT8 = int32(1)
    CONSTSENSORMSGSMSGPOINTFIELDUINT16 = int32(4)
    CONSTSENSORMSGSMSGPOINTFIELDUINT32 = int32(6)
    CONSTSENSORMSGSMSGPOINTFIELDUINT8 = int32(2)
)

var sampleFrameBytes = []byte{0x00, 0x01, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xd0, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xfc, 0x3f, 0x01, 0x01}

func SampleFrame() []byte {
    cp := make([]byte, len(sampleFrameBytes))
    copy(cp, sampleFrameBytes)
    return cp
}

type ObservationRecord struct {
    wire []byte
    positions [4]int
    Position float64
    Velocity float64
    Effort float64
    ErrorCode uint16
}

func SampleObservation() ObservationRecord {
    return ObservationRecord{
        Position: float64(0.5),
        Velocity: float64(-0.25),
        Effort: float64(1.75),
        ErrorCode: uint16(257),
    }
}

var sampleObsReqs = [][2]int{{1, 0}, {2, 0}, {3, 0}, {4, 0}}

func DecodeObservation(data []byte) (ObservationRecord, bool) {
    var rec ObservationRecord
    var bits [4]uint64
    data = append([]byte(nil), data...)
    if !observation.ProjectBatchAt(data, 1, sampleObsReqs, bits[:], rec.positions[:]) { return rec, false }
    rec.wire = data
    rec.Position = math.Float64frombits(bits[0])
    rec.Velocity = math.Float64frombits(bits[1])
    rec.Effort = math.Float64frombits(bits[2])
    rec.ErrorCode = uint16(bits[3])
    return rec, true
}

func (rec ObservationRecord) Encode(out []byte) (int, bool) {
    wire := rec.wire
    if wire == nil { wire = sampleFrameBytes }
    if len(out) < len(wire) { return 0, false }
    copy(out, wire)
    at0 := 20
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
    { bw := math.Float64bits(rec.Velocity)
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
    at2 := 36
    if rec.wire != nil { at2 = rec.positions[2] }
    { bw := math.Float64bits(rec.Effort)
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
    at3 := 44
    if rec.wire != nil { at3 = rec.positions[3] }
    { bw := uint64(rec.ErrorCode)
      out[at3+0] = byte(bw >> 0)
      out[at3+1] = byte(bw >> 8)
    }
    if wire[1] == 0 { for a, b := at3, at3+1; a < b; a, b = a+1, b-1 { out[a], out[b] = out[b], out[a] } }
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
    ",aimdk_msgs/msg/AgentProperties,aimdk_msgs/msg/AgentPropertiesValue,aimdk_msgs/msg/AgentPropertyIdType,aimdk_msgs/msg/AudioCapture,aimdk_msgs/msg/AudioData,aimdk_msgs/msg/AudioFile,aimdk_msgs/msg/AudioInfo,aimdk_msgs/msg/AudioPlayback,aimdk_msgs/msg/AudioVadStateType,aimdk_msgs/msg/CommonRequest,aimdk_msgs/msg/CommonResponse,aimdk_msgs/msg/CommonState,aimdk_msgs/msg/CommonTaskResponse,aimdk_msgs/msg/CurrentVersion,aimdk_msgs/msg/DomainErrorState,aimdk_msgs/msg/FaceEmojiStatus,aimdk_msgs/msg/FocusRequester,aimdk_msgs/msg/FocusResponse,aimdk_msgs/msg/HRPoint,aimdk_msgs/msg/HandCommand,aimdk_msgs/msg/HandCommandArray,aimdk_msgs/msg/HandState,aimdk_msgs/msg/HandStateArray,aimdk_msgs/msg/HandTouchSensorData,aimdk_msgs/msg/HandType,aimdk_msgs/msg/JointCommand,aimdk_msgs/msg/JointCommandArray,aimdk_msgs/msg/JointState,aimdk_msgs/msg/JointStateArray,aimdk_msgs/msg/McAction,aimdk_msgs/msg/McActionCommand,aimdk_msgs/msg/McActionInfo,aimdk_msgs/msg/McActionStatus,aimdk_msgs/msg/McControlArea,aimdk_msgs/msg/McInputAction,aimdk_msgs/msg/McInputSource,aimdk_msgs/msg/McLocomotionVelocity,aimdk_msgs/msg/McPresetMotion,aimdk_msgs/msg/MessageHeader,aimdk_msgs/msg/NaviPoint,aimdk_msgs/msg/Path,aimdk_msgs/msg/PlayStateChange,aimdk_msgs/msg/PlayStateType,aimdk_msgs/msg/PlayTtsRequest,aimdk_msgs/msg/PlayTtsResponse,aimdk_msgs/msg/PmuState,aimdk_msgs/msg/ProcessedAudioOutput,aimdk_msgs/msg/QRCode,aimdk_msgs/msg/QRPoint,aimdk_msgs/msg/Region,aimdk_msgs/msg/RequestHeader,aimdk_msgs/msg/ResponseHeader,aimdk_msgs/msg/RobotResource,aimdk_msgs/msg/SlaveDevice,aimdk_msgs/msg/SystemStatus,aimdk_msgs/msg/TouchState,aimdk_msgs/msg/TtsPriorityLevel,aimdk_msgs/srv/AbandonAudioFocus_Request,aimdk_msgs/srv/AbandonAudioFocus_Response,aimdk_msgs/srv/ExecuteActionResource_Request,",
    ",aimdk_msgs/srv/ExecuteActionResource_Response,aimdk_msgs/srv/GetAllJointState_Request,aimdk_msgs/srv/GetAllJointState_Response,aimdk_msgs/srv/GetCurrentInputSource_Request,aimdk_msgs/srv/GetCurrentInputSource_Response,aimdk_msgs/srv/GetHandType_Request,aimdk_msgs/srv/GetHandType_Response,aimdk_msgs/srv/GetMcAction_Request,aimdk_msgs/srv/GetMcAction_Response,aimdk_msgs/srv/GetMicSourceRequest_Request,aimdk_msgs/srv/GetMicSourceRequest_Response,aimdk_msgs/srv/GetMute_Request,aimdk_msgs/srv/GetMute_Response,aimdk_msgs/srv/GetRobotResources_Request,aimdk_msgs/srv/GetRobotResources_Response,aimdk_msgs/srv/GetStoredMapByName_Request,aimdk_msgs/srv/GetStoredMapByName_Response,aimdk_msgs/srv/GetSystemState_Request,aimdk_msgs/srv/GetSystemState_Response,aimdk_msgs/srv/GetVolume_Request,aimdk_msgs/srv/GetVolume_Response,aimdk_msgs/srv/MigrateSystemState_Request,aimdk_msgs/srv/MigrateSystemState_Response,aimdk_msgs/srv/PlayAudioFile_Request,aimdk_msgs/srv/PlayAudioFile_Response,aimdk_msgs/srv/PlayEmoji_Request,aimdk_msgs/srv/PlayEmoji_Response,aimdk_msgs/srv/PlayTts_Request,aimdk_msgs/srv/PlayTts_Response,aimdk_msgs/srv/PlayVideoGroup_Request,aimdk_msgs/srv/PlayVideoGroup_Response,aimdk_msgs/srv/PlayVideo_Request,aimdk_msgs/srv/PlayVideo_Response,aimdk_msgs/srv/RequestAudioFocus_Request,aimdk_msgs/srv/RequestAudioFocus_Response,aimdk_msgs/srv/SetAgentPropertiesRequest_Request,aimdk_msgs/srv/SetAgentPropertiesRequest_Response,aimdk_msgs/srv/SetMcAction_Request,aimdk_msgs/srv/SetMcAction_Response,aimdk_msgs/srv/SetMcInputSource_Request,aimdk_msgs/srv/SetMcInputSource_Response,aimdk_msgs/srv/SetMcPresetMotion_Request,aimdk_msgs/srv/SetMcPresetMotion_Response,aimdk_msgs/srv/SetMicSourceRequest_Request,aimdk_msgs/srv/SetMicSourceRequest_Response,aimdk_msgs/srv/SetMute_Request,",
    ",aimdk_msgs/srv/SetMute_Response,aimdk_msgs/srv/SetPmuLed_Request,aimdk_msgs/srv/SetPmuLed_Response,aimdk_msgs/srv/SetVolume_Request,aimdk_msgs/srv/SetVolume_Response,builtin_interfaces/msg/Time,geometry_msgs/msg/Point,geometry_msgs/msg/Point32,geometry_msgs/msg/Polygon,geometry_msgs/msg/Pose,geometry_msgs/msg/Pose2D,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistWithCovariance,geometry_msgs/msg/Vector3,nav_msgs/msg/MapMetaData,nav_msgs/msg/Odometry,sensor_msgs/msg/CameraInfo,sensor_msgs/msg/CompressedImage,sensor_msgs/msg/Image,sensor_msgs/msg/Imu,sensor_msgs/msg/PointCloud2,sensor_msgs/msg/PointField,sensor_msgs/msg/RegionOfInterest,std_msgs/msg/Header,std_msgs/msg/String,",
}
var routeChunks = []string{
    ",/agent/process_audio_output,/aima/hal/imu/chest/state,/aima/hal/imu/torso/state,/aima/hal/joint/arm/command,/aima/hal/joint/arm/state,/aima/hal/joint/hand/command,/aimdk_5Fmsgs/srv/GetAllJointState,/aimdk_5Fmsgs/srv/GetCurrentInputSource,/aimdk_5Fmsgs/srv/GetHandType,/aimdk_5Fmsgs/srv/GetMcAction,/aimdk_5Fmsgs/srv/GetMute,/aima/hal/joint/arm/command,/aima/hal/joint/hand/command,/aima/hal/joint/head/command,/aima/hal/joint/leg/command,/aima/hal/joint/waist/command,",
}
var feedbackRouteChunks = []string{
    ",/agent/process_audio_output,/aima/hal/imu/chest/state,/aima/hal/imu/torso/state,/aima/hal/joint/arm/command,/aima/hal/joint/arm/state,/aima/hal/joint/hand/command,",
}
var commandRouteChunks = []string{
    ",/aimdk_5Fmsgs/srv/GetAllJointState,/aimdk_5Fmsgs/srv/GetCurrentInputSource,/aimdk_5Fmsgs/srv/GetHandType,/aimdk_5Fmsgs/srv/GetMcAction,/aimdk_5Fmsgs/srv/GetMute,/aima/hal/joint/head/command,/aima/hal/joint/leg/command,/aima/hal/joint/waist/command,",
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

const DomainDOF = 32
const DomainControlHz = 500
const (
    AIMDK_ACTION_IDLE int32 = 0
    AIMDK_ACTION_JOINT_CONTROL int32 = 1
    AIMDK_ACTION_WHOLE_BODY int32 = 2
    AIMDK_HAND_OMNI int32 = 1
    AIMDK_AUDIO_DUPLEX int32 = 2
    AIMDK_POWER_ACTIVE int32 = 1
    AIMDK_SAFETY_OK int32 = 0
    AIMDK_SAFETY_ESTOP int32 = 3
)

func wrosReadI32Le(b []byte, off int) int32 {
    u := uint32(b[off]) | (uint32(b[off+1]) << 8) | (uint32(b[off+2]) << 16) | (uint32(b[off+3]) << 24)
    return int32(u)
}
func wrosWriteI32Le(b []byte, off int, v int32) {
    u := uint32(v)
    b[off] = byte(u); b[off+1] = byte(u >> 8); b[off+2] = byte(u >> 16); b[off+3] = byte(u >> 24)
}

const AimdkLifecycleCmdMagic int32 = 1464992257
type AimdkLifecycleCmd struct {
    ActionModeCode int32
    PowerDomainIdx int32
    EnableMotionBit int32
    HeadFollowBit int32
    WatchdogMs int32
}
func SampleAimdkLifecycleCmd() AimdkLifecycleCmd {
    return AimdkLifecycleCmd{ ActionModeCode: 2, PowerDomainIdx: 1, EnableMotionBit: 1, HeadFollowBit: 1, WatchdogMs: 100 }
}
func (r AimdkLifecycleCmd) Validate() bool {
    if r.ActionModeCode < 0 || r.ActionModeCode > 8 { return false }
    if r.PowerDomainIdx < 0 || r.PowerDomainIdx > 7 { return false }
    if r.EnableMotionBit < 0 || r.EnableMotionBit > 1 { return false }
    if r.HeadFollowBit < 0 || r.HeadFollowBit > 1 { return false }
    if r.WatchdogMs < 10 || r.WatchdogMs > 5000 { return false }
    return true
}
func (r AimdkLifecycleCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, AimdkLifecycleCmdMagic)
    wrosWriteI32Le(out, 4, r.ActionModeCode)
    wrosWriteI32Le(out, 8, r.PowerDomainIdx)
    wrosWriteI32Le(out, 12, r.EnableMotionBit)
    wrosWriteI32Le(out, 16, r.HeadFollowBit)
    wrosWriteI32Le(out, 20, r.WatchdogMs)
    return 24
}
func DecodeAimdkLifecycleCmd(data []byte) (AimdkLifecycleCmd, bool) {
    var r AimdkLifecycleCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != AimdkLifecycleCmdMagic { return r, false }
    r.ActionModeCode = wrosReadI32Le(data, 4)
    r.PowerDomainIdx = wrosReadI32Le(data, 8)
    r.EnableMotionBit = wrosReadI32Le(data, 12)
    r.HeadFollowBit = wrosReadI32Le(data, 16)
    r.WatchdogMs = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const AimdkWholeBodyJointCmdMagic int32 = 1464992258
type AimdkWholeBodyJointCmd struct {
    LimbGroupIdx int32
    JointSlotIdx int32
    PosTargetMrad int32
    VelLimitMradS int32
    EffortLimitMnm int32
}
func SampleAimdkWholeBodyJointCmd() AimdkWholeBodyJointCmd {
    return AimdkWholeBodyJointCmd{ LimbGroupIdx: 1, JointSlotIdx: 6, PosTargetMrad: 520, VelLimitMradS: 1200, EffortLimitMnm: 22000 }
}
func (r AimdkWholeBodyJointCmd) Validate() bool {
    if r.LimbGroupIdx < 0 || r.LimbGroupIdx > 5 { return false }
    if r.JointSlotIdx < 0 || r.JointSlotIdx > 31 { return false }
    if r.PosTargetMrad < -3142 || r.PosTargetMrad > 3142 { return false }
    if r.VelLimitMradS < -6000 || r.VelLimitMradS > 6000 { return false }
    if r.EffortLimitMnm < -150000 || r.EffortLimitMnm > 150000 { return false }
    return true
}
func (r AimdkWholeBodyJointCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, AimdkWholeBodyJointCmdMagic)
    wrosWriteI32Le(out, 4, r.LimbGroupIdx)
    wrosWriteI32Le(out, 8, r.JointSlotIdx)
    wrosWriteI32Le(out, 12, r.PosTargetMrad)
    wrosWriteI32Le(out, 16, r.VelLimitMradS)
    wrosWriteI32Le(out, 20, r.EffortLimitMnm)
    return 24
}
func DecodeAimdkWholeBodyJointCmd(data []byte) (AimdkWholeBodyJointCmd, bool) {
    var r AimdkWholeBodyJointCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != AimdkWholeBodyJointCmdMagic { return r, false }
    r.LimbGroupIdx = wrosReadI32Le(data, 4)
    r.JointSlotIdx = wrosReadI32Le(data, 8)
    r.PosTargetMrad = wrosReadI32Le(data, 12)
    r.VelLimitMradS = wrosReadI32Le(data, 16)
    r.EffortLimitMnm = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const AimdkDexHandCmdMagic int32 = 1464992259
type AimdkDexHandCmd struct {
    HandSideCode int32
    FingerMask int32
    ClosurePermille int32
    SpeedPermille int32
    TactileCapMn int32
}
func SampleAimdkDexHandCmd() AimdkDexHandCmd {
    return AimdkDexHandCmd{ HandSideCode: 1, FingerMask: 31, ClosurePermille: 680, SpeedPermille: 450, TactileCapMn: 8000 }
}
func (r AimdkDexHandCmd) Validate() bool {
    if r.HandSideCode < 0 || r.HandSideCode > 1 { return false }
    if r.FingerMask < 0 || r.FingerMask > 31 { return false }
    if r.ClosurePermille < 0 || r.ClosurePermille > 1000 { return false }
    if r.SpeedPermille < 1 || r.SpeedPermille > 1000 { return false }
    if r.TactileCapMn < 100 || r.TactileCapMn > 25000 { return false }
    return true
}
func (r AimdkDexHandCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, AimdkDexHandCmdMagic)
    wrosWriteI32Le(out, 4, r.HandSideCode)
    wrosWriteI32Le(out, 8, r.FingerMask)
    wrosWriteI32Le(out, 12, r.ClosurePermille)
    wrosWriteI32Le(out, 16, r.SpeedPermille)
    wrosWriteI32Le(out, 20, r.TactileCapMn)
    return 24
}
func DecodeAimdkDexHandCmd(data []byte) (AimdkDexHandCmd, bool) {
    var r AimdkDexHandCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != AimdkDexHandCmdMagic { return r, false }
    r.HandSideCode = wrosReadI32Le(data, 4)
    r.FingerMask = wrosReadI32Le(data, 8)
    r.ClosurePermille = wrosReadI32Le(data, 12)
    r.SpeedPermille = wrosReadI32Le(data, 16)
    r.TactileCapMn = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const AimdkSystemTelemetryMagic int32 = 1464992260
type AimdkSystemTelemetry struct {
    SystemStateCode int32
    ActiveDofCnt int32
    PackVoltageMv int32
    JointPosMrad int32
    SafetyFaultMask int32
}
func SampleAimdkSystemTelemetry() AimdkSystemTelemetry {
    return AimdkSystemTelemetry{ SystemStateCode: 2, ActiveDofCnt: 32, PackVoltageMv: 48200, JointPosMrad: 515, SafetyFaultMask: 0 }
}
func (r AimdkSystemTelemetry) Validate() bool {
    if r.SystemStateCode < 0 || r.SystemStateCode > 8 { return false }
    if r.ActiveDofCnt < 1 || r.ActiveDofCnt > 32 { return false }
    if r.PackVoltageMv < 36000 || r.PackVoltageMv > 58800 { return false }
    if r.JointPosMrad < -3142 || r.JointPosMrad > 3142 { return false }
    if r.SafetyFaultMask < 0 || r.SafetyFaultMask > 255 { return false }
    return true
}
func (r AimdkSystemTelemetry) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, AimdkSystemTelemetryMagic)
    wrosWriteI32Le(out, 4, r.SystemStateCode)
    wrosWriteI32Le(out, 8, r.ActiveDofCnt)
    wrosWriteI32Le(out, 12, r.PackVoltageMv)
    wrosWriteI32Le(out, 16, r.JointPosMrad)
    wrosWriteI32Le(out, 20, r.SafetyFaultMask)
    return 24
}
func DecodeAimdkSystemTelemetry(data []byte) (AimdkSystemTelemetry, bool) {
    var r AimdkSystemTelemetry
    if len(data) != 24 || wrosReadI32Le(data, 0) != AimdkSystemTelemetryMagic { return r, false }
    r.SystemStateCode = wrosReadI32Le(data, 4)
    r.ActiveDofCnt = wrosReadI32Le(data, 8)
    r.PackVoltageMv = wrosReadI32Le(data, 12)
    r.JointPosMrad = wrosReadI32Le(data, 16)
    r.SafetyFaultMask = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

type AimdkLifecycleClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewAimdkLifecycleClient(c RobotClient) *AimdkLifecycleClient {
    return &AimdkLifecycleClient{Client: c, NextSeq: 1}
}
func (s *AimdkLifecycleClient) TransitionMcAction(cmd AimdkLifecycleCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type AimdkWholeBodyMotionClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewAimdkWholeBodyMotionClient(c RobotClient) *AimdkWholeBodyMotionClient {
    return &AimdkWholeBodyMotionClient{Client: c, NextSeq: 1}
}
func (s *AimdkWholeBodyMotionClient) PublishWholeBodyJoints(cmd AimdkWholeBodyJointCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type AimdkDexHandEffectorClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewAimdkDexHandEffectorClient(c RobotClient) *AimdkDexHandEffectorClient {
    return &AimdkDexHandEffectorClient{Client: c, NextSeq: 1}
}
func (s *AimdkDexHandEffectorClient) SetDexHandGrasp(cmd AimdkDexHandCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type AimdkSystemTelemetryClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewAimdkSystemTelemetryClient(c RobotClient) *AimdkSystemTelemetryClient {
    return &AimdkSystemTelemetryClient{Client: c, NextSeq: 1}
}
func (s *AimdkSystemTelemetryClient) DecodeSystemTelemetry(cmd AimdkSystemTelemetry, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitFeedbackSeq(seq, wire[:], dst)
}

var nativeMethodChunks = []string{
    ",AimdkClient::GetMcAction,AimdkClient::SetMcAction,AimdkClient::SetMcPreset,AimdkClient::SetMcInputSource,AimdkClient::GetJointState,AimdkClient::SendJointCommand,AimdkClient::SetHandCommand,AimdkClient::GetHandState,AimdkClient::SetWaistMove,AimdkClient::SetLocomotionVel,AimdkClient::GetImuChest,AimdkClient::GetImuTorso,AimdkClient::GetBatteryState,AimdkClient::TriggerEmergencyStop,AimdkClient::SetHeadGaze,AimdkClient::PlayAudioSegment,AimdkClient::GetTouchSensor,AimdkClient::ClearFault,",
}
var nativeGroupChunks = []string{
    ",aimdk_msgs,aimdk_mc,aimdk_hand,aimdk_hal,",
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
    MujocoJoint             = "left_hip_pitch_joint"
    MujocoActuator          = "motor_left_hip_pitch_joint"
    MujocoActuation         = "actuator"
    MujocoNq                = 38
    MujocoNv                = 37
    MujocoNu                = 31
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
