// Complete nvidia-isaac-ros Zig guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
const std = @import("std");
const plat = @import("nvidia-isaac-ros");
const robot = plat.robot;

const ws_guest = [_]u8{ 0x02, 0x02, 0x00, 0x00, 0x00, 0xe0, 0x01, 0x00, 0x00, 0x80, 0x02, 0x00, 0x00 };
const ws_wire = [_]u8{ 0x00, 0x01, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0xe0, 0x01, 0x00, 0x00, 0x80, 0x02, 0x00, 0x00 };
const ws_bad = [_]u8{ 0x00, 0x01, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0xe0, 0x01, 0x00, 0x00, 0x80, 0x02, 0x00 };
const sample_be = [_]u8{ 0x00, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02, 0x80 };

fn checkObs(frame: []const u8) void {
    const expected = robot.ObservationRecord.sample();
    const actual = robot.ObservationRecord.decode(frame) orelse @trap();
    if (robot.ObservationRecord.decode(frame[0 .. frame.len - 1]) != null) @trap();
    if (actual.rank != expected.rank) @trap();
    if (actual.dims != expected.dims) @trap();
}

pub fn main() void {
    // Step 1 & 2: ObservationRecord decode/encode verification.
    checkObs(&robot.sample_frame);
    checkObs(&sample_be);
    const sample = robot.ObservationRecord.sample();
    var reenc: [20]u8 = undefined;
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
    var gbuf: [77]u8 = undefined;
    var wbuf: [84]u8 = undefined;
    const gw = client.decodeWire(1, false, &ws_wire, &gbuf) catch @trap();
    if (gw != ws_guest.len or !std.mem.eql(u8, gbuf[0..gw], &ws_guest)) @trap();
    const ww = client.encodeWire(1, false, gbuf[0..gw], &wbuf) catch @trap();
    if (ww != ws_wire.len or !std.mem.eql(u8, wbuf[0..ww], &ws_wire)) @trap();
    if (client.decodeWire(1, false, &ws_bad, &gbuf)) |_| @trap() else |_| {}
    if (robot.domain_dof != 8 or robot.domain_control_hz != 120 or robot.domain_enums.NITROS_GRAPH_UNCONFIGURED != 1) @trap();
    if (robot.wire_type_count != 1 or robot.official_record_count != 18 or robot.route_count != 3) @trap();
    if (robot.hasOfficialRecord("__wros_nonexistent__") or robot.hasRoute("/__wros_nonexistent__")) @trap();
    if (!robot.hasOfficialRecord("isaac_ros_tensor_list_interfaces/TensorShape")) @trap();
    if (!robot.hasRoute("/nvidia_isaac_ros/read")) @trap();
    if (!robot.hasNativeMethod("NitrosNode::onConfigure") or robot.hasNativeMethod("__wros_nonexistent__")) @trap();
    if (!robot.hasNativeGroup("isaac_ros_nitros")) @trap();
    {
        var sub = robot.NitrosGraphLifecycleClient.init(client);
        const cmd = robot.NitrosGraphConfigCmd.sample();
        const bad = robot.NitrosGraphConfigCmd.invalidSample();
        var w24: [24]u8 = undefined;
        var rb: [32]u8 = [_]u8{0} ** 32;
        if (bad.validate() or bad.encode(&w24) != null) @trap();
        if (sub.activateNitrosPipeline(bad, &rb)) |_| @trap() else |err| { if (err != error.InvalidInput or sub.next_seq != 1) @trap(); }
        if (!cmd.validate() or (cmd.encode(&w24) orelse 0) != 24) @trap();
        const drec = robot.NitrosGraphConfigCmd.decode(&w24) orelse @trap();
        if (drec.graph_state_req != cmd.graph_state_req) @trap();
        if (robot.NitrosGraphConfigCmd.decode(w24[0..23]) != null) @trap();
        w24[0] ^= 0xff;
        if (robot.NitrosGraphConfigCmd.decode(&w24) != null) @trap();
        if (sub.activateNitrosPipeline(cmd, &rb)) |_| @trap() else |_| {}
        if (sub.next_seq != 2) @trap();
    }
    {
        var sub = robot.VisualSlamTrackingClient.init(client);
        const cmd = robot.VisualSlamPoseQueryCmd.sample();
        const bad = robot.VisualSlamPoseQueryCmd.invalidSample();
        var w24: [24]u8 = undefined;
        var rb: [32]u8 = [_]u8{0} ** 32;
        if (bad.validate() or bad.encode(&w24) != null) @trap();
        if (sub.runVisualSlamReset(bad, &rb)) |_| @trap() else |err| { if (err != error.InvalidInput or sub.next_seq != 1) @trap(); }
        if (!cmd.validate() or (cmd.encode(&w24) orelse 0) != 24) @trap();
        const drec = robot.VisualSlamPoseQueryCmd.decode(&w24) orelse @trap();
        if (drec.tracking_op_code != cmd.tracking_op_code) @trap();
        if (robot.VisualSlamPoseQueryCmd.decode(w24[0..23]) != null) @trap();
        w24[0] ^= 0xff;
        if (robot.VisualSlamPoseQueryCmd.decode(&w24) != null) @trap();
        if (sub.runVisualSlamReset(cmd, &rb)) |_| @trap() else |_| {}
        if (sub.next_seq != 2) @trap();
    }
    {
        var sub = robot.NvbloxReconstructionClient.init(client);
        const cmd = robot.NvbloxMeshSliceCmd.sample();
        const bad = robot.NvbloxMeshSliceCmd.invalidSample();
        var w24: [24]u8 = undefined;
        var rb: [32]u8 = [_]u8{0} ** 32;
        if (bad.validate() or bad.encode(&w24) != null) @trap();
        if (sub.updateNvbloxEsdfSlice(bad, &rb)) |_| @trap() else |err| { if (err != error.InvalidInput or sub.next_seq != 1) @trap(); }
        if (!cmd.validate() or (cmd.encode(&w24) orelse 0) != 24) @trap();
        const drec = robot.NvbloxMeshSliceCmd.decode(&w24) orelse @trap();
        if (drec.esdf_slice_enable != cmd.esdf_slice_enable) @trap();
        if (robot.NvbloxMeshSliceCmd.decode(w24[0..23]) != null) @trap();
        w24[0] ^= 0xff;
        if (robot.NvbloxMeshSliceCmd.decode(&w24) != null) @trap();
        if (sub.updateNvbloxEsdfSlice(cmd, &rb)) |_| @trap() else |_| {}
        if (sub.next_seq != 2) @trap();
    }
    {
        var sub = robot.NitrosPerfTelemetryClient.init(client);
        const cmd = robot.NitrosPerfTelemetry.sample();
        const bad = robot.NitrosPerfTelemetry.invalidSample();
        var w24: [24]u8 = undefined;
        var rb: [32]u8 = [_]u8{0} ** 32;
        if (bad.validate() or bad.encode(&w24) != null) @trap();
        if (sub.decodeTensorAndSlamMetrics(bad, &rb)) |_| @trap() else |err| { if (err != error.InvalidInput or sub.next_seq != 1) @trap(); }
        if (!cmd.validate() or (cmd.encode(&w24) orelse 0) != 24) @trap();
        const drec = robot.NitrosPerfTelemetry.decode(&w24) orelse @trap();
        if (drec.vslam_state_code != cmd.vslam_state_code) @trap();
        if (robot.NitrosPerfTelemetry.decode(w24[0..23]) != null) @trap();
        w24[0] ^= 0xff;
        if (robot.NitrosPerfTelemetry.decode(&w24) != null) @trap();
        if (sub.decodeTensorAndSlamMetrics(cmd, &rb)) |_| @trap() else |_| {}
        if (sub.next_seq != 2) @trap();
    }
    var batch48: [48]u8 = undefined;
    const b1 = robot.VisualSlamPoseQueryCmd.sample(); const b3 = robot.NitrosPerfTelemetry.sample();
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
    const r1dec = robot.VisualSlamPoseQueryCmd.decode(reasm[0..24]) orelse @trap();
    const r3dec = robot.NitrosPerfTelemetry.decode(reasm[24..48]) orelse @trap();
    if (r1dec.tracking_op_code != b1.tracking_op_code or r3dec.vslam_state_code != b3.vslam_state_code) @trap();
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
