/*
 * Complete robotis C++ guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/robotis/robot.hpp>
#include <string.h>

static const uint8_t sample_frame[49] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x05, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x03, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x97, 0xff, 0xff, 0xff, 0x2c, 0x01, 0x00, 0x00, 0x00, 0x00, 0x44,
    0x41
};
static const uint8_t ws_guest[48] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x04, 0x00, 0x00, 0x00, 0x62, 0x61, 0x73, 0x65, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_wire[48] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x04, 0x00, 0x00, 0x00, 0x62, 0x61, 0x73, 0x65, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_bad[47] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x04, 0x00, 0x00, 0x00, 0x62, 0x61, 0x73, 0x65, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};

using uwrosv2::robotis::ObservationRecord;
using uwrosv2::robotis::DriverEnvelope;
using uwrosv2::robotis::RobotClient;

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    ObservationRecord expected = ObservationRecord::sample();
    ObservationRecord actual;
    if (!ObservationRecord::decode(frame, n, actual)) __builtin_trap();
    if (ObservationRecord::decode(frame, n - 1u, actual)) __builtin_trap();
    if (actual.raw.bumper != expected.raw.bumper) __builtin_trap();
    if (actual.raw.left_encoder != expected.raw.left_encoder) __builtin_trap();
    if (actual.raw.right_encoder != expected.raw.right_encoder) __builtin_trap();
    if (actual.raw.battery != expected.raw.battery) __builtin_trap();
}

extern "C" void _start(void) UWROSV2_OBS_NOEXCEPT {
    check_obs(sample_frame, sizeof sample_frame);
    ObservationRecord sample = ObservationRecord::sample();
    uint8_t reencoded[sizeof sample_frame];
    if (sample.encode(reencoded, sizeof reencoded) != sizeof sample_frame) __builtin_trap();
    if (memcmp(reencoded, sample_frame, sizeof sample_frame) != 0) __builtin_trap();

    const uint8_t cmd_payload[4] = {0x11u, 0x22u, 0x33u, 0x44u};
    uint8_t env[12];
    size_t elen = DriverEnvelope::encode_command(UINT64_C(42), cmd_payload, sizeof cmd_payload, env, sizeof env);
    if (elen != sizeof env) __builtin_trap();
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!DriverEnvelope::decode_feedback(env, elen, seq, &back, &blen)) __builtin_trap();
    if (seq != UINT64_C(42) || blen != sizeof cmd_payload || memcmp(back, cmd_payload, sizeof cmd_payload) != 0) __builtin_trap();
    if (DriverEnvelope::decode_feedback(env, 7u, seq, &back, &blen)) __builtin_trap();

    RobotClient client;
    if (client.version() != uwrosv2::robotis::DEFAULT_VERSION) __builtin_trap();
    if (client.profile() != uwrosv2::robotis::DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[112];
    uint8_t wbuf[112];
    uint64_t gw = 0u, ww = 0u;
    if (client.decode_wire(UINT32_C(1), false, ws_wire, 48, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 48u || memcmp(gbuf, ws_guest, 48) != 0) __builtin_trap();
    if (client.encode_wire(UINT32_C(1), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 48u || memcmp(wbuf, ws_wire, 48) != 0) __builtin_trap();
    if (client.decode_wire(UINT32_C(1), false, ws_bad, 47, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();
    if (uwrosv2::robotis::DOMAIN_DOF != 6u || uwrosv2::robotis::DOMAIN_CONTROL_HZ != 250u) __builtin_trap();
    if (uwrosv2::robotis::DXL_TORQUE_DISABLE != INT32_C(0)) __builtin_trap();
    if (uwrosv2::robotis::WIRE_TYPE_COUNT != 1u || uwrosv2::robotis::OFFICIAL_RECORD_COUNT != 18u || uwrosv2::robotis::ROUTE_COUNT != 6u) __builtin_trap();
    if (uwrosv2::robotis::has_official_record("__wros_nonexistent__") || uwrosv2::robotis::has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::robotis::has_official_record("turtlebot3_msgs/SensorState")) __builtin_trap();
    if (!uwrosv2::robotis::has_route("/robotis/read")) __builtin_trap();
    if (!uwrosv2::robotis::has_native_method("PortHandler::openPort") || uwrosv2::robotis::has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::robotis::has_native_group("dynamixel_sdk")) __builtin_trap();
    {
        uwrosv2::robotis::DynamixelTorqueModeClient sub(client);
        uwrosv2::robotis::DynamixelOperatingModeCmd cmd = uwrosv2::robotis::DynamixelOperatingModeCmd::sample();
        uwrosv2::robotis::DynamixelOperatingModeCmd bad = cmd; bad.dxl_motor_id = INT32_C(300);
        uwrosv2::robotis::DynamixelOperatingModeCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.set_operating_mode_and_torque(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::robotis::DynamixelOperatingModeCmd::decode(w24, sizeof w24, dec) || (dec.dxl_motor_id != cmd.dxl_motor_id || dec.operating_mode != cmd.operating_mode || dec.torque_enable_bit != cmd.torque_enable_bit || dec.protocol_ver != cmd.protocol_ver || dec.baudrate_code != cmd.baudrate_code)) __builtin_trap();
        if (uwrosv2::robotis::DynamixelOperatingModeCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::robotis::DynamixelOperatingModeCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.set_operating_mode_and_torque(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::robotis::DynamixelSyncWriteClient sub(client);
        uwrosv2::robotis::DynamixelSyncGoalCmd cmd = uwrosv2::robotis::DynamixelSyncGoalCmd::sample();
        uwrosv2::robotis::DynamixelSyncGoalCmd bad = cmd; bad.servo_count = INT32_C(64);
        uwrosv2::robotis::DynamixelSyncGoalCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.group_sync_write_goal_positions(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::robotis::DynamixelSyncGoalCmd::decode(w24, sizeof w24, dec) || (dec.servo_count != cmd.servo_count || dec.target_motor_id != cmd.target_motor_id || dec.goal_tick_pos != cmd.goal_tick_pos || dec.profile_vel_ticks != cmd.profile_vel_ticks || dec.goal_current_ma != cmd.goal_current_ma)) __builtin_trap();
        if (uwrosv2::robotis::DynamixelSyncGoalCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::robotis::DynamixelSyncGoalCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.group_sync_write_goal_positions(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::robotis::DynamixelControlTableClient sub(client);
        uwrosv2::robotis::DynamixelRegisterIoCmd cmd = uwrosv2::robotis::DynamixelRegisterIoCmd::sample();
        uwrosv2::robotis::DynamixelRegisterIoCmd bad = cmd; bad.reg_addr = INT32_C(4096);
        uwrosv2::robotis::DynamixelRegisterIoCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.write_control_table_register(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::robotis::DynamixelRegisterIoCmd::decode(w24, sizeof w24, dec) || (dec.reg_addr != cmd.reg_addr || dec.reg_width_bytes != cmd.reg_width_bytes || dec.reg_val != cmd.reg_val || dec.tb3_sound_id != cmd.tb3_sound_id || dec.led_status_bit != cmd.led_status_bit)) __builtin_trap();
        if (uwrosv2::robotis::DynamixelRegisterIoCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::robotis::DynamixelRegisterIoCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.write_control_table_register(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::robotis::DynamixelBusTelemetryClient sub(client);
        uwrosv2::robotis::DynamixelBusTelemetry cmd = uwrosv2::robotis::DynamixelBusTelemetry::sample();
        uwrosv2::robotis::DynamixelBusTelemetry bad = cmd; bad.bumper_state_mask = INT32_C(128);
        uwrosv2::robotis::DynamixelBusTelemetry dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.decode_turtle_bot3_sensor_state(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::robotis::DynamixelBusTelemetry::decode(w24, sizeof w24, dec) || (dec.bumper_state_mask != cmd.bumper_state_mask || dec.batt_voltage_mv != cmd.batt_voltage_mv || dec.left_enc_ticks != cmd.left_enc_ticks || dec.right_enc_ticks != cmd.right_enc_ticks || dec.hw_err_status != cmd.hw_err_status)) __builtin_trap();
        if (uwrosv2::robotis::DynamixelBusTelemetry::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::robotis::DynamixelBusTelemetry::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.decode_turtle_bot3_sensor_state(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2::robotis::DynamixelSyncGoalCmd b1 = uwrosv2::robotis::DynamixelSyncGoalCmd::sample();
        uwrosv2::robotis::DynamixelBusTelemetry b3 = uwrosv2::robotis::DynamixelBusTelemetry::sample();
        if (b1.encode(batch48, 24u) != 24u || b3.encode(batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2::robotis::agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2::robotis::AgpPage::encode(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2::robotis::AgpPage::encode(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2::robotis::AgpPage::encode(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2::robotis::AgpPage dp0, dp1;
        if (!uwrosv2::robotis::AgpPage::decode(ap0, sizeof ap0, dp0) || !uwrosv2::robotis::AgpPage::decode(ap1, sizeof ap1, dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2::robotis::DynamixelSyncGoalCmd d1; uwrosv2::robotis::DynamixelBusTelemetry d3;
        if (!uwrosv2::robotis::DynamixelSyncGoalCmd::decode(reasm, 24u, d1) || !uwrosv2::robotis::DynamixelBusTelemetry::decode(reasm + 24u, 24u, d3)) __builtin_trap();
        if (d1.servo_count != b1.servo_count || d3.bumper_state_mask != b3.bumper_state_mask) __builtin_trap();
        if (uwrosv2::robotis::AgpPage::decode(ap0, 23u, dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2::robotis::AgpPage::decode(ap0, sizeof ap0, dp0)) __builtin_trap();
    }
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (uwrosv2::robotis::MUJOCO_SUBMIT_BYTES != 288u || uwrosv2::robotis::MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2::robotis::mujoco_admit_target_mrad(500) || uwrosv2::robotis::mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2::robotis::mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2::robotis::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2::robotis::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2::robotis::mujoco_decode_driver_result(mj_r40, sizeof mj_r40, mj_st, mj_bl, mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2::robotis::mujoco_decode_driver_result(mj_r40, 23u, mj_st, mj_bl, mj_sq)) __builtin_trap();
    }
}
