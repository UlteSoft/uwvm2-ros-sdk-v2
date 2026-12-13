/*
 * Complete wasi C guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/wasi/robot.h>
#include <string.h>

static const uint8_t sample_frame[24] = {
    0x04, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x42, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00
};
static const uint8_t ws_guest[24] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_wire[24] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_bad[23] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    /* Step 2a: Decode observation frame into strongly-typed ObservationRecord. */
    uwrosv2_wasi_observation_t expected = uwrosv2_wasi_observation_sample();
    uwrosv2_wasi_observation_t actual;
    if (!uwrosv2_wasi_observation_decode(frame, n, &actual)) __builtin_trap();
    if (uwrosv2_wasi_observation_decode(frame, n - 1u, &actual)) __builtin_trap();
    if (actual.fs_filetype != expected.fs_filetype) __builtin_trap();
    if (actual.fs_flags != expected.fs_flags) __builtin_trap();
    if (actual.fs_rights_base != expected.fs_rights_base) __builtin_trap();
    if (actual.fs_rights_inheriting != expected.fs_rights_inheriting) __builtin_trap();
}

void _start(void) UWROSV2_OBS_NOEXCEPT {
    /* Step 1 & 2: Verify canonical and big-endian CDR observation frames + encode round-trip. */
    check_obs(sample_frame, sizeof sample_frame);
    uwrosv2_wasi_observation_t sample = uwrosv2_wasi_observation_sample();
    uint8_t reencoded[sizeof sample_frame];
    if (uwrosv2_wasi_observation_encode(&sample, reencoded, sizeof reencoded) != sizeof sample_frame) __builtin_trap();
    if (memcmp(reencoded, sample_frame, sizeof sample_frame) != 0) __builtin_trap();

    /* Step 3: Verify DriverEnvelope command encode and feedback decode round-trip. */
    const uint8_t cmd_payload[4] = {0x11u, 0x22u, 0x33u, 0x44u};
    uint8_t env[12];
    size_t elen = uwrosv2_wasi_driver_encode_command(UINT64_C(42), cmd_payload, sizeof cmd_payload, env, sizeof env);
    if (elen != sizeof env) __builtin_trap();
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2_wasi_driver_decode_feedback(env, elen, &seq, &back, &blen)) __builtin_trap();
    if (seq != UINT64_C(42) || blen != sizeof cmd_payload || memcmp(back, cmd_payload, sizeof cmd_payload) != 0) __builtin_trap();
    if (uwrosv2_wasi_driver_decode_feedback(env, 7u, &seq, &back, &blen)) __builtin_trap();

    /* Step 4: Verify live RobotClient version/profile, wire decode/encode round-trip, and bad wire rejection. */
    uwrosv2_wasi_client_t client = uwrosv2_wasi_client_init(0u, UINT64_C(0));
    if (uwrosv2_wasi_client_version() != UWROSV2_WASI_DEFAULT_VERSION) __builtin_trap();
    if (uwrosv2_wasi_client_profile() != UWROSV2_WASI_DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[88];
    uint8_t wbuf[88];
    uint64_t gw = 0u, ww = 0u;
    if (uwrosv2_wasi_client_decode_wire(&client, UINT32_C(1), 0, ws_wire, 24, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 24u || memcmp(gbuf, ws_guest, 24) != 0) __builtin_trap();
    if (uwrosv2_wasi_client_encode_wire(&client, UINT32_C(1), 0, gbuf, (size_t)gw, wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 24u || memcmp(wbuf, ws_wire, 24) != 0) __builtin_trap();
    if (uwrosv2_wasi_client_decode_wire(&client, UINT32_C(1), 0, ws_bad, 23, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();

    /* Phase 1: Verify domain kinematics, vendor enums, official API parity counts & routes. */
    if (UWROSV2_WASI_DOMAIN_DOF != 8u || UWROSV2_WASI_DOMAIN_CONTROL_HZ != 1000u) __builtin_trap();
    if (UWROSV2_WASI_WASI_RIGHT_FD_READ != INT32_C(2)) __builtin_trap();
    if (UWROSV2_WASI_WIRE_TYPE_COUNT != 1u || UWROSV2_WASI_OFFICIAL_RECORD_COUNT != 18u || UWROSV2_WASI_ROUTE_COUNT != 3u) __builtin_trap();
    if (uwrosv2_wasi_has_official_record("__wros_nonexistent__") || uwrosv2_wasi_has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_wasi_has_official_record("__wasi_fdstat_t")) __builtin_trap();
    if (!uwrosv2_wasi_has_route("/wasi/read")) __builtin_trap();
    if (!uwrosv2_wasi_has_native_method("wasi::args_get") || uwrosv2_wasi_has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_wasi_has_native_group("wasi_snapshot_preview1")) __builtin_trap();
    /* Phase 2: Subsystem WasiCapabilityGrantClient (wasi_snapshot_preview1::fd_fdstat_get / fd_prestat_get) -> WasiRightsModeCmd */
    {
        uwrosv2_wasi_wasi_capability_grant_client_t sub = uwrosv2_wasi_wasi_capability_grant_client_init(&client);
        uwrosv2_wasi_wasi_rights_mode_cmd_t cmd = uwrosv2_wasi_wasi_rights_mode_cmd_sample();
        uwrosv2_wasi_wasi_rights_mode_cmd_t bad = cmd; bad.fd_num = INT32_C(99999);
        uwrosv2_wasi_wasi_rights_mode_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_wasi_wasi_rights_mode_cmd_validate(&bad) != 0 || uwrosv2_wasi_wasi_rights_mode_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_wasi_wasi_capability_grant_client_verify_preopen_fd_stat(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_wasi_wasi_rights_mode_cmd_validate(&cmd) == 0 || uwrosv2_wasi_wasi_rights_mode_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_wasi_wasi_rights_mode_cmd_decode(w24, sizeof w24, &dec) || (dec.fd_num != cmd.fd_num || dec.filetype_code != cmd.filetype_code || dec.fdflags_mask != cmd.fdflags_mask || dec.rights_base_mask != cmd.rights_base_mask || dec.noinherit_env_bit != cmd.noinherit_env_bit)) __builtin_trap();
        if (uwrosv2_wasi_wasi_rights_mode_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_wasi_wasi_rights_mode_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_wasi_wasi_capability_grant_client_verify_preopen_fd_stat(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 3: Subsystem WasiDescriptorIoClient (wasi_snapshot_preview1::fd_read / fd_write / fd_seek) -> WasiFdReadWriteCmd */
    {
        uwrosv2_wasi_wasi_descriptor_io_client_t sub = uwrosv2_wasi_wasi_descriptor_io_client_init(&client);
        uwrosv2_wasi_wasi_fd_read_write_cmd_t cmd = uwrosv2_wasi_wasi_fd_read_write_cmd_sample();
        uwrosv2_wasi_wasi_fd_read_write_cmd_t bad = cmd; bad.fd_num = INT32_C(99999);
        uwrosv2_wasi_wasi_fd_read_write_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_wasi_wasi_fd_read_write_cmd_validate(&bad) != 0 || uwrosv2_wasi_wasi_fd_read_write_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_wasi_wasi_descriptor_io_client_execute_bounded_fd_io(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_wasi_wasi_fd_read_write_cmd_validate(&cmd) == 0 || uwrosv2_wasi_wasi_fd_read_write_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_wasi_wasi_fd_read_write_cmd_decode(w24, sizeof w24, &dec) || (dec.fd_num != cmd.fd_num || dec.io_op_code != cmd.io_op_code || dec.iov_len_bytes != cmd.iov_len_bytes || dec.seek_whence_code != cmd.seek_whence_code || dec.seek_offset != cmd.seek_offset)) __builtin_trap();
        if (uwrosv2_wasi_wasi_fd_read_write_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_wasi_wasi_fd_read_write_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_wasi_wasi_descriptor_io_client_execute_bounded_fd_io(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 4: Subsystem WasiClockPollClient (wasi_snapshot_preview1::clock_time_get / poll_oneoff) -> WasiClockPollSubCmd */
    {
        uwrosv2_wasi_wasi_clock_poll_client_t sub = uwrosv2_wasi_wasi_clock_poll_client_init(&client);
        uwrosv2_wasi_wasi_clock_poll_sub_cmd_t cmd = uwrosv2_wasi_wasi_clock_poll_sub_cmd_sample();
        uwrosv2_wasi_wasi_clock_poll_sub_cmd_t bad = cmd; bad.clock_id = INT32_C(20);
        uwrosv2_wasi_wasi_clock_poll_sub_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_wasi_wasi_clock_poll_sub_cmd_validate(&bad) != 0 || uwrosv2_wasi_wasi_clock_poll_sub_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_wasi_wasi_clock_poll_client_sample_clock_and_poll(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_wasi_wasi_clock_poll_sub_cmd_validate(&cmd) == 0 || uwrosv2_wasi_wasi_clock_poll_sub_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_wasi_wasi_clock_poll_sub_cmd_decode(w24, sizeof w24, &dec) || (dec.clock_id != cmd.clock_id || dec.timeout_us != cmd.timeout_us || dec.precision_us != cmd.precision_us || dec.abs_time_bit != cmd.abs_time_bit || dec.sub_tag_id != cmd.sub_tag_id)) __builtin_trap();
        if (uwrosv2_wasi_wasi_clock_poll_sub_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_wasi_wasi_clock_poll_sub_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_wasi_wasi_clock_poll_client_sample_clock_and_poll(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5: Subsystem WasiFdStatTelemetryClient (__wasi_fdstat_t) -> WasiFdStatTelemetry */
    {
        uwrosv2_wasi_wasi_fd_stat_telemetry_client_t sub = uwrosv2_wasi_wasi_fd_stat_telemetry_client_init(&client);
        uwrosv2_wasi_wasi_fd_stat_telemetry_t cmd = uwrosv2_wasi_wasi_fd_stat_telemetry_sample();
        uwrosv2_wasi_wasi_fd_stat_telemetry_t bad = cmd; bad.fs_filetype_code = INT32_C(44);
        uwrosv2_wasi_wasi_fd_stat_telemetry_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_wasi_wasi_fd_stat_telemetry_validate(&bad) != 0 || uwrosv2_wasi_wasi_fd_stat_telemetry_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_wasi_wasi_fd_stat_telemetry_client_decode_fd_stat_struct(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_wasi_wasi_fd_stat_telemetry_validate(&cmd) == 0 || uwrosv2_wasi_wasi_fd_stat_telemetry_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_wasi_wasi_fd_stat_telemetry_decode(w24, sizeof w24, &dec) || (dec.fs_filetype_code != cmd.fs_filetype_code || dec.fs_flags_mask != cmd.fs_flags_mask || dec.bytes_xferred != cmd.bytes_xferred || dec.errno_code != cmd.errno_code || dec.monotonic_ticks_us != cmd.monotonic_ticks_us)) __builtin_trap();
        if (uwrosv2_wasi_wasi_fd_stat_telemetry_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_wasi_wasi_fd_stat_telemetry_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_wasi_wasi_fd_stat_telemetry_client_decode_fd_stat_struct(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5b: Multi-page 48-byte AGP\1 batch split, reassembly, and corruption rejection. */
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2_wasi_wasi_fd_read_write_cmd_t b1 = uwrosv2_wasi_wasi_fd_read_write_cmd_sample();
        uwrosv2_wasi_wasi_fd_stat_telemetry_t b3 = uwrosv2_wasi_wasi_fd_stat_telemetry_sample();
        if (uwrosv2_wasi_wasi_fd_read_write_cmd_encode(&b1, batch48, 24u) != 24u) __builtin_trap();
        if (uwrosv2_wasi_wasi_fd_stat_telemetry_encode(&b3, batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2_wasi_agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2_wasi_agp_encode_page(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2_wasi_agp_encode_page(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2_wasi_agp_encode_page(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2_wasi_agp_page_t dp0, dp1;
        if (!uwrosv2_wasi_agp_decode_page(ap0, sizeof ap0, &dp0) || !uwrosv2_wasi_agp_decode_page(ap1, sizeof ap1, &dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2_wasi_wasi_fd_read_write_cmd_t d1; uwrosv2_wasi_wasi_fd_stat_telemetry_t d3;
        if (!uwrosv2_wasi_wasi_fd_read_write_cmd_decode(reasm, 24u, &d1) || !uwrosv2_wasi_wasi_fd_stat_telemetry_decode(reasm + 24u, 24u, &d3)) __builtin_trap();
        if (d1.fd_num != b1.fd_num || d3.fs_filetype_code != b3.fs_filetype_code) __builtin_trap();
        if (uwrosv2_wasi_agp_decode_page(ap0, 23u, &dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2_wasi_agp_decode_page(ap0, sizeof ap0, &dp0)) __builtin_trap();
    }
    /* Phase 6: MuJoCo 3.9.0 protocol, closed-loop PD, 288-byte submit codec & 40-byte result decode. */
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (UWROSV2_WASI_MUJOCO_SUBMIT_BYTES != 288u || UWROSV2_WASI_MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2_wasi_mujoco_admit_target_mrad(500) || uwrosv2_wasi_mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2_wasi_mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2_wasi_mujoco_compute_pd_milli(-500, 100, 200) != -1000) __builtin_trap();
        if (uwrosv2_wasi_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2_wasi_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2_wasi_mujoco_decode_driver_result(mj_r40, sizeof mj_r40, &mj_st, &mj_bl, &mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2_wasi_mujoco_decode_driver_result(mj_r40, 23u, &mj_st, &mj_bl, &mj_sq)) __builtin_trap();
    }
}
