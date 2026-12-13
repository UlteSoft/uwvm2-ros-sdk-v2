// Complete universal_robots Java (TeaVM) guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
package example;

import java.util.Arrays;
import u2rosv2.platform.universal_robots.Robot;

public final class Main {
    private static final byte[] WS_GUEST = new byte[]{(byte)0x03};
    private static final byte[] WS_WIRE = new byte[]{(byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x03};
    private static final byte[] WS_BAD = new byte[]{(byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00};

    private static void checkObs(byte[] frame) {
        Robot.ObservationRecord expected = Robot.ObservationRecord.sample();
        Robot.ObservationRecord actual = Robot.ObservationRecord.decode(frame);
        if (actual == null) throw new RuntimeException("decode");
        byte[] trunc = new byte[frame.length - 1];
        System.arraycopy(frame, 0, trunc, 0, trunc.length);
        if (Robot.ObservationRecord.decode(trunc) != null) throw new RuntimeException("trunc");
        if (actual.status != expected.status) throw new RuntimeException("status");
    }

    public static void main(String[] args) {
        byte[] sf = Robot.sampleFrame();
        checkObs(sf);
        checkObs(new byte[]{(byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x03});
        byte[] reenc = new byte[5];
        int rn = Robot.ObservationRecord.sample().encode(reenc);
        if (rn != sf.length || !Arrays.equals(reenc, sf)) throw new RuntimeException("encode");

        byte[] payload = new byte[]{(byte)0x11, (byte)0x22, (byte)0x33, (byte)0x44};
        byte[] env = new byte[12];
        if (Robot.DriverEnvelope.encodeCommand(42L, payload, env) != 12) throw new RuntimeException("env enc");
        long seq = Robot.DriverEnvelope.decodeFeedbackSeq(env);
        byte[] back = Robot.DriverEnvelope.decodeFeedbackPayload(env);
        if (seq != 42L || !Arrays.equals(back, payload)) throw new RuntimeException("env dec");
        byte[] shortEnv = new byte[7];
        if (Robot.DriverEnvelope.decodeFeedbackPayload(shortEnv) != null) throw new RuntimeException("short");

        Robot.RobotClient client = new Robot.RobotClient(0, 0L);
        if (client.version() != Robot.DEFAULT_VERSION) throw new RuntimeException("version");
        if (client.profile() != Robot.DEFAULT_PROFILE_ID) throw new RuntimeException("profile");
        byte[] gbuf = new byte[65];
        byte[] wbuf = new byte[69];
        int gw = client.decodeWire(1, false, WS_WIRE, gbuf);
        if (gw != WS_GUEST.length) throw new RuntimeException("decodeWire len");
        for (int i = 0; i < gw; ++i) if (gbuf[i] != WS_GUEST[i]) throw new RuntimeException("decodeWire data");
        int ww = client.encodeWire(1, false, Arrays.copyOf(gbuf, gw), wbuf);
        if (ww != WS_WIRE.length) throw new RuntimeException("encodeWire len");
        for (int i = 0; i < ww; ++i) if (wbuf[i] != WS_WIRE[i]) throw new RuntimeException("encodeWire data");
        if (client.decodeWire(1, false, WS_BAD, gbuf) >= 0) throw new RuntimeException("badWire");
        if (Robot.DOMAIN_DOF != 6 || Robot.DOMAIN_CONTROL_HZ != 500 || Robot.UR_MODE_POWER_OFF != 3) throw new RuntimeException("dom_meta");
        if (Robot.WIRE_TYPE_COUNT != 3 || Robot.OFFICIAL_RECORD_COUNT != 96 || Robot.ROUTE_COUNT != 3) throw new RuntimeException("parity");
        if (Robot.hasOfficialRecord("__wros_nonexistent__") || Robot.hasRoute("/__wros_nonexistent__")) throw new RuntimeException("neg");
        if (!Robot.hasOfficialRecord("ur_dashboard_msgs/msg/OperationalMode")) throw new RuntimeException("rec");
        if (!Robot.hasRoute("/universal_robots/read")) throw new RuntimeException("route");
        if (!Robot.hasNativeMethod("RTDEControlInterface::moveJ") || Robot.hasNativeMethod("__wros_nonexistent__")) throw new RuntimeException("nm");
        if (!Robot.hasNativeGroup("ur_dashboard_msgs")) throw new RuntimeException("ng");
        {
            Robot.UrDashboardClient sub = new Robot.UrDashboardClient(client);
            Robot.UrDashboardModeCmd cmd = Robot.UrDashboardModeCmd.sample();
            Robot.UrDashboardModeCmd bad = Robot.UrDashboardModeCmd.sample(); bad.dashboardOpCode = 77;
            byte[] w24 = new byte[24]; byte[] rb = new byte[32];
            if (bad.validate() || bad.encode(w24) >= 0) throw new RuntimeException("bad_val");
            if (sub.powerOnAndReleaseBrakes(bad, rb) != -22 || sub.nextSeq != 1L) throw new RuntimeException("sub_bad");
            if (!cmd.validate() || cmd.encode(w24) != 24) throw new RuntimeException("cmd_enc");
            Robot.UrDashboardModeCmd dec = Robot.UrDashboardModeCmd.decode(w24); if (dec == null || dec.dashboardOpCode != cmd.dashboardOpCode) throw new RuntimeException("cmd_dec");
            if (Robot.UrDashboardModeCmd.decode(Arrays.copyOf(w24, 23)) != null) throw new RuntimeException("trunc24");
            w24[0] = (byte)(w24[0] ^ 0xff);
            if (Robot.UrDashboardModeCmd.decode(w24) != null) throw new RuntimeException("magic24");
            if (sub.powerOnAndReleaseBrakes(cmd, rb) >= 0 || sub.nextSeq != 2L) throw new RuntimeException("sub_ok");
        }
        {
            Robot.UrRtdeControlClient sub = new Robot.UrRtdeControlClient(client);
            Robot.UrRtdeServoJCmd cmd = Robot.UrRtdeServoJCmd.sample();
            Robot.UrRtdeServoJCmd bad = Robot.UrRtdeServoJCmd.sample(); bad.axisIndex = 12;
            byte[] w24 = new byte[24]; byte[] rb = new byte[32];
            if (bad.validate() || bad.encode(w24) >= 0) throw new RuntimeException("bad_val");
            if (sub.sendRtdeServoJ(bad, rb) != -22 || sub.nextSeq != 1L) throw new RuntimeException("sub_bad");
            if (!cmd.validate() || cmd.encode(w24) != 24) throw new RuntimeException("cmd_enc");
            Robot.UrRtdeServoJCmd dec = Robot.UrRtdeServoJCmd.decode(w24); if (dec == null || dec.axisIndex != cmd.axisIndex) throw new RuntimeException("cmd_dec");
            if (Robot.UrRtdeServoJCmd.decode(Arrays.copyOf(w24, 23)) != null) throw new RuntimeException("trunc24");
            w24[0] = (byte)(w24[0] ^ 0xff);
            if (Robot.UrRtdeServoJCmd.decode(w24) != null) throw new RuntimeException("magic24");
            if (sub.sendRtdeServoJ(cmd, rb) >= 0 || sub.nextSeq != 2L) throw new RuntimeException("sub_ok");
        }
        {
            Robot.UrToolIoClient sub = new Robot.UrToolIoClient(client);
            Robot.UrToolIoPayloadCmd cmd = Robot.UrToolIoPayloadCmd.sample();
            Robot.UrToolIoPayloadCmd bad = Robot.UrToolIoPayloadCmd.sample(); bad.toolVoltageV = 60;
            byte[] w24 = new byte[24]; byte[] rb = new byte[32];
            if (bad.validate() || bad.encode(w24) >= 0) throw new RuntimeException("bad_val");
            if (sub.setToolVoltageAndPayload(bad, rb) != -22 || sub.nextSeq != 1L) throw new RuntimeException("sub_bad");
            if (!cmd.validate() || cmd.encode(w24) != 24) throw new RuntimeException("cmd_enc");
            Robot.UrToolIoPayloadCmd dec = Robot.UrToolIoPayloadCmd.decode(w24); if (dec == null || dec.toolVoltageV != cmd.toolVoltageV) throw new RuntimeException("cmd_dec");
            if (Robot.UrToolIoPayloadCmd.decode(Arrays.copyOf(w24, 23)) != null) throw new RuntimeException("trunc24");
            w24[0] = (byte)(w24[0] ^ 0xff);
            if (Robot.UrToolIoPayloadCmd.decode(w24) != null) throw new RuntimeException("magic24");
            if (sub.setToolVoltageAndPayload(cmd, rb) >= 0 || sub.nextSeq != 2L) throw new RuntimeException("sub_ok");
        }
        {
            Robot.UrRtdeReceiveClient sub = new Robot.UrRtdeReceiveClient(client);
            Robot.UrRtdeReceiveTelemetry cmd = Robot.UrRtdeReceiveTelemetry.sample();
            Robot.UrRtdeReceiveTelemetry bad = Robot.UrRtdeReceiveTelemetry.sample(); bad.robotModeCode = 99;
            byte[] w24 = new byte[24]; byte[] rb = new byte[32];
            if (bad.validate() || bad.encode(w24) >= 0) throw new RuntimeException("bad_val");
            if (sub.readRtdeAndSafetyStatus(bad, rb) != -22 || sub.nextSeq != 1L) throw new RuntimeException("sub_bad");
            if (!cmd.validate() || cmd.encode(w24) != 24) throw new RuntimeException("cmd_enc");
            Robot.UrRtdeReceiveTelemetry dec = Robot.UrRtdeReceiveTelemetry.decode(w24); if (dec == null || dec.robotModeCode != cmd.robotModeCode) throw new RuntimeException("cmd_dec");
            if (Robot.UrRtdeReceiveTelemetry.decode(Arrays.copyOf(w24, 23)) != null) throw new RuntimeException("trunc24");
            w24[0] = (byte)(w24[0] ^ 0xff);
            if (Robot.UrRtdeReceiveTelemetry.decode(w24) != null) throw new RuntimeException("magic24");
            if (sub.readRtdeAndSafetyStatus(cmd, rb) >= 0 || sub.nextSeq != 2L) throw new RuntimeException("sub_ok");
        }
        byte[] batch48 = new byte[48];
        Robot.UrRtdeServoJCmd b1 = Robot.UrRtdeServoJCmd.sample(); Robot.UrRtdeReceiveTelemetry b3 = Robot.UrRtdeReceiveTelemetry.sample();
        byte[] bw1 = new byte[24]; byte[] bw3 = new byte[24];
        if (b1.encode(bw1) != 24 || b3.encode(bw3) != 24) throw new RuntimeException("batch48");
        System.arraycopy(bw1, 0, batch48, 0, 24); System.arraycopy(bw3, 0, batch48, 24, 24);
        if (Robot.agpPageCount(48L, 24) != 2L) throw new RuntimeException("agp_cnt");
        byte[] ap0 = new byte[48]; byte[] ap1 = new byte[48]; byte[] reasm = new byte[48];
        if (Robot.AgpPage.encode(1, 48L, 0, bw1, ap0) != 48 || Robot.AgpPage.encode(1, 48L, 24, bw3, ap1) != 48) throw new RuntimeException("ap_enc");
        if (Robot.AgpPage.encode(1, 48L, 25, bw1, ap0) >= 0) throw new RuntimeException("ap_ovf");
        Robot.AgpPage dp0 = Robot.AgpPage.decode(ap0); Robot.AgpPage dp1 = Robot.AgpPage.decode(ap1);
        if (dp0 == null || dp1 == null || dp0.flags != 1 || dp0.totalLen != 48L || dp0.payload.length != 24 || dp1.pageOffset != 24) throw new RuntimeException("ap_dec");
        System.arraycopy(dp0.payload, 0, reasm, 0, 24); System.arraycopy(dp1.payload, 0, reasm, 24, 24);
        Robot.UrRtdeServoJCmd d1 = Robot.UrRtdeServoJCmd.decode(Arrays.copyOfRange(reasm, 0, 24));
        Robot.UrRtdeReceiveTelemetry d3 = Robot.UrRtdeReceiveTelemetry.decode(Arrays.copyOfRange(reasm, 24, 48));
        if (d1 == null || d3 == null || d1.axisIndex != b1.axisIndex || d3.robotModeCode != b3.robotModeCode) throw new RuntimeException("reasm");
        if (Robot.AgpPage.decode(Arrays.copyOf(ap0, 23)) != null) throw new RuntimeException("agp short");
        ap0[0] = (byte)0x42;
        if (Robot.AgpPage.decode(ap0) != null) throw new RuntimeException("agp magic");
        if (Robot.MUJOCO_SUBMIT_BYTES != 288 || Robot.MUJOCO_RESULT_BYTES != 40 || !Robot.mujocoAdmitTargetMrad(500) || Robot.mujocoAdmitTargetMrad(2000)) throw new RuntimeException("mj_meta");
        if (Robot.mujocoComputePdMilli(500, 100, 200) != 780 || Robot.mujocoComputePdMilli(-500, 100, 200) != -1000) throw new RuntimeException("mj_pd");
        byte[] mjBuf = new byte[288];
        if (Robot.mujocoEncodeDriverSubmit(7L, 1000000L, 2000, mjBuf) >= 0) throw new RuntimeException("mj_rej");
        if (Robot.mujocoEncodeDriverSubmit(7L, 1000000L, 500, mjBuf) != 288 || (mjBuf[262] & 0xff) != 0xe0 || (mjBuf[263] & 0xff) != 0x3f) throw new RuntimeException("mj_enc");
        byte[] mjR40 = new byte[40]; mjR40[8] = 16; mjR40[16] = 7;
        Robot.MujocoDriverResult mjDec = Robot.mujocoDecodeDriverResult(mjR40);
        if (mjDec == null || mjDec.remoteStatus != 0L || mjDec.bodyLen != 16L || mjDec.echoedSeq != 7L) throw new RuntimeException("mj_dec");
        if (Robot.mujocoDecodeDriverResult(Arrays.copyOf(mjR40, 23)) != null) throw new RuntimeException("mj_short");
    }
}
