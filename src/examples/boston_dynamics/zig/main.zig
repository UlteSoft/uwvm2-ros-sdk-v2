// Complete boston_dynamics Zig guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
const std = @import("std");
const plat = @import("boston_dynamics");
const robot = plat.robot;

const ws_guest = [_]u8{ 0x0a, 0x00 };
const ws_wire = [_]u8{ 0x0a, 0x00 };
const ws_bad = [_]u8{ 0x80 };

fn checkObs(frame: []const u8) void {
    const expected = robot.ObservationRecord.sample();
    const actual = robot.ObservationRecord.decode(frame) orelse @trap();
    if (robot.ObservationRecord.decode(frame[0 .. frame.len - 1]) != null) @trap();
    if (actual.x != expected.x) @trap();
    if (actual.y != expected.y) @trap();
    if (actual.z != expected.z) @trap();
}

pub fn main() void {
    // Step 1 & 2: ObservationRecord decode/encode verification.
    checkObs(&robot.sample_frame);
    const sample = robot.ObservationRecord.sample();
    var reenc: [24]u8 = undefined;
    const n = sample.encode(&reenc) orelse @trap();
    if (n != robot.sample_frame.len or !std.mem.eql(u8, reenc[0..n], &robot.sample_frame)) @trap();

    // Step 3: DriverEnvelope command encode and feedback decode verification.
    const payload = [_]u8{ 0x11, 0x22, 0x33, 0x44 };
    var env: [12]u8 = undefined;
    const elen = robot.DriverEnvelope.encodeCommand(42, &payload, &env) orelse @trap();
    const fb = robot.DriverEnvelope.decodeFeedback(env[0..elen]) orelse @trap();
    if (fb.seq != 42 or !std.mem.eql(u8, fb.payload, &payload)) @trap();
    if (robot.DriverEnvelope.decodeFeedback(env[0..7]) != null) @trap();

    // Step 4: Live RobotClient host version, profile, wire transcoding, and error checks.
    const client = robot.RobotClient.init(0, 0);
    if (client.version() != robot.default_version) @trap();
    if (client.profile() != robot.default_profile_id) @trap();
    var gbuf: [66]u8 = undefined;
    var wbuf: [66]u8 = undefined;
    const gw = client.decodeWire(4709267, false, &ws_wire, &gbuf) catch @trap();
    if (gw != ws_guest.len or !std.mem.eql(u8, gbuf[0..gw], &ws_guest)) @trap();
    const ww = client.encodeWire(4709267, false, gbuf[0..gw], &wbuf) catch @trap();
    if (ww != ws_wire.len or !std.mem.eql(u8, wbuf[0..ww], &ws_wire)) @trap();
    if (client.decodeWire(4709267, false, &ws_bad, &gbuf)) |_| @trap() else |_| {}
    if (robot.domain_dof != 12 or robot.domain_control_hz != 100 or robot.domain_enums.SPOT_LEASE_BODY != 1) @trap();
    if (robot.wire_type_count != 1319 or robot.official_record_count != 1319 or robot.route_count != 599) @trap();
    if (robot.hasOfficialRecord("__wros_nonexistent__") or robot.hasRoute("/__wros_nonexistent__")) @trap();
    if (!robot.hasOfficialRecord("bosdyn.api.AcquireDataRequest")) @trap();
    if (!robot.hasRoute("/body_pose/feedback")) @trap();
    if (!robot.hasNativeMethod("LeaseClient::AcquireLease") or robot.hasNativeMethod("__wros_nonexistent__")) @trap();
    if (!robot.hasNativeGroup("bosdyn.api")) @trap();
    {
        var sub = robot.SpotLeasePowerClient.init(client);
        const cmd = robot.SpotLeasePowerCmd.sample();
        const bad = robot.SpotLeasePowerCmd.invalidSample();
        var w24: [24]u8 = undefined;
        var rb: [32]u8 = [_]u8{0} ** 32;
        if (bad.validate() or bad.encode(&w24) != null) @trap();
        if (sub.acquireLeaseAndPowerOn(bad, &rb)) |_| @trap() else |err| { if (err != error.InvalidInput or sub.next_seq != 1) @trap(); }
        if (!cmd.validate() or (cmd.encode(&w24) orelse 0) != 24) @trap();
        const drec = robot.SpotLeasePowerCmd.decode(&w24) orelse @trap();
        if (drec.lease_resource_code != cmd.lease_resource_code) @trap();
        if (robot.SpotLeasePowerCmd.decode(w24[0..23]) != null) @trap();
        w24[0] ^= 0xff;
        if (robot.SpotLeasePowerCmd.decode(&w24) != null) @trap();
        if (sub.acquireLeaseAndPowerOn(cmd, &rb)) |_| @trap() else |_| {}
        if (sub.next_seq != 2) @trap();
    }
    {
        var sub = robot.SpotMobilityCommandClient.init(client);
        const cmd = robot.SpotSe2VelocityCmd.sample();
        const bad = robot.SpotSe2VelocityCmd.invalidSample();
        var w24: [24]u8 = undefined;
        var rb: [32]u8 = [_]u8{0} ** 32;
        if (bad.validate() or bad.encode(&w24) != null) @trap();
        if (sub.sendSe2VelocityCommand(bad, &rb)) |_| @trap() else |err| { if (err != error.InvalidInput or sub.next_seq != 1) @trap(); }
        if (!cmd.validate() or (cmd.encode(&w24) orelse 0) != 24) @trap();
        const drec = robot.SpotSe2VelocityCmd.decode(&w24) orelse @trap();
        if (drec.gait_mode_code != cmd.gait_mode_code) @trap();
        if (robot.SpotSe2VelocityCmd.decode(w24[0..23]) != null) @trap();
        w24[0] ^= 0xff;
        if (robot.SpotSe2VelocityCmd.decode(&w24) != null) @trap();
        if (sub.sendSe2VelocityCommand(cmd, &rb)) |_| @trap() else |_| {}
        if (sub.next_seq != 2) @trap();
    }
    {
        var sub = robot.SpotArmGripperClient.init(client);
        const cmd = robot.SpotArmClawCmd.sample();
        const bad = robot.SpotArmClawCmd.invalidSample();
        var w24: [24]u8 = undefined;
        var rb: [32]u8 = [_]u8{0} ** 32;
        if (bad.validate() or bad.encode(&w24) != null) @trap();
        if (sub.commandArmClawGripper(bad, &rb)) |_| @trap() else |err| { if (err != error.InvalidInput or sub.next_seq != 1) @trap(); }
        if (!cmd.validate() or (cmd.encode(&w24) orelse 0) != 24) @trap();
        const drec = robot.SpotArmClawCmd.decode(&w24) orelse @trap();
        if (drec.arm_stow_mode != cmd.arm_stow_mode) @trap();
        if (robot.SpotArmClawCmd.decode(w24[0..23]) != null) @trap();
        w24[0] ^= 0xff;
        if (robot.SpotArmClawCmd.decode(&w24) != null) @trap();
        if (sub.commandArmClawGripper(cmd, &rb)) |_| @trap() else |_| {}
        if (sub.next_seq != 2) @trap();
    }
    {
        var sub = robot.SpotStateMetricsClient.init(client);
        const cmd = robot.SpotMetricsTelemetry.sample();
        const bad = robot.SpotMetricsTelemetry.invalidSample();
        var w24: [24]u8 = undefined;
        var rb: [32]u8 = [_]u8{0} ** 32;
        if (bad.validate() or bad.encode(&w24) != null) @trap();
        if (sub.pollRobotStateAndCloud(bad, &rb)) |_| @trap() else |err| { if (err != error.InvalidInput or sub.next_seq != 1) @trap(); }
        if (!cmd.validate() or (cmd.encode(&w24) orelse 0) != 24) @trap();
        const drec = robot.SpotMetricsTelemetry.decode(&w24) orelse @trap();
        if (drec.power_state_code != cmd.power_state_code) @trap();
        if (robot.SpotMetricsTelemetry.decode(w24[0..23]) != null) @trap();
        w24[0] ^= 0xff;
        if (robot.SpotMetricsTelemetry.decode(&w24) != null) @trap();
        if (sub.pollRobotStateAndCloud(cmd, &rb)) |_| @trap() else |_| {}
        if (sub.next_seq != 2) @trap();
    }
    var batch48: [48]u8 = undefined;
    const b1 = robot.SpotSe2VelocityCmd.sample(); const b3 = robot.SpotMetricsTelemetry.sample();
    if ((b1.encode(batch48[0..24]) orelse 0) != 24 or (b3.encode(batch48[24..48]) orelse 0) != 24) @trap();
    if (robot.agpPageCount(48, 24) != 2) @trap();
    var ap0: [48]u8 = undefined; var ap1: [48]u8 = undefined;
    if ((robot.AgpPage.encode(1, 48, 0, batch48[0..24], &ap0) orelse 0) != 48) @trap();
    if ((robot.AgpPage.encode(1, 48, 24, batch48[24..48], &ap1) orelse 0) != 48) @trap();
    if (robot.AgpPage.encode(1, 48, 25, batch48[0..24], &ap0) != null) @trap();
    const dp0 = robot.AgpPage.decode(&ap0) orelse @trap();
    const dp1 = robot.AgpPage.decode(&ap1) orelse @trap();
    if (dp0.flags != 1 or dp0.total_len != 48 or dp0.payload.len != 24 or dp1.page_offset != 24) @trap();
    var reasm: [48]u8 = undefined;
    @memcpy(reasm[0..24], dp0.payload);
    @memcpy(reasm[24..48], dp1.payload);
    const r1dec = robot.SpotSe2VelocityCmd.decode(reasm[0..24]) orelse @trap();
    const r3dec = robot.SpotMetricsTelemetry.decode(reasm[24..48]) orelse @trap();
    if (r1dec.gait_mode_code != b1.gait_mode_code or r3dec.power_state_code != b3.power_state_code) @trap();
    if (robot.AgpPage.decode(ap0[0..23]) != null) @trap();
    ap0[0] = 0x42;
    if (robot.AgpPage.decode(&ap0) != null) @trap();
    if (robot.mujoco_submit_bytes != 288 or robot.mujoco_result_bytes != 40 or !robot.mujocoAdmitTargetMrad(500) or robot.mujocoAdmitTargetMrad(2000)) @trap();
    if (robot.mujocoComputePdMilli(500, 100, 200) != 780 or robot.mujocoComputePdMilli(-500, 100, 200) != -1000) @trap();
    var mj_buf: [288]u8 = undefined;
    if (robot.mujocoEncodeDriverSubmit(7, 1_000_000, 2000, &mj_buf) != null) @trap();
    if ((robot.mujocoEncodeDriverSubmit(7, 1_000_000, 500, &mj_buf) orelse 0) != 288 or mj_buf[262] != 0xe0 or mj_buf[263] != 0x3f) @trap();
    var mj_r40 = [_]u8{0} ** 40; mj_r40[8] = 16; mj_r40[16] = 7;
    const mj_dec = robot.mujocoDecodeDriverResult(&mj_r40) orelse @trap();
    if (mj_dec.remote_status != 0 or mj_dec.body_len != 16 or mj_dec.echoed_seq != 7) @trap();
    if (robot.mujocoDecodeDriverResult(mj_r40[0..23]) != null) @trap();
}
