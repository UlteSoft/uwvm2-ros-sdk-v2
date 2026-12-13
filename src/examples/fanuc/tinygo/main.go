// Complete fanuc (tinygo) guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
package main

import (
    "bytes"
    "github.com/UlteSoft/uwvm2-ros-sdk-v2/fanuc/robot"
)

var sampleBe = []byte{0x00, 0x00, 0x00, 0x00, 0xc0, 0x20, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x41, 0x04, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbe, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02}
var wsGuest = []byte{0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00}
var wsWire = []byte{0x00, 0x01, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00}
var wsBad = []byte{0x00, 0x01, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00}

func checkObs(frame []byte) {
    expected := robot.SampleObservation()
    actual, ok := robot.DecodeObservation(frame)
    if !ok { panic("decode") }
    if _, ok := robot.DecodeObservation(frame[:len(frame)-1]); ok { panic("trunc") }
    if actual.ForceX != expected.ForceX { panic("ForceX") }
    if actual.ForceZ != expected.ForceZ { panic("ForceZ") }
    if actual.MomentZ != expected.MomentZ { panic("MomentZ") }
    if actual.FsType != expected.FsType { panic("FsType") }
}

func main() {
    // Step 1 & 2: Decode sample frames and verify encode round-trip.
    sf := robot.SampleFrame()
    checkObs(sf)
    checkObs(sampleBe)
    reenc := make([]byte, 32)
    n, ok := robot.SampleObservation().Encode(reenc)
    if !ok || n != len(sf) || !bytes.Equal(reenc[:n], sf) { panic("encode") }

    // Step 3: DriverEnvelope command/feedback round-trip.
    payload := []byte{0x11, 0x22, 0x33, 0x44}
    var env [12]byte
    elen, eok := robot.EncodeCommandEnvelope(42, payload, env[:])
    if !eok || elen != 12 { panic("env encode") }
    seq, back, fbOk := robot.DecodeFeedbackEnvelope(env[:elen])
    if !fbOk || seq != 42 || !bytes.Equal(back, payload) { panic("env decode") }
    if _, _, ok := robot.DecodeFeedbackEnvelope(env[:7]); ok { panic("short env") }

    // Step 4: Live RobotClient host calls.
    client := robot.NewClient(0, 0)
    if client.Version() != robot.DefaultVersion { panic("version") }
    if client.Profile() != robot.DefaultProfileID { panic("profile") }
    gbuf := make([]byte, 74)
    wbuf := make([]byte, 80)
    gw, st := client.DecodeWire(7549850, false, wsWire, gbuf)
    if st != 0 || gw != len(wsGuest) || !bytes.Equal(gbuf[:gw], wsGuest) { panic("decode_wire") }
    ww, st := client.EncodeWire(7549850, false, gbuf[:gw], wbuf)
    if st != 0 || ww != len(wsWire) || !bytes.Equal(wbuf[:ww], wsWire) { panic("encode_wire") }
    if _, bst := client.DecodeWire(7549850, false, wsBad, gbuf); bst == 0 { panic("bad_wire accepted") }
    if robot.DomainDOF != 6 || robot.DomainControlHz != 125 || robot.FANUC_RMI_CONNECT != 1 { panic("dom_meta") }
    if robot.WireTypeCount != 151 || robot.OfficialRecordCount != 151 || robot.RouteCount != 1274 { panic("parity") }
    if robot.HasOfficialRecord("__wros_nonexistent__") || robot.HasRoute("/__wros_nonexistent__") { panic("neg_lookup") }
    if !robot.HasOfficialRecord("action_msgs/msg/GoalInfo") { panic("rec") }
    if !robot.HasRoute("/feedback_states") { panic("route") }
    if !robot.HasNativeMethod("fanuc_stream/msg/CommandPacket") || robot.HasNativeMethod("__wros_nonexistent__") { panic("nm") }
    if !robot.HasNativeGroup("fanuc_stream") { panic("ng") }
    {
        sub := robot.NewFanucRmiControllerClient(client)
        cmd := robot.SampleFanucRmiModeCmd()
        bad := cmd; bad.RmiOpCode = 88
        var w24 [24]byte; var rb [32]byte
        if bad.Validate() || bad.Encode(w24[:]) != 0 { panic("bad_val") }
        if _, bst := sub.InitializeRmiAndStartStream(bad, rb[:]); bst != 22 || sub.NextSeq != 1 { panic("sub_bad") }
        if !cmd.Validate() || cmd.Encode(w24[:]) != 24 { panic("cmd_enc") }
        dec, dok := robot.DecodeFanucRmiModeCmd(w24[:]); if !dok || dec.RmiOpCode != cmd.RmiOpCode { panic("cmd_dec") }
        if _, tok := robot.DecodeFanucRmiModeCmd(w24[:23]); tok { panic("trunc24") }
        w24[0] ^= 0xff
        if _, mok := robot.DecodeFanucRmiModeCmd(w24[:]); mok { panic("magic24") }
        if _, ost := sub.InitializeRmiAndStartStream(cmd, rb[:]); ost == 0 || sub.NextSeq != 2 { panic("sub_ok") }
    }
    {
        sub := robot.NewFanucStreamMotionClient(client)
        cmd := robot.SampleFanucStreamJointCmd()
        bad := cmd; bad.CoordSelectCode = 9
        var w24 [24]byte; var rb [32]byte
        if bad.Validate() || bad.Encode(w24[:]) != 0 { panic("bad_val") }
        if _, bst := sub.SendStreamJointCommand(bad, rb[:]); bst != 22 || sub.NextSeq != 1 { panic("sub_bad") }
        if !cmd.Validate() || cmd.Encode(w24[:]) != 24 { panic("cmd_enc") }
        dec, dok := robot.DecodeFanucStreamJointCmd(w24[:]); if !dok || dec.CoordSelectCode != cmd.CoordSelectCode { panic("cmd_dec") }
        if _, tok := robot.DecodeFanucStreamJointCmd(w24[:23]); tok { panic("trunc24") }
        w24[0] ^= 0xff
        if _, mok := robot.DecodeFanucStreamJointCmd(w24[:]); mok { panic("magic24") }
        if _, ost := sub.SendStreamJointCommand(cmd, rb[:]); ost == 0 || sub.NextSeq != 2 { panic("sub_ok") }
    }
    {
        sub := robot.NewFanucToolIoRegisterClient(client)
        cmd := robot.SampleFanucToolIoRegCmd()
        bad := cmd; bad.RegKindCode = 25
        var w24 [24]byte; var rb [32]byte
        if bad.Validate() || bad.Encode(w24[:]) != 0 { panic("bad_val") }
        if _, bst := sub.WriteRegisterOrDout(bad, rb[:]); bst != 22 || sub.NextSeq != 1 { panic("sub_bad") }
        if !cmd.Validate() || cmd.Encode(w24[:]) != 24 { panic("cmd_enc") }
        dec, dok := robot.DecodeFanucToolIoRegCmd(w24[:]); if !dok || dec.RegKindCode != cmd.RegKindCode { panic("cmd_dec") }
        if _, tok := robot.DecodeFanucToolIoRegCmd(w24[:23]); tok { panic("trunc24") }
        w24[0] ^= 0xff
        if _, mok := robot.DecodeFanucToolIoRegCmd(w24[:]); mok { panic("magic24") }
        if _, ost := sub.WriteRegisterOrDout(cmd, rb[:]); ost == 0 || sub.NextSeq != 2 { panic("sub_ok") }
    }
    {
        sub := robot.NewFanucStreamStatusClient(client)
        cmd := robot.SampleFanucStreamStatusTelemetry()
        bad := cmd; bad.StreamStatusCode = 77
        var w24 [24]byte; var rb [32]byte
        if bad.Validate() || bad.Encode(w24[:]) != 0 { panic("bad_val") }
        if _, bst := sub.ReadForceAndStreamStatus(bad, rb[:]); bst != 22 || sub.NextSeq != 1 { panic("sub_bad") }
        if !cmd.Validate() || cmd.Encode(w24[:]) != 24 { panic("cmd_enc") }
        dec, dok := robot.DecodeFanucStreamStatusTelemetry(w24[:]); if !dok || dec.StreamStatusCode != cmd.StreamStatusCode { panic("cmd_dec") }
        if _, tok := robot.DecodeFanucStreamStatusTelemetry(w24[:23]); tok { panic("trunc24") }
        w24[0] ^= 0xff
        if _, mok := robot.DecodeFanucStreamStatusTelemetry(w24[:]); mok { panic("magic24") }
        if _, ost := sub.ReadForceAndStreamStatus(cmd, rb[:]); ost == 0 || sub.NextSeq != 2 { panic("sub_ok") }
    }
    var batch48 [48]byte; var ap0 [48]byte; var ap1 [48]byte; var reasm [48]byte
    b1 := robot.SampleFanucStreamJointCmd(); b3 := robot.SampleFanucStreamStatusTelemetry()
    if b1.Encode(batch48[:24]) != 24 || b3.Encode(batch48[24:]) != 24 { panic("batch48") }
    if robot.AgpPageCount(48, 24) != 2 { panic("agp_cnt") }
    an0, aok0 := robot.EncodeAgpPage(1, 48, 0, batch48[:24], ap0[:]); if !aok0 || an0 != 48 { panic("ap0") }
    an1, aok1 := robot.EncodeAgpPage(1, 48, 24, batch48[24:], ap1[:]); if !aok1 || an1 != 48 { panic("ap1") }
    if _, abok := robot.EncodeAgpPage(1, 48, 25, batch48[:24], ap0[:]); abok { panic("ap_ovf") }
    dp0, dok0 := robot.DecodeAgpPage(ap0[:]); dp1, dok1 := robot.DecodeAgpPage(ap1[:])
    if !dok0 || !dok1 || dp0.Flags != 1 || dp0.TotalLen != 48 || len(dp0.Payload) != 24 || dp1.PageOffset != 24 { panic("ap_dec") }
    copy(reasm[:24], dp0.Payload); copy(reasm[24:], dp1.Payload)
    d1, d1ok := robot.DecodeFanucStreamJointCmd(reasm[:24]); d3, d3ok := robot.DecodeFanucStreamStatusTelemetry(reasm[24:])
    if !d1ok || !d3ok || d1.CoordSelectCode != b1.CoordSelectCode || d3.StreamStatusCode != b3.StreamStatusCode { panic("reasm") }
    if _, sok := robot.DecodeAgpPage(ap0[:23]); sok { panic("agp short") }
    ap0[0] = 0x42
    if _, mok := robot.DecodeAgpPage(ap0[:]); mok { panic("agp magic") }
    if robot.MujocoSubmitBytes != 288 || robot.MujocoResultBytes != 40 || !robot.MujocoAdmitTargetMrad(500) || robot.MujocoAdmitTargetMrad(2000) { panic("mj_meta") }
    if robot.MujocoComputePdMilli(500, 100, 200) != 780 || robot.MujocoComputePdMilli(-500, 100, 200) != -1000 { panic("mj_pd") }
    var mjBuf [288]byte
    if _, rejOk := robot.MujocoEncodeDriverSubmit(7, 1000000, 2000, mjBuf[:]); rejOk { panic("mj_rej") }
    mjN, mjOk := robot.MujocoEncodeDriverSubmit(7, 1000000, 500, mjBuf[:]); if !mjOk || mjN != 288 || mjBuf[262] != 0xe0 || mjBuf[263] != 0x3f { panic("mj_enc") }
    var mjR40 [40]byte; mjR40[8] = 16; mjR40[16] = 7
    mjDec, mjDok := robot.MujocoDecodeDriverResult(mjR40[:]); if !mjDok || mjDec.RemoteStatus != 0 || mjDec.BodyLen != 16 || mjDec.EchoedSeq != 7 { panic("mj_dec") }
    if _, mjSok := robot.MujocoDecodeDriverResult(mjR40[:23]); mjSok { panic("mj_short") }
}
