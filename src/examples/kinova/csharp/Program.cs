// Complete kinova C# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
using System;
using UwRosV2.Platform;

internal static class Program {
    private static readonly byte[] WsGuest = new byte[]{0x00};
    private static readonly byte[] WsWire = new byte[]{0x00, 0x01, 0x00, 0x00, 0x00};
    private static readonly byte[] WsBad = new byte[]{0x00, 0x01, 0x00, 0x00};

    private static bool BytesEq(byte[] a, int alen, byte[] b) {
        if (alen != b.Length) return false;
        for (int i = 0; i < alen; ++i) if (a[i] != b[i]) return false;
        return true;
    }

    private static bool CheckObs(byte[] frame) {
        ObservationRecord expected = ObservationRecord.Sample();
        ObservationRecord actual = ObservationRecord.Decode(frame);
        if (actual == null) return false;
        byte[] trunc = new byte[frame.Length - 1];
        Array.Copy(frame, 0, trunc, 0, trunc.Length);
        if (ObservationRecord.Decode(trunc) != null) return false;
        if (actual.FeedbackIdIdentifier != expected.FeedbackIdIdentifier) return false;
        if (actual.JitterComm != expected.JitterComm) return false;
        if (actual.Voltage != expected.Voltage) return false;
        if (actual.TemperatureMotor != expected.TemperatureMotor) return false;
        return true;
    }

    public static int Main() {
        byte[] sf = Observation.SampleFrame();
        if (!CheckObs(sf)) return 1;
        byte[] reenc = new byte[56];
        int rn = ObservationRecord.Sample().Encode(reenc);
        if (rn != sf.Length || !BytesEq(reenc, rn, sf)) return 3;

        byte[] payload = new byte[]{0x11, 0x22, 0x33, 0x44};
        byte[] env = new byte[12];
        if (DriverEnvelope.EncodeCommand(42UL, payload, env) != 12) return 4;
        ulong seq; byte[] back;
        if (!DriverEnvelope.DecodeFeedback(env, out seq, out back) || seq != 42UL || !BytesEq(back, back.Length, payload)) return 5;
        if (DriverEnvelope.DecodeFeedback(new byte[7], out seq, out back)) return 6;

        RobotClient client = new RobotClient(0u, 0UL);
        if (client.Version() != RobotClient.DefaultVersion) return 7;
        if (client.Profile() != RobotClient.DefaultProfileId) return 8;
        byte[] gbuf = new byte[65];
        byte[] wbuf = new byte[69];
        int gw = 0, ww = 0;
        if (client.DecodeWire(73513993u, false, WsWire, gbuf, out gw) != 0u || !BytesEq(gbuf, gw, WsGuest)) return 9;
        byte[] decSlice = new byte[gw]; Array.Copy(gbuf, 0, decSlice, 0, gw);
        if (client.EncodeWire(73513993u, false, decSlice, wbuf, out ww) != 0u || !BytesEq(wbuf, ww, WsWire)) return 10;
        if (client.DecodeWire(73513993u, false, WsBad, gbuf, out gw) == 0u) return 11;
        if (DomainSpec.DomainDof != 7 || DomainSpec.DomainControlHz != 1000 || DomainSpec.KORTEX_SERVO_SINGLE_LEVEL != 2) return 12;
        if (RobotClient.WireTypeCount != 55 || RobotClient.OfficialRecordCount != 55 || RobotClient.RouteCount != 11489) return 13;
        if (RobotClient.HasOfficialRecord("__wros_nonexistent__") || RobotClient.HasRoute("/__wros_nonexistent__")) return 14;
        if (!RobotClient.HasOfficialRecord("action_msgs/msg/GoalInfo")) return 15;
        if (!RobotClient.HasRoute("/arm_joint_angles/feedback")) return 16;
        if (!MujocoProtocol.HasNativeMethod("ethcomm.Ethernet_Communication_BroadcastSendPacket") || MujocoProtocol.HasNativeMethod("__wros_nonexistent__")) return 17;
        if (!MujocoProtocol.HasNativeGroup("kinova_classic")) return 18;
        {
            KortexBaseConfigClient sub = new KortexBaseConfigClient(client);
            KortexServoingModeCmd cmd = KortexServoingModeCmd.Sample();
            KortexServoingModeCmd bad = KortexServoingModeCmd.Sample(); bad.ServoingModeCode = 25;
            byte[] w24 = new byte[24]; byte[] rb = new byte[32]; int rw = 0;
            if (bad.Validate() || bad.Encode(w24) >= 0) return 19;
            if (sub.ConfigureServoingAndFaults(bad, rb, out rw) != 22u || sub.NextSeq != 1UL) return 20;
            if (!cmd.Validate() || cmd.Encode(w24) != 24) return 21;
            KortexServoingModeCmd drec = KortexServoingModeCmd.Decode(w24);
            if (drec == null || drec.ServoingModeCode != cmd.ServoingModeCode) return 22;
            byte[] t23 = new byte[23]; Array.Copy(w24, 0, t23, 0, 23);
            if (KortexServoingModeCmd.Decode(t23) != null) return 23;
            w24[0] ^= 0xff;
            if (KortexServoingModeCmd.Decode(w24) != null) return 24;
            if (sub.ConfigureServoingAndFaults(cmd, rb, out rw) == 0u || sub.NextSeq != 2UL) return 25;
        }
        {
            KortexBaseCyclicClient sub = new KortexBaseCyclicClient(client);
            KortexCyclicActuatorCmd cmd = KortexCyclicActuatorCmd.Sample();
            KortexCyclicActuatorCmd bad = KortexCyclicActuatorCmd.Sample(); bad.ActuatorIdx = 16;
            byte[] w24 = new byte[24]; byte[] rb = new byte[32]; int rw = 0;
            if (bad.Validate() || bad.Encode(w24) >= 0) return 26;
            if (sub.RefreshCyclicActuatorCmd(bad, rb, out rw) != 22u || sub.NextSeq != 1UL) return 27;
            if (!cmd.Validate() || cmd.Encode(w24) != 24) return 28;
            KortexCyclicActuatorCmd drec = KortexCyclicActuatorCmd.Decode(w24);
            if (drec == null || drec.ActuatorIdx != cmd.ActuatorIdx) return 29;
            byte[] t23 = new byte[23]; Array.Copy(w24, 0, t23, 0, 23);
            if (KortexCyclicActuatorCmd.Decode(t23) != null) return 30;
            w24[0] ^= 0xff;
            if (KortexCyclicActuatorCmd.Decode(w24) != null) return 31;
            if (sub.RefreshCyclicActuatorCmd(cmd, rb, out rw) == 0u || sub.NextSeq != 2UL) return 32;
        }
        {
            KortexGripperClient sub = new KortexGripperClient(client);
            KortexGripperFingerCmd cmd = KortexGripperFingerCmd.Sample();
            KortexGripperFingerCmd bad = KortexGripperFingerCmd.Sample(); bad.GripperModeCode = 18;
            byte[] w24 = new byte[24]; byte[] rb = new byte[32]; int rw = 0;
            if (bad.Validate() || bad.Encode(w24) >= 0) return 33;
            if (sub.SendGripperCommand(bad, rb, out rw) != 22u || sub.NextSeq != 1UL) return 34;
            if (!cmd.Validate() || cmd.Encode(w24) != 24) return 35;
            KortexGripperFingerCmd drec = KortexGripperFingerCmd.Decode(w24);
            if (drec == null || drec.GripperModeCode != cmd.GripperModeCode) return 36;
            byte[] t23 = new byte[23]; Array.Copy(w24, 0, t23, 0, 23);
            if (KortexGripperFingerCmd.Decode(t23) != null) return 37;
            w24[0] ^= 0xff;
            if (KortexGripperFingerCmd.Decode(w24) != null) return 38;
            if (sub.SendGripperCommand(cmd, rb, out rw) == 0u || sub.NextSeq != 2UL) return 39;
        }
        {
            KortexFeedbackTelemetryClient sub = new KortexFeedbackTelemetryClient(client);
            KortexCyclicTelemetry cmd = KortexCyclicTelemetry.Sample();
            KortexCyclicTelemetry bad = KortexCyclicTelemetry.Sample(); bad.ArmStateCode = 66;
            byte[] w24 = new byte[24]; byte[] rb = new byte[32]; int rw = 0;
            if (bad.Validate() || bad.Encode(w24) >= 0) return 40;
            if (sub.DecodeActuatorCyclicFeedback(bad, rb, out rw) != 22u || sub.NextSeq != 1UL) return 41;
            if (!cmd.Validate() || cmd.Encode(w24) != 24) return 42;
            KortexCyclicTelemetry drec = KortexCyclicTelemetry.Decode(w24);
            if (drec == null || drec.ArmStateCode != cmd.ArmStateCode) return 43;
            byte[] t23 = new byte[23]; Array.Copy(w24, 0, t23, 0, 23);
            if (KortexCyclicTelemetry.Decode(t23) != null) return 44;
            w24[0] ^= 0xff;
            if (KortexCyclicTelemetry.Decode(w24) != null) return 45;
            if (sub.DecodeActuatorCyclicFeedback(cmd, rb, out rw) == 0u || sub.NextSeq != 2UL) return 46;
        }
        byte[] bw1 = new byte[24]; byte[] bw3 = new byte[24];
        KortexCyclicActuatorCmd b1 = KortexCyclicActuatorCmd.Sample(); KortexCyclicTelemetry b3 = KortexCyclicTelemetry.Sample();
        if (b1.Encode(bw1) != 24 || b3.Encode(bw3) != 24) return 47;
        byte[] ap0 = new byte[48]; byte[] ap1 = new byte[48]; byte[] reasm = new byte[48];
        if (RobotClient.AgpPageCount(48UL, 24u) != 2UL) return 48;
        if (AgpPage.Encode(1u, 48UL, 0u, bw1, ap0) != 48 || AgpPage.Encode(1u, 48UL, 24u, bw3, ap1) != 48) return 49;
        if (AgpPage.Encode(1u, 48UL, 25u, bw1, ap0) >= 0) return 50;
        AgpPage dp0 = AgpPage.Decode(ap0); AgpPage dp1 = AgpPage.Decode(ap1);
        if (dp0 == null || dp1 == null || dp0.Flags != 1u || dp0.TotalLen != 48UL || dp0.Payload.Length != 24 || dp1.PageOffset != 24u) return 51;
        Array.Copy(dp0.Payload, 0, reasm, 0, 24); Array.Copy(dp1.Payload, 0, reasm, 24, 24);
        byte[] sl1 = new byte[24]; byte[] sl3 = new byte[24];
        Array.Copy(reasm, 0, sl1, 0, 24); Array.Copy(reasm, 24, sl3, 0, 24);
        KortexCyclicActuatorCmd d1 = KortexCyclicActuatorCmd.Decode(sl1); KortexCyclicTelemetry d3 = KortexCyclicTelemetry.Decode(sl3);
        if (d1 == null || d3 == null || d1.ActuatorIdx != b1.ActuatorIdx || d3.ArmStateCode != b3.ArmStateCode) return 52;
        byte[] apShort = new byte[23]; Array.Copy(ap0, 0, apShort, 0, 23);
        if (AgpPage.Decode(apShort) != null) return 53;
        ap0[0] = 0x42;
        if (AgpPage.Decode(ap0) != null) return 54;
        if (MujocoProtocol.SubmitBytes != 288 || MujocoProtocol.ResultBytes != 40 || !MujocoProtocol.AdmitTargetMrad(500) || MujocoProtocol.AdmitTargetMrad(2000)) return 55;
        if (MujocoProtocol.ComputePdMilli(500, 100, 200) != 780 || MujocoProtocol.ComputePdMilli(-500, 100, 200) != -1000) return 56;
        byte[] mjBuf = new byte[288];
        if (MujocoProtocol.EncodeDriverSubmit(7UL, 1000000UL, 2000, mjBuf) >= 0) return 57;
        if (MujocoProtocol.EncodeDriverSubmit(7UL, 1000000UL, 500, mjBuf) != 288 || mjBuf[262] != 0xe0 || mjBuf[263] != 0x3f) return 58;
        byte[] mjR40 = new byte[40]; mjR40[8] = 16; mjR40[16] = 7;
        MujocoDriverResult mjDec = MujocoProtocol.DecodeDriverResult(mjR40);
        if (mjDec == null || mjDec.RemoteStatus != 0UL || mjDec.BodyLen != 16UL || mjDec.EchoedSeq != 7UL) return 59;
        byte[] mjShort = new byte[23]; Array.Copy(mjR40, 0, mjShort, 0, 23);
        if (MujocoProtocol.DecodeDriverResult(mjShort) != null) return 60;
        return 0;
    }
}
