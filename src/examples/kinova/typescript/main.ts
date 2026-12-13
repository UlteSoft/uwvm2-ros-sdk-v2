/** Complete kinova TypeScript WasmMTE example exercising ObservationRecord, DriverEnvelope, and RobotClient. */
import * as robot from "uwrosv2/platform/kinova/robot";

const wsGuest = new Uint8Array([0x00]);
const wsWire = new Uint8Array([0x00, 0x01, 0x00, 0x00, 0x00]);
const wsBad = new Uint8Array([0x00, 0x01, 0x00, 0x00]);

function eqBytes(a: Uint8Array, n: number, b: Uint8Array): boolean {
    if (n !== b.length) return false;
    for (let i = 0; i < n; ++i) if (a[i] !== b[i]) return false;
    return true;
}

function checkObs(frame: Uint8Array): void {
    const expected = robot.ObservationRecord.sample();
    const actual = robot.ObservationRecord.decode(frame);
    if (actual === null) throw Error("decode");
    if (robot.ObservationRecord.decode(frame.subarray(0, frame.length - 1)) !== null) throw Error("trunc");
    if (actual.feedback_id_identifier !== expected.feedback_id_identifier) throw Error("feedback_id_identifier");
    if (actual.jitter_comm !== expected.jitter_comm) throw Error("jitter_comm");
    if (actual.voltage !== expected.voltage) throw Error("voltage");
    if (actual.temperature_motor !== expected.temperature_motor) throw Error("temperature_motor");
}

checkObs(robot.SAMPLE_FRAME);
const reenc = new Uint8Array(robot.SAMPLE_FRAME.length);
if (robot.ObservationRecord.sample().encode(reenc) !== robot.SAMPLE_FRAME.length || !eqBytes(reenc, reenc.length, robot.SAMPLE_FRAME)) throw Error("encode");

const payload = new Uint8Array([0x11, 0x22, 0x33, 0x44]);
const env = new Uint8Array(12);
if (robot.DriverEnvelope.encodeCommand(42n, payload, env) !== 12) throw Error("env enc");
const fb = robot.DriverEnvelope.decodeFeedback(env);
if (fb === null || fb.sequence !== 42n || !eqBytes(fb.payload, fb.payload.length, payload)) throw Error("env dec");
if (robot.DriverEnvelope.decodeFeedback(new Uint8Array(7)) !== null) throw Error("short env");

const client = new robot.RobotClient(0, 0n);
if (client.version() !== robot.DEFAULT_VERSION) throw Error("version");
if (client.profile() !== robot.DEFAULT_PROFILE_ID) throw Error("profile");
const gbuf = new Uint8Array(65);
const wbuf = new Uint8Array(69);
const decRes = client.decodeWire(73513993, false, wsWire, gbuf);
if (decRes.status !== 0 || !eqBytes(gbuf, decRes.written, wsGuest)) throw Error("decodeWire");
const encRes = client.encodeWire(73513993, false, gbuf.subarray(0, decRes.written), wbuf);
if (encRes.status !== 0 || !eqBytes(wbuf, encRes.written, wsWire)) throw Error("encodeWire");
if (client.decodeWire(73513993, false, wsBad, gbuf).status === 0) throw Error("badWire accepted");
if (robot.DOMAIN_DOF !== 7 || robot.DOMAIN_CONTROL_HZ !== 1000 || robot.DomainEnums.KORTEX_SERVO_SINGLE_LEVEL !== 2) throw Error("dom_meta");
if (robot.WIRE_TYPE_COUNT !== 55 || robot.OFFICIAL_RECORD_COUNT !== 55 || robot.ROUTE_COUNT !== 11489) throw Error("parity");
if (robot.hasOfficialRecord("__wros_nonexistent__") || robot.hasRoute("/__wros_nonexistent__")) throw Error("neg");
if (!robot.hasOfficialRecord("action_msgs/msg/GoalInfo")) throw Error("rec");
if (!robot.hasRoute("/arm_joint_angles/feedback")) throw Error("route");
if (!robot.hasNativeMethod("ethcomm.Ethernet_Communication_BroadcastSendPacket") || robot.hasNativeMethod("__wros_nonexistent__")) throw Error("nm");
if (!robot.hasNativeGroup("kinova_classic")) throw Error("ng");
const dw24 = new Uint8Array(24); const drb = new Uint8Array(32);
{
    const sub = new robot.KortexBaseConfigClient(client);
    const cmd = robot.KortexServoingModeCmd.sample();
    const bad = new robot.KortexServoingModeCmd({ servoingModeCode: 25 });
    if (bad.validate() || bad.encode(dw24) >= 0) throw Error("bad_val");
    if (sub.configureServoingAndFaults(bad, drb).status !== 22 || sub.getNextSeq() !== 1n) throw Error("sub_bad");
    if (!cmd.validate() || cmd.encode(dw24) !== 24) throw Error("cmd_enc");
    const dec = robot.KortexServoingModeCmd.decode(dw24); if (dec === null || dec.servoingModeCode !== cmd.servoingModeCode) throw Error("cmd_dec");
    if (robot.KortexServoingModeCmd.decode(dw24.subarray(0, 23)) !== null) throw Error("trunc24");
    dw24[0] ^= 0xff;
    if (robot.KortexServoingModeCmd.decode(dw24) !== null) throw Error("magic24");
    if (sub.configureServoingAndFaults(cmd, drb).status === 0 || sub.getNextSeq() !== 2n) throw Error("sub_ok");
}
{
    const sub = new robot.KortexBaseCyclicClient(client);
    const cmd = robot.KortexCyclicActuatorCmd.sample();
    const bad = new robot.KortexCyclicActuatorCmd({ actuatorIdx: 16 });
    if (bad.validate() || bad.encode(dw24) >= 0) throw Error("bad_val");
    if (sub.refreshCyclicActuatorCmd(bad, drb).status !== 22 || sub.getNextSeq() !== 1n) throw Error("sub_bad");
    if (!cmd.validate() || cmd.encode(dw24) !== 24) throw Error("cmd_enc");
    const dec = robot.KortexCyclicActuatorCmd.decode(dw24); if (dec === null || dec.actuatorIdx !== cmd.actuatorIdx) throw Error("cmd_dec");
    if (robot.KortexCyclicActuatorCmd.decode(dw24.subarray(0, 23)) !== null) throw Error("trunc24");
    dw24[0] ^= 0xff;
    if (robot.KortexCyclicActuatorCmd.decode(dw24) !== null) throw Error("magic24");
    if (sub.refreshCyclicActuatorCmd(cmd, drb).status === 0 || sub.getNextSeq() !== 2n) throw Error("sub_ok");
}
{
    const sub = new robot.KortexGripperClient(client);
    const cmd = robot.KortexGripperFingerCmd.sample();
    const bad = new robot.KortexGripperFingerCmd({ gripperModeCode: 18 });
    if (bad.validate() || bad.encode(dw24) >= 0) throw Error("bad_val");
    if (sub.sendGripperCommand(bad, drb).status !== 22 || sub.getNextSeq() !== 1n) throw Error("sub_bad");
    if (!cmd.validate() || cmd.encode(dw24) !== 24) throw Error("cmd_enc");
    const dec = robot.KortexGripperFingerCmd.decode(dw24); if (dec === null || dec.gripperModeCode !== cmd.gripperModeCode) throw Error("cmd_dec");
    if (robot.KortexGripperFingerCmd.decode(dw24.subarray(0, 23)) !== null) throw Error("trunc24");
    dw24[0] ^= 0xff;
    if (robot.KortexGripperFingerCmd.decode(dw24) !== null) throw Error("magic24");
    if (sub.sendGripperCommand(cmd, drb).status === 0 || sub.getNextSeq() !== 2n) throw Error("sub_ok");
}
{
    const sub = new robot.KortexFeedbackTelemetryClient(client);
    const cmd = robot.KortexCyclicTelemetry.sample();
    const bad = new robot.KortexCyclicTelemetry({ armStateCode: 66 });
    if (bad.validate() || bad.encode(dw24) >= 0) throw Error("bad_val");
    if (sub.decodeActuatorCyclicFeedback(bad, drb).status !== 22 || sub.getNextSeq() !== 1n) throw Error("sub_bad");
    if (!cmd.validate() || cmd.encode(dw24) !== 24) throw Error("cmd_enc");
    const dec = robot.KortexCyclicTelemetry.decode(dw24); if (dec === null || dec.armStateCode !== cmd.armStateCode) throw Error("cmd_dec");
    if (robot.KortexCyclicTelemetry.decode(dw24.subarray(0, 23)) !== null) throw Error("trunc24");
    dw24[0] ^= 0xff;
    if (robot.KortexCyclicTelemetry.decode(dw24) !== null) throw Error("magic24");
    if (sub.decodeActuatorCyclicFeedback(cmd, drb).status === 0 || sub.getNextSeq() !== 2n) throw Error("sub_ok");
}
const b1 = robot.KortexCyclicActuatorCmd.sample(); const b3 = robot.KortexCyclicTelemetry.sample();
const bw1 = new Uint8Array(24); const bw3 = new Uint8Array(24);
if (b1.encode(bw1) !== 24 || b3.encode(bw3) !== 24) throw Error("batch48");
if (robot.agpPageCount(48n, 24) !== 2n) throw Error("agp_cnt");
const ap0 = new Uint8Array(48); const ap1 = new Uint8Array(48);
if (robot.AgpPage.encode(1, 48n, 0, bw1, ap0) !== 48 || robot.AgpPage.encode(1, 48n, 24, bw3, ap1) !== 48) throw Error("ap_enc");
if (robot.AgpPage.encode(1, 48n, 25, bw1, ap0) >= 0) throw Error("ap_ovf");
const dp0 = robot.AgpPage.decode(ap0); const dp1 = robot.AgpPage.decode(ap1);
if (dp0 === null || dp1 === null || dp0.flags !== 1 || dp0.totalLen !== 48n || dp0.payload.length !== 24 || dp1.pageOffset !== 24) throw Error("ap_dec");
const d1 = robot.KortexCyclicActuatorCmd.decode(dp0.payload); const d3 = robot.KortexCyclicTelemetry.decode(dp1.payload);
if (d1 === null || d3 === null || d1.actuatorIdx !== b1.actuatorIdx || d3.armStateCode !== b3.armStateCode) throw Error("reasm");
if (robot.AgpPage.decode(ap0.subarray(0, 23)) !== null) throw Error("agp short");
ap0[0] = 0x42;
if (robot.AgpPage.decode(ap0) !== null) throw Error("agp magic");
if (robot.MUJOCO_SUBMIT_BYTES !== 288 || robot.MUJOCO_RESULT_BYTES !== 40 || !robot.mujocoAdmitTargetMrad(500) || robot.mujocoAdmitTargetMrad(2000)) throw Error("mj_meta");
if (robot.mujocoComputePdMilli(500, 100, 200) !== 780 || robot.mujocoComputePdMilli(-500, 100, 200) !== -1000) throw Error("mj_pd");
const mjBuf = new Uint8Array(288);
if (robot.mujocoEncodeDriverSubmit(7n, 1000000n, 2000, mjBuf) >= 0) throw Error("mj_rej");
if (robot.mujocoEncodeDriverSubmit(7n, 1000000n, 500, mjBuf) !== 288 || mjBuf[262] !== 0xe0 || mjBuf[263] !== 0x3f) throw Error("mj_enc");
const mjR40 = new Uint8Array(40); mjR40[8] = 16; mjR40[16] = 7;
const mjDec = robot.mujocoDecodeDriverResult(mjR40); if (mjDec === null || mjDec.remoteStatus !== 0n || mjDec.bodyLen !== 16n || mjDec.echoedSeq !== 7n) throw Error("mj_dec");
if (robot.mujocoDecodeDriverResult(mjR40.subarray(0, 23)) !== null) throw Error("mj_short");
