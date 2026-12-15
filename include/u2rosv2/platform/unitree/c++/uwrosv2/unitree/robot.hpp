/* C++98+ unitree interface, ObservationRecord, DriverEnvelope, and RobotClient. */
#pragma once
#include <uwrosv2/unitree/robot.h>
#include <uwrosv2/unitree/observation.hpp>

namespace uwrosv2 { namespace unitree {

using ::u2ros_unitree_version;
using ::u2ros_unitree_profile;
using ::u2ros_unitree_encode;
using ::u2ros_unitree_decode;
using ::u2ros_unitree_feedback_submit;
using ::u2ros_unitree_feedback_take;
using ::u2ros_unitree_command_submit;
using ::u2ros_unitree_command_result;

static const uint32_t DEFAULT_VERSION = UWROSV2_UNITREE_DEFAULT_VERSION;
static const uint32_t DEFAULT_PROFILE_ID = UWROSV2_UNITREE_DEFAULT_PROFILE_ID;
static const uint64_t BIG_ENDIAN_CDR_FLAG = UWROSV2_UNITREE_BIG_ENDIAN_CDR;
static const uint64_t RMW_BUFFER_FLAG = UWROSV2_UNITREE_RMW_BUFFER;
static const size_t WIRE_TYPE_COUNT = UWROSV2_UNITREE_WIRE_TYPE_COUNT;
static const size_t PROFILE_COUNT = UWROSV2_UNITREE_PROFILE_COUNT;
static const size_t OFFICIAL_RECORD_COUNT = UWROSV2_UNITREE_OFFICIAL_RECORD_COUNT;
static const size_t OFFICIAL_CONSTANT_COUNT = UWROSV2_UNITREE_OFFICIAL_CONSTANT_COUNT;
static const size_t ROUTE_COUNT = UWROSV2_UNITREE_ROUTE_COUNT;
static const size_t ROUTE_SAMPLE_COUNT = UWROSV2_UNITREE_ROUTE_SAMPLE_COUNT;
static const size_t FEEDBACK_ROUTE_COUNT = UWROSV2_UNITREE_FEEDBACK_ROUTE_COUNT;
static const size_t COMMAND_ROUTE_COUNT = UWROSV2_UNITREE_COMMAND_ROUTE_COUNT;
static const size_t RT_OP_COUNT = UWROSV2_UNITREE_RT_OP_COUNT;
static const size_t NATIVE_METHOD_COUNT = UWROSV2_UNITREE_NATIVE_METHOD_COUNT;

static inline bool has_official_record(const char *name) { return uwrosv2_unitree_has_official_record(name) != 0; }
static inline bool has_route(const char *endpoint) { return uwrosv2_unitree_has_route(endpoint) != 0; }
static inline const char *route_role(const char *endpoint) { return uwrosv2_unitree_route_role(endpoint); }
static inline uint64_t agp_page_count(uint64_t total_len, uint32_t page_cap) { return uwrosv2_unitree_agp_page_count(total_len, page_cap); }
static inline const char *rt_op_name(uint32_t type_id) { return uwrosv2_unitree_rt_op_name(type_id); }

struct AgpPage {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
    static inline size_t encode(uint32_t flags, uint64_t total_len, uint32_t page_offset, const uint8_t *payload, uint32_t page_len, uint8_t *out, size_t capacity) {
        return uwrosv2_unitree_agp_encode_page(flags, total_len, page_offset, payload, page_len, out, capacity);
    }
    static inline bool decode(const uint8_t *frame, size_t frame_len, AgpPage &out) {
        uwrosv2_unitree_agp_page_t raw_p;
        if (!uwrosv2_unitree_agp_decode_page(frame, frame_len, &raw_p)) return false;
        out.flags = raw_p.flags; out.total_len = raw_p.total_len; out.page_offset = raw_p.page_offset;
        out.page_len = raw_p.page_len; out.payload = raw_p.payload;
        return true;
    }
};

struct ObservationRecord {
    uwrosv2_unitree_observation_t raw;
    static inline ObservationRecord sample() {
        ObservationRecord r; uwrosv2_unitree_observation_init(&r.raw); return r;
    }
    static inline bool decode(const uint8_t *data, size_t size, ObservationRecord &out) {
        return uwrosv2_unitree_observation_decode(data, size, &out.raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        return uwrosv2_unitree_observation_encode(&raw, out, capacity);
    }
};

struct DriverEnvelope {
    static inline size_t encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
        return uwrosv2_unitree_driver_encode_command(sequence, payload, payload_len, out, capacity);
    }
    static inline bool decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t &sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
        return uwrosv2_unitree_driver_decode_feedback(frame, frame_len, &sequence_out, payload_out, payload_len_out) != 0;
    }
};

class RobotClient {
    uwrosv2_unitree_client_t inner_;
public:
    inline explicit RobotClient(uint32_t memory_index = 0u, uint64_t capability = 0ULL)
        : inner_(uwrosv2_unitree_client_init(memory_index, capability)) {}
    inline uint32_t version() const { return uwrosv2_unitree_client_version(); }
    inline uint32_t profile() const { return uwrosv2_unitree_client_profile(); }
    inline uint32_t encode_wire(uint32_t type_id, bool big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_unitree_client_encode_wire(&inner_, type_id, big_endian ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t decode_wire(uint32_t type_id, bool rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_unitree_client_decode_wire(&inner_, type_id, rmw_buffer ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_unitree_client_feedback_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_take(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_unitree_client_feedback_take(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_unitree_client_command_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_result(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_unitree_client_command_result(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_unitree_client_encode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t decode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_unitree_client_decode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_unitree_client_feedback_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_take_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_unitree_client_feedback_take_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_unitree_client_command_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_result_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_unitree_client_command_result_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t submit_command_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_unitree_client_submit_command_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t submit_feedback_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_unitree_client_submit_feedback_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_observation_wire(const ObservationRecord &rec, uint32_t type_id, bool big_endian, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        uint8_t raw[51];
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

static const size_t DOMAIN_DOF = UWROSV2_UNITREE_DOMAIN_DOF;
static const uint32_t DOMAIN_CONTROL_HZ = UWROSV2_UNITREE_DOMAIN_CONTROL_HZ;
static const int32_t UNITREE_SPORT_DAMP = UWROSV2_UNITREE_UNITREE_SPORT_DAMP;
static const int32_t UNITREE_SPORT_BALANCE_STAND = UWROSV2_UNITREE_UNITREE_SPORT_BALANCE_STAND;
static const int32_t UNITREE_SPORT_STAND_UP = UWROSV2_UNITREE_UNITREE_SPORT_STAND_UP;
static const int32_t UNITREE_SPORT_SIT = UWROSV2_UNITREE_UNITREE_SPORT_SIT;
static const int32_t UNITREE_SPORT_SPEED_LEVEL = UWROSV2_UNITREE_UNITREE_SPORT_SPEED_LEVEL;
static const int32_t UNITREE_MOTOR_POS_STOP = UWROSV2_UNITREE_UNITREE_MOTOR_POS_STOP;
static const int32_t UNITREE_VUI_GREEN = UWROSV2_UNITREE_UNITREE_VUI_GREEN;
static const int32_t UNITREE_BMS_ACTIVE = UWROSV2_UNITREE_UNITREE_BMS_ACTIVE;

struct UnitreeSportModeCmd {
    static const int32_t MAGIC = INT32_C(1465000193);
    static const size_t WIRE_BYTES = 24u;
    int32_t sport_api_id;
    int32_t speed_level;
    int32_t vx_mm_s;
    int32_t vy_mm_s;
    int32_t vyaw_mrad_s;
    static inline UnitreeSportModeCmd sample() {
        UnitreeSportModeCmd v;
        v.sport_api_id = INT32_C(1004);
        v.speed_level = INT32_C(1);
        v.vx_mm_s = INT32_C(800);
        v.vy_mm_s = INT32_C(0);
        v.vyaw_mrad_s = INT32_C(500);
        return v;
    }
    inline bool validate() const {
        uwrosv2_unitree_unitree_sport_mode_cmd_t raw;
        raw.sport_api_id = sport_api_id;
        raw.speed_level = speed_level;
        raw.vx_mm_s = vx_mm_s;
        raw.vy_mm_s = vy_mm_s;
        raw.vyaw_mrad_s = vyaw_mrad_s;
        return uwrosv2_unitree_unitree_sport_mode_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_unitree_unitree_sport_mode_cmd_t raw;
        raw.sport_api_id = sport_api_id;
        raw.speed_level = speed_level;
        raw.vx_mm_s = vx_mm_s;
        raw.vy_mm_s = vy_mm_s;
        raw.vyaw_mrad_s = vyaw_mrad_s;
        return uwrosv2_unitree_unitree_sport_mode_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, UnitreeSportModeCmd &out) {
        uwrosv2_unitree_unitree_sport_mode_cmd_t raw;
        if (!uwrosv2_unitree_unitree_sport_mode_cmd_decode(data, len, &raw)) return false;
        out.sport_api_id = raw.sport_api_id;
        out.speed_level = raw.speed_level;
        out.vx_mm_s = raw.vx_mm_s;
        out.vy_mm_s = raw.vy_mm_s;
        out.vyaw_mrad_s = raw.vyaw_mrad_s;
        return true;
    }
};

struct UnitreeLowMotorCmd {
    static const int32_t MAGIC = INT32_C(1465000194);
    static const size_t WIRE_BYTES = 24u;
    int32_t motor_index;
    int32_t q_mrad;
    int32_t dq_mrad_s;
    int32_t tau_mnm;
    int32_t kp_milli;
    static inline UnitreeLowMotorCmd sample() {
        UnitreeLowMotorCmd v;
        v.motor_index = INT32_C(0);
        v.q_mrad = INT32_C(125);
        v.dq_mrad_s = INT32_C(600);
        v.tau_mnm = INT32_C(3200);
        v.kp_milli = INT32_C(20000);
        return v;
    }
    inline bool validate() const {
        uwrosv2_unitree_unitree_low_motor_cmd_t raw;
        raw.motor_index = motor_index;
        raw.q_mrad = q_mrad;
        raw.dq_mrad_s = dq_mrad_s;
        raw.tau_mnm = tau_mnm;
        raw.kp_milli = kp_milli;
        return uwrosv2_unitree_unitree_low_motor_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_unitree_unitree_low_motor_cmd_t raw;
        raw.motor_index = motor_index;
        raw.q_mrad = q_mrad;
        raw.dq_mrad_s = dq_mrad_s;
        raw.tau_mnm = tau_mnm;
        raw.kp_milli = kp_milli;
        return uwrosv2_unitree_unitree_low_motor_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, UnitreeLowMotorCmd &out) {
        uwrosv2_unitree_unitree_low_motor_cmd_t raw;
        if (!uwrosv2_unitree_unitree_low_motor_cmd_decode(data, len, &raw)) return false;
        out.motor_index = raw.motor_index;
        out.q_mrad = raw.q_mrad;
        out.dq_mrad_s = raw.dq_mrad_s;
        out.tau_mnm = raw.tau_mnm;
        out.kp_milli = raw.kp_milli;
        return true;
    }
};

struct UnitreeVuiAvoidCmd {
    static const int32_t MAGIC = INT32_C(1465000195);
    static const size_t WIRE_BYTES = 24u;
    int32_t vui_volume_lvl;
    int32_t led_brightness;
    int32_t led_color_code;
    int32_t avoid_enable_bit;
    int32_t radar_freq_hz;
    static inline UnitreeVuiAvoidCmd sample() {
        UnitreeVuiAvoidCmd v;
        v.vui_volume_lvl = INT32_C(6);
        v.led_brightness = INT32_C(8);
        v.led_color_code = INT32_C(2);
        v.avoid_enable_bit = INT32_C(1);
        v.radar_freq_hz = INT32_C(15);
        return v;
    }
    inline bool validate() const {
        uwrosv2_unitree_unitree_vui_avoid_cmd_t raw;
        raw.vui_volume_lvl = vui_volume_lvl;
        raw.led_brightness = led_brightness;
        raw.led_color_code = led_color_code;
        raw.avoid_enable_bit = avoid_enable_bit;
        raw.radar_freq_hz = radar_freq_hz;
        return uwrosv2_unitree_unitree_vui_avoid_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_unitree_unitree_vui_avoid_cmd_t raw;
        raw.vui_volume_lvl = vui_volume_lvl;
        raw.led_brightness = led_brightness;
        raw.led_color_code = led_color_code;
        raw.avoid_enable_bit = avoid_enable_bit;
        raw.radar_freq_hz = radar_freq_hz;
        return uwrosv2_unitree_unitree_vui_avoid_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, UnitreeVuiAvoidCmd &out) {
        uwrosv2_unitree_unitree_vui_avoid_cmd_t raw;
        if (!uwrosv2_unitree_unitree_vui_avoid_cmd_decode(data, len, &raw)) return false;
        out.vui_volume_lvl = raw.vui_volume_lvl;
        out.led_brightness = raw.led_brightness;
        out.led_color_code = raw.led_color_code;
        out.avoid_enable_bit = raw.avoid_enable_bit;
        out.radar_freq_hz = raw.radar_freq_hz;
        return true;
    }
};

struct UnitreeBmsSportTelemetry {
    static const int32_t MAGIC = INT32_C(1465000196);
    static const size_t WIRE_BYTES = 24u;
    int32_t bms_soc_pct;
    int32_t bms_current_ma;
    int32_t bms_cycle_cnt;
    int32_t cell_temp_c;
    int32_t tick_ms;
    static inline UnitreeBmsSportTelemetry sample() {
        UnitreeBmsSportTelemetry v;
        v.bms_soc_pct = INT32_C(92);
        v.bms_current_ma = INT32_C(-4200);
        v.bms_cycle_cnt = INT32_C(38);
        v.cell_temp_c = INT32_C(29);
        v.tick_ms = INT32_C(41347);
        return v;
    }
    inline bool validate() const {
        uwrosv2_unitree_unitree_bms_sport_telemetry_t raw;
        raw.bms_soc_pct = bms_soc_pct;
        raw.bms_current_ma = bms_current_ma;
        raw.bms_cycle_cnt = bms_cycle_cnt;
        raw.cell_temp_c = cell_temp_c;
        raw.tick_ms = tick_ms;
        return uwrosv2_unitree_unitree_bms_sport_telemetry_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_unitree_unitree_bms_sport_telemetry_t raw;
        raw.bms_soc_pct = bms_soc_pct;
        raw.bms_current_ma = bms_current_ma;
        raw.bms_cycle_cnt = bms_cycle_cnt;
        raw.cell_temp_c = cell_temp_c;
        raw.tick_ms = tick_ms;
        return uwrosv2_unitree_unitree_bms_sport_telemetry_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, UnitreeBmsSportTelemetry &out) {
        uwrosv2_unitree_unitree_bms_sport_telemetry_t raw;
        if (!uwrosv2_unitree_unitree_bms_sport_telemetry_decode(data, len, &raw)) return false;
        out.bms_soc_pct = raw.bms_soc_pct;
        out.bms_current_ma = raw.bms_current_ma;
        out.bms_cycle_cnt = raw.bms_cycle_cnt;
        out.cell_temp_c = raw.cell_temp_c;
        out.tick_ms = raw.tick_ms;
        return true;
    }
};

class UnitreeSportClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit UnitreeSportClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t call_sport_api_command(const UnitreeSportModeCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class UnitreeLowLevelMotorClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit UnitreeLowLevelMotorClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t publish_low_cmd_motor(const UnitreeLowMotorCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class UnitreeVuiObstacleClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit UnitreeVuiObstacleClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t configure_vui_and_avoidance(const UnitreeVuiAvoidCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class UnitreeBmsTelemetryClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit UnitreeBmsTelemetryClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t decode_bms_and_sport_state(const UnitreeBmsSportTelemetry &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_feedback_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

static const size_t MUJOCO_SUBMIT_BYTES = UWROSV2_UNITREE_MUJOCO_SUBMIT_BYTES;
static const size_t MUJOCO_RESULT_BYTES = UWROSV2_UNITREE_MUJOCO_RESULT_BYTES;
static const uint32_t MUJOCO_STATUS_OUT_OF_RANGE = UWROSV2_UNITREE_MUJOCO_STATUS_OUT_OF_RANGE;
static const size_t MUJOCO_NQ = UWROSV2_UNITREE_MUJOCO_NQ;
static const size_t MUJOCO_NV = UWROSV2_UNITREE_MUJOCO_NV;
static const size_t MUJOCO_NU = UWROSV2_UNITREE_MUJOCO_NU;
static const size_t MUJOCO_DIRECT_STEPS = UWROSV2_UNITREE_MUJOCO_DIRECT_STEPS;
static inline bool has_native_method(const char *name) { return uwrosv2_unitree_has_native_method(name) != 0; }
static inline bool has_native_group(const char *name) { return uwrosv2_unitree_has_native_group(name) != 0; }
static inline bool mujoco_admit_target_mrad(int32_t angle_mrad) { return uwrosv2_unitree_mujoco_admit_target_mrad(angle_mrad) != 0; }
static inline int32_t mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    return uwrosv2_unitree_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s);
}
static inline size_t mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
    return uwrosv2_unitree_mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out, cap);
}
static inline bool mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t &status_out, uint64_t &body_len_out, uint64_t &seq_out) {
    return uwrosv2_unitree_mujoco_decode_driver_result(frame, len, &status_out, &body_len_out, &seq_out) != 0;
}

}}
