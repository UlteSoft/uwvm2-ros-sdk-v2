// Complete flexiv D -betterC guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
import uwrosv2.flexiv.robot;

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
    if (actual.pin != expected.pin) return false;
    if (actual.state != expected.state) return false;
    return true;
}

int main() {
    if (!checkObs(SAMPLE_FRAME[])) return 1;
    immutable ubyte[6] sampleBe = [0x00, 0x00, 0x00, 0x00, 0x06, 0x01];
    if (!checkObs(sampleBe[])) return 2;
    ObservationRecord smp = ObservationRecord.sample();
    ubyte[6] reenc;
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
    immutable ubyte[25] wsGuest = [0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00];
    immutable ubyte[29] wsWire = [0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00];
    immutable ubyte[28] wsBad = [0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00];
    ubyte[89] gbuf;
    ubyte[93] wbuf;
    ulong gw = 0, ww = 0;
    if (client.decodeWire(120001644u, false, wsWire[], gbuf[], gw) != 0 || gw != wsGuest.length || !bytesEq(gbuf[0 .. cast(size_t)gw], wsGuest[])) return 9;
    if (client.encodeWire(120001644u, false, gbuf[0 .. cast(size_t)gw], wbuf[], ww) != 0 || ww != wsWire.length || !bytesEq(wbuf[0 .. cast(size_t)ww], wsWire[])) return 10;
    if (client.decodeWire(120001644u, false, wsBad[], gbuf[], gw) == 0) return 11;
    if (DOMAIN_DOF != 7 || DOMAIN_CONTROL_HZ != 1000 || FLEXIV_MODE_IDLE != 0) return 12;
    if (WIRE_TYPE_COUNT != 80 || OFFICIAL_RECORD_COUNT != 80 || ROUTE_COUNT != 4915) return 13;
    if (hasOfficialRecord("__wros_nonexistent__") || hasRoute("/__wros_nonexistent__")) return 14;
    if (!hasOfficialRecord("action_msgs/msg/GoalInfo")) return 15;
    if (!hasRoute("/dynamic_joint_states")) return 16;
    if (!hasNativeMethod("Gripper.getGripperStates") || hasNativeMethod("__wros_nonexistent__")) return 17;
    if (!hasNativeGroup("flexiv_rdk")) return 18;
    {
        FlexivModeLifecycleClient sub = FlexivModeLifecycleClient(client);
        FlexivOperationalModeCmd cmd = FlexivOperationalModeCmd.sample();
        FlexivOperationalModeCmd bad = cmd; bad.rdkModeCode = 99;
        FlexivOperationalModeCmd drec;
        ubyte[24] w24; ubyte[32] rb; ulong rw = 0;
        if (bad.validate() || bad.encode(w24[]) != 0) return 19;
        if (sub.enableAndSetRdkMode(bad, rb[], rw) != 22u || sub.nextSeq != 1UL) return 20;
        if (!cmd.validate() || cmd.encode(w24[]) != 24) return 21;
        if (!FlexivOperationalModeCmd.decode(w24[], drec) || drec.rdkModeCode != cmd.rdkModeCode) return 22;
        if (FlexivOperationalModeCmd.decode(w24[0 .. 23], drec)) return 23;
        w24[0] ^= 0xff;
        if (FlexivOperationalModeCmd.decode(w24[], drec)) return 24;
        if (sub.enableAndSetRdkMode(cmd, rb[], rw) == 0u || sub.nextSeq != 2UL) return 25;
    }
    {
        FlexivRtTorqueMotionClient sub = FlexivRtTorqueMotionClient(client);
        FlexivRtJointTorqueCmd cmd = FlexivRtJointTorqueCmd.sample();
        FlexivRtJointTorqueCmd bad = cmd; bad.controlModeCode = 18;
        FlexivRtJointTorqueCmd drec;
        ubyte[24] w24; ubyte[32] rb; ulong rw = 0;
        if (bad.validate() || bad.encode(w24[]) != 0) return 26;
        if (sub.streamJointTorqueCommand(bad, rb[], rw) != 22u || sub.nextSeq != 1UL) return 27;
        if (!cmd.validate() || cmd.encode(w24[]) != 24) return 28;
        if (!FlexivRtJointTorqueCmd.decode(w24[], drec) || drec.controlModeCode != cmd.controlModeCode) return 29;
        if (FlexivRtJointTorqueCmd.decode(w24[0 .. 23], drec)) return 30;
        w24[0] ^= 0xff;
        if (FlexivRtJointTorqueCmd.decode(w24[], drec)) return 31;
        if (sub.streamJointTorqueCommand(cmd, rb[], rw) == 0u || sub.nextSeq != 2UL) return 32;
    }
    {
        FlexivCartesianGripperClient sub = FlexivCartesianGripperClient(client);
        FlexivCartesianImpedanceCmd cmd = FlexivCartesianImpedanceCmd.sample();
        FlexivCartesianImpedanceCmd bad = cmd; bad.gripperOpCode = 19;
        FlexivCartesianImpedanceCmd drec;
        ubyte[24] w24; ubyte[32] rb; ulong rw = 0;
        if (bad.validate() || bad.encode(w24[]) != 0) return 33;
        if (sub.setCartesianStiffnessAndGripper(bad, rb[], rw) != 22u || sub.nextSeq != 1UL) return 34;
        if (!cmd.validate() || cmd.encode(w24[]) != 24) return 35;
        if (!FlexivCartesianImpedanceCmd.decode(w24[], drec) || drec.gripperOpCode != cmd.gripperOpCode) return 36;
        if (FlexivCartesianImpedanceCmd.decode(w24[0 .. 23], drec)) return 37;
        w24[0] ^= 0xff;
        if (FlexivCartesianImpedanceCmd.decode(w24[], drec)) return 38;
        if (sub.setCartesianStiffnessAndGripper(cmd, rb[], rw) == 0u || sub.nextSeq != 2UL) return 39;
    }
    {
        FlexivRobotStatesClient sub = FlexivRobotStatesClient(client);
        FlexivRobotStatesTelemetry cmd = FlexivRobotStatesTelemetry.sample();
        FlexivRobotStatesTelemetry bad = cmd; bad.rdkModeCode = 99;
        FlexivRobotStatesTelemetry drec;
        ubyte[24] w24; ubyte[32] rb; ulong rw = 0;
        if (bad.validate() || bad.encode(w24[]) != 0) return 40;
        if (sub.decodeRobotStatesAndDigitalIo(bad, rb[], rw) != 22u || sub.nextSeq != 1UL) return 41;
        if (!cmd.validate() || cmd.encode(w24[]) != 24) return 42;
        if (!FlexivRobotStatesTelemetry.decode(w24[], drec) || drec.rdkModeCode != cmd.rdkModeCode) return 43;
        if (FlexivRobotStatesTelemetry.decode(w24[0 .. 23], drec)) return 44;
        w24[0] ^= 0xff;
        if (FlexivRobotStatesTelemetry.decode(w24[], drec)) return 45;
        if (sub.decodeRobotStatesAndDigitalIo(cmd, rb[], rw) == 0u || sub.nextSeq != 2UL) return 46;
    }
    ubyte[48] batch48; ubyte[48] ap0; ubyte[48] ap1; ubyte[48] reasm;
    FlexivRtJointTorqueCmd b1 = FlexivRtJointTorqueCmd.sample(); FlexivRobotStatesTelemetry b3 = FlexivRobotStatesTelemetry.sample();
    if (b1.encode(batch48[0 .. 24]) != 24 || b3.encode(batch48[24 .. 48]) != 24) return 47;
    if (agpPageCount(48UL, 24u) != 2UL) return 48;
    if (AgpPage.encode(1u, 48UL, 0u, batch48[0 .. 24], ap0[]) != 48) return 49;
    if (AgpPage.encode(1u, 48UL, 24u, batch48[24 .. 48], ap1[]) != 48) return 50;
    if (AgpPage.encode(1u, 48UL, 25u, batch48[0 .. 24], ap0[]) != 0) return 51;
    AgpPage dp0; AgpPage dp1;
    if (!AgpPage.decode(ap0[], dp0) || !AgpPage.decode(ap1[], dp1) || dp0.flags != 1u || dp0.totalLen != 48UL || dp0.payload.length != 24 || dp1.pageOffset != 24u) return 52;
    foreach (k; 0 .. 24) { reasm[k] = dp0.payload[k]; reasm[24 + k] = dp1.payload[k]; }
    FlexivRtJointTorqueCmd d1; FlexivRobotStatesTelemetry d3;
    if (!FlexivRtJointTorqueCmd.decode(reasm[0 .. 24], d1) || !FlexivRobotStatesTelemetry.decode(reasm[24 .. 48], d3)) return 53;
    if (d1.controlModeCode != b1.controlModeCode || d3.rdkModeCode != b3.rdkModeCode) return 54;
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
