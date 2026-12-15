//go:build wasm

package robot

import (
    "math"
    "strings"
    "unsafe"
    "github.com/UlteSoft/uwvm2-ros-sdk-v2/fourier/observation"
)

const (
    ExtensionModule  = "uwvm_ros_v2.platform_extension.fourier.v1"
    DefaultVersion   = uint32(262401)
    DefaultProfileID = uint32(2370013281)
    HasProfile       = true
    HasRT            = false
    BigEndianCDRFlag = uint64(1) << 32
    RMWBufferFlag    = uint64(1) << 33
    ProfileCount          = 107
    WireTypeCount         = 45
    OfficialRecordCount   = 45
    OfficialConstantCount = 13
    RouteCount            = 7172
    RouteSampleCount      = 16
    FeedbackRouteCount    = 229
    CommandRouteCount     = 6943
    RtOpCount             = 0
    NativeMethodCount     = 16
    PROFILEAURORACLIENT011 = uint32(2892376631)
    PROFILEAURORACLIENT018 = uint32(2741378060)
    PROFILEAURORA130 = uint32(2011830247)
    PROFILEAURORA130MAIN = uint32(2376261751)
    PROFILEAURORA406 = uint32(3978289731)
    PROFILEAURORA406INTEGRATION = uint32(4240708892)
    PROFILEAURORA410 = uint32(2353235662)
    PROFILEAURORA411 = uint32(2370013281)
    PROFILEAURORA411PREMERGE = uint32(3803469215)
    PROFILEDEXHAND022 = uint32(2943553531)
    PROFILEDEXHAND024 = uint32(3044219245)
    PROFILEDHX002 = uint32(1420821209)
    PROFILEDYNALINKGR1000 = uint32(1436029982)
    PROFILEDYNALINKGR2000 = uint32(1218649427)
    PROFILEDYNALINKM4000 = uint32(1017925311)
    PROFILEDYNALINKN1400 = uint32(3786196247)
    PROFILEFSACPP2002 = uint32(1514622335)
    PROFILEFSACPP30015 = uint32(411255628)
    PROFILEFSA011 = uint32(578879137)
    PROFILEFSA024 = uint32(3668693491)
    PROFILEFSA026 = uint32(3702248729)
    PROFILEFSA027 = uint32(3685471110)
    PROFILEFSA028 = uint32(3870024919)
    PROFILEFSA029 = uint32(3853247300)
    PROFILEFSA031 = uint32(4174293867)
    PROFILEFSA0310 = uint32(139968577)
    PROFILEFSA0311 = uint32(123190958)
    PROFILEFSA0312 = uint32(106413339)
    PROFILEFSA0313 = uint32(89635720)
    PROFILEFSA0314 = uint32(207079053)
    PROFILEFSA0315 = uint32(190301434)
    PROFILEFSA0316 = uint32(173523815)
    PROFILEFSA0317 = uint32(156746196)
    PROFILEFSA032 = uint32(4191071486)
    PROFILEFSA033 = uint32(4207849105)
    PROFILEFSA036 = uint32(4258181962)
    PROFILEFSA037 = uint32(4274959581)
    PROFILEFSA038 = uint32(4023295296)
    PROFILEFSA039 = uint32(4040072915)
    PROFILEGRXCLIENT010 = uint32(2637727115)
    PROFILEGRXCLIENT011 = uint32(2620949496)
    PROFILEGRXCLIENT011RC3 = uint32(3537502543)
    PROFILEGRXCLIENT011RC6 = uint32(3453614448)
    PROFILEGRXCLIENT012 = uint32(2671282353)
    PROFILEGRXCLIENT013 = uint32(2654504734)
    PROFILEGRXCLIENT014 = uint32(2704837591)
    PROFILEGRXCLIENT015 = uint32(2688059972)
    PROFILEGRXCLIENT020DEVEL = uint32(2570195493)
    PROFILEGRXCLIENT020MAIN = uint32(4250951320)
    PROFILEGRXCLIENT020A1 = uint32(2055065136)
    PROFILEGRXCLIENT020A3 = uint32(2088620374)
    PROFILEGRXCLIENT020A4 = uint32(2138953231)
    PROFILEGRXCLIENT020A5 = uint32(2122175612)
    PROFILEGRXCLIENT020A6 = uint32(2172508469)
    PROFILEGRXCLIENT020A7 = uint32(2155730850)
    PROFILEGRXCLIENT020A8 = uint32(2206063707)
    PROFILEGRXDDS010B0 = uint32(89502285)
    PROFILEGRXDDS012B0 = uint32(3666791687)
    PROFILEGRXDDS013B0 = uint32(3818782136)
    PROFILEGRXDDS014B0 = uint32(1216222561)
    PROFILEGRXDDS015B0 = uint32(3795812666)
    PROFILEGRXDDS016B0 = uint32(2645976731)
    PROFILEGRXDDS017B0 = uint32(660877708)
    PROFILEGRXDDS018B0 = uint32(2353285429)
    PROFILEGRXDDS019B0 = uint32(627565646)
    PROFILEGRXDDS021A0 = uint32(2549930728)
    PROFILEGRXDDS022A0 = uint32(1206630649)
    PROFILEGRXDDS023A0 = uint32(986543986)
    PROFILEGRXDDS023B0 = uint32(885731177)
    PROFILEGRXDDS024A0 = uint32(1643297115)
    PROFILEGRXDDS024B0 = uint32(3488290752)
    PROFILEGRXDDS025DEV1 = uint32(3026990059)
    PROFILEGRXDDS025B0 = uint32(1178422479)
    PROFILEGRXDDS026DEV1 = uint32(3331445604)
    PROFILEGRXDDS026DEV2 = uint32(3381778461)
    PROFILEGRXDDS026B0 = uint32(2328258414)
    PROFILEGRXDDS027A0 = uint32(2007358942)
    PROFILEGRXDDS027B0 = uint32(1906546133)
    PROFILEGRXDDS028DEV1 = uint32(962966290)
    PROFILEGRXDDS028A0 = uint32(2622535367)
    PROFILEGRXDDS028B0 = uint32(172561708)
    PROFILEGRXDEPLOY000 = uint32(1209231448)
    PROFILENOETIC000 = uint32(2478883527)
    PROFILENOETIC000FEATURESTAND = uint32(3090560993)
    PROFILEROCS113 = uint32(2261680913)
    PROFILEROCS114 = uint32(2278458532)
    PROFILEROCS120 = uint32(341653109)
    PROFILEROCS121 = uint32(324875490)
    PROFILEROCS122 = uint32(308097871)
    PROFILEROCS123 = uint32(291320252)
    PROFILEROCS124 = uint32(274542633)
    PROFILEROCS126 = uint32(240987395)
    PROFILEROCS127 = uint32(224209776)
    PROFILEROCS128 = uint32(475874061)
    PROFILEROCS130 = uint32(2910900622)
    PROFILEROCS131 = uint32(2927678241)
    PROFILEROCS1310 = uint32(3318498243)
    PROFILEROCS1311 = uint32(3301720624)
    PROFILEROCS132 = uint32(2877345384)
    PROFILEROCS133 = uint32(2894123003)
    PROFILEROCS134 = uint32(2978011098)
    PROFILEROCS135 = uint32(2994788717)
    PROFILEROCS136 = uint32(2944455860)
    PROFILEROCS137 = uint32(2961233479)
    PROFILEROCS138 = uint32(2776679670)
    PROFILEROCS139 = uint32(2793457289)
    PROFILEWEBOTS001 = uint32(2437704512)
    WIRETYPEFOURIERAURORAMSGMOTIONSTATERESULT = uint32(55612778)
    WIRETYPEFOURIERAURORAMSGMOTIONCOMMAND = uint32(266683178)
    WIRETYPEFOURIERAURORAMSGLEASERESULT = uint32(291363906)
    WIRETYPEFOURIERAURORAMSGERRORCODESRESULT = uint32(330320585)
    WIRETYPEFOURIERAURORAMSGERRORCODEENTRY = uint32(365132990)
    WIRETYPEFOURIERAURORAMSGCONTROLGROUPCOMMANDRESULT = uint32(439292324)
    WIRETYPEFOURIERAURORAMSGENDPOINTMATCHSTATUS = uint32(533032029)
    WIRETYPEFOURIERAURORAMSGSUBCONTROLLERCOMMANDRESULT = uint32(576723152)
    WIRETYPEFOURIERAURORAMSGMESSAGEHEADER = uint32(769455799)
    WIRETYPEFOURIERBRIDGEMSGRESULT = uint32(869664793)
    WIRETYPEFOURIERAURORAMSGCONTROLGROUPSTATERESULT = uint32(995209720)
    WIRETYPEFOURIERAURORAMSGCONTACTDATA = uint32(1180376929)
    WIRETYPEFOURIERAURORAMSGERRORCODES = uint32(1188020143)
    WIRETYPEFOURIERAURORAMSGCARTESIANSTATEENTRY = uint32(1201726192)
    WIRETYPEFOURIERAURORAMSGESTIMATORDATA = uint32(1260248895)
    WIRETYPEFOURIERAURORAMSGMOTORCONFIGURATIONSTATE = uint32(1520577427)
    WIRETYPEFOURIERAURORAMSGCONTROLGROUPCOMMAND = uint32(1602578552)
    WIRETYPEFOURIERAURORAMSGCONTROLGROUPSTATE = uint32(1616528380)
    WIRETYPEFOURIERAURORAMSGROBOTINFO = uint32(1764886989)
    WIRETYPEFOURIERAURORAMSGCONTROLLERPARAM = uint32(1799113704)
    WIRETYPEFOURIERAURORAMSGBASEDATARESULT = uint32(1983510070)
    WIRETYPEFOURIERAURORAMSGCONTROLGROUPSTATEENTRY = uint32(2112844464)
    WIRETYPEFOURIERAURORAMSGSTATEINFO = uint32(2245434116)
    WIRETYPEFOURIERAURORAMSGMOTIONSTATE = uint32(2283311854)
    WIRETYPEFOURIERAURORAMSGMOTORCONFIGURATIONGROUPSTATE = uint32(2375212114)
    WIRETYPEFOURIERAURORAMSGCARTESIANCOMMAND = uint32(2486149816)
    WIRETYPEFOURIERAURORAMSGAURORASTATE = uint32(2565791024)
    WIRETYPEFOURIERAURORAMSGMOTORCONFIGURATIONCOMMANDRESULT = uint32(2728161305)
    WIRETYPEFOURIERAURORAMSGOPERATIONRESULT = uint32(2734410941)
    WIRETYPEFOURIERAURORAMSGMOTORCONFIGURATIONCOMMAND = uint32(2788916863)
    WIRETYPEFOURIERAURORAMSGAURORASTATERESULT = uint32(2954359500)
    WIRETYPEFOURIERAURORAMSGSUBCONTROLLERCOMMAND = uint32(3088926404)
    WIRETYPEFOURIERAURORAMSGESTIMATORDATARESULT = uint32(3236017369)
    WIRETYPEFOURIERAURORAMSGGROUPOVERRIDEPARAM = uint32(3236428031)
    WIRETYPEFOURIERAURORAMSGENDPOINTSTATUS = uint32(3326552388)
    WIRETYPEFOURIERAURORAMSGMOTIONCOMMANDRESULT = uint32(3355762774)
    WIRETYPEFOURIERAURORAMSGCONNECTIONOPTIONS = uint32(3577675531)
    WIRETYPEFOURIERAURORAMSGLEASEOPTION = uint32(3627151910)
    WIRETYPEFOURIERAURORAMSGAUTHORITYRESOURCESTATUS = uint32(4017605162)
    WIRETYPEFOURIERAURORAMSGMOTORCONFIGURATIONSTATERESULT = uint32(4069950077)
    WIRETYPEFOURIERAURORAMSGCONTACTDATARESULT = uint32(4158059459)
    WIRETYPEFOURIERAURORAMSGJOINTCOMMAND = uint32(4186617398)
    WIRETYPEFOURIERAURORAMSGMOTORCONFIGURATIONGROUPCOMMAND = uint32(4189478350)
    WIRETYPEFOURIERAURORAMSGBASEDATA = uint32(4255332106)
    WIRETYPEFOURIERBRIDGEMSGARGUMENTS = uint32(4294830324)
    CONSTFOURIERFSMSTATEPASSIVE = int32(0)
    CONSTFOURIERFSMSTATEPDSTAND = int32(1)
    CONSTFOURIERFSMSTATEWALK = int32(2)
    CONSTFOURIERFSMSTATERLLOCOMOTION = int32(10)
    CONSTFOURIERUPPERBODYMODEIDLE = int32(0)
    CONSTFOURIERUPPERBODYMODEACTUATED = int32(1)
    CONSTFOURIERHANDSIDELEFT = int32(0)
    CONSTFOURIERHANDSIDERIGHT = int32(1)
    CONSTFOURIERCONTROLMODETORQUE = int32(0)
    CONSTFOURIERCONTROLMODEVELOCITY = int32(1)
    CONSTFOURIERCONTROLMODEPOSITION = int32(2)
    CONSTFOURIERCONTROLMODEPDIMPEDANCE = int32(3)
    CONSTFOURIERAURORASTATUSOK = int32(0)
)

var sampleFrameBytes = []byte{0x4a, 0xbe, 0xc5, 0x2f, 0x17, 0xed, 0xd1, 0x1f, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xc0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xd0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xe8, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00}

func SampleFrame() []byte {
    cp := make([]byte, len(sampleFrameBytes))
    copy(cp, sampleFrameBytes)
    return cp
}

type ObservationRecord struct {
    wire []byte
    positions [5]int
    Timestamp int64
    Q float64
    QDot float64
    LfTouch float64
    RfTouch float64
}

func SampleObservation() ObservationRecord {
    return ObservationRecord{
        Timestamp: int64(4294967302),
        Q: float64(-0.125),
        QDot: float64(0.5),
        LfTouch: float64(0.25),
        RfTouch: float64(0.75),
    }
}

var sampleObsReqs = [][2]int{{0, 0}, {2, 1}, {3, 1}, {7, 0}, {8, 0}}

func DecodeObservation(data []byte) (ObservationRecord, bool) {
    var rec ObservationRecord
    var bits [5]uint64
    data = append([]byte(nil), data...)
    if !observation.ProjectBatchAt(data, 2, sampleObsReqs, bits[:], rec.positions[:]) { return rec, false }
    rec.wire = data
    rec.Timestamp = int64(bits[0])
    rec.Q = math.Float64frombits(bits[1])
    rec.QDot = math.Float64frombits(bits[2])
    rec.LfTouch = math.Float64frombits(bits[3])
    rec.RfTouch = math.Float64frombits(bits[4])
    return rec, true
}

func (rec ObservationRecord) Encode(out []byte) (int, bool) {
    wire := rec.wire
    if wire == nil { wire = sampleFrameBytes }
    if len(out) < len(wire) { return 0, false }
    copy(out, wire)
    at0 := 8
    if rec.wire != nil { at0 = rec.positions[0] }
    { bw := uint64(rec.Timestamp)
      out[at0+0] = byte(bw >> 56)
      out[at0+1] = byte(bw >> 48)
      out[at0+2] = byte(bw >> 40)
      out[at0+3] = byte(bw >> 32)
      out[at0+4] = byte(bw >> 24)
      out[at0+5] = byte(bw >> 16)
      out[at0+6] = byte(bw >> 8)
      out[at0+7] = byte(bw >> 0)
    }
    at1 := 28
    if rec.wire != nil { at1 = rec.positions[1] }
    { bw := math.Float64bits(rec.Q)
      out[at1+0] = byte(bw >> 56)
      out[at1+1] = byte(bw >> 48)
      out[at1+2] = byte(bw >> 40)
      out[at1+3] = byte(bw >> 32)
      out[at1+4] = byte(bw >> 24)
      out[at1+5] = byte(bw >> 16)
      out[at1+6] = byte(bw >> 8)
      out[at1+7] = byte(bw >> 0)
    }
    at2 := 44
    if rec.wire != nil { at2 = rec.positions[2] }
    { bw := math.Float64bits(rec.QDot)
      out[at2+0] = byte(bw >> 56)
      out[at2+1] = byte(bw >> 48)
      out[at2+2] = byte(bw >> 40)
      out[at2+3] = byte(bw >> 32)
      out[at2+4] = byte(bw >> 24)
      out[at2+5] = byte(bw >> 16)
      out[at2+6] = byte(bw >> 8)
      out[at2+7] = byte(bw >> 0)
    }
    at3 := 132
    if rec.wire != nil { at3 = rec.positions[3] }
    { bw := math.Float64bits(rec.LfTouch)
      out[at3+0] = byte(bw >> 56)
      out[at3+1] = byte(bw >> 48)
      out[at3+2] = byte(bw >> 40)
      out[at3+3] = byte(bw >> 32)
      out[at3+4] = byte(bw >> 24)
      out[at3+5] = byte(bw >> 16)
      out[at3+6] = byte(bw >> 8)
      out[at3+7] = byte(bw >> 0)
    }
    at4 := 140
    if rec.wire != nil { at4 = rec.positions[4] }
    { bw := math.Float64bits(rec.RfTouch)
      out[at4+0] = byte(bw >> 56)
      out[at4+1] = byte(bw >> 48)
      out[at4+2] = byte(bw >> 40)
      out[at4+3] = byte(bw >> 32)
      out[at4+4] = byte(bw >> 24)
      out[at4+5] = byte(bw >> 16)
      out[at4+6] = byte(bw >> 8)
      out[at4+7] = byte(bw >> 0)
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
    ",fourier_aurora/msg/AuroraState,fourier_aurora/msg/AuroraState_Result,fourier_aurora/msg/AuthorityResourceStatus,fourier_aurora/msg/BaseData,fourier_aurora/msg/BaseData_Result,fourier_aurora/msg/CartesianCommand,fourier_aurora/msg/CartesianStateEntry,fourier_aurora/msg/ConnectionOptions,fourier_aurora/msg/ContactData,fourier_aurora/msg/ContactData_Result,fourier_aurora/msg/ControlGroupCommand,fourier_aurora/msg/ControlGroupCommand_Result,fourier_aurora/msg/ControlGroupState,fourier_aurora/msg/ControlGroupStateEntry,fourier_aurora/msg/ControlGroupState_Result,fourier_aurora/msg/ControllerParam,fourier_aurora/msg/EndpointMatchStatus,fourier_aurora/msg/EndpointStatus,fourier_aurora/msg/ErrorCodeEntry,fourier_aurora/msg/ErrorCodes,fourier_aurora/msg/ErrorCodes_Result,fourier_aurora/msg/EstimatorData,fourier_aurora/msg/EstimatorData_Result,fourier_aurora/msg/GroupOverrideParam,fourier_aurora/msg/JointCommand,fourier_aurora/msg/LeaseOption,fourier_aurora/msg/LeaseResult,fourier_aurora/msg/MessageHeader,fourier_aurora/msg/MotionCommand,fourier_aurora/msg/MotionCommand_Result,fourier_aurora/msg/MotionState,fourier_aurora/msg/MotionState_Result,fourier_aurora/msg/MotorConfigurationCommand,fourier_aurora/msg/MotorConfigurationCommand_Result,fourier_aurora/msg/MotorConfigurationGroupCommand,fourier_aurora/msg/MotorConfigurationGroupState,fourier_aurora/msg/MotorConfigurationState,fourier_aurora/msg/MotorConfigurationState_Result,fourier_aurora/msg/OperationResult,fourier_aurora/msg/RobotInfo,fourier_aurora/msg/StateInfo,fourier_aurora/msg/SubControllerCommand,fourier_aurora/msg/SubControllerCommand_Result,fourier_bridge/msg/Arguments,fourier_bridge/msg/Result,",
}
var routeChunks = []string{
    ",/aurora_state,/base_data_pub,/contact_data_pub,/dds/aurora_state,/dds/base_data_pub,/dds/contact_data_pub,/fourier_aurora_client/AuroraClient/get_base_data,/fourier_aurora_client/AuroraClient/get_cartesian_state,/fourier_aurora_client/AuroraClient/get_contact_data,/fourier_aurora_client/AuroraClient/get_fsm_state,/fourier_aurora_client/AuroraClient/get_group_state,/fourier_aurora_client/AuroraClient/close,/fourier_aurora_client/AuroraClient/set_fsm_state,/fourier_aurora_client/AuroraClient/set_joint_positions,/fourier_aurora_client/AuroraClient/set_motor_cfg,/fourier_aurora_client/AuroraClient/set_stand_pose,",
}
var feedbackRouteChunks = []string{
    ",/aurora_state,/base_data_pub,/contact_data_pub,/dds/aurora_state,/dds/base_data_pub,/dds/contact_data_pub,",
}
var commandRouteChunks = []string{
    ",/fourier_aurora_client/AuroraClient/get_base_data,/fourier_aurora_client/AuroraClient/get_cartesian_state,/fourier_aurora_client/AuroraClient/get_contact_data,/fourier_aurora_client/AuroraClient/get_fsm_state,/fourier_aurora_client/AuroraClient/get_group_state,/fourier_aurora_client/AuroraClient/close,/fourier_aurora_client/AuroraClient/set_fsm_state,/fourier_aurora_client/AuroraClient/set_joint_positions,/fourier_aurora_client/AuroraClient/set_motor_cfg,/fourier_aurora_client/AuroraClient/set_stand_pose,",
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
    FOURIER_FSM_PASSIVE int32 = 0
    FOURIER_FSM_STAND_UP int32 = 1
    FOURIER_FSM_WALK int32 = 2
    FOURIER_FSM_RL_CONTROL int32 = 10
    FOURIER_PD_LOW_LEVEL int32 = 1
    FOURIER_HAND_LEFT int32 = 0
    FOURIER_HAND_RIGHT int32 = 1
    FOURIER_UPPER_ACTIVE int32 = 1
)

func wrosReadI32Le(b []byte, off int) int32 {
    u := uint32(b[off]) | (uint32(b[off+1]) << 8) | (uint32(b[off+2]) << 16) | (uint32(b[off+3]) << 24)
    return int32(u)
}
func wrosWriteI32Le(b []byte, off int, v int32) {
    u := uint32(v)
    b[off] = byte(u); b[off+1] = byte(u >> 8); b[off+2] = byte(u >> 16); b[off+3] = byte(u >> 24)
}

const FourierFsmStateCmdMagic int32 = 1464995073
type FourierFsmStateCmd struct {
    FsmStateCode int32
    UpperModeCode int32
    VxCmdMmS int32
    VyawMradS int32
    SafetyStandBit int32
}
func SampleFourierFsmStateCmd() FourierFsmStateCmd {
    return FourierFsmStateCmd{ FsmStateCode: 2, UpperModeCode: 1, VxCmdMmS: 500, VyawMradS: 0, SafetyStandBit: 1 }
}
func (r FourierFsmStateCmd) Validate() bool {
    if r.FsmStateCode < 0 || r.FsmStateCode > 12 { return false }
    if r.UpperModeCode < 0 || r.UpperModeCode > 4 { return false }
    if r.VxCmdMmS < -1500 || r.VxCmdMmS > 2000 { return false }
    if r.VyawMradS < -1500 || r.VyawMradS > 1500 { return false }
    if r.SafetyStandBit < 0 || r.SafetyStandBit > 1 { return false }
    return true
}
func (r FourierFsmStateCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, FourierFsmStateCmdMagic)
    wrosWriteI32Le(out, 4, r.FsmStateCode)
    wrosWriteI32Le(out, 8, r.UpperModeCode)
    wrosWriteI32Le(out, 12, r.VxCmdMmS)
    wrosWriteI32Le(out, 16, r.VyawMradS)
    wrosWriteI32Le(out, 20, r.SafetyStandBit)
    return 24
}
func DecodeFourierFsmStateCmd(data []byte) (FourierFsmStateCmd, bool) {
    var r FourierFsmStateCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != FourierFsmStateCmdMagic { return r, false }
    r.FsmStateCode = wrosReadI32Le(data, 4)
    r.UpperModeCode = wrosReadI32Le(data, 8)
    r.VxCmdMmS = wrosReadI32Le(data, 12)
    r.VyawMradS = wrosReadI32Le(data, 16)
    r.SafetyStandBit = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const FourierWholeBodyPdCmdMagic int32 = 1464995074
type FourierWholeBodyPdCmd struct {
    BodySegmentCode int32
    JointIndex int32
    QDesMrad int32
    DqDesMradS int32
    KpGainMilli int32
}
func SampleFourierWholeBodyPdCmd() FourierWholeBodyPdCmd {
    return FourierWholeBodyPdCmd{ BodySegmentCode: 0, JointIndex: 5, QDesMrad: 250, DqDesMradS: 400, KpGainMilli: 120000 }
}
func (r FourierWholeBodyPdCmd) Validate() bool {
    if r.BodySegmentCode < 0 || r.BodySegmentCode > 4 { return false }
    if r.JointIndex < 0 || r.JointIndex > 31 { return false }
    if r.QDesMrad < -3142 || r.QDesMrad > 3142 { return false }
    if r.DqDesMradS < -8000 || r.DqDesMradS > 8000 { return false }
    if r.KpGainMilli < 0 || r.KpGainMilli > 600000 { return false }
    return true
}
func (r FourierWholeBodyPdCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, FourierWholeBodyPdCmdMagic)
    wrosWriteI32Le(out, 4, r.BodySegmentCode)
    wrosWriteI32Le(out, 8, r.JointIndex)
    wrosWriteI32Le(out, 12, r.QDesMrad)
    wrosWriteI32Le(out, 16, r.DqDesMradS)
    wrosWriteI32Le(out, 20, r.KpGainMilli)
    return 24
}
func DecodeFourierWholeBodyPdCmd(data []byte) (FourierWholeBodyPdCmd, bool) {
    var r FourierWholeBodyPdCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != FourierWholeBodyPdCmdMagic { return r, false }
    r.BodySegmentCode = wrosReadI32Le(data, 4)
    r.JointIndex = wrosReadI32Le(data, 8)
    r.QDesMrad = wrosReadI32Le(data, 12)
    r.DqDesMradS = wrosReadI32Le(data, 16)
    r.KpGainMilli = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const FourierDexHandCmdMagic int32 = 1464995075
type FourierDexHandCmd struct {
    HandSideCode int32
    FingerIdx int32
    AnglePermille int32
    ForceCapMn int32
    SpeedPermille int32
}
func SampleFourierDexHandCmd() FourierDexHandCmd {
    return FourierDexHandCmd{ HandSideCode: 1, FingerIdx: 0, AnglePermille: 650, ForceCapMn: 6000, SpeedPermille: 500 }
}
func (r FourierDexHandCmd) Validate() bool {
    if r.HandSideCode < 0 || r.HandSideCode > 1 { return false }
    if r.FingerIdx < 0 || r.FingerIdx > 5 { return false }
    if r.AnglePermille < 0 || r.AnglePermille > 1000 { return false }
    if r.ForceCapMn < 200 || r.ForceCapMn > 20000 { return false }
    if r.SpeedPermille < 10 || r.SpeedPermille > 1000 { return false }
    return true
}
func (r FourierDexHandCmd) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, FourierDexHandCmdMagic)
    wrosWriteI32Le(out, 4, r.HandSideCode)
    wrosWriteI32Le(out, 8, r.FingerIdx)
    wrosWriteI32Le(out, 12, r.AnglePermille)
    wrosWriteI32Le(out, 16, r.ForceCapMn)
    wrosWriteI32Le(out, 20, r.SpeedPermille)
    return 24
}
func DecodeFourierDexHandCmd(data []byte) (FourierDexHandCmd, bool) {
    var r FourierDexHandCmd
    if len(data) != 24 || wrosReadI32Le(data, 0) != FourierDexHandCmdMagic { return r, false }
    r.HandSideCode = wrosReadI32Le(data, 4)
    r.FingerIdx = wrosReadI32Le(data, 8)
    r.AnglePermille = wrosReadI32Le(data, 12)
    r.ForceCapMn = wrosReadI32Le(data, 16)
    r.SpeedPermille = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

const FourierAuroraTelemetryMagic int32 = 1464995076
type FourierAuroraTelemetry struct {
    FsmStateCode int32
    BaseVxMmS int32
    JointQMrad int32
    ImuPitchMrad int32
    BattSocPct int32
}
func SampleFourierAuroraTelemetry() FourierAuroraTelemetry {
    return FourierAuroraTelemetry{ FsmStateCode: 2, BaseVxMmS: 495, JointQMrad: 248, ImuPitchMrad: 15, BattSocPct: 91 }
}
func (r FourierAuroraTelemetry) Validate() bool {
    if r.FsmStateCode < 0 || r.FsmStateCode > 12 { return false }
    if r.BaseVxMmS < -2000 || r.BaseVxMmS > 2500 { return false }
    if r.JointQMrad < -3142 || r.JointQMrad > 3142 { return false }
    if r.ImuPitchMrad < -1570 || r.ImuPitchMrad > 1570 { return false }
    if r.BattSocPct < 0 || r.BattSocPct > 100 { return false }
    return true
}
func (r FourierAuroraTelemetry) Encode(out []byte) int {
    if len(out) < 24 || !r.Validate() { return 0 }
    wrosWriteI32Le(out, 0, FourierAuroraTelemetryMagic)
    wrosWriteI32Le(out, 4, r.FsmStateCode)
    wrosWriteI32Le(out, 8, r.BaseVxMmS)
    wrosWriteI32Le(out, 12, r.JointQMrad)
    wrosWriteI32Le(out, 16, r.ImuPitchMrad)
    wrosWriteI32Le(out, 20, r.BattSocPct)
    return 24
}
func DecodeFourierAuroraTelemetry(data []byte) (FourierAuroraTelemetry, bool) {
    var r FourierAuroraTelemetry
    if len(data) != 24 || wrosReadI32Le(data, 0) != FourierAuroraTelemetryMagic { return r, false }
    r.FsmStateCode = wrosReadI32Le(data, 4)
    r.BaseVxMmS = wrosReadI32Le(data, 8)
    r.JointQMrad = wrosReadI32Le(data, 12)
    r.ImuPitchMrad = wrosReadI32Le(data, 16)
    r.BattSocPct = wrosReadI32Le(data, 20)
    return r, r.Validate()
}

type FourierFsmLifecycleClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewFourierFsmLifecycleClient(c RobotClient) *FourierFsmLifecycleClient {
    return &FourierFsmLifecycleClient{Client: c, NextSeq: 1}
}
func (s *FourierFsmLifecycleClient) SetAuroraFsmState(cmd FourierFsmStateCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type FourierWholeBodyPdClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewFourierWholeBodyPdClient(c RobotClient) *FourierWholeBodyPdClient {
    return &FourierWholeBodyPdClient{Client: c, NextSeq: 1}
}
func (s *FourierWholeBodyPdClient) SetJointPdCommand(cmd FourierWholeBodyPdCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type FourierDexHandClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewFourierDexHandClient(c RobotClient) *FourierDexHandClient {
    return &FourierDexHandClient{Client: c, NextSeq: 1}
}
func (s *FourierDexHandClient) SetDexHandFingers(cmd FourierDexHandCmd, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitCommandSeq(seq, wire[:], dst)
}

type FourierAuroraTelemetryClient struct {
    Client  RobotClient
    NextSeq uint64
}
func NewFourierAuroraTelemetryClient(c RobotClient) *FourierAuroraTelemetryClient {
    return &FourierAuroraTelemetryClient{Client: c, NextSeq: 1}
}
func (s *FourierAuroraTelemetryClient) DecodeAuroraState(cmd FourierAuroraTelemetry, dst []byte) (int, uint32) {
    if s == nil { return 0, 22 }
    var wire [24]byte
    if cmd.Encode(wire[:]) != 24 { return 0, 22 }
    seq := s.NextSeq
    s.NextSeq++
    return s.Client.SubmitFeedbackSeq(seq, wire[:], dst)
}

var nativeMethodChunks = []string{
    ",AuroraClient::Init,AuroraClient::SetFsmState,AuroraClient::GetFsmState,AuroraClient::SetVelocityCommand,AuroraClient::SetJointPosition,AuroraClient::SetJointPd,AuroraClient::SetUpperBodyMode,AuroraClient::GetJointPosition,AuroraClient::GetJointVelocity,AuroraClient::GetJointEffort,AuroraClient::GetBaseRpy,AuroraClient::GetBaseOmega,AuroraClient::SetDexHand,AuroraClient::GetDexHandState,AuroraClient::Close,AuroraClient::GetBatteryState,",
}
var nativeGroupChunks = []string{
    ",fourier_aurora,lcm_wire,",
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
    MujocoActuator          = "left_hip_pitch_link"
    MujocoActuation         = "actuator"
    MujocoNq                = 30
    MujocoNv                = 29
    MujocoNu                = 23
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
