/* C++98+ limx interface, ObservationRecord, DriverEnvelope, and RobotClient. */
#pragma once
#include <uwrosv2/limx/robot.h>
#include <uwrosv2/limx/observation.hpp>

namespace uwrosv2 { namespace limx {

using ::u2ros_limx_version;
using ::u2ros_limx_profile;
using ::u2ros_limx_encode;
using ::u2ros_limx_decode;
using ::u2ros_limx_feedback_submit;
using ::u2ros_limx_feedback_take;
using ::u2ros_limx_command_submit;
using ::u2ros_limx_command_result;

static const uint32_t DEFAULT_VERSION = UWROSV2_LIMX_DEFAULT_VERSION;
static const uint32_t DEFAULT_PROFILE_ID = UWROSV2_LIMX_DEFAULT_PROFILE_ID;
static const uint64_t BIG_ENDIAN_CDR_FLAG = UWROSV2_LIMX_BIG_ENDIAN_CDR;
static const uint64_t RMW_BUFFER_FLAG = UWROSV2_LIMX_RMW_BUFFER;
static const size_t WIRE_TYPE_COUNT = UWROSV2_LIMX_WIRE_TYPE_COUNT;
static const size_t PROFILE_COUNT = UWROSV2_LIMX_PROFILE_COUNT;
static const size_t OFFICIAL_RECORD_COUNT = UWROSV2_LIMX_OFFICIAL_RECORD_COUNT;
static const size_t OFFICIAL_CONSTANT_COUNT = UWROSV2_LIMX_OFFICIAL_CONSTANT_COUNT;
static const size_t ROUTE_COUNT = UWROSV2_LIMX_ROUTE_COUNT;
static const size_t ROUTE_SAMPLE_COUNT = UWROSV2_LIMX_ROUTE_SAMPLE_COUNT;
static const size_t FEEDBACK_ROUTE_COUNT = UWROSV2_LIMX_FEEDBACK_ROUTE_COUNT;
static const size_t COMMAND_ROUTE_COUNT = UWROSV2_LIMX_COMMAND_ROUTE_COUNT;
static const size_t RT_OP_COUNT = UWROSV2_LIMX_RT_OP_COUNT;
static const size_t NATIVE_METHOD_COUNT = UWROSV2_LIMX_NATIVE_METHOD_COUNT;

static inline bool has_official_record(const char *name) { return uwrosv2_limx_has_official_record(name) != 0; }
static inline bool has_route(const char *endpoint) { return uwrosv2_limx_has_route(endpoint) != 0; }
static inline const char *route_role(const char *endpoint) { return uwrosv2_limx_route_role(endpoint); }
static inline uint64_t agp_page_count(uint64_t total_len, uint32_t page_cap) { return uwrosv2_limx_agp_page_count(total_len, page_cap); }
static inline const char *rt_op_name(uint32_t type_id) { return uwrosv2_limx_rt_op_name(type_id); }

struct AgpPage {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
    static inline size_t encode(uint32_t flags, uint64_t total_len, uint32_t page_offset, const uint8_t *payload, uint32_t page_len, uint8_t *out, size_t capacity) {
        return uwrosv2_limx_agp_encode_page(flags, total_len, page_offset, payload, page_len, out, capacity);
    }
    static inline bool decode(const uint8_t *frame, size_t frame_len, AgpPage &out) {
        uwrosv2_limx_agp_page_t raw_p;
        if (!uwrosv2_limx_agp_decode_page(frame, frame_len, &raw_p)) return false;
        out.flags = raw_p.flags; out.total_len = raw_p.total_len; out.page_offset = raw_p.page_offset;
        out.page_len = raw_p.page_len; out.payload = raw_p.payload;
        return true;
    }
};

struct ObservationRecord {
    uwrosv2_limx_observation_t raw;
    static inline ObservationRecord sample() {
        ObservationRecord r; uwrosv2_limx_observation_init(&r.raw); return r;
    }
    static inline bool decode(const uint8_t *data, size_t size, ObservationRecord &out) {
        return uwrosv2_limx_observation_decode(data, size, &out.raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        return uwrosv2_limx_observation_encode(&raw, out, capacity);
    }
};

struct DriverEnvelope {
    static inline size_t encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
        return uwrosv2_limx_driver_encode_command(sequence, payload, payload_len, out, capacity);
    }
    static inline bool decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t &sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
        return uwrosv2_limx_driver_decode_feedback(frame, frame_len, &sequence_out, payload_out, payload_len_out) != 0;
    }
};

class RobotClient {
    uwrosv2_limx_client_t inner_;
public:
    inline explicit RobotClient(uint32_t memory_index = 0u, uint64_t capability = 0ULL)
        : inner_(uwrosv2_limx_client_init(memory_index, capability)) {}
    inline uint32_t version() const { return uwrosv2_limx_client_version(); }
    inline uint32_t profile() const { return uwrosv2_limx_client_profile(); }
    inline uint32_t encode_wire(uint32_t type_id, bool big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_limx_client_encode_wire(&inner_, type_id, big_endian ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t decode_wire(uint32_t type_id, bool rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_limx_client_decode_wire(&inner_, type_id, rmw_buffer ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_limx_client_feedback_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_take(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_limx_client_feedback_take(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_limx_client_command_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_result(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_limx_client_command_result(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_limx_client_encode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t decode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_limx_client_decode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_limx_client_feedback_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_take_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_limx_client_feedback_take_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_limx_client_command_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_result_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_limx_client_command_result_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t submit_command_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_limx_client_submit_command_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t submit_feedback_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_limx_client_submit_feedback_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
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

static const size_t DOMAIN_DOF = UWROSV2_LIMX_DOMAIN_DOF;
static const uint32_t DOMAIN_CONTROL_HZ = UWROSV2_LIMX_DOMAIN_CONTROL_HZ;
static const int32_t LIMX_MODE_IDLE = UWROSV2_LIMX_LIMX_MODE_IDLE;
static const int32_t LIMX_MODE_STAND = UWROSV2_LIMX_LIMX_MODE_STAND;
static const int32_t LIMX_MODE_WALK = UWROSV2_LIMX_LIMX_MODE_WALK;
static const int32_t LIMX_MODE_DAMPING = UWROSV2_LIMX_LIMX_MODE_DAMPING;
static const int32_t LIMX_MOTOR_KP_ACTIVE = UWROSV2_LIMX_LIMX_MOTOR_KP_ACTIVE;
static const int32_t LIMX_PERCEPT_FLAT = UWROSV2_LIMX_LIMX_PERCEPT_FLAT;
static const int32_t LIMX_PERCEPT_STAIRS = UWROSV2_LIMX_LIMX_PERCEPT_STAIRS;
static const int32_t LIMX_IMU_CALIB_OK = UWROSV2_LIMX_LIMX_IMU_CALIB_OK;

struct LimxLocomotionModeCmd {
    static const int32_t MAGIC = INT32_C(1464996609);
    static const size_t WIRE_BYTES = 24u;
    int32_t loco_mode_code;
    int32_t percept_mode_code;
    int32_t motor_enable_bit;
    int32_t stand_height_mm;
    int32_t watchdog_ms;
    static inline LimxLocomotionModeCmd sample() {
        LimxLocomotionModeCmd v;
        v.loco_mode_code = INT32_C(2);
        v.percept_mode_code = INT32_C(1);
        v.motor_enable_bit = INT32_C(1);
        v.stand_height_mm = INT32_C(620);
        v.watchdog_ms = INT32_C(50);
        return v;
    }
    inline bool validate() const {
        uwrosv2_limx_limx_locomotion_mode_cmd_t raw;
        raw.loco_mode_code = loco_mode_code;
        raw.percept_mode_code = percept_mode_code;
        raw.motor_enable_bit = motor_enable_bit;
        raw.stand_height_mm = stand_height_mm;
        raw.watchdog_ms = watchdog_ms;
        return uwrosv2_limx_limx_locomotion_mode_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_limx_limx_locomotion_mode_cmd_t raw;
        raw.loco_mode_code = loco_mode_code;
        raw.percept_mode_code = percept_mode_code;
        raw.motor_enable_bit = motor_enable_bit;
        raw.stand_height_mm = stand_height_mm;
        raw.watchdog_ms = watchdog_ms;
        return uwrosv2_limx_limx_locomotion_mode_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, LimxLocomotionModeCmd &out) {
        uwrosv2_limx_limx_locomotion_mode_cmd_t raw;
        if (!uwrosv2_limx_limx_locomotion_mode_cmd_decode(data, len, &raw)) return false;
        out.loco_mode_code = raw.loco_mode_code;
        out.percept_mode_code = raw.percept_mode_code;
        out.motor_enable_bit = raw.motor_enable_bit;
        out.stand_height_mm = raw.stand_height_mm;
        out.watchdog_ms = raw.watchdog_ms;
        return true;
    }
};

struct LimxPointFootMotorCmd {
    static const int32_t MAGIC = INT32_C(1464996610);
    static const size_t WIRE_BYTES = 24u;
    int32_t leg_slot_idx;
    int32_t motor_idx;
    int32_t q_des_mrad;
    int32_t dq_des_mrad_s;
    int32_t tau_ff_mnm;
    static inline LimxPointFootMotorCmd sample() {
        LimxPointFootMotorCmd v;
        v.leg_slot_idx = INT32_C(0);
        v.motor_idx = INT32_C(2);
        v.q_des_mrad = INT32_C(-450);
        v.dq_des_mrad_s = INT32_C(800);
        v.tau_ff_mnm = INT32_C(9500);
        return v;
    }
    inline bool validate() const {
        uwrosv2_limx_limx_point_foot_motor_cmd_t raw;
        raw.leg_slot_idx = leg_slot_idx;
        raw.motor_idx = motor_idx;
        raw.q_des_mrad = q_des_mrad;
        raw.dq_des_mrad_s = dq_des_mrad_s;
        raw.tau_ff_mnm = tau_ff_mnm;
        return uwrosv2_limx_limx_point_foot_motor_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_limx_limx_point_foot_motor_cmd_t raw;
        raw.leg_slot_idx = leg_slot_idx;
        raw.motor_idx = motor_idx;
        raw.q_des_mrad = q_des_mrad;
        raw.dq_des_mrad_s = dq_des_mrad_s;
        raw.tau_ff_mnm = tau_ff_mnm;
        return uwrosv2_limx_limx_point_foot_motor_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, LimxPointFootMotorCmd &out) {
        uwrosv2_limx_limx_point_foot_motor_cmd_t raw;
        if (!uwrosv2_limx_limx_point_foot_motor_cmd_decode(data, len, &raw)) return false;
        out.leg_slot_idx = raw.leg_slot_idx;
        out.motor_idx = raw.motor_idx;
        out.q_des_mrad = raw.q_des_mrad;
        out.dq_des_mrad_s = raw.dq_des_mrad_s;
        out.tau_ff_mnm = raw.tau_ff_mnm;
        return true;
    }
};

struct LimxSensorCalibCmd {
    static const int32_t MAGIC = INT32_C(1464996611);
    static const size_t WIRE_BYTES = 24u;
    int32_t calib_action_code;
    int32_t height_grid_hz;
    int32_t imu_rate_hz;
    int32_t frame_width_cells;
    int32_t diag_verbose_bit;
    static inline LimxSensorCalibCmd sample() {
        LimxSensorCalibCmd v;
        v.calib_action_code = INT32_C(1);
        v.height_grid_hz = INT32_C(30);
        v.imu_rate_hz = INT32_C(500);
        v.frame_width_cells = INT32_C(64);
        v.diag_verbose_bit = INT32_C(1);
        return v;
    }
    inline bool validate() const {
        uwrosv2_limx_limx_sensor_calib_cmd_t raw;
        raw.calib_action_code = calib_action_code;
        raw.height_grid_hz = height_grid_hz;
        raw.imu_rate_hz = imu_rate_hz;
        raw.frame_width_cells = frame_width_cells;
        raw.diag_verbose_bit = diag_verbose_bit;
        return uwrosv2_limx_limx_sensor_calib_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_limx_limx_sensor_calib_cmd_t raw;
        raw.calib_action_code = calib_action_code;
        raw.height_grid_hz = height_grid_hz;
        raw.imu_rate_hz = imu_rate_hz;
        raw.frame_width_cells = frame_width_cells;
        raw.diag_verbose_bit = diag_verbose_bit;
        return uwrosv2_limx_limx_sensor_calib_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, LimxSensorCalibCmd &out) {
        uwrosv2_limx_limx_sensor_calib_cmd_t raw;
        if (!uwrosv2_limx_limx_sensor_calib_cmd_decode(data, len, &raw)) return false;
        out.calib_action_code = raw.calib_action_code;
        out.height_grid_hz = raw.height_grid_hz;
        out.imu_rate_hz = raw.imu_rate_hz;
        out.frame_width_cells = raw.frame_width_cells;
        out.diag_verbose_bit = raw.diag_verbose_bit;
        return true;
    }
};

struct LimxDiagnosticTelemetry {
    static const int32_t MAGIC = INT32_C(1464996612);
    static const size_t WIRE_BYTES = 24u;
    int32_t loco_mode_code;
    int32_t est_height_mm;
    int32_t imu_pitch_mrad;
    int32_t batt_voltage_mv;
    int32_t diag_fault_mask;
    static inline LimxDiagnosticTelemetry sample() {
        LimxDiagnosticTelemetry v;
        v.loco_mode_code = INT32_C(2);
        v.est_height_mm = INT32_C(615);
        v.imu_pitch_mrad = INT32_C(10);
        v.batt_voltage_mv = INT32_C(50400);
        v.diag_fault_mask = INT32_C(0);
        return v;
    }
    inline bool validate() const {
        uwrosv2_limx_limx_diagnostic_telemetry_t raw;
        raw.loco_mode_code = loco_mode_code;
        raw.est_height_mm = est_height_mm;
        raw.imu_pitch_mrad = imu_pitch_mrad;
        raw.batt_voltage_mv = batt_voltage_mv;
        raw.diag_fault_mask = diag_fault_mask;
        return uwrosv2_limx_limx_diagnostic_telemetry_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_limx_limx_diagnostic_telemetry_t raw;
        raw.loco_mode_code = loco_mode_code;
        raw.est_height_mm = est_height_mm;
        raw.imu_pitch_mrad = imu_pitch_mrad;
        raw.batt_voltage_mv = batt_voltage_mv;
        raw.diag_fault_mask = diag_fault_mask;
        return uwrosv2_limx_limx_diagnostic_telemetry_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, LimxDiagnosticTelemetry &out) {
        uwrosv2_limx_limx_diagnostic_telemetry_t raw;
        if (!uwrosv2_limx_limx_diagnostic_telemetry_decode(data, len, &raw)) return false;
        out.loco_mode_code = raw.loco_mode_code;
        out.est_height_mm = raw.est_height_mm;
        out.imu_pitch_mrad = raw.imu_pitch_mrad;
        out.batt_voltage_mv = raw.batt_voltage_mv;
        out.diag_fault_mask = raw.diag_fault_mask;
        return true;
    }
};

class LimxStandLifecycleClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit LimxStandLifecycleClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t switch_locomotion_mode(const LimxLocomotionModeCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class LimxLowLevelMotorClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit LimxLowLevelMotorClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t publish_robot_cmd(const LimxPointFootMotorCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class LimxImuCalibrationClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit LimxImuCalibrationClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t trigger_perception_and_calib(const LimxSensorCalibCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class LimxDiagnosticTelemetryClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit LimxDiagnosticTelemetryClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t decode_height_and_diag(const LimxDiagnosticTelemetry &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_feedback_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

static const size_t MUJOCO_SUBMIT_BYTES = UWROSV2_LIMX_MUJOCO_SUBMIT_BYTES;
static const size_t MUJOCO_RESULT_BYTES = UWROSV2_LIMX_MUJOCO_RESULT_BYTES;
static const uint32_t MUJOCO_STATUS_OUT_OF_RANGE = UWROSV2_LIMX_MUJOCO_STATUS_OUT_OF_RANGE;
static const size_t MUJOCO_NQ = UWROSV2_LIMX_MUJOCO_NQ;
static const size_t MUJOCO_NV = UWROSV2_LIMX_MUJOCO_NV;
static const size_t MUJOCO_NU = UWROSV2_LIMX_MUJOCO_NU;
static const size_t MUJOCO_DIRECT_STEPS = UWROSV2_LIMX_MUJOCO_DIRECT_STEPS;
static inline bool has_native_method(const char *name) { return uwrosv2_limx_has_native_method(name) != 0; }
static inline bool has_native_group(const char *name) { return uwrosv2_limx_has_native_group(name) != 0; }
static inline bool mujoco_admit_target_mrad(int32_t angle_mrad) { return uwrosv2_limx_mujoco_admit_target_mrad(angle_mrad) != 0; }
static inline int32_t mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    return uwrosv2_limx_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s);
}
static inline size_t mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
    return uwrosv2_limx_mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out, cap);
}
static inline bool mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t &status_out, uint64_t &body_len_out, uint64_t &seq_out) {
    return uwrosv2_limx_mujoco_decode_driver_result(frame, len, &status_out, &body_len_out, &seq_out) != 0;
}

}}
