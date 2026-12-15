// Complete boston_dynamics Java (TeaVM) guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
package example;

import java.util.Arrays;
import u2rosv2.platform.boston_dynamics.Robot;

public final class Main {
    private static final byte[] WS_GUEST = new byte[]{(byte)0x0a, (byte)0x00};
    private static final byte[] WS_WIRE = new byte[]{(byte)0x0a, (byte)0x00};
    private static final byte[] WS_BAD = new byte[]{(byte)0x80};

    private static void checkObs(byte[] frame) {
        Robot.ObservationRecord expected = Robot.ObservationRecord.sample();
        Robot.ObservationRecord actual = Robot.ObservationRecord.decode(frame);
        if (actual == null) throw new RuntimeException("decode");
        byte[] trunc = new byte[frame.length - 1];
        System.arraycopy(frame, 0, trunc, 0, trunc.length);
        if (Robot.ObservationRecord.decode(trunc) != null) throw new RuntimeException("trunc");
        if (actual.x != expected.x) throw new RuntimeException("x");
        if (actual.y != expected.y) throw new RuntimeException("y");
        if (actual.z != expected.z) throw new RuntimeException("z");
    }

    public static void main(String[] args) {
        byte[] sf = Robot.sampleFrame();
        checkObs(sf);
        byte[] reenc = new byte[24];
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
        byte[] gbuf = new byte[66];
        byte[] wbuf = new byte[66];
        int gw = client.decodeWire(4709267, false, WS_WIRE, gbuf);
        if (gw != WS_GUEST.length) throw new RuntimeException("decodeWire len");
        for (int i = 0; i < gw; ++i) if (gbuf[i] != WS_GUEST[i]) throw new RuntimeException("decodeWire data");
        int ww = client.encodeWire(4709267, false, Arrays.copyOf(gbuf, gw), wbuf);
        if (ww != WS_WIRE.length) throw new RuntimeException("encodeWire len");
        for (int i = 0; i < ww; ++i) if (wbuf[i] != WS_WIRE[i]) throw new RuntimeException("encodeWire data");
        if (client.decodeWire(4709267, false, WS_BAD, gbuf) >= 0) throw new RuntimeException("badWire");
        if (Robot.DOMAIN_DOF != 12 || Robot.DOMAIN_CONTROL_HZ != 100 || Robot.SPOT_LEASE_BODY != 1) throw new RuntimeException("dom_meta");
        if (Robot.WIRE_TYPE_COUNT != 1371 || Robot.OFFICIAL_RECORD_COUNT != 1319 || Robot.ROUTE_COUNT != 866) throw new RuntimeException("parity");
        if (Robot.hasOfficialRecord("__wros_nonexistent__") || Robot.hasRoute("/__wros_nonexistent__")) throw new RuntimeException("neg");
        if (!Robot.hasOfficialRecord("bosdyn.api.AcquireDataRequest")) throw new RuntimeException("rec");
        if (!Robot.hasRoute("/body_pose/feedback")) throw new RuntimeException("route");
        if (!Robot.hasNativeMethod("LeaseClient::AcquireLease") || Robot.hasNativeMethod("__wros_nonexistent__")) throw new RuntimeException("nm");
        if (!Robot.hasNativeGroup("bosdyn.api")) throw new RuntimeException("ng");
        {
            Robot.SpotLeasePowerClient sub = new Robot.SpotLeasePowerClient(client);
            Robot.SpotLeasePowerCmd cmd = Robot.SpotLeasePowerCmd.sample();
            Robot.SpotLeasePowerCmd bad = Robot.SpotLeasePowerCmd.sample(); bad.leaseResourceCode = 99;
            byte[] w24 = new byte[24]; byte[] rb = new byte[32];
            if (bad.validate() || bad.encode(w24) >= 0) throw new RuntimeException("bad_val");
            if (sub.acquireLeaseAndPowerOn(bad, rb) != -22 || sub.nextSeq != 1L) throw new RuntimeException("sub_bad");
            if (!cmd.validate() || cmd.encode(w24) != 24) throw new RuntimeException("cmd_enc");
            Robot.SpotLeasePowerCmd dec = Robot.SpotLeasePowerCmd.decode(w24); if (dec == null || dec.leaseResourceCode != cmd.leaseResourceCode) throw new RuntimeException("cmd_dec");
            if (Robot.SpotLeasePowerCmd.decode(Arrays.copyOf(w24, 23)) != null) throw new RuntimeException("trunc24");
            w24[0] = (byte)(w24[0] ^ 0xff);
            if (Robot.SpotLeasePowerCmd.decode(w24) != null) throw new RuntimeException("magic24");
            if (sub.acquireLeaseAndPowerOn(cmd, rb) >= 0 || sub.nextSeq != 2L) throw new RuntimeException("sub_ok");
        }
        {
            Robot.SpotMobilityCommandClient sub = new Robot.SpotMobilityCommandClient(client);
            Robot.SpotSe2VelocityCmd cmd = Robot.SpotSe2VelocityCmd.sample();
            Robot.SpotSe2VelocityCmd bad = Robot.SpotSe2VelocityCmd.sample(); bad.gaitModeCode = 55;
            byte[] w24 = new byte[24]; byte[] rb = new byte[32];
            if (bad.validate() || bad.encode(w24) >= 0) throw new RuntimeException("bad_val");
            if (sub.sendSe2VelocityCommand(bad, rb) != -22 || sub.nextSeq != 1L) throw new RuntimeException("sub_bad");
            if (!cmd.validate() || cmd.encode(w24) != 24) throw new RuntimeException("cmd_enc");
            Robot.SpotSe2VelocityCmd dec = Robot.SpotSe2VelocityCmd.decode(w24); if (dec == null || dec.gaitModeCode != cmd.gaitModeCode) throw new RuntimeException("cmd_dec");
            if (Robot.SpotSe2VelocityCmd.decode(Arrays.copyOf(w24, 23)) != null) throw new RuntimeException("trunc24");
            w24[0] = (byte)(w24[0] ^ 0xff);
            if (Robot.SpotSe2VelocityCmd.decode(w24) != null) throw new RuntimeException("magic24");
            if (sub.sendSe2VelocityCommand(cmd, rb) >= 0 || sub.nextSeq != 2L) throw new RuntimeException("sub_ok");
        }
        {
            Robot.SpotArmGripperClient sub = new Robot.SpotArmGripperClient(client);
            Robot.SpotArmClawCmd cmd = Robot.SpotArmClawCmd.sample();
            Robot.SpotArmClawCmd bad = Robot.SpotArmClawCmd.sample(); bad.armStowMode = 20;
            byte[] w24 = new byte[24]; byte[] rb = new byte[32];
            if (bad.validate() || bad.encode(w24) >= 0) throw new RuntimeException("bad_val");
            if (sub.commandArmClawGripper(bad, rb) != -22 || sub.nextSeq != 1L) throw new RuntimeException("sub_bad");
            if (!cmd.validate() || cmd.encode(w24) != 24) throw new RuntimeException("cmd_enc");
            Robot.SpotArmClawCmd dec = Robot.SpotArmClawCmd.decode(w24); if (dec == null || dec.armStowMode != cmd.armStowMode) throw new RuntimeException("cmd_dec");
            if (Robot.SpotArmClawCmd.decode(Arrays.copyOf(w24, 23)) != null) throw new RuntimeException("trunc24");
            w24[0] = (byte)(w24[0] ^ 0xff);
            if (Robot.SpotArmClawCmd.decode(w24) != null) throw new RuntimeException("magic24");
            if (sub.commandArmClawGripper(cmd, rb) >= 0 || sub.nextSeq != 2L) throw new RuntimeException("sub_ok");
        }
        {
            Robot.SpotStateMetricsClient sub = new Robot.SpotStateMetricsClient(client);
            Robot.SpotMetricsTelemetry cmd = Robot.SpotMetricsTelemetry.sample();
            Robot.SpotMetricsTelemetry bad = Robot.SpotMetricsTelemetry.sample(); bad.powerStateCode = 44;
            byte[] w24 = new byte[24]; byte[] rb = new byte[32];
            if (bad.validate() || bad.encode(w24) >= 0) throw new RuntimeException("bad_val");
            if (sub.pollRobotStateAndCloud(bad, rb) != -22 || sub.nextSeq != 1L) throw new RuntimeException("sub_bad");
            if (!cmd.validate() || cmd.encode(w24) != 24) throw new RuntimeException("cmd_enc");
            Robot.SpotMetricsTelemetry dec = Robot.SpotMetricsTelemetry.decode(w24); if (dec == null || dec.powerStateCode != cmd.powerStateCode) throw new RuntimeException("cmd_dec");
            if (Robot.SpotMetricsTelemetry.decode(Arrays.copyOf(w24, 23)) != null) throw new RuntimeException("trunc24");
            w24[0] = (byte)(w24[0] ^ 0xff);
            if (Robot.SpotMetricsTelemetry.decode(w24) != null) throw new RuntimeException("magic24");
            if (sub.pollRobotStateAndCloud(cmd, rb) >= 0 || sub.nextSeq != 2L) throw new RuntimeException("sub_ok");
        }
        byte[] batch48 = new byte[48];
        Robot.SpotSe2VelocityCmd b1 = Robot.SpotSe2VelocityCmd.sample(); Robot.SpotMetricsTelemetry b3 = Robot.SpotMetricsTelemetry.sample();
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
        Robot.SpotSe2VelocityCmd d1 = Robot.SpotSe2VelocityCmd.decode(Arrays.copyOfRange(reasm, 0, 24));
        Robot.SpotMetricsTelemetry d3 = Robot.SpotMetricsTelemetry.decode(Arrays.copyOfRange(reasm, 24, 48));
        if (d1 == null || d3 == null || d1.gaitModeCode != b1.gaitModeCode || d3.powerStateCode != b3.powerStateCode) throw new RuntimeException("reasm");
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
