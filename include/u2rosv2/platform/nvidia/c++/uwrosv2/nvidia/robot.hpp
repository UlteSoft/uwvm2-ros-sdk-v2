/* C++98+ nvidia interface, ObservationRecord, DriverEnvelope, and RobotClient. */
#pragma once
#include <uwrosv2/nvidia/robot.h>
#include <uwrosv2/nvidia/observation.hpp>

namespace uwrosv2 { namespace nvidia {

using ::u2ros_nvidia_version;
using ::u2ros_nvidia_profile;
using ::u2ros_nvidia_encode;
using ::u2ros_nvidia_decode;
using ::u2ros_nvidia_feedback_submit;
using ::u2ros_nvidia_feedback_take;
using ::u2ros_nvidia_command_submit;
using ::u2ros_nvidia_command_result;

static const uint32_t DEFAULT_VERSION = UWROSV2_NVIDIA_DEFAULT_VERSION;
static const uint32_t DEFAULT_PROFILE_ID = UWROSV2_NVIDIA_DEFAULT_PROFILE_ID;
static const uint64_t BIG_ENDIAN_CDR_FLAG = UWROSV2_NVIDIA_BIG_ENDIAN_CDR;
static const uint64_t RMW_BUFFER_FLAG = UWROSV2_NVIDIA_RMW_BUFFER;
static const size_t WIRE_TYPE_COUNT = UWROSV2_NVIDIA_WIRE_TYPE_COUNT;
static const size_t PROFILE_COUNT = UWROSV2_NVIDIA_PROFILE_COUNT;
static const size_t OFFICIAL_RECORD_COUNT = UWROSV2_NVIDIA_OFFICIAL_RECORD_COUNT;
static const size_t OFFICIAL_CONSTANT_COUNT = UWROSV2_NVIDIA_OFFICIAL_CONSTANT_COUNT;
static const size_t ROUTE_COUNT = UWROSV2_NVIDIA_ROUTE_COUNT;
static const size_t ROUTE_SAMPLE_COUNT = UWROSV2_NVIDIA_ROUTE_SAMPLE_COUNT;
static const size_t FEEDBACK_ROUTE_COUNT = UWROSV2_NVIDIA_FEEDBACK_ROUTE_COUNT;
static const size_t COMMAND_ROUTE_COUNT = UWROSV2_NVIDIA_COMMAND_ROUTE_COUNT;
static const size_t RT_OP_COUNT = UWROSV2_NVIDIA_RT_OP_COUNT;
static const size_t NATIVE_METHOD_COUNT = UWROSV2_NVIDIA_NATIVE_METHOD_COUNT;

static inline bool has_official_record(const char *name) { return uwrosv2_nvidia_has_official_record(name) != 0; }
static inline bool has_route(const char *endpoint) { return uwrosv2_nvidia_has_route(endpoint) != 0; }
static inline const char *route_role(const char *endpoint) { return uwrosv2_nvidia_route_role(endpoint); }
static inline uint64_t agp_page_count(uint64_t total_len, uint32_t page_cap) { return uwrosv2_nvidia_agp_page_count(total_len, page_cap); }
static inline const char *rt_op_name(uint32_t type_id) { return uwrosv2_nvidia_rt_op_name(type_id); }

struct AgpPage {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
    static inline size_t encode(uint32_t flags, uint64_t total_len, uint32_t page_offset, const uint8_t *payload, uint32_t page_len, uint8_t *out, size_t capacity) {
        return uwrosv2_nvidia_agp_encode_page(flags, total_len, page_offset, payload, page_len, out, capacity);
    }
    static inline bool decode(const uint8_t *frame, size_t frame_len, AgpPage &out) {
        uwrosv2_nvidia_agp_page_t raw_p;
        if (!uwrosv2_nvidia_agp_decode_page(frame, frame_len, &raw_p)) return false;
        out.flags = raw_p.flags; out.total_len = raw_p.total_len; out.page_offset = raw_p.page_offset;
        out.page_len = raw_p.page_len; out.payload = raw_p.payload;
        return true;
    }
};

struct ObservationRecord {
    uwrosv2_nvidia_observation_t raw;
    static inline ObservationRecord sample() {
        ObservationRecord r; uwrosv2_nvidia_observation_init(&r.raw); return r;
    }
    static inline bool decode(const uint8_t *data, size_t size, ObservationRecord &out) {
        return uwrosv2_nvidia_observation_decode(data, size, &out.raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        return uwrosv2_nvidia_observation_encode(&raw, out, capacity);
    }
};

struct DriverEnvelope {
    static inline size_t encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
        return uwrosv2_nvidia_driver_encode_command(sequence, payload, payload_len, out, capacity);
    }
    static inline bool decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t &sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
        return uwrosv2_nvidia_driver_decode_feedback(frame, frame_len, &sequence_out, payload_out, payload_len_out) != 0;
    }
};

class RobotClient {
    uwrosv2_nvidia_client_t inner_;
public:
    inline explicit RobotClient(uint32_t memory_index = 0u, uint64_t capability = 0ULL)
        : inner_(uwrosv2_nvidia_client_init(memory_index, capability)) {}
    inline uint32_t version() const { return uwrosv2_nvidia_client_version(); }
    inline uint32_t profile() const { return uwrosv2_nvidia_client_profile(); }
    inline uint32_t encode_wire(uint32_t type_id, bool big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_nvidia_client_encode_wire(&inner_, type_id, big_endian ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t decode_wire(uint32_t type_id, bool rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_nvidia_client_decode_wire(&inner_, type_id, rmw_buffer ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_nvidia_client_feedback_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_take(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_nvidia_client_feedback_take(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_nvidia_client_command_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_result(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_nvidia_client_command_result(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_nvidia_client_encode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t decode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_nvidia_client_decode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_nvidia_client_feedback_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_take_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_nvidia_client_feedback_take_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_nvidia_client_command_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_result_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_nvidia_client_command_result_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t submit_command_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_nvidia_client_submit_command_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t submit_feedback_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_nvidia_client_submit_feedback_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_observation_wire(const ObservationRecord &rec, uint32_t type_id, bool big_endian, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        uint8_t raw[2048];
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

static const size_t DOMAIN_DOF = UWROSV2_NVIDIA_DOMAIN_DOF;
static const uint32_t DOMAIN_CONTROL_HZ = UWROSV2_NVIDIA_DOMAIN_CONTROL_HZ;
static const int32_t NOVA_STATE_UNCONFIGURED = UWROSV2_NVIDIA_NOVA_STATE_UNCONFIGURED;
static const int32_t NOVA_STATE_ACTIVE = UWROSV2_NVIDIA_NOVA_STATE_ACTIVE;
static const int32_t NOVA_NAV_TELEOP = UWROSV2_NVIDIA_NOVA_NAV_TELEOP;
static const int32_t NOVA_NAV_AUTONOMOUS = UWROSV2_NVIDIA_NOVA_NAV_AUTONOMOUS;
static const int32_t NOVA_HAWK_SYNC_ON = UWROSV2_NVIDIA_NOVA_HAWK_SYNC_ON;
static const int32_t NOVA_LIDAR_XT32 = UWROSV2_NVIDIA_NOVA_LIDAR_XT32;
static const int32_t NOVA_CORRELATE_OK = UWROSV2_NVIDIA_NOVA_CORRELATE_OK;
static const int32_t NOVA_FAULT_NONE = UWROSV2_NVIDIA_NOVA_FAULT_NONE;

struct NovaLifecycleModeCmd {
    static const int32_t MAGIC = INT32_C(1464996865);
    static const size_t WIRE_BYTES = 24u;
    int32_t lifecycle_req_code;
    int32_t nav_mode_code;
    int32_t rmp_drive_enable;
    int32_t sensor_rig_mask;
    int32_t watchdog_ms;
    static inline NovaLifecycleModeCmd sample() {
        NovaLifecycleModeCmd v;
        v.lifecycle_req_code = INT32_C(3);
        v.nav_mode_code = INT32_C(2);
        v.rmp_drive_enable = INT32_C(1);
        v.sensor_rig_mask = INT32_C(15);
        v.watchdog_ms = INT32_C(200);
        return v;
    }
    inline bool validate() const {
        uwrosv2_nvidia_nova_lifecycle_mode_cmd_t raw;
        raw.lifecycle_req_code = lifecycle_req_code;
        raw.nav_mode_code = nav_mode_code;
        raw.rmp_drive_enable = rmp_drive_enable;
        raw.sensor_rig_mask = sensor_rig_mask;
        raw.watchdog_ms = watchdog_ms;
        return uwrosv2_nvidia_nova_lifecycle_mode_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_nvidia_nova_lifecycle_mode_cmd_t raw;
        raw.lifecycle_req_code = lifecycle_req_code;
        raw.nav_mode_code = nav_mode_code;
        raw.rmp_drive_enable = rmp_drive_enable;
        raw.sensor_rig_mask = sensor_rig_mask;
        raw.watchdog_ms = watchdog_ms;
        return uwrosv2_nvidia_nova_lifecycle_mode_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, NovaLifecycleModeCmd &out) {
        uwrosv2_nvidia_nova_lifecycle_mode_cmd_t raw;
        if (!uwrosv2_nvidia_nova_lifecycle_mode_cmd_decode(data, len, &raw)) return false;
        out.lifecycle_req_code = raw.lifecycle_req_code;
        out.nav_mode_code = raw.nav_mode_code;
        out.rmp_drive_enable = raw.rmp_drive_enable;
        out.sensor_rig_mask = raw.sensor_rig_mask;
        out.watchdog_ms = raw.watchdog_ms;
        return true;
    }
};

struct NovaChassisNavCmd {
    static const int32_t MAGIC = INT32_C(1464996866);
    static const size_t WIRE_BYTES = 24u;
    int32_t cmd_priority_code;
    int32_t vx_mm_s;
    int32_t vy_mm_s;
    int32_t wz_mrad_s;
    int32_t wheel_limit_rpm;
    static inline NovaChassisNavCmd sample() {
        NovaChassisNavCmd v;
        v.cmd_priority_code = INT32_C(2);
        v.vx_mm_s = INT32_C(1100);
        v.vy_mm_s = INT32_C(0);
        v.wz_mrad_s = INT32_C(350);
        v.wheel_limit_rpm = INT32_C(180);
        return v;
    }
    inline bool validate() const {
        uwrosv2_nvidia_nova_chassis_nav_cmd_t raw;
        raw.cmd_priority_code = cmd_priority_code;
        raw.vx_mm_s = vx_mm_s;
        raw.vy_mm_s = vy_mm_s;
        raw.wz_mrad_s = wz_mrad_s;
        raw.wheel_limit_rpm = wheel_limit_rpm;
        return uwrosv2_nvidia_nova_chassis_nav_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_nvidia_nova_chassis_nav_cmd_t raw;
        raw.cmd_priority_code = cmd_priority_code;
        raw.vx_mm_s = vx_mm_s;
        raw.vy_mm_s = vy_mm_s;
        raw.wz_mrad_s = wz_mrad_s;
        raw.wheel_limit_rpm = wheel_limit_rpm;
        return uwrosv2_nvidia_nova_chassis_nav_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, NovaChassisNavCmd &out) {
        uwrosv2_nvidia_nova_chassis_nav_cmd_t raw;
        if (!uwrosv2_nvidia_nova_chassis_nav_cmd_decode(data, len, &raw)) return false;
        out.cmd_priority_code = raw.cmd_priority_code;
        out.vx_mm_s = raw.vx_mm_s;
        out.vy_mm_s = raw.vy_mm_s;
        out.wz_mrad_s = raw.wz_mrad_s;
        out.wheel_limit_rpm = raw.wheel_limit_rpm;
        return true;
    }
};

struct NovaSensorSyncCmd {
    static const int32_t MAGIC = INT32_C(1464996867);
    static const size_t WIRE_BYTES = 24u;
    int32_t sync_enable_bit;
    int32_t hawk_fps_hz;
    int32_t lidar_hz;
    int32_t ptp_offset_us;
    int32_t exposure_us;
    static inline NovaSensorSyncCmd sample() {
        NovaSensorSyncCmd v;
        v.sync_enable_bit = INT32_C(1);
        v.hawk_fps_hz = INT32_C(30);
        v.lidar_hz = INT32_C(10);
        v.ptp_offset_us = INT32_C(12);
        v.exposure_us = INT32_C(8500);
        return v;
    }
    inline bool validate() const {
        uwrosv2_nvidia_nova_sensor_sync_cmd_t raw;
        raw.sync_enable_bit = sync_enable_bit;
        raw.hawk_fps_hz = hawk_fps_hz;
        raw.lidar_hz = lidar_hz;
        raw.ptp_offset_us = ptp_offset_us;
        raw.exposure_us = exposure_us;
        return uwrosv2_nvidia_nova_sensor_sync_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_nvidia_nova_sensor_sync_cmd_t raw;
        raw.sync_enable_bit = sync_enable_bit;
        raw.hawk_fps_hz = hawk_fps_hz;
        raw.lidar_hz = lidar_hz;
        raw.ptp_offset_us = ptp_offset_us;
        raw.exposure_us = exposure_us;
        return uwrosv2_nvidia_nova_sensor_sync_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, NovaSensorSyncCmd &out) {
        uwrosv2_nvidia_nova_sensor_sync_cmd_t raw;
        if (!uwrosv2_nvidia_nova_sensor_sync_cmd_decode(data, len, &raw)) return false;
        out.sync_enable_bit = raw.sync_enable_bit;
        out.hawk_fps_hz = raw.hawk_fps_hz;
        out.lidar_hz = raw.lidar_hz;
        out.ptp_offset_us = raw.ptp_offset_us;
        out.exposure_us = raw.exposure_us;
        return true;
    }
};

struct NovaHealthTelemetry {
    static const int32_t MAGIC = INT32_C(1464996868);
    static const size_t WIRE_BYTES = 24u;
    int32_t platform_state_code;
    int32_t left_ticks_delta;
    int32_t right_ticks_delta;
    int32_t correlate_err_us;
    int32_t orin_temp_mc;
    static inline NovaHealthTelemetry sample() {
        NovaHealthTelemetry v;
        v.platform_state_code = INT32_C(3);
        v.left_ticks_delta = INT32_C(2048);
        v.right_ticks_delta = INT32_C(2052);
        v.correlate_err_us = INT32_C(45);
        v.orin_temp_mc = INT32_C(54200);
        return v;
    }
    inline bool validate() const {
        uwrosv2_nvidia_nova_health_telemetry_t raw;
        raw.platform_state_code = platform_state_code;
        raw.left_ticks_delta = left_ticks_delta;
        raw.right_ticks_delta = right_ticks_delta;
        raw.correlate_err_us = correlate_err_us;
        raw.orin_temp_mc = orin_temp_mc;
        return uwrosv2_nvidia_nova_health_telemetry_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_nvidia_nova_health_telemetry_t raw;
        raw.platform_state_code = platform_state_code;
        raw.left_ticks_delta = left_ticks_delta;
        raw.right_ticks_delta = right_ticks_delta;
        raw.correlate_err_us = correlate_err_us;
        raw.orin_temp_mc = orin_temp_mc;
        return uwrosv2_nvidia_nova_health_telemetry_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, NovaHealthTelemetry &out) {
        uwrosv2_nvidia_nova_health_telemetry_t raw;
        if (!uwrosv2_nvidia_nova_health_telemetry_decode(data, len, &raw)) return false;
        out.platform_state_code = raw.platform_state_code;
        out.left_ticks_delta = raw.left_ticks_delta;
        out.right_ticks_delta = raw.right_ticks_delta;
        out.correlate_err_us = raw.correlate_err_us;
        out.orin_temp_mc = raw.orin_temp_mc;
        return true;
    }
};

class NovaSystemLifecycleClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit NovaSystemLifecycleClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t activate_nova_manager(const NovaLifecycleModeCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class NovaOdometryNavClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit NovaOdometryNavClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t send_carter_twist_command(const NovaChassisNavCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class NovaHawkSensorSyncClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit NovaHawkSensorSyncClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t configure_hawk_ptp_sync(const NovaSensorSyncCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class NovaHealthTelemetryClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit NovaHealthTelemetryClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t decode_encoder_ticks(const NovaHealthTelemetry &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_feedback_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

static const size_t MUJOCO_SUBMIT_BYTES = UWROSV2_NVIDIA_MUJOCO_SUBMIT_BYTES;
static const size_t MUJOCO_RESULT_BYTES = UWROSV2_NVIDIA_MUJOCO_RESULT_BYTES;
static const uint32_t MUJOCO_STATUS_OUT_OF_RANGE = UWROSV2_NVIDIA_MUJOCO_STATUS_OUT_OF_RANGE;
static const size_t MUJOCO_NQ = UWROSV2_NVIDIA_MUJOCO_NQ;
static const size_t MUJOCO_NV = UWROSV2_NVIDIA_MUJOCO_NV;
static const size_t MUJOCO_NU = UWROSV2_NVIDIA_MUJOCO_NU;
static const size_t MUJOCO_DIRECT_STEPS = UWROSV2_NVIDIA_MUJOCO_DIRECT_STEPS;
static inline bool has_native_method(const char *name) { return uwrosv2_nvidia_has_native_method(name) != 0; }
static inline bool has_native_group(const char *name) { return uwrosv2_nvidia_has_native_group(name) != 0; }
static inline bool mujoco_admit_target_mrad(int32_t angle_mrad) { return uwrosv2_nvidia_mujoco_admit_target_mrad(angle_mrad) != 0; }
static inline int32_t mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    return uwrosv2_nvidia_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s);
}
static inline size_t mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
    return uwrosv2_nvidia_mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out, cap);
}
static inline bool mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t &status_out, uint64_t &body_len_out, uint64_t &seq_out) {
    return uwrosv2_nvidia_mujoco_decode_driver_result(frame, len, &status_out, &body_len_out, &seq_out) != 0;
}

}}
