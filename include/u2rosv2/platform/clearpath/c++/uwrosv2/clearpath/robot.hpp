/* C++98+ clearpath interface, ObservationRecord, DriverEnvelope, and RobotClient. */
#pragma once
#include <uwrosv2/clearpath/robot.h>
#include <uwrosv2/clearpath/observation.hpp>

namespace uwrosv2 { namespace clearpath {

using ::u2ros_clearpath_version;
using ::u2ros_clearpath_profile;
using ::u2ros_clearpath_encode;
using ::u2ros_clearpath_decode;
using ::u2ros_clearpath_feedback_submit;
using ::u2ros_clearpath_feedback_take;
using ::u2ros_clearpath_command_submit;
using ::u2ros_clearpath_command_result;

static const uint32_t DEFAULT_VERSION = UWROSV2_CLEARPATH_DEFAULT_VERSION;
static const uint32_t DEFAULT_PROFILE_ID = UWROSV2_CLEARPATH_DEFAULT_PROFILE_ID;
static const uint64_t BIG_ENDIAN_CDR_FLAG = UWROSV2_CLEARPATH_BIG_ENDIAN_CDR;
static const uint64_t RMW_BUFFER_FLAG = UWROSV2_CLEARPATH_RMW_BUFFER;
static const size_t WIRE_TYPE_COUNT = UWROSV2_CLEARPATH_WIRE_TYPE_COUNT;
static const size_t PROFILE_COUNT = UWROSV2_CLEARPATH_PROFILE_COUNT;
static const size_t OFFICIAL_RECORD_COUNT = UWROSV2_CLEARPATH_OFFICIAL_RECORD_COUNT;
static const size_t OFFICIAL_CONSTANT_COUNT = UWROSV2_CLEARPATH_OFFICIAL_CONSTANT_COUNT;
static const size_t ROUTE_COUNT = UWROSV2_CLEARPATH_ROUTE_COUNT;
static const size_t ROUTE_SAMPLE_COUNT = UWROSV2_CLEARPATH_ROUTE_SAMPLE_COUNT;
static const size_t FEEDBACK_ROUTE_COUNT = UWROSV2_CLEARPATH_FEEDBACK_ROUTE_COUNT;
static const size_t COMMAND_ROUTE_COUNT = UWROSV2_CLEARPATH_COMMAND_ROUTE_COUNT;
static const size_t RT_OP_COUNT = UWROSV2_CLEARPATH_RT_OP_COUNT;
static const size_t NATIVE_METHOD_COUNT = UWROSV2_CLEARPATH_NATIVE_METHOD_COUNT;

static inline bool has_official_record(const char *name) { return uwrosv2_clearpath_has_official_record(name) != 0; }
static inline bool has_route(const char *endpoint) { return uwrosv2_clearpath_has_route(endpoint) != 0; }
static inline const char *route_role(const char *endpoint) { return uwrosv2_clearpath_route_role(endpoint); }
static inline uint64_t agp_page_count(uint64_t total_len, uint32_t page_cap) { return uwrosv2_clearpath_agp_page_count(total_len, page_cap); }
static inline const char *rt_op_name(uint32_t type_id) { return uwrosv2_clearpath_rt_op_name(type_id); }

struct AgpPage {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
    static inline size_t encode(uint32_t flags, uint64_t total_len, uint32_t page_offset, const uint8_t *payload, uint32_t page_len, uint8_t *out, size_t capacity) {
        return uwrosv2_clearpath_agp_encode_page(flags, total_len, page_offset, payload, page_len, out, capacity);
    }
    static inline bool decode(const uint8_t *frame, size_t frame_len, AgpPage &out) {
        uwrosv2_clearpath_agp_page_t raw_p;
        if (!uwrosv2_clearpath_agp_decode_page(frame, frame_len, &raw_p)) return false;
        out.flags = raw_p.flags; out.total_len = raw_p.total_len; out.page_offset = raw_p.page_offset;
        out.page_len = raw_p.page_len; out.payload = raw_p.payload;
        return true;
    }
};

struct ObservationRecord {
    uwrosv2_clearpath_observation_t raw;
    static inline ObservationRecord sample() {
        ObservationRecord r; uwrosv2_clearpath_observation_init(&r.raw); return r;
    }
    static inline bool decode(const uint8_t *data, size_t size, ObservationRecord &out) {
        return uwrosv2_clearpath_observation_decode(data, size, &out.raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        return uwrosv2_clearpath_observation_encode(&raw, out, capacity);
    }
};

struct DriverEnvelope {
    static inline size_t encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
        return uwrosv2_clearpath_driver_encode_command(sequence, payload, payload_len, out, capacity);
    }
    static inline bool decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t &sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
        return uwrosv2_clearpath_driver_decode_feedback(frame, frame_len, &sequence_out, payload_out, payload_len_out) != 0;
    }
};

class RobotClient {
    uwrosv2_clearpath_client_t inner_;
public:
    inline explicit RobotClient(uint32_t memory_index = 0u, uint64_t capability = 0ULL)
        : inner_(uwrosv2_clearpath_client_init(memory_index, capability)) {}
    inline uint32_t version() const { return uwrosv2_clearpath_client_version(); }
    inline uint32_t profile() const { return uwrosv2_clearpath_client_profile(); }
    inline uint32_t encode_wire(uint32_t type_id, bool big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_clearpath_client_encode_wire(&inner_, type_id, big_endian ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t decode_wire(uint32_t type_id, bool rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_clearpath_client_decode_wire(&inner_, type_id, rmw_buffer ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_clearpath_client_feedback_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_take(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_clearpath_client_feedback_take(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_clearpath_client_command_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_result(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_clearpath_client_command_result(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_clearpath_client_encode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t decode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_clearpath_client_decode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_clearpath_client_feedback_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_take_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_clearpath_client_feedback_take_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_clearpath_client_command_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_result_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_clearpath_client_command_result_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t submit_command_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_clearpath_client_submit_command_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t submit_feedback_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_clearpath_client_submit_feedback_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_observation_wire(const ObservationRecord &rec, uint32_t type_id, bool big_endian, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        uint8_t raw[1];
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

static const size_t DOMAIN_DOF = UWROSV2_CLEARPATH_DOMAIN_DOF;
static const uint32_t DOMAIN_CONTROL_HZ = UWROSV2_CLEARPATH_DOMAIN_CONTROL_HZ;
static const int32_t CLEARPATH_DOCK_IDLE = UWROSV2_CLEARPATH_CLEARPATH_DOCK_IDLE;
static const int32_t CLEARPATH_DOCK_CHARGING = UWROSV2_CLEARPATH_CLEARPATH_DOCK_CHARGING;
static const int32_t CLEARPATH_DRIVE_CMD_VEL = UWROSV2_CLEARPATH_CLEARPATH_DRIVE_CMD_VEL;
static const int32_t CLEARPATH_ESTOP_ACTIVE = UWROSV2_CLEARPATH_CLEARPATH_ESTOP_ACTIVE;
static const int32_t CLEARPATH_LIGHT_NORMAL = UWROSV2_CLEARPATH_CLEARPATH_LIGHT_NORMAL;
static const int32_t CLEARPATH_LIGHT_NAVIGATE = UWROSV2_CLEARPATH_CLEARPATH_LIGHT_NAVIGATE;
static const int32_t CLEARPATH_LIGHT_ERROR = UWROSV2_CLEARPATH_CLEARPATH_LIGHT_ERROR;
static const int32_t CLEARPATH_STOP_CLEAR = UWROSV2_CLEARPATH_CLEARPATH_STOP_CLEAR;

struct ClearpathPlatformModeCmd {
    static const int32_t MAGIC = INT32_C(1464993281);
    static const size_t WIRE_BYTES = 24u;
    int32_t platform_mode_code;
    int32_t estop_clear_flag;
    int32_t mcu_enable_mask;
    int32_t safety_stop_flag;
    int32_t watchdog_ms;
    static inline ClearpathPlatformModeCmd sample() {
        ClearpathPlatformModeCmd v;
        v.platform_mode_code = INT32_C(1);
        v.estop_clear_flag = INT32_C(1);
        v.mcu_enable_mask = INT32_C(15);
        v.safety_stop_flag = INT32_C(0);
        v.watchdog_ms = INT32_C(250);
        return v;
    }
    inline bool validate() const {
        uwrosv2_clearpath_clearpath_platform_mode_cmd_t raw;
        raw.platform_mode_code = platform_mode_code;
        raw.estop_clear_flag = estop_clear_flag;
        raw.mcu_enable_mask = mcu_enable_mask;
        raw.safety_stop_flag = safety_stop_flag;
        raw.watchdog_ms = watchdog_ms;
        return uwrosv2_clearpath_clearpath_platform_mode_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_clearpath_clearpath_platform_mode_cmd_t raw;
        raw.platform_mode_code = platform_mode_code;
        raw.estop_clear_flag = estop_clear_flag;
        raw.mcu_enable_mask = mcu_enable_mask;
        raw.safety_stop_flag = safety_stop_flag;
        raw.watchdog_ms = watchdog_ms;
        return uwrosv2_clearpath_clearpath_platform_mode_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, ClearpathPlatformModeCmd &out) {
        uwrosv2_clearpath_clearpath_platform_mode_cmd_t raw;
        if (!uwrosv2_clearpath_clearpath_platform_mode_cmd_decode(data, len, &raw)) return false;
        out.platform_mode_code = raw.platform_mode_code;
        out.estop_clear_flag = raw.estop_clear_flag;
        out.mcu_enable_mask = raw.mcu_enable_mask;
        out.safety_stop_flag = raw.safety_stop_flag;
        out.watchdog_ms = raw.watchdog_ms;
        return true;
    }
};

struct ClearpathCmdVelDriveCmd {
    static const int32_t MAGIC = INT32_C(1464993282);
    static const size_t WIRE_BYTES = 24u;
    int32_t kinematics_mode;
    int32_t wheel_mask;
    int32_t vx_mm_s;
    int32_t vy_mm_s;
    int32_t wz_mrad_s;
    static inline ClearpathCmdVelDriveCmd sample() {
        ClearpathCmdVelDriveCmd v;
        v.kinematics_mode = INT32_C(1);
        v.wheel_mask = INT32_C(15);
        v.vx_mm_s = INT32_C(750);
        v.vy_mm_s = INT32_C(0);
        v.wz_mrad_s = INT32_C(400);
        return v;
    }
    inline bool validate() const {
        uwrosv2_clearpath_clearpath_cmd_vel_drive_cmd_t raw;
        raw.kinematics_mode = kinematics_mode;
        raw.wheel_mask = wheel_mask;
        raw.vx_mm_s = vx_mm_s;
        raw.vy_mm_s = vy_mm_s;
        raw.wz_mrad_s = wz_mrad_s;
        return uwrosv2_clearpath_clearpath_cmd_vel_drive_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_clearpath_clearpath_cmd_vel_drive_cmd_t raw;
        raw.kinematics_mode = kinematics_mode;
        raw.wheel_mask = wheel_mask;
        raw.vx_mm_s = vx_mm_s;
        raw.vy_mm_s = vy_mm_s;
        raw.wz_mrad_s = wz_mrad_s;
        return uwrosv2_clearpath_clearpath_cmd_vel_drive_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, ClearpathCmdVelDriveCmd &out) {
        uwrosv2_clearpath_clearpath_cmd_vel_drive_cmd_t raw;
        if (!uwrosv2_clearpath_clearpath_cmd_vel_drive_cmd_decode(data, len, &raw)) return false;
        out.kinematics_mode = raw.kinematics_mode;
        out.wheel_mask = raw.wheel_mask;
        out.vx_mm_s = raw.vx_mm_s;
        out.vy_mm_s = raw.vy_mm_s;
        out.wz_mrad_s = raw.wz_mrad_s;
        return true;
    }
};

struct ClearpathDockLightCmd {
    static const int32_t MAGIC = INT32_C(1464993283);
    static const size_t WIRE_BYTES = 24u;
    int32_t dock_action_code;
    int32_t light_pattern_code;
    int32_t red_lvl;
    int32_t green_lvl;
    int32_t blue_lvl;
    static inline ClearpathDockLightCmd sample() {
        ClearpathDockLightCmd v;
        v.dock_action_code = INT32_C(1);
        v.light_pattern_code = INT32_C(2);
        v.red_lvl = INT32_C(0);
        v.green_lvl = INT32_C(220);
        v.blue_lvl = INT32_C(120);
        return v;
    }
    inline bool validate() const {
        uwrosv2_clearpath_clearpath_dock_light_cmd_t raw;
        raw.dock_action_code = dock_action_code;
        raw.light_pattern_code = light_pattern_code;
        raw.red_lvl = red_lvl;
        raw.green_lvl = green_lvl;
        raw.blue_lvl = blue_lvl;
        return uwrosv2_clearpath_clearpath_dock_light_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_clearpath_clearpath_dock_light_cmd_t raw;
        raw.dock_action_code = dock_action_code;
        raw.light_pattern_code = light_pattern_code;
        raw.red_lvl = red_lvl;
        raw.green_lvl = green_lvl;
        raw.blue_lvl = blue_lvl;
        return uwrosv2_clearpath_clearpath_dock_light_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, ClearpathDockLightCmd &out) {
        uwrosv2_clearpath_clearpath_dock_light_cmd_t raw;
        if (!uwrosv2_clearpath_clearpath_dock_light_cmd_decode(data, len, &raw)) return false;
        out.dock_action_code = raw.dock_action_code;
        out.light_pattern_code = raw.light_pattern_code;
        out.red_lvl = raw.red_lvl;
        out.green_lvl = raw.green_lvl;
        out.blue_lvl = raw.blue_lvl;
        return true;
    }
};

struct ClearpathBmsTelemetry {
    static const int32_t MAGIC = INT32_C(1464993284);
    static const size_t WIRE_BYTES = 24u;
    int32_t dock_state_code;
    int32_t bms_soc_pct;
    int32_t pack_voltage_mv;
    int32_t meas_vx_mm_s;
    int32_t stop_engaged_flag;
    static inline ClearpathBmsTelemetry sample() {
        ClearpathBmsTelemetry v;
        v.dock_state_code = INT32_C(2);
        v.bms_soc_pct = INT32_C(88);
        v.pack_voltage_mv = INT32_C(27800);
        v.meas_vx_mm_s = INT32_C(745);
        v.stop_engaged_flag = INT32_C(0);
        return v;
    }
    inline bool validate() const {
        uwrosv2_clearpath_clearpath_bms_telemetry_t raw;
        raw.dock_state_code = dock_state_code;
        raw.bms_soc_pct = bms_soc_pct;
        raw.pack_voltage_mv = pack_voltage_mv;
        raw.meas_vx_mm_s = meas_vx_mm_s;
        raw.stop_engaged_flag = stop_engaged_flag;
        return uwrosv2_clearpath_clearpath_bms_telemetry_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_clearpath_clearpath_bms_telemetry_t raw;
        raw.dock_state_code = dock_state_code;
        raw.bms_soc_pct = bms_soc_pct;
        raw.pack_voltage_mv = pack_voltage_mv;
        raw.meas_vx_mm_s = meas_vx_mm_s;
        raw.stop_engaged_flag = stop_engaged_flag;
        return uwrosv2_clearpath_clearpath_bms_telemetry_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, ClearpathBmsTelemetry &out) {
        uwrosv2_clearpath_clearpath_bms_telemetry_t raw;
        if (!uwrosv2_clearpath_clearpath_bms_telemetry_decode(data, len, &raw)) return false;
        out.dock_state_code = raw.dock_state_code;
        out.bms_soc_pct = raw.bms_soc_pct;
        out.pack_voltage_mv = raw.pack_voltage_mv;
        out.meas_vx_mm_s = raw.meas_vx_mm_s;
        out.stop_engaged_flag = raw.stop_engaged_flag;
        return true;
    }
};

class ClearpathPlatformModeClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit ClearpathPlatformModeClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t configure_safety_and_drive_mode(const ClearpathPlatformModeCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class ClearpathDriveMotionClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit ClearpathDriveMotionClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t publish_velocity_twist(const ClearpathCmdVelDriveCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class ClearpathDockLightingClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit ClearpathDockLightingClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t trigger_dock_and_lights(const ClearpathDockLightCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class ClearpathBmsTelemetryClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit ClearpathBmsTelemetryClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t decode_dock_and_battery(const ClearpathBmsTelemetry &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_feedback_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

static const size_t MUJOCO_SUBMIT_BYTES = UWROSV2_CLEARPATH_MUJOCO_SUBMIT_BYTES;
static const size_t MUJOCO_RESULT_BYTES = UWROSV2_CLEARPATH_MUJOCO_RESULT_BYTES;
static const uint32_t MUJOCO_STATUS_OUT_OF_RANGE = UWROSV2_CLEARPATH_MUJOCO_STATUS_OUT_OF_RANGE;
static const size_t MUJOCO_NQ = UWROSV2_CLEARPATH_MUJOCO_NQ;
static const size_t MUJOCO_NV = UWROSV2_CLEARPATH_MUJOCO_NV;
static const size_t MUJOCO_NU = UWROSV2_CLEARPATH_MUJOCO_NU;
static const size_t MUJOCO_DIRECT_STEPS = UWROSV2_CLEARPATH_MUJOCO_DIRECT_STEPS;
static inline bool has_native_method(const char *name) { return uwrosv2_clearpath_has_native_method(name) != 0; }
static inline bool has_native_group(const char *name) { return uwrosv2_clearpath_has_native_group(name) != 0; }
static inline bool mujoco_admit_target_mrad(int32_t angle_mrad) { return uwrosv2_clearpath_mujoco_admit_target_mrad(angle_mrad) != 0; }
static inline int32_t mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    return uwrosv2_clearpath_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s);
}
static inline size_t mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
    return uwrosv2_clearpath_mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out, cap);
}
static inline bool mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t &status_out, uint64_t &body_len_out, uint64_t &seq_out) {
    return uwrosv2_clearpath_mujoco_decode_driver_result(frame, len, &status_out, &body_len_out, &seq_out) != 0;
}

}}
