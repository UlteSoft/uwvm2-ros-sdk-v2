/*
 * Complete wasi C++ guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/wasi/robot.hpp>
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

using uwrosv2::wasi::ObservationRecord;
using uwrosv2::wasi::DriverEnvelope;
using uwrosv2::wasi::RobotClient;

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    ObservationRecord expected = ObservationRecord::sample();
    ObservationRecord actual;
    if (!ObservationRecord::decode(frame, n, actual)) __builtin_trap();
    if (ObservationRecord::decode(frame, n - 1u, actual)) __builtin_trap();
    if (actual.raw.fs_filetype != expected.raw.fs_filetype) __builtin_trap();
    if (actual.raw.fs_flags != expected.raw.fs_flags) __builtin_trap();
    if (actual.raw.fs_rights_base != expected.raw.fs_rights_base) __builtin_trap();
    if (actual.raw.fs_rights_inheriting != expected.raw.fs_rights_inheriting) __builtin_trap();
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
    if (client.version() != uwrosv2::wasi::DEFAULT_VERSION) __builtin_trap();
    if (client.profile() != uwrosv2::wasi::DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[88];
    uint8_t wbuf[88];
    uint64_t gw = 0u, ww = 0u;
    if (client.decode_wire(UINT32_C(1), false, ws_wire, 24, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 24u || memcmp(gbuf, ws_guest, 24) != 0) __builtin_trap();
    if (client.encode_wire(UINT32_C(1), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 24u || memcmp(wbuf, ws_wire, 24) != 0) __builtin_trap();
    if (client.decode_wire(UINT32_C(1), false, ws_bad, 23, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();
    if (uwrosv2::wasi::DOMAIN_DOF != 8u || uwrosv2::wasi::DOMAIN_CONTROL_HZ != 1000u) __builtin_trap();
    if (uwrosv2::wasi::WASI_RIGHT_FD_READ != INT32_C(2)) __builtin_trap();
    if (uwrosv2::wasi::WIRE_TYPE_COUNT != 1u || uwrosv2::wasi::OFFICIAL_RECORD_COUNT != 18u || uwrosv2::wasi::ROUTE_COUNT != 3u) __builtin_trap();
    if (uwrosv2::wasi::has_official_record("__wros_nonexistent__") || uwrosv2::wasi::has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::wasi::has_official_record("__wasi_fdstat_t")) __builtin_trap();
    if (!uwrosv2::wasi::has_route("/wasi/read")) __builtin_trap();
    if (!uwrosv2::wasi::has_native_method("wasi::args_get") || uwrosv2::wasi::has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::wasi::has_native_group("wasi_snapshot_preview1")) __builtin_trap();
    {
        uwrosv2::wasi::WasiCapabilityGrantClient sub(client);
        uwrosv2::wasi::WasiRightsModeCmd cmd = uwrosv2::wasi::WasiRightsModeCmd::sample();
        uwrosv2::wasi::WasiRightsModeCmd bad = cmd; bad.fd_num = INT32_C(99999);
        uwrosv2::wasi::WasiRightsModeCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.verify_preopen_fd_stat(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::wasi::WasiRightsModeCmd::decode(w24, sizeof w24, dec) || (dec.fd_num != cmd.fd_num || dec.filetype_code != cmd.filetype_code || dec.fdflags_mask != cmd.fdflags_mask || dec.rights_base_mask != cmd.rights_base_mask || dec.noinherit_env_bit != cmd.noinherit_env_bit)) __builtin_trap();
        if (uwrosv2::wasi::WasiRightsModeCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::wasi::WasiRightsModeCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.verify_preopen_fd_stat(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::wasi::WasiDescriptorIoClient sub(client);
        uwrosv2::wasi::WasiFdReadWriteCmd cmd = uwrosv2::wasi::WasiFdReadWriteCmd::sample();
        uwrosv2::wasi::WasiFdReadWriteCmd bad = cmd; bad.fd_num = INT32_C(99999);
        uwrosv2::wasi::WasiFdReadWriteCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.execute_bounded_fd_io(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::wasi::WasiFdReadWriteCmd::decode(w24, sizeof w24, dec) || (dec.fd_num != cmd.fd_num || dec.io_op_code != cmd.io_op_code || dec.iov_len_bytes != cmd.iov_len_bytes || dec.seek_whence_code != cmd.seek_whence_code || dec.seek_offset != cmd.seek_offset)) __builtin_trap();
        if (uwrosv2::wasi::WasiFdReadWriteCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::wasi::WasiFdReadWriteCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.execute_bounded_fd_io(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::wasi::WasiClockPollClient sub(client);
        uwrosv2::wasi::WasiClockPollSubCmd cmd = uwrosv2::wasi::WasiClockPollSubCmd::sample();
        uwrosv2::wasi::WasiClockPollSubCmd bad = cmd; bad.clock_id = INT32_C(20);
        uwrosv2::wasi::WasiClockPollSubCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.sample_clock_and_poll(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::wasi::WasiClockPollSubCmd::decode(w24, sizeof w24, dec) || (dec.clock_id != cmd.clock_id || dec.timeout_us != cmd.timeout_us || dec.precision_us != cmd.precision_us || dec.abs_time_bit != cmd.abs_time_bit || dec.sub_tag_id != cmd.sub_tag_id)) __builtin_trap();
        if (uwrosv2::wasi::WasiClockPollSubCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::wasi::WasiClockPollSubCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.sample_clock_and_poll(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::wasi::WasiFdStatTelemetryClient sub(client);
        uwrosv2::wasi::WasiFdStatTelemetry cmd = uwrosv2::wasi::WasiFdStatTelemetry::sample();
        uwrosv2::wasi::WasiFdStatTelemetry bad = cmd; bad.fs_filetype_code = INT32_C(44);
        uwrosv2::wasi::WasiFdStatTelemetry dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.decode_fd_stat_struct(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::wasi::WasiFdStatTelemetry::decode(w24, sizeof w24, dec) || (dec.fs_filetype_code != cmd.fs_filetype_code || dec.fs_flags_mask != cmd.fs_flags_mask || dec.bytes_xferred != cmd.bytes_xferred || dec.errno_code != cmd.errno_code || dec.monotonic_ticks_us != cmd.monotonic_ticks_us)) __builtin_trap();
        if (uwrosv2::wasi::WasiFdStatTelemetry::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::wasi::WasiFdStatTelemetry::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.decode_fd_stat_struct(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2::wasi::WasiFdReadWriteCmd b1 = uwrosv2::wasi::WasiFdReadWriteCmd::sample();
        uwrosv2::wasi::WasiFdStatTelemetry b3 = uwrosv2::wasi::WasiFdStatTelemetry::sample();
        if (b1.encode(batch48, 24u) != 24u || b3.encode(batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2::wasi::agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2::wasi::AgpPage::encode(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2::wasi::AgpPage::encode(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2::wasi::AgpPage::encode(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2::wasi::AgpPage dp0, dp1;
        if (!uwrosv2::wasi::AgpPage::decode(ap0, sizeof ap0, dp0) || !uwrosv2::wasi::AgpPage::decode(ap1, sizeof ap1, dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2::wasi::WasiFdReadWriteCmd d1; uwrosv2::wasi::WasiFdStatTelemetry d3;
        if (!uwrosv2::wasi::WasiFdReadWriteCmd::decode(reasm, 24u, d1) || !uwrosv2::wasi::WasiFdStatTelemetry::decode(reasm + 24u, 24u, d3)) __builtin_trap();
        if (d1.fd_num != b1.fd_num || d3.fs_filetype_code != b3.fs_filetype_code) __builtin_trap();
        if (uwrosv2::wasi::AgpPage::decode(ap0, 23u, dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2::wasi::AgpPage::decode(ap0, sizeof ap0, dp0)) __builtin_trap();
    }
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (uwrosv2::wasi::MUJOCO_SUBMIT_BYTES != 288u || uwrosv2::wasi::MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2::wasi::mujoco_admit_target_mrad(500) || uwrosv2::wasi::mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2::wasi::mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2::wasi::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2::wasi::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2::wasi::mujoco_decode_driver_result(mj_r40, sizeof mj_r40, mj_st, mj_bl, mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2::wasi::mujoco_decode_driver_result(mj_r40, 23u, mj_st, mj_bl, mj_sq)) __builtin_trap();
    }
}
