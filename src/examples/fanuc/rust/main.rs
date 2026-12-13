//! Complete fanuc no_std Rust guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
#![no_std]

#[cfg(target_arch = "wasm32")]
use core::arch::wasm32::unreachable;
#[cfg(target_arch = "wasm64")]
use wros_runtime::abort as unreachable;
use core::{hint::black_box, panic::PanicInfo};
use wros_observation::*;

#[panic_handler]
fn panic(_: &PanicInfo) -> ! { unreachable() }

const WS_GUEST: &[u8] = &[0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00];
const WS_WIRE: &[u8] = &[0x00, 0x01, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00];
const WS_BAD: &[u8] = &[0x00, 0x01, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00];
const SAMPLE_BE: &[u8] = &[0x00, 0x00, 0x00, 0x00, 0xc0, 0x20, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x41, 0x04, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbe, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02];

fn check_obs(frame: &[u8]) {
    let expected = ObservationRecord::sample();
    let actual = ObservationRecord::decode(frame).unwrap_or_else(|| unreachable());
    if actual != expected { unreachable(); }
    if ObservationRecord::decode(&frame[..frame.len() - 1]).is_some() { unreachable(); }
}

#[no_mangle]
pub extern "C" fn _start() {
    // Step 1 & 2: Decode canonical and big-endian CDR frames and verify encode round-trip.
    check_obs(black_box(&SAMPLE_FRAME));
    check_obs(black_box(SAMPLE_BE));
    let sample = ObservationRecord::sample();
    let mut reenc = [0u8; 32];
    if sample.encode(&mut reenc) != Some(SAMPLE_FRAME.len()) || reenc != SAMPLE_FRAME { unreachable(); }

    // Step 3: Verify DriverEnvelope encode/decode and short-frame rejection.
    let cmd = [0x11u8, 0x22u8, 0x33u8, 0x44u8];
    let mut env = [0u8; 12];
    let elen = DriverEnvelope::encode_command(42, &cmd, &mut env).unwrap_or_else(|| unreachable());
    let (seq, back) = DriverEnvelope::decode_feedback(&env[..elen]).unwrap_or_else(|| unreachable());
    if seq != 42 || back != cmd { unreachable(); }
    if DriverEnvelope::decode_feedback(&env[..7]).is_some() { unreachable(); }

    // Step 4: Live RobotClient host version, profile, wire transcoding, and error paths.
    let client = RobotClient::new(0, 0);
    if client.version() != DEFAULT_VERSION { unreachable(); }
    if client.profile() != DEFAULT_PROFILE_ID { unreachable(); }
    let mut gbuf = [0u8; 74];
    let mut wbuf = [0u8; 80];
    let gw = client.decode_wire(7549850, false, WS_WIRE, &mut gbuf).unwrap_or_else(|_| unreachable());
    if gw != WS_GUEST.len() || &gbuf[..gw] != WS_GUEST { unreachable(); }
    let ww = client.encode_wire(7549850, false, &gbuf[..gw], &mut wbuf).unwrap_or_else(|_| unreachable());
    if ww != WS_WIRE.len() || &wbuf[..ww] != WS_WIRE { unreachable(); }
    if client.decode_wire(7549850, false, WS_BAD, &mut gbuf).is_ok() { unreachable(); }
    // Phase 1-5: Domain kinematics, 4 subsystem clients, and 48-byte 2-page AGP\1 batch.
    if DOMAIN_DOF != 6 || DOMAIN_CONTROL_HZ != 125 || FANUC_RMI_CONNECT != 1 { unreachable(); }
    if WIRE_TYPE_COUNT != 151 || OFFICIAL_RECORD_COUNT != 151 || ROUTE_COUNT != 1274 { unreachable(); }
    if has_official_record("__wros_nonexistent__") || has_route("/__wros_nonexistent__") { unreachable(); }
    if !has_official_record("action_msgs/msg/GoalInfo") { unreachable(); }
    if !has_route("/feedback_states") { unreachable(); }
    if !has_native_method("fanuc_stream/msg/CommandPacket") || has_native_method("__wros_nonexistent__") { unreachable(); }
    if !has_native_group("fanuc_stream") { unreachable(); }
    {
        let mut sub = FanucRmiControllerClient::new(client);
        let cmd = FanucRmiModeCmd::sample();
        let bad = FanucRmiModeCmd::invalid_sample();
        let mut w24 = [0u8; 24];
        let mut rb = [0u8; 32];
        if bad.validate() || bad.encode(&mut w24).is_some() { unreachable(); }
        if sub.initialize_rmi_and_start_stream(&bad, &mut rb) != Err(22) || sub.next_seq != 1 { unreachable(); }
        if !cmd.validate() || cmd.encode(&mut w24) != Some(24) { unreachable(); }
        if FanucRmiModeCmd::decode(&w24) != Some(cmd) || FanucRmiModeCmd::decode(&w24[..23]).is_some() { unreachable(); }
        w24[0] ^= 0xff;
        if FanucRmiModeCmd::decode(&w24).is_some() { unreachable(); }
        if sub.initialize_rmi_and_start_stream(&cmd, &mut rb).is_ok() || sub.next_seq != 2 { unreachable(); }
    }
    {
        let mut sub = FanucStreamMotionClient::new(client);
        let cmd = FanucStreamJointCmd::sample();
        let bad = FanucStreamJointCmd::invalid_sample();
        let mut w24 = [0u8; 24];
        let mut rb = [0u8; 32];
        if bad.validate() || bad.encode(&mut w24).is_some() { unreachable(); }
        if sub.send_stream_joint_command(&bad, &mut rb) != Err(22) || sub.next_seq != 1 { unreachable(); }
        if !cmd.validate() || cmd.encode(&mut w24) != Some(24) { unreachable(); }
        if FanucStreamJointCmd::decode(&w24) != Some(cmd) || FanucStreamJointCmd::decode(&w24[..23]).is_some() { unreachable(); }
        w24[0] ^= 0xff;
        if FanucStreamJointCmd::decode(&w24).is_some() { unreachable(); }
        if sub.send_stream_joint_command(&cmd, &mut rb).is_ok() || sub.next_seq != 2 { unreachable(); }
    }
    {
        let mut sub = FanucToolIoRegisterClient::new(client);
        let cmd = FanucToolIoRegCmd::sample();
        let bad = FanucToolIoRegCmd::invalid_sample();
        let mut w24 = [0u8; 24];
        let mut rb = [0u8; 32];
        if bad.validate() || bad.encode(&mut w24).is_some() { unreachable(); }
        if sub.write_register_or_dout(&bad, &mut rb) != Err(22) || sub.next_seq != 1 { unreachable(); }
        if !cmd.validate() || cmd.encode(&mut w24) != Some(24) { unreachable(); }
        if FanucToolIoRegCmd::decode(&w24) != Some(cmd) || FanucToolIoRegCmd::decode(&w24[..23]).is_some() { unreachable(); }
        w24[0] ^= 0xff;
        if FanucToolIoRegCmd::decode(&w24).is_some() { unreachable(); }
        if sub.write_register_or_dout(&cmd, &mut rb).is_ok() || sub.next_seq != 2 { unreachable(); }
    }
    {
        let mut sub = FanucStreamStatusClient::new(client);
        let cmd = FanucStreamStatusTelemetry::sample();
        let bad = FanucStreamStatusTelemetry::invalid_sample();
        let mut w24 = [0u8; 24];
        let mut rb = [0u8; 32];
        if bad.validate() || bad.encode(&mut w24).is_some() { unreachable(); }
        if sub.read_force_and_stream_status(&bad, &mut rb) != Err(22) || sub.next_seq != 1 { unreachable(); }
        if !cmd.validate() || cmd.encode(&mut w24) != Some(24) { unreachable(); }
        if FanucStreamStatusTelemetry::decode(&w24) != Some(cmd) || FanucStreamStatusTelemetry::decode(&w24[..23]).is_some() { unreachable(); }
        w24[0] ^= 0xff;
        if FanucStreamStatusTelemetry::decode(&w24).is_some() { unreachable(); }
        if sub.read_force_and_stream_status(&cmd, &mut rb).is_ok() || sub.next_seq != 2 { unreachable(); }
    }
    let mut batch48 = [0u8; 48];
    let b1 = FanucStreamJointCmd::sample(); let b3 = FanucStreamStatusTelemetry::sample();
    if b1.encode(&mut batch48[..24]) != Some(24) || b3.encode(&mut batch48[24..]) != Some(24) { unreachable(); }
    if agp_page_count(48, 24) != 2 { unreachable(); }
    let mut ap0 = [0u8; 48]; let mut ap1 = [0u8; 48];
    if AgpPage::encode(1, 48, 0, &batch48[..24], &mut ap0) != Some(48) { unreachable(); }
    if AgpPage::encode(1, 48, 24, &batch48[24..], &mut ap1) != Some(48) { unreachable(); }
    if AgpPage::encode(1, 48, 25, &batch48[..24], &mut ap0).is_some() { unreachable(); }
    let dp0 = AgpPage::decode(&ap0).unwrap_or_else(|| unreachable());
    let dp1 = AgpPage::decode(&ap1).unwrap_or_else(|| unreachable());
    if dp0.flags != 1 || dp0.total_len != 48 || dp0.payload.len() != 24 || dp1.page_offset != 24 { unreachable(); }
    let mut reasm = [0u8; 48];
    reasm[..24].copy_from_slice(dp0.payload); reasm[24..].copy_from_slice(dp1.payload);
    if FanucStreamJointCmd::decode(&reasm[..24]) != Some(b1) || FanucStreamStatusTelemetry::decode(&reasm[24..]) != Some(b3) { unreachable(); }
    if AgpPage::decode(&ap0[..23]).is_some() { unreachable(); }
    ap0[0] = 0x42;
    if AgpPage::decode(&ap0).is_some() { unreachable(); }
    if MUJOCO_SUBMIT_BYTES != 288 || MUJOCO_RESULT_BYTES != 40 || !mujoco_admit_target_mrad(500) || mujoco_admit_target_mrad(2000) { unreachable(); }
    if mujoco_compute_pd_milli(500, 100, 200) != 780 || mujoco_compute_pd_milli(-500, 100, 200) != -1000 { unreachable(); }
    let mut mj_buf = [0u8; 288];
    if mujoco_encode_driver_submit(7, 1_000_000, 2000, &mut mj_buf).is_some() { unreachable(); }
    if mujoco_encode_driver_submit(7, 1_000_000, 500, &mut mj_buf) != Some(288) || mj_buf[262] != 0xe0 || mj_buf[263] != 0x3f { unreachable(); }
    let mut mj_r40 = [0u8; 40]; mj_r40[8] = 16; mj_r40[16] = 7;
    match mujoco_decode_driver_result(&mj_r40) {
        Some(res) => if res.remote_status != 0 || res.body_len != 16 || res.echoed_seq != 7 { unreachable(); },
        None => unreachable(),
    }
    if mujoco_decode_driver_result(&mj_r40[..23]).is_some() { unreachable(); }
}
