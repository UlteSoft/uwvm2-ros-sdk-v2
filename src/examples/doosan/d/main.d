// Complete doosan D -betterC guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
import uwrosv2.doosan.robot;

@nogc nothrow bool bytesEq(scope const(ubyte)[] a, scope const(ubyte)[] b) {
    if (a.length != b.length) return false;
    foreach (i; 0 .. a.length) if (a[i] != b[i]) return false;
    return true;
}

@nogc nothrow bool checkObs(scope const(ubyte)[] frame) {
    ObservationRecord expected = ObservationRecord.sample();
    ObservationRecord actual;
    if (!ObservationRecord.decode(frame, actual)) return false;
    ObservationRecord trunc;
    if (ObservationRecord.decode(frame[0 .. $ - 1], trunc)) return false;
    if (actual.level != expected.level) return false;
    if (actual.group != expected.group) return false;
    if (actual.index != expected.index) return false;
    return true;
}

int main() {
    if (!checkObs(SAMPLE_FRAME[])) return 1;
    ObservationRecord smp = ObservationRecord.sample();
    ubyte[42] reenc;
    if (smp.encode(reenc[]) != SAMPLE_FRAME.length || !bytesEq(reenc[], SAMPLE_FRAME[])) return 3;

    immutable ubyte[4] payload = [0x11, 0x22, 0x33, 0x44];
    ubyte[12] env;
    if (DriverEnvelope.encodeCommand(42UL, payload[], env[]) != 12) return 4;
    ulong seq = 0; const(ubyte)[] back;
    if (!DriverEnvelope.decodeFeedback(env[], seq, back) || seq != 42UL || !bytesEq(back, payload[])) return 5;
    if (DriverEnvelope.decodeFeedback(env[0 .. 7], seq, back)) return 6;

    RobotClient client;
    if (client.hostVersion() != DEFAULT_VERSION) return 7;
    if (client.hostProfile() != DEFAULT_PROFILE_ID) return 8;
    immutable ubyte[6] wsGuest = [0x00, 0x00, 0x00, 0x00, 0x00, 0x00];
    immutable ubyte[12] wsWire = [0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00];
    immutable ubyte[11] wsBad = [0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00];
    ubyte[70] gbuf;
    ubyte[76] wbuf;
    ulong gw = 0, ww = 0;
    if (client.decodeWire(5509679u, false, wsWire[], gbuf[], gw) != 0 || gw != wsGuest.length || !bytesEq(gbuf[0 .. cast(size_t)gw], wsGuest[])) return 9;
    if (client.encodeWire(5509679u, false, gbuf[0 .. cast(size_t)gw], wbuf[], ww) != 0 || ww != wsWire.length || !bytesEq(wbuf[0 .. cast(size_t)ww], wsWire[])) return 10;
    if (client.decodeWire(5509679u, false, wsBad[], gbuf[], gw) == 0) return 11;
    if (DOMAIN_DOF != 6 || DOMAIN_CONTROL_HZ != 1000 || DR_STATE_INITIALIZING != 0) return 12;
    if (WIRE_TYPE_COUNT != 356 || OFFICIAL_RECORD_COUNT != 356 || ROUTE_COUNT != 3854) return 13;
    if (hasOfficialRecord("__wros_nonexistent__") || hasRoute("/__wros_nonexistent__")) return 14;
    if (!hasOfficialRecord("action_msgs/msg/GoalInfo")) return 15;
    if (!hasRoute("/dsr_joint_position_controller/command")) return 16;
    if (!hasNativeMethod("c/CheckNewFlange") || hasNativeMethod("__wros_nonexistent__")) return 17;
    if (!hasNativeGroup("drfl")) return 18;
    {
        DoosanAccessControlClient sub = DoosanAccessControlClient(client);
        DoosanAccessModeCmd cmd = DoosanAccessModeCmd.sample();
        DoosanAccessModeCmd bad = cmd; bad.accessCtrlCode = 20;
        DoosanAccessModeCmd drec;
        ubyte[24] w24; ubyte[32] rb; ulong rw = 0;
        if (bad.validate() || bad.encode(w24[]) != 0) return 19;
        if (sub.requestAccessAndMode(bad, rb[], rw) != 22u || sub.nextSeq != 1UL) return 20;
        if (!cmd.validate() || cmd.encode(w24[]) != 24) return 21;
        if (!DoosanAccessModeCmd.decode(w24[], drec) || drec.accessCtrlCode != cmd.accessCtrlCode) return 22;
        if (DoosanAccessModeCmd.decode(w24[0 .. 23], drec)) return 23;
        w24[0] ^= 0xff;
        if (DoosanAccessModeCmd.decode(w24[], drec)) return 24;
        if (sub.requestAccessAndMode(cmd, rb[], rw) == 0u || sub.nextSeq != 2UL) return 25;
    }
    {
        DoosanRtMotionClient sub = DoosanRtMotionClient(client);
        DoosanMoveJRtCmd cmd = DoosanMoveJRtCmd.sample();
        DoosanMoveJRtCmd bad = cmd; bad.trajCoordMode = 18;
        DoosanMoveJRtCmd drec;
        ubyte[24] w24; ubyte[32] rb; ulong rw = 0;
        if (bad.validate() || bad.encode(w24[]) != 0) return 26;
        if (sub.sendRtServoJoint(bad, rb[], rw) != 22u || sub.nextSeq != 1UL) return 27;
        if (!cmd.validate() || cmd.encode(w24[]) != 24) return 28;
        if (!DoosanMoveJRtCmd.decode(w24[], drec) || drec.trajCoordMode != cmd.trajCoordMode) return 29;
        if (DoosanMoveJRtCmd.decode(w24[0 .. 23], drec)) return 30;
        w24[0] ^= 0xff;
        if (DoosanMoveJRtCmd.decode(w24[], drec)) return 31;
        if (sub.sendRtServoJoint(cmd, rb[], rw) == 0u || sub.nextSeq != 2UL) return 32;
    }
    {
        DoosanForceComplianceClient sub = DoosanForceComplianceClient(client);
        DoosanForceControlCmd cmd = DoosanForceControlCmd.sample();
        DoosanForceControlCmd bad = cmd; bad.complianceEnable = 5;
        DoosanForceControlCmd drec;
        ubyte[24] w24; ubyte[32] rb; ulong rw = 0;
        if (bad.validate() || bad.encode(w24[]) != 0) return 33;
        if (sub.configureTaskCompliance(bad, rb[], rw) != 22u || sub.nextSeq != 1UL) return 34;
        if (!cmd.validate() || cmd.encode(w24[]) != 24) return 35;
        if (!DoosanForceControlCmd.decode(w24[], drec) || drec.complianceEnable != cmd.complianceEnable) return 36;
        if (DoosanForceControlCmd.decode(w24[0 .. 23], drec)) return 37;
        w24[0] ^= 0xff;
        if (DoosanForceControlCmd.decode(w24[], drec)) return 38;
        if (sub.configureTaskCompliance(cmd, rb[], rw) == 0u || sub.nextSeq != 2UL) return 39;
    }
    {
        DoosanMonitoringTelemetryClient sub = DoosanMonitoringTelemetryClient(client);
        DoosanMonitoringTelemetry cmd = DoosanMonitoringTelemetry.sample();
        DoosanMonitoringTelemetry bad = cmd; bad.robotStateCode = 99;
        DoosanMonitoringTelemetry drec;
        ubyte[24] w24; ubyte[32] rb; ulong rw = 0;
        if (bad.validate() || bad.encode(w24[]) != 0) return 40;
        if (sub.pollMonitoringAndAlarm(bad, rb[], rw) != 22u || sub.nextSeq != 1UL) return 41;
        if (!cmd.validate() || cmd.encode(w24[]) != 24) return 42;
        if (!DoosanMonitoringTelemetry.decode(w24[], drec) || drec.robotStateCode != cmd.robotStateCode) return 43;
        if (DoosanMonitoringTelemetry.decode(w24[0 .. 23], drec)) return 44;
        w24[0] ^= 0xff;
        if (DoosanMonitoringTelemetry.decode(w24[], drec)) return 45;
        if (sub.pollMonitoringAndAlarm(cmd, rb[], rw) == 0u || sub.nextSeq != 2UL) return 46;
    }
    ubyte[48] batch48; ubyte[48] ap0; ubyte[48] ap1; ubyte[48] reasm;
    DoosanMoveJRtCmd b1 = DoosanMoveJRtCmd.sample(); DoosanMonitoringTelemetry b3 = DoosanMonitoringTelemetry.sample();
    if (b1.encode(batch48[0 .. 24]) != 24 || b3.encode(batch48[24 .. 48]) != 24) return 47;
    if (agpPageCount(48UL, 24u) != 2UL) return 48;
    if (AgpPage.encode(1u, 48UL, 0u, batch48[0 .. 24], ap0[]) != 48) return 49;
    if (AgpPage.encode(1u, 48UL, 24u, batch48[24 .. 48], ap1[]) != 48) return 50;
    if (AgpPage.encode(1u, 48UL, 25u, batch48[0 .. 24], ap0[]) != 0) return 51;
    AgpPage dp0; AgpPage dp1;
    if (!AgpPage.decode(ap0[], dp0) || !AgpPage.decode(ap1[], dp1) || dp0.flags != 1u || dp0.totalLen != 48UL || dp0.payload.length != 24 || dp1.pageOffset != 24u) return 52;
    foreach (k; 0 .. 24) { reasm[k] = dp0.payload[k]; reasm[24 + k] = dp1.payload[k]; }
    DoosanMoveJRtCmd d1; DoosanMonitoringTelemetry d3;
    if (!DoosanMoveJRtCmd.decode(reasm[0 .. 24], d1) || !DoosanMonitoringTelemetry.decode(reasm[24 .. 48], d3)) return 53;
    if (d1.trajCoordMode != b1.trajCoordMode || d3.robotStateCode != b3.robotStateCode) return 54;
    if (AgpPage.decode(ap0[0 .. 23], dp0)) return 55;
    ap0[0] = 0x42;
    if (AgpPage.decode(ap0[], dp0)) return 56;
    if (MUJOCO_SUBMIT_BYTES != 288 || MUJOCO_RESULT_BYTES != 40 || !mujocoAdmitTargetMrad(500) || mujocoAdmitTargetMrad(2000)) return 57;
    if (mujocoComputePdMilli(500, 100, 200) != 780 || mujocoComputePdMilli(-500, 100, 200) != -1000) return 58;
    ubyte[288] mjBuf;
    if (mujocoEncodeDriverSubmit(7UL, 1000000UL, 2000, mjBuf[]) != 0) return 59;
    if (mujocoEncodeDriverSubmit(7UL, 1000000UL, 500, mjBuf[]) != 288 || mjBuf[262] != 0xe0 || mjBuf[263] != 0x3f) return 60;
    ubyte[40] mjR40 = 0; mjR40[8] = 16; mjR40[16] = 7;
    MujocoDriverResult mjRes;
    if (!mujocoDecodeDriverResult(mjR40[], mjRes) || mjRes.remoteStatus != 0UL || mjRes.bodyLen != 16UL || mjRes.echoedSeq != 7UL) return 61;
    if (mujocoDecodeDriverResult(mjR40[0 .. 23], mjRes)) return 62;
    return 0;
}
