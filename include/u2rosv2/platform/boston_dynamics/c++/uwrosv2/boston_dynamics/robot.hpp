/* C++98+ boston_dynamics interface, ObservationRecord, DriverEnvelope, and RobotClient. */
#pragma once
#include <uwrosv2/boston_dynamics/robot.h>
#include <uwrosv2/boston_dynamics/observation.hpp>

namespace uwrosv2 { namespace boston_dynamics {

using ::u2ros_boston_dynamics_version;
using ::u2ros_boston_dynamics_profile;
using ::u2ros_boston_dynamics_encode;
using ::u2ros_boston_dynamics_decode;
using ::u2ros_boston_dynamics_feedback_submit;
using ::u2ros_boston_dynamics_feedback_take;
using ::u2ros_boston_dynamics_command_submit;
using ::u2ros_boston_dynamics_command_result;

static const uint32_t DEFAULT_VERSION = UWROSV2_BOSTON_DYNAMICS_DEFAULT_VERSION;
static const uint32_t DEFAULT_PROFILE_ID = UWROSV2_BOSTON_DYNAMICS_DEFAULT_PROFILE_ID;
static const uint64_t BIG_ENDIAN_CDR_FLAG = UWROSV2_BOSTON_DYNAMICS_BIG_ENDIAN_CDR;
static const uint64_t RMW_BUFFER_FLAG = UWROSV2_BOSTON_DYNAMICS_RMW_BUFFER;
static const size_t WIRE_TYPE_COUNT = UWROSV2_BOSTON_DYNAMICS_WIRE_TYPE_COUNT;
static const size_t PROFILE_COUNT = UWROSV2_BOSTON_DYNAMICS_PROFILE_COUNT;
static const size_t OFFICIAL_RECORD_COUNT = UWROSV2_BOSTON_DYNAMICS_OFFICIAL_RECORD_COUNT;
static const size_t OFFICIAL_CONSTANT_COUNT = UWROSV2_BOSTON_DYNAMICS_OFFICIAL_CONSTANT_COUNT;
static const size_t ROUTE_COUNT = UWROSV2_BOSTON_DYNAMICS_ROUTE_COUNT;
static const size_t ROUTE_SAMPLE_COUNT = UWROSV2_BOSTON_DYNAMICS_ROUTE_SAMPLE_COUNT;
static const size_t FEEDBACK_ROUTE_COUNT = UWROSV2_BOSTON_DYNAMICS_FEEDBACK_ROUTE_COUNT;
static const size_t COMMAND_ROUTE_COUNT = UWROSV2_BOSTON_DYNAMICS_COMMAND_ROUTE_COUNT;
static const size_t RT_OP_COUNT = UWROSV2_BOSTON_DYNAMICS_RT_OP_COUNT;
static const size_t NATIVE_METHOD_COUNT = UWROSV2_BOSTON_DYNAMICS_NATIVE_METHOD_COUNT;

static inline bool has_official_record(const char *name) { return uwrosv2_boston_dynamics_has_official_record(name) != 0; }
static inline bool has_route(const char *endpoint) { return uwrosv2_boston_dynamics_has_route(endpoint) != 0; }
static inline const char *route_role(const char *endpoint) { return uwrosv2_boston_dynamics_route_role(endpoint); }
static inline uint64_t agp_page_count(uint64_t total_len, uint32_t page_cap) { return uwrosv2_boston_dynamics_agp_page_count(total_len, page_cap); }
static inline const char *rt_op_name(uint32_t type_id) { return uwrosv2_boston_dynamics_rt_op_name(type_id); }

struct AgpPage {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
    static inline size_t encode(uint32_t flags, uint64_t total_len, uint32_t page_offset, const uint8_t *payload, uint32_t page_len, uint8_t *out, size_t capacity) {
        return uwrosv2_boston_dynamics_agp_encode_page(flags, total_len, page_offset, payload, page_len, out, capacity);
    }
    static inline bool decode(const uint8_t *frame, size_t frame_len, AgpPage &out) {
        uwrosv2_boston_dynamics_agp_page_t raw_p;
        if (!uwrosv2_boston_dynamics_agp_decode_page(frame, frame_len, &raw_p)) return false;
        out.flags = raw_p.flags; out.total_len = raw_p.total_len; out.page_offset = raw_p.page_offset;
        out.page_len = raw_p.page_len; out.payload = raw_p.payload;
        return true;
    }
};

struct ObservationRecord {
    uwrosv2_boston_dynamics_observation_t raw;
    static inline ObservationRecord sample() {
        ObservationRecord r; uwrosv2_boston_dynamics_observation_init(&r.raw); return r;
    }
    static inline bool decode(const uint8_t *data, size_t size, ObservationRecord &out) {
        return uwrosv2_boston_dynamics_observation_decode(data, size, &out.raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        return uwrosv2_boston_dynamics_observation_encode(&raw, out, capacity);
    }
};

struct DriverEnvelope {
    static inline size_t encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
        return uwrosv2_boston_dynamics_driver_encode_command(sequence, payload, payload_len, out, capacity);
    }
    static inline bool decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t &sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
        return uwrosv2_boston_dynamics_driver_decode_feedback(frame, frame_len, &sequence_out, payload_out, payload_len_out) != 0;
    }
};

class RobotClient {
    uwrosv2_boston_dynamics_client_t inner_;
public:
    inline explicit RobotClient(uint32_t memory_index = 0u, uint64_t capability = 0ULL)
        : inner_(uwrosv2_boston_dynamics_client_init(memory_index, capability)) {}
    inline uint32_t version() const { return uwrosv2_boston_dynamics_client_version(); }
    inline uint32_t profile() const { return uwrosv2_boston_dynamics_client_profile(); }
    inline uint32_t encode_wire(uint32_t type_id, bool big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_boston_dynamics_client_encode_wire(&inner_, type_id, big_endian ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t decode_wire(uint32_t type_id, bool rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_boston_dynamics_client_decode_wire(&inner_, type_id, rmw_buffer ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_boston_dynamics_client_feedback_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_take(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_boston_dynamics_client_feedback_take(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_boston_dynamics_client_command_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_result(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_boston_dynamics_client_command_result(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_boston_dynamics_client_encode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t decode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_boston_dynamics_client_decode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_boston_dynamics_client_feedback_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_take_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_boston_dynamics_client_feedback_take_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_boston_dynamics_client_command_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_result_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_boston_dynamics_client_command_result_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t submit_command_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_boston_dynamics_client_submit_command_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t submit_feedback_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_boston_dynamics_client_submit_feedback_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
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

static const size_t DOMAIN_DOF = UWROSV2_BOSTON_DYNAMICS_DOMAIN_DOF;
static const uint32_t DOMAIN_CONTROL_HZ = UWROSV2_BOSTON_DYNAMICS_DOMAIN_CONTROL_HZ;
static const int32_t SPOT_LEASE_BODY = UWROSV2_BOSTON_DYNAMICS_SPOT_LEASE_BODY;
static const int32_t SPOT_LEASE_ARM = UWROSV2_BOSTON_DYNAMICS_SPOT_LEASE_ARM;
static const int32_t SPOT_ESTOP_NONE = UWROSV2_BOSTON_DYNAMICS_SPOT_ESTOP_NONE;
static const int32_t SPOT_ESTOP_CUT = UWROSV2_BOSTON_DYNAMICS_SPOT_ESTOP_CUT;
static const int32_t SPOT_POWER_OFF = UWROSV2_BOSTON_DYNAMICS_SPOT_POWER_OFF;
static const int32_t SPOT_POWER_ON = UWROSV2_BOSTON_DYNAMICS_SPOT_POWER_ON;
static const int32_t SPOT_GAIT_TROT = UWROSV2_BOSTON_DYNAMICS_SPOT_GAIT_TROT;
static const int32_t SPOT_GRIPPER_OPEN = UWROSV2_BOSTON_DYNAMICS_SPOT_GRIPPER_OPEN;

struct SpotLeasePowerCmd {
    static const int32_t MAGIC = INT32_C(1464993025);
    static const size_t WIRE_BYTES = 24u;
    int32_t lease_resource_code;
    int32_t estop_state_code;
    int32_t motor_power_code;
    int32_t stand_height_mm;
    int32_t lease_epoch_id;
    static inline SpotLeasePowerCmd sample() {
        SpotLeasePowerCmd v;
        v.lease_resource_code = INT32_C(1);
        v.estop_state_code = INT32_C(1);
        v.motor_power_code = INT32_C(2);
        v.stand_height_mm = INT32_C(0);
        v.lease_epoch_id = INT32_C(1001);
        return v;
    }
    inline bool validate() const {
        uwrosv2_boston_dynamics_spot_lease_power_cmd_t raw;
        raw.lease_resource_code = lease_resource_code;
        raw.estop_state_code = estop_state_code;
        raw.motor_power_code = motor_power_code;
        raw.stand_height_mm = stand_height_mm;
        raw.lease_epoch_id = lease_epoch_id;
        return uwrosv2_boston_dynamics_spot_lease_power_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_boston_dynamics_spot_lease_power_cmd_t raw;
        raw.lease_resource_code = lease_resource_code;
        raw.estop_state_code = estop_state_code;
        raw.motor_power_code = motor_power_code;
        raw.stand_height_mm = stand_height_mm;
        raw.lease_epoch_id = lease_epoch_id;
        return uwrosv2_boston_dynamics_spot_lease_power_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, SpotLeasePowerCmd &out) {
        uwrosv2_boston_dynamics_spot_lease_power_cmd_t raw;
        if (!uwrosv2_boston_dynamics_spot_lease_power_cmd_decode(data, len, &raw)) return false;
        out.lease_resource_code = raw.lease_resource_code;
        out.estop_state_code = raw.estop_state_code;
        out.motor_power_code = raw.motor_power_code;
        out.stand_height_mm = raw.stand_height_mm;
        out.lease_epoch_id = raw.lease_epoch_id;
        return true;
    }
};

struct SpotSe2VelocityCmd {
    static const int32_t MAGIC = INT32_C(1464993026);
    static const size_t WIRE_BYTES = 24u;
    int32_t gait_mode_code;
    int32_t locomotion_hint;
    int32_t vx_mm_s;
    int32_t vy_mm_s;
    int32_t vyaw_mrad_s;
    static inline SpotSe2VelocityCmd sample() {
        SpotSe2VelocityCmd v;
        v.gait_mode_code = INT32_C(3);
        v.locomotion_hint = INT32_C(2);
        v.vx_mm_s = INT32_C(850);
        v.vy_mm_s = INT32_C(0);
        v.vyaw_mrad_s = INT32_C(250);
        return v;
    }
    inline bool validate() const {
        uwrosv2_boston_dynamics_spot_se2_velocity_cmd_t raw;
        raw.gait_mode_code = gait_mode_code;
        raw.locomotion_hint = locomotion_hint;
        raw.vx_mm_s = vx_mm_s;
        raw.vy_mm_s = vy_mm_s;
        raw.vyaw_mrad_s = vyaw_mrad_s;
        return uwrosv2_boston_dynamics_spot_se2_velocity_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_boston_dynamics_spot_se2_velocity_cmd_t raw;
        raw.gait_mode_code = gait_mode_code;
        raw.locomotion_hint = locomotion_hint;
        raw.vx_mm_s = vx_mm_s;
        raw.vy_mm_s = vy_mm_s;
        raw.vyaw_mrad_s = vyaw_mrad_s;
        return uwrosv2_boston_dynamics_spot_se2_velocity_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, SpotSe2VelocityCmd &out) {
        uwrosv2_boston_dynamics_spot_se2_velocity_cmd_t raw;
        if (!uwrosv2_boston_dynamics_spot_se2_velocity_cmd_decode(data, len, &raw)) return false;
        out.gait_mode_code = raw.gait_mode_code;
        out.locomotion_hint = raw.locomotion_hint;
        out.vx_mm_s = raw.vx_mm_s;
        out.vy_mm_s = raw.vy_mm_s;
        out.vyaw_mrad_s = raw.vyaw_mrad_s;
        return true;
    }
};

struct SpotArmClawCmd {
    static const int32_t MAGIC = INT32_C(1464993027);
    static const size_t WIRE_BYTES = 24u;
    int32_t arm_stow_mode;
    int32_t claw_open_permille;
    int32_t max_vel_permille;
    int32_t max_torque_mnm;
    int32_t force_open_flag;
    static inline SpotArmClawCmd sample() {
        SpotArmClawCmd v;
        v.arm_stow_mode = INT32_C(1);
        v.claw_open_permille = INT32_C(420);
        v.max_vel_permille = INT32_C(600);
        v.max_torque_mnm = INT32_C(5500);
        v.force_open_flag = INT32_C(0);
        return v;
    }
    inline bool validate() const {
        uwrosv2_boston_dynamics_spot_arm_claw_cmd_t raw;
        raw.arm_stow_mode = arm_stow_mode;
        raw.claw_open_permille = claw_open_permille;
        raw.max_vel_permille = max_vel_permille;
        raw.max_torque_mnm = max_torque_mnm;
        raw.force_open_flag = force_open_flag;
        return uwrosv2_boston_dynamics_spot_arm_claw_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_boston_dynamics_spot_arm_claw_cmd_t raw;
        raw.arm_stow_mode = arm_stow_mode;
        raw.claw_open_permille = claw_open_permille;
        raw.max_vel_permille = max_vel_permille;
        raw.max_torque_mnm = max_torque_mnm;
        raw.force_open_flag = force_open_flag;
        return uwrosv2_boston_dynamics_spot_arm_claw_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, SpotArmClawCmd &out) {
        uwrosv2_boston_dynamics_spot_arm_claw_cmd_t raw;
        if (!uwrosv2_boston_dynamics_spot_arm_claw_cmd_decode(data, len, &raw)) return false;
        out.arm_stow_mode = raw.arm_stow_mode;
        out.claw_open_permille = raw.claw_open_permille;
        out.max_vel_permille = raw.max_vel_permille;
        out.max_torque_mnm = raw.max_torque_mnm;
        out.force_open_flag = raw.force_open_flag;
        return true;
    }
};

struct SpotMetricsTelemetry {
    static const int32_t MAGIC = INT32_C(1464993028);
    static const size_t WIRE_BYTES = 24u;
    int32_t power_state_code;
    int32_t estop_cut_flag;
    int32_t charge_pct;
    int32_t body_vx_mm_s;
    int32_t point_cnt;
    static inline SpotMetricsTelemetry sample() {
        SpotMetricsTelemetry v;
        v.power_state_code = INT32_C(2);
        v.estop_cut_flag = INT32_C(0);
        v.charge_pct = INT32_C(94);
        v.body_vx_mm_s = INT32_C(840);
        v.point_cnt = INT32_C(4096);
        return v;
    }
    inline bool validate() const {
        uwrosv2_boston_dynamics_spot_metrics_telemetry_t raw;
        raw.power_state_code = power_state_code;
        raw.estop_cut_flag = estop_cut_flag;
        raw.charge_pct = charge_pct;
        raw.body_vx_mm_s = body_vx_mm_s;
        raw.point_cnt = point_cnt;
        return uwrosv2_boston_dynamics_spot_metrics_telemetry_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_boston_dynamics_spot_metrics_telemetry_t raw;
        raw.power_state_code = power_state_code;
        raw.estop_cut_flag = estop_cut_flag;
        raw.charge_pct = charge_pct;
        raw.body_vx_mm_s = body_vx_mm_s;
        raw.point_cnt = point_cnt;
        return uwrosv2_boston_dynamics_spot_metrics_telemetry_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, SpotMetricsTelemetry &out) {
        uwrosv2_boston_dynamics_spot_metrics_telemetry_t raw;
        if (!uwrosv2_boston_dynamics_spot_metrics_telemetry_decode(data, len, &raw)) return false;
        out.power_state_code = raw.power_state_code;
        out.estop_cut_flag = raw.estop_cut_flag;
        out.charge_pct = raw.charge_pct;
        out.body_vx_mm_s = raw.body_vx_mm_s;
        out.point_cnt = raw.point_cnt;
        return true;
    }
};

class SpotLeasePowerClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit SpotLeasePowerClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t acquire_lease_and_power_on(const SpotLeasePowerCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class SpotMobilityCommandClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit SpotMobilityCommandClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t send_se2_velocity_command(const SpotSe2VelocityCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class SpotArmGripperClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit SpotArmGripperClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t command_arm_claw_gripper(const SpotArmClawCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class SpotStateMetricsClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit SpotStateMetricsClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t poll_robot_state_and_cloud(const SpotMetricsTelemetry &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_feedback_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

static const size_t MUJOCO_SUBMIT_BYTES = UWROSV2_BOSTON_DYNAMICS_MUJOCO_SUBMIT_BYTES;
static const size_t MUJOCO_RESULT_BYTES = UWROSV2_BOSTON_DYNAMICS_MUJOCO_RESULT_BYTES;
static const uint32_t MUJOCO_STATUS_OUT_OF_RANGE = UWROSV2_BOSTON_DYNAMICS_MUJOCO_STATUS_OUT_OF_RANGE;
static const size_t MUJOCO_NQ = UWROSV2_BOSTON_DYNAMICS_MUJOCO_NQ;
static const size_t MUJOCO_NV = UWROSV2_BOSTON_DYNAMICS_MUJOCO_NV;
static const size_t MUJOCO_NU = UWROSV2_BOSTON_DYNAMICS_MUJOCO_NU;
static const size_t MUJOCO_DIRECT_STEPS = UWROSV2_BOSTON_DYNAMICS_MUJOCO_DIRECT_STEPS;
static inline bool has_native_method(const char *name) { return uwrosv2_boston_dynamics_has_native_method(name) != 0; }
static inline bool has_native_group(const char *name) { return uwrosv2_boston_dynamics_has_native_group(name) != 0; }
static inline bool mujoco_admit_target_mrad(int32_t angle_mrad) { return uwrosv2_boston_dynamics_mujoco_admit_target_mrad(angle_mrad) != 0; }
static inline int32_t mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    return uwrosv2_boston_dynamics_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s);
}
static inline size_t mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
    return uwrosv2_boston_dynamics_mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out, cap);
}
static inline bool mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t &status_out, uint64_t &body_len_out, uint64_t &seq_out) {
    return uwrosv2_boston_dynamics_mujoco_decode_driver_result(frame, len, &status_out, &body_len_out, &seq_out) != 0;
}

}}
