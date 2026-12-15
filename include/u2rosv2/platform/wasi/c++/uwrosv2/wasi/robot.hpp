/* C++98+ wasi interface, ObservationRecord, DriverEnvelope, and RobotClient. */
#pragma once
#include <uwrosv2/wasi/robot.h>
#include <uwrosv2/wasi/observation.hpp>

namespace uwrosv2 { namespace wasi {

using ::u2ros_wasi_version;
using ::u2ros_wasi_profile;
using ::u2ros_wasi_encode;
using ::u2ros_wasi_decode;
using ::u2ros_wasi_feedback_submit;
using ::u2ros_wasi_feedback_take;
using ::u2ros_wasi_command_submit;
using ::u2ros_wasi_command_result;

static const uint32_t DEFAULT_VERSION = UWROSV2_WASI_DEFAULT_VERSION;
static const uint32_t DEFAULT_PROFILE_ID = UWROSV2_WASI_DEFAULT_PROFILE_ID;
static const uint64_t BIG_ENDIAN_CDR_FLAG = UWROSV2_WASI_BIG_ENDIAN_CDR;
static const uint64_t RMW_BUFFER_FLAG = UWROSV2_WASI_RMW_BUFFER;
static const size_t WIRE_TYPE_COUNT = UWROSV2_WASI_WIRE_TYPE_COUNT;
static const size_t PROFILE_COUNT = UWROSV2_WASI_PROFILE_COUNT;
static const size_t OFFICIAL_RECORD_COUNT = UWROSV2_WASI_OFFICIAL_RECORD_COUNT;
static const size_t OFFICIAL_CONSTANT_COUNT = UWROSV2_WASI_OFFICIAL_CONSTANT_COUNT;
static const size_t ROUTE_COUNT = UWROSV2_WASI_ROUTE_COUNT;
static const size_t ROUTE_SAMPLE_COUNT = UWROSV2_WASI_ROUTE_SAMPLE_COUNT;
static const size_t FEEDBACK_ROUTE_COUNT = UWROSV2_WASI_FEEDBACK_ROUTE_COUNT;
static const size_t COMMAND_ROUTE_COUNT = UWROSV2_WASI_COMMAND_ROUTE_COUNT;
static const size_t RT_OP_COUNT = UWROSV2_WASI_RT_OP_COUNT;
static const size_t NATIVE_METHOD_COUNT = UWROSV2_WASI_NATIVE_METHOD_COUNT;

static inline bool has_official_record(const char *name) { return uwrosv2_wasi_has_official_record(name) != 0; }
static inline bool has_route(const char *endpoint) { return uwrosv2_wasi_has_route(endpoint) != 0; }
static inline const char *route_role(const char *endpoint) { return uwrosv2_wasi_route_role(endpoint); }
static inline uint64_t agp_page_count(uint64_t total_len, uint32_t page_cap) { return uwrosv2_wasi_agp_page_count(total_len, page_cap); }
static inline const char *rt_op_name(uint32_t type_id) { return uwrosv2_wasi_rt_op_name(type_id); }

struct AgpPage {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
    static inline size_t encode(uint32_t flags, uint64_t total_len, uint32_t page_offset, const uint8_t *payload, uint32_t page_len, uint8_t *out, size_t capacity) {
        return uwrosv2_wasi_agp_encode_page(flags, total_len, page_offset, payload, page_len, out, capacity);
    }
    static inline bool decode(const uint8_t *frame, size_t frame_len, AgpPage &out) {
        uwrosv2_wasi_agp_page_t raw_p;
        if (!uwrosv2_wasi_agp_decode_page(frame, frame_len, &raw_p)) return false;
        out.flags = raw_p.flags; out.total_len = raw_p.total_len; out.page_offset = raw_p.page_offset;
        out.page_len = raw_p.page_len; out.payload = raw_p.payload;
        return true;
    }
};

struct ObservationRecord {
    uwrosv2_wasi_observation_t raw;
    static inline ObservationRecord sample() {
        ObservationRecord r; uwrosv2_wasi_observation_init(&r.raw); return r;
    }
    static inline bool decode(const uint8_t *data, size_t size, ObservationRecord &out) {
        return uwrosv2_wasi_observation_decode(data, size, &out.raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        return uwrosv2_wasi_observation_encode(&raw, out, capacity);
    }
};

struct DriverEnvelope {
    static inline size_t encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
        return uwrosv2_wasi_driver_encode_command(sequence, payload, payload_len, out, capacity);
    }
    static inline bool decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t &sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
        return uwrosv2_wasi_driver_decode_feedback(frame, frame_len, &sequence_out, payload_out, payload_len_out) != 0;
    }
};

class RobotClient {
    uwrosv2_wasi_client_t inner_;
public:
    inline explicit RobotClient(uint32_t memory_index = 0u, uint64_t capability = 0ULL)
        : inner_(uwrosv2_wasi_client_init(memory_index, capability)) {}
    inline uint32_t version() const { return uwrosv2_wasi_client_version(); }
    inline uint32_t profile() const { return uwrosv2_wasi_client_profile(); }
    inline uint32_t encode_wire(uint32_t type_id, bool big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_wasi_client_encode_wire(&inner_, type_id, big_endian ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t decode_wire(uint32_t type_id, bool rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_wasi_client_decode_wire(&inner_, type_id, rmw_buffer ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_wasi_client_feedback_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_take(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_wasi_client_feedback_take(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_wasi_client_command_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_result(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_wasi_client_command_result(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_wasi_client_encode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t decode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_wasi_client_decode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_wasi_client_feedback_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_take_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_wasi_client_feedback_take_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_wasi_client_command_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_result_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_wasi_client_command_result_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t submit_command_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_wasi_client_submit_command_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t submit_feedback_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_wasi_client_submit_feedback_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_observation_wire(const ObservationRecord &rec, uint32_t type_id, bool big_endian, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        uint8_t raw[24];
        size_t rlen = rec.encode(raw, sizeof raw);
        if (rlen == 0u) return 22u;
        return encode_wire(type_id, big_endian, raw, rlen, dst, dst_cap, written_out);
    }
    inline bool decode_observation(const uint8_t *data, size_t size, ObservationRecord &out) const {
        return ObservationRecord::decode(data, size, out);
    }
    inline size_t encode_observation(const ObservationRecord &rec, uint8_t *out, size_t capacity) const {
        return rec.encode(out, capacity);
    }
};

static const size_t DOMAIN_DOF = UWROSV2_WASI_DOMAIN_DOF;
static const uint32_t DOMAIN_CONTROL_HZ = UWROSV2_WASI_DOMAIN_CONTROL_HZ;
static const int32_t WASI_RIGHT_FD_READ = UWROSV2_WASI_WASI_RIGHT_FD_READ;
static const int32_t WASI_RIGHT_FD_SEEK = UWROSV2_WASI_WASI_RIGHT_FD_SEEK;
static const int32_t WASI_RIGHT_FD_WRITE = UWROSV2_WASI_WASI_RIGHT_FD_WRITE;
static const int32_t WASI_RIGHT_PATH_OPEN = UWROSV2_WASI_WASI_RIGHT_PATH_OPEN;
static const int32_t WASI_CLOCK_REALTIME = UWROSV2_WASI_WASI_CLOCK_REALTIME;
static const int32_t WASI_CLOCK_MONOTONIC = UWROSV2_WASI_WASI_CLOCK_MONOTONIC;
static const int32_t WASI_EVENT_CLOCK = UWROSV2_WASI_WASI_EVENT_CLOCK;
static const int32_t WASI_ERRNO_SUCCESS = UWROSV2_WASI_WASI_ERRNO_SUCCESS;

struct WasiRightsModeCmd {
    static const int32_t MAGIC = INT32_C(1465000705);
    static const size_t WIRE_BYTES = 24u;
    int32_t fd_num;
    int32_t filetype_code;
    int32_t fdflags_mask;
    int32_t rights_base_mask;
    int32_t noinherit_env_bit;
    static inline WasiRightsModeCmd sample() {
        WasiRightsModeCmd v;
        v.fd_num = INT32_C(3);
        v.filetype_code = INT32_C(3);
        v.fdflags_mask = INT32_C(4);
        v.rights_base_mask = INT32_C(8198);
        v.noinherit_env_bit = INT32_C(1);
        return v;
    }
    inline bool validate() const {
        uwrosv2_wasi_wasi_rights_mode_cmd_t raw;
        raw.fd_num = fd_num;
        raw.filetype_code = filetype_code;
        raw.fdflags_mask = fdflags_mask;
        raw.rights_base_mask = rights_base_mask;
        raw.noinherit_env_bit = noinherit_env_bit;
        return uwrosv2_wasi_wasi_rights_mode_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_wasi_wasi_rights_mode_cmd_t raw;
        raw.fd_num = fd_num;
        raw.filetype_code = filetype_code;
        raw.fdflags_mask = fdflags_mask;
        raw.rights_base_mask = rights_base_mask;
        raw.noinherit_env_bit = noinherit_env_bit;
        return uwrosv2_wasi_wasi_rights_mode_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, WasiRightsModeCmd &out) {
        uwrosv2_wasi_wasi_rights_mode_cmd_t raw;
        if (!uwrosv2_wasi_wasi_rights_mode_cmd_decode(data, len, &raw)) return false;
        out.fd_num = raw.fd_num;
        out.filetype_code = raw.filetype_code;
        out.fdflags_mask = raw.fdflags_mask;
        out.rights_base_mask = raw.rights_base_mask;
        out.noinherit_env_bit = raw.noinherit_env_bit;
        return true;
    }
};

struct WasiFdReadWriteCmd {
    static const int32_t MAGIC = INT32_C(1465000706);
    static const size_t WIRE_BYTES = 24u;
    int32_t fd_num;
    int32_t io_op_code;
    int32_t iov_len_bytes;
    int32_t seek_whence_code;
    int32_t seek_offset;
    static inline WasiFdReadWriteCmd sample() {
        WasiFdReadWriteCmd v;
        v.fd_num = INT32_C(1);
        v.io_op_code = INT32_C(1);
        v.iov_len_bytes = INT32_C(4096);
        v.seek_whence_code = INT32_C(0);
        v.seek_offset = INT32_C(0);
        return v;
    }
    inline bool validate() const {
        uwrosv2_wasi_wasi_fd_read_write_cmd_t raw;
        raw.fd_num = fd_num;
        raw.io_op_code = io_op_code;
        raw.iov_len_bytes = iov_len_bytes;
        raw.seek_whence_code = seek_whence_code;
        raw.seek_offset = seek_offset;
        return uwrosv2_wasi_wasi_fd_read_write_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_wasi_wasi_fd_read_write_cmd_t raw;
        raw.fd_num = fd_num;
        raw.io_op_code = io_op_code;
        raw.iov_len_bytes = iov_len_bytes;
        raw.seek_whence_code = seek_whence_code;
        raw.seek_offset = seek_offset;
        return uwrosv2_wasi_wasi_fd_read_write_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, WasiFdReadWriteCmd &out) {
        uwrosv2_wasi_wasi_fd_read_write_cmd_t raw;
        if (!uwrosv2_wasi_wasi_fd_read_write_cmd_decode(data, len, &raw)) return false;
        out.fd_num = raw.fd_num;
        out.io_op_code = raw.io_op_code;
        out.iov_len_bytes = raw.iov_len_bytes;
        out.seek_whence_code = raw.seek_whence_code;
        out.seek_offset = raw.seek_offset;
        return true;
    }
};

struct WasiClockPollSubCmd {
    static const int32_t MAGIC = INT32_C(1465000707);
    static const size_t WIRE_BYTES = 24u;
    int32_t clock_id;
    int32_t timeout_us;
    int32_t precision_us;
    int32_t abs_time_bit;
    int32_t sub_tag_id;
    static inline WasiClockPollSubCmd sample() {
        WasiClockPollSubCmd v;
        v.clock_id = INT32_C(1);
        v.timeout_us = INT32_C(10000);
        v.precision_us = INT32_C(100);
        v.abs_time_bit = INT32_C(0);
        v.sub_tag_id = INT32_C(42);
        return v;
    }
    inline bool validate() const {
        uwrosv2_wasi_wasi_clock_poll_sub_cmd_t raw;
        raw.clock_id = clock_id;
        raw.timeout_us = timeout_us;
        raw.precision_us = precision_us;
        raw.abs_time_bit = abs_time_bit;
        raw.sub_tag_id = sub_tag_id;
        return uwrosv2_wasi_wasi_clock_poll_sub_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_wasi_wasi_clock_poll_sub_cmd_t raw;
        raw.clock_id = clock_id;
        raw.timeout_us = timeout_us;
        raw.precision_us = precision_us;
        raw.abs_time_bit = abs_time_bit;
        raw.sub_tag_id = sub_tag_id;
        return uwrosv2_wasi_wasi_clock_poll_sub_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, WasiClockPollSubCmd &out) {
        uwrosv2_wasi_wasi_clock_poll_sub_cmd_t raw;
        if (!uwrosv2_wasi_wasi_clock_poll_sub_cmd_decode(data, len, &raw)) return false;
        out.clock_id = raw.clock_id;
        out.timeout_us = raw.timeout_us;
        out.precision_us = raw.precision_us;
        out.abs_time_bit = raw.abs_time_bit;
        out.sub_tag_id = raw.sub_tag_id;
        return true;
    }
};

struct WasiFdStatTelemetry {
    static const int32_t MAGIC = INT32_C(1465000708);
    static const size_t WIRE_BYTES = 24u;
    int32_t fs_filetype_code;
    int32_t fs_flags_mask;
    int32_t bytes_xferred;
    int32_t errno_code;
    int32_t monotonic_ticks_us;
    static inline WasiFdStatTelemetry sample() {
        WasiFdStatTelemetry v;
        v.fs_filetype_code = INT32_C(4);
        v.fs_flags_mask = INT32_C(4);
        v.bytes_xferred = INT32_C(4096);
        v.errno_code = INT32_C(0);
        v.monotonic_ticks_us = INT32_C(12500);
        return v;
    }
    inline bool validate() const {
        uwrosv2_wasi_wasi_fd_stat_telemetry_t raw;
        raw.fs_filetype_code = fs_filetype_code;
        raw.fs_flags_mask = fs_flags_mask;
        raw.bytes_xferred = bytes_xferred;
        raw.errno_code = errno_code;
        raw.monotonic_ticks_us = monotonic_ticks_us;
        return uwrosv2_wasi_wasi_fd_stat_telemetry_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_wasi_wasi_fd_stat_telemetry_t raw;
        raw.fs_filetype_code = fs_filetype_code;
        raw.fs_flags_mask = fs_flags_mask;
        raw.bytes_xferred = bytes_xferred;
        raw.errno_code = errno_code;
        raw.monotonic_ticks_us = monotonic_ticks_us;
        return uwrosv2_wasi_wasi_fd_stat_telemetry_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, WasiFdStatTelemetry &out) {
        uwrosv2_wasi_wasi_fd_stat_telemetry_t raw;
        if (!uwrosv2_wasi_wasi_fd_stat_telemetry_decode(data, len, &raw)) return false;
        out.fs_filetype_code = raw.fs_filetype_code;
        out.fs_flags_mask = raw.fs_flags_mask;
        out.bytes_xferred = raw.bytes_xferred;
        out.errno_code = raw.errno_code;
        out.monotonic_ticks_us = raw.monotonic_ticks_us;
        return true;
    }
};

class WasiCapabilityGrantClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit WasiCapabilityGrantClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t verify_preopen_fd_stat(const WasiRightsModeCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class WasiDescriptorIoClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit WasiDescriptorIoClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t execute_bounded_fd_io(const WasiFdReadWriteCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class WasiClockPollClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit WasiClockPollClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t sample_clock_and_poll(const WasiClockPollSubCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class WasiFdStatTelemetryClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit WasiFdStatTelemetryClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t decode_fd_stat_struct(const WasiFdStatTelemetry &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_feedback_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

static const size_t MUJOCO_SUBMIT_BYTES = UWROSV2_WASI_MUJOCO_SUBMIT_BYTES;
static const size_t MUJOCO_RESULT_BYTES = UWROSV2_WASI_MUJOCO_RESULT_BYTES;
static const uint32_t MUJOCO_STATUS_OUT_OF_RANGE = UWROSV2_WASI_MUJOCO_STATUS_OUT_OF_RANGE;
static const size_t MUJOCO_NQ = UWROSV2_WASI_MUJOCO_NQ;
static const size_t MUJOCO_NV = UWROSV2_WASI_MUJOCO_NV;
static const size_t MUJOCO_NU = UWROSV2_WASI_MUJOCO_NU;
static const size_t MUJOCO_DIRECT_STEPS = UWROSV2_WASI_MUJOCO_DIRECT_STEPS;
static inline bool has_native_method(const char *name) { return uwrosv2_wasi_has_native_method(name) != 0; }
static inline bool has_native_group(const char *name) { return uwrosv2_wasi_has_native_group(name) != 0; }
static inline bool mujoco_admit_target_mrad(int32_t angle_mrad) { return uwrosv2_wasi_mujoco_admit_target_mrad(angle_mrad) != 0; }
static inline int32_t mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    return uwrosv2_wasi_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s);
}
static inline size_t mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
    return uwrosv2_wasi_mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out, cap);
}
static inline bool mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t &status_out, uint64_t &body_len_out, uint64_t &seq_out) {
    return uwrosv2_wasi_mujoco_decode_driver_result(frame, len, &status_out, &body_len_out, &seq_out) != 0;
}

}}
