/** Complete franka TypeScript WasmMTE example exercising ObservationRecord, DriverEnvelope, and RobotClient. */
import * as robot from "uwrosv2/platform/franka/robot";

const wsGuest = new Uint8Array([0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00]);
const wsWire = new Uint8Array([0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00]);
const wsBad = new Uint8Array([0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00]);
const sampleBe = new Uint8Array([0x00, 0x00, 0x00, 0x00, 0x3f, 0xf2, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xf0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xe8, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xf0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xd0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xf0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xa0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xb0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xc0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xd0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00]);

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
    if (actual.position !== expected.position) throw Error("position");
    if (actual.desired_position !== expected.desired_position) throw Error("desired_position");
    if (actual.commanded_position !== expected.commanded_position) throw Error("commanded_position");
    if (actual.commanded_velocity !== expected.commanded_velocity) throw Error("commanded_velocity");
    if (actual.commanded_acceleration !== expected.commanded_acceleration) throw Error("commanded_acceleration");
}

checkObs(robot.SAMPLE_FRAME);
checkObs(sampleBe);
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
const gbuf = new Uint8Array(81);
const wbuf = new Uint8Array(85);
const decRes = client.decodeWire(26861737, false, wsWire, gbuf);
if (decRes.status !== 0 || !eqBytes(gbuf, decRes.written, wsGuest)) throw Error("decodeWire");
const encRes = client.encodeWire(26861737, false, gbuf.subarray(0, decRes.written), wbuf);
if (encRes.status !== 0 || !eqBytes(wbuf, encRes.written, wsWire)) throw Error("encodeWire");
if (client.decodeWire(26861737, false, wsBad, gbuf).status === 0) throw Error("badWire accepted");
if (client.rtValidate(26861737, wsWire, gbuf).status !== 0) throw Error("rtValidate");
client.rtCompute(26861737, wsWire.subarray(0, Math.min(wsWire.length, 168)), gbuf);
if (robot.DOMAIN_DOF !== 7 || robot.DOMAIN_CONTROL_HZ !== 1000 || robot.DomainEnums.FRANKA_MODE_OTHER !== 0) throw Error("dom_meta");
if (robot.WIRE_TYPE_COUNT !== 172 || robot.OFFICIAL_RECORD_COUNT !== 200 || robot.ROUTE_COUNT !== 13431) throw Error("parity");
if (robot.hasOfficialRecord("__wros_nonexistent__") || robot.hasRoute("/__wros_nonexistent__")) throw Error("neg");
if (!robot.hasOfficialRecord("unique_identifier_msgs/msg/UUID")) throw Error("rec");
if (!robot.hasRoute("/libfranka/Gripper/readOnce_2f7ea1253d54")) throw Error("route");
if (!robot.hasNativeMethod("franka::Torques::Torques") || robot.hasNativeMethod("__wros_nonexistent__")) throw Error("nm");
if (!robot.hasNativeGroup("franka::ControllerMode")) throw Error("ng");
const dw24 = new Uint8Array(24); const drb = new Uint8Array(32);
{
    const sub = new robot.FrankaModeRecoveryClient(client);
    const cmd = robot.FrankaModeCmd.sample();
    const bad = new robot.FrankaModeCmd({ robotModeReq: 99 });
    if (bad.validate() || bad.encode(dw24) >= 0) throw Error("bad_val");
    if (sub.recoverAndSetCollision(bad, drb).status !== 22 || sub.getNextSeq() !== 1n) throw Error("sub_bad");
    if (!cmd.validate() || cmd.encode(dw24) !== 24) throw Error("cmd_enc");
    const dec = robot.FrankaModeCmd.decode(dw24); if (dec === null || dec.robotModeReq !== cmd.robotModeReq) throw Error("cmd_dec");
    if (robot.FrankaModeCmd.decode(dw24.subarray(0, 23)) !== null) throw Error("trunc24");
    dw24[0] ^= 0xff;
    if (robot.FrankaModeCmd.decode(dw24) !== null) throw Error("magic24");
    if (sub.recoverAndSetCollision(cmd, drb).status === 0 || sub.getNextSeq() !== 2n) throw Error("sub_ok");
}
{
    const sub = new robot.FrankaArmMotionClient(client);
    const cmd = robot.FrankaJointMotionCmd.sample();
    const bad = new robot.FrankaJointMotionCmd({ motionTypeCode: 25 });
    if (bad.validate() || bad.encode(dw24) >= 0) throw Error("bad_val");
    if (sub.sendRtJointCommand(bad, drb).status !== 22 || sub.getNextSeq() !== 1n) throw Error("sub_bad");
    if (!cmd.validate() || cmd.encode(dw24) !== 24) throw Error("cmd_enc");
    const dec = robot.FrankaJointMotionCmd.decode(dw24); if (dec === null || dec.motionTypeCode !== cmd.motionTypeCode) throw Error("cmd_dec");
    if (robot.FrankaJointMotionCmd.decode(dw24.subarray(0, 23)) !== null) throw Error("trunc24");
    dw24[0] ^= 0xff;
    if (robot.FrankaJointMotionCmd.decode(dw24) !== null) throw Error("magic24");
    if (sub.sendRtJointCommand(cmd, drb).status === 0 || sub.getNextSeq() !== 2n) throw Error("sub_ok");
}
{
    const sub = new robot.FrankaGripperClient(client);
    const cmd = robot.FrankaGripperGraspCmd.sample();
    const bad = new robot.FrankaGripperGraspCmd({ gripperOpCode: 16 });
    if (bad.validate() || bad.encode(dw24) >= 0) throw Error("bad_val");
    if (sub.executeGraspAction(bad, drb).status !== 22 || sub.getNextSeq() !== 1n) throw Error("sub_bad");
    if (!cmd.validate() || cmd.encode(dw24) !== 24) throw Error("cmd_enc");
    const dec = robot.FrankaGripperGraspCmd.decode(dw24); if (dec === null || dec.gripperOpCode !== cmd.gripperOpCode) throw Error("cmd_dec");
    if (robot.FrankaGripperGraspCmd.decode(dw24.subarray(0, 23)) !== null) throw Error("trunc24");
    dw24[0] ^= 0xff;
    if (robot.FrankaGripperGraspCmd.decode(dw24) !== null) throw Error("magic24");
    if (sub.executeGraspAction(cmd, drb).status === 0 || sub.getNextSeq() !== 2n) throw Error("sub_ok");
}
{
    const sub = new robot.FrankaModelTelemetryClient(client);
    const cmd = robot.FrankaModelTelemetry.sample();
    const bad = new robot.FrankaModelTelemetry({ robotModeState: 99 });
    if (bad.validate() || bad.encode(dw24) >= 0) throw Error("bad_val");
    if (sub.decodeRobotStateAndElbow(bad, drb).status !== 22 || sub.getNextSeq() !== 1n) throw Error("sub_bad");
    if (!cmd.validate() || cmd.encode(dw24) !== 24) throw Error("cmd_enc");
    const dec = robot.FrankaModelTelemetry.decode(dw24); if (dec === null || dec.robotModeState !== cmd.robotModeState) throw Error("cmd_dec");
    if (robot.FrankaModelTelemetry.decode(dw24.subarray(0, 23)) !== null) throw Error("trunc24");
    dw24[0] ^= 0xff;
    if (robot.FrankaModelTelemetry.decode(dw24) !== null) throw Error("magic24");
    if (sub.decodeRobotStateAndElbow(cmd, drb).status === 0 || sub.getNextSeq() !== 2n) throw Error("sub_ok");
}
const b1 = robot.FrankaJointMotionCmd.sample(); const b3 = robot.FrankaModelTelemetry.sample();
const bw1 = new Uint8Array(24); const bw3 = new Uint8Array(24);
if (b1.encode(bw1) !== 24 || b3.encode(bw3) !== 24) throw Error("batch48");
if (robot.agpPageCount(48n, 24) !== 2n) throw Error("agp_cnt");
const ap0 = new Uint8Array(48); const ap1 = new Uint8Array(48);
if (robot.AgpPage.encode(1, 48n, 0, bw1, ap0) !== 48 || robot.AgpPage.encode(1, 48n, 24, bw3, ap1) !== 48) throw Error("ap_enc");
if (robot.AgpPage.encode(1, 48n, 25, bw1, ap0) >= 0) throw Error("ap_ovf");
const dp0 = robot.AgpPage.decode(ap0); const dp1 = robot.AgpPage.decode(ap1);
if (dp0 === null || dp1 === null || dp0.flags !== 1 || dp0.totalLen !== 48n || dp0.payload.length !== 24 || dp1.pageOffset !== 24) throw Error("ap_dec");
const d1 = robot.FrankaJointMotionCmd.decode(dp0.payload); const d3 = robot.FrankaModelTelemetry.decode(dp1.payload);
if (d1 === null || d3 === null || d1.motionTypeCode !== b1.motionTypeCode || d3.robotModeState !== b3.robotModeState) throw Error("reasm");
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
