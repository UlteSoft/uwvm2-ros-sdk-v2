/* C++98+ kuka interface, ObservationRecord, DriverEnvelope, and RobotClient. */
#pragma once
#include <uwrosv2/kuka/robot.h>
#include <uwrosv2/kuka/observation.hpp>

namespace uwrosv2 { namespace kuka {

using ::u2ros_kuka_version;
using ::u2ros_kuka_profile;
using ::u2ros_kuka_encode;
using ::u2ros_kuka_decode;
using ::u2ros_kuka_feedback_submit;
using ::u2ros_kuka_feedback_take;
using ::u2ros_kuka_command_submit;
using ::u2ros_kuka_command_result;

static const uint32_t DEFAULT_VERSION = UWROSV2_KUKA_DEFAULT_VERSION;
static const uint32_t DEFAULT_PROFILE_ID = UWROSV2_KUKA_DEFAULT_PROFILE_ID;
static const uint64_t BIG_ENDIAN_CDR_FLAG = UWROSV2_KUKA_BIG_ENDIAN_CDR;
static const uint64_t RMW_BUFFER_FLAG = UWROSV2_KUKA_RMW_BUFFER;
static const size_t WIRE_TYPE_COUNT = UWROSV2_KUKA_WIRE_TYPE_COUNT;
static const size_t PROFILE_COUNT = UWROSV2_KUKA_PROFILE_COUNT;
static const size_t OFFICIAL_RECORD_COUNT = UWROSV2_KUKA_OFFICIAL_RECORD_COUNT;
static const size_t OFFICIAL_CONSTANT_COUNT = UWROSV2_KUKA_OFFICIAL_CONSTANT_COUNT;
static const size_t ROUTE_COUNT = UWROSV2_KUKA_ROUTE_COUNT;
static const size_t ROUTE_SAMPLE_COUNT = UWROSV2_KUKA_ROUTE_SAMPLE_COUNT;
static const size_t FEEDBACK_ROUTE_COUNT = UWROSV2_KUKA_FEEDBACK_ROUTE_COUNT;
static const size_t COMMAND_ROUTE_COUNT = UWROSV2_KUKA_COMMAND_ROUTE_COUNT;
static const size_t RT_OP_COUNT = UWROSV2_KUKA_RT_OP_COUNT;
static const size_t NATIVE_METHOD_COUNT = UWROSV2_KUKA_NATIVE_METHOD_COUNT;

static inline bool has_official_record(const char *name) { return uwrosv2_kuka_has_official_record(name) != 0; }
static inline bool has_route(const char *endpoint) { return uwrosv2_kuka_has_route(endpoint) != 0; }
static inline const char *route_role(const char *endpoint) { return uwrosv2_kuka_route_role(endpoint); }
static inline uint64_t agp_page_count(uint64_t total_len, uint32_t page_cap) { return uwrosv2_kuka_agp_page_count(total_len, page_cap); }
static inline const char *rt_op_name(uint32_t type_id) { return uwrosv2_kuka_rt_op_name(type_id); }

struct AgpPage {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
    static inline size_t encode(uint32_t flags, uint64_t total_len, uint32_t page_offset, const uint8_t *payload, uint32_t page_len, uint8_t *out, size_t capacity) {
        return uwrosv2_kuka_agp_encode_page(flags, total_len, page_offset, payload, page_len, out, capacity);
    }
    static inline bool decode(const uint8_t *frame, size_t frame_len, AgpPage &out) {
        uwrosv2_kuka_agp_page_t raw_p;
        if (!uwrosv2_kuka_agp_decode_page(frame, frame_len, &raw_p)) return false;
        out.flags = raw_p.flags; out.total_len = raw_p.total_len; out.page_offset = raw_p.page_offset;
        out.page_len = raw_p.page_len; out.payload = raw_p.payload;
        return true;
    }
};

struct ObservationRecord {
    uwrosv2_kuka_observation_t raw;
    static inline ObservationRecord sample() {
        ObservationRecord r; uwrosv2_kuka_observation_init(&r.raw); return r;
    }
    static inline bool decode(const uint8_t *data, size_t size, ObservationRecord &out) {
        return uwrosv2_kuka_observation_decode(data, size, &out.raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        return uwrosv2_kuka_observation_encode(&raw, out, capacity);
    }
};

struct DriverEnvelope {
    static inline size_t encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
        return uwrosv2_kuka_driver_encode_command(sequence, payload, payload_len, out, capacity);
    }
    static inline bool decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t &sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
        return uwrosv2_kuka_driver_decode_feedback(frame, frame_len, &sequence_out, payload_out, payload_len_out) != 0;
    }
};

class RobotClient {
    uwrosv2_kuka_client_t inner_;
public:
    inline explicit RobotClient(uint32_t memory_index = 0u, uint64_t capability = 0ULL)
        : inner_(uwrosv2_kuka_client_init(memory_index, capability)) {}
    inline uint32_t version() const { return uwrosv2_kuka_client_version(); }
    inline uint32_t profile() const { return uwrosv2_kuka_client_profile(); }
    inline uint32_t encode_wire(uint32_t type_id, bool big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_kuka_client_encode_wire(&inner_, type_id, big_endian ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t decode_wire(uint32_t type_id, bool rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_kuka_client_decode_wire(&inner_, type_id, rmw_buffer ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_kuka_client_feedback_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_take(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_kuka_client_feedback_take(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_kuka_client_command_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_result(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_kuka_client_command_result(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_kuka_client_encode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t decode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_kuka_client_decode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_kuka_client_feedback_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_take_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_kuka_client_feedback_take_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_kuka_client_command_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_result_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_kuka_client_command_result_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t submit_command_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_kuka_client_submit_command_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t submit_feedback_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_kuka_client_submit_feedback_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_observation_wire(const ObservationRecord &rec, uint32_t type_id, bool big_endian, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        uint8_t raw[16];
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

static const size_t DOMAIN_DOF = UWROSV2_KUKA_DOMAIN_DOF;
static const uint32_t DOMAIN_CONTROL_HZ = UWROSV2_KUKA_DOMAIN_CONTROL_HZ;
static const int32_t KUKA_FRI_SESSION_IDLE = UWROSV2_KUKA_KUKA_FRI_SESSION_IDLE;
static const int32_t KUKA_FRI_MONITORING_READY = UWROSV2_KUKA_KUKA_FRI_MONITORING_READY;
static const int32_t KUKA_FRI_COMMANDING_WAIT = UWROSV2_KUKA_KUKA_FRI_COMMANDING_WAIT;
static const int32_t KUKA_FRI_COMMANDING_ACTIVE = UWROSV2_KUKA_KUKA_FRI_COMMANDING_ACTIVE;
static const int32_t KUKA_CTRL_POSITION = UWROSV2_KUKA_KUKA_CTRL_POSITION;
static const int32_t KUKA_CTRL_JOINT_IMPEDANCE = UWROSV2_KUKA_KUKA_CTRL_JOINT_IMPEDANCE;
static const int32_t KUKA_SAFETY_NORMAL = UWROSV2_KUKA_KUKA_SAFETY_NORMAL;
static const int32_t KUKA_DRIVES_ENABLE = UWROSV2_KUKA_KUKA_DRIVES_ENABLE;

struct KukaFriSessionModeCmd {
    static const int32_t MAGIC = INT32_C(1464996097);
    static const size_t WIRE_BYTES = 24u;
    int32_t session_state_req;
    int32_t ctrl_mode_code;
    int32_t drives_enable_bit;
    int32_t safety_ack_bit;
    int32_t sample_rate_ms;
    static inline KukaFriSessionModeCmd sample() {
        KukaFriSessionModeCmd v;
        v.session_state_req = INT32_C(4);
        v.ctrl_mode_code = INT32_C(20);
        v.drives_enable_bit = INT32_C(1);
        v.safety_ack_bit = INT32_C(1);
        v.sample_rate_ms = INT32_C(1);
        return v;
    }
    inline bool validate() const {
        uwrosv2_kuka_kuka_fri_session_mode_cmd_t raw;
        raw.session_state_req = session_state_req;
        raw.ctrl_mode_code = ctrl_mode_code;
        raw.drives_enable_bit = drives_enable_bit;
        raw.safety_ack_bit = safety_ack_bit;
        raw.sample_rate_ms = sample_rate_ms;
        return uwrosv2_kuka_kuka_fri_session_mode_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_kuka_kuka_fri_session_mode_cmd_t raw;
        raw.session_state_req = session_state_req;
        raw.ctrl_mode_code = ctrl_mode_code;
        raw.drives_enable_bit = drives_enable_bit;
        raw.safety_ack_bit = safety_ack_bit;
        raw.sample_rate_ms = sample_rate_ms;
        return uwrosv2_kuka_kuka_fri_session_mode_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, KukaFriSessionModeCmd &out) {
        uwrosv2_kuka_kuka_fri_session_mode_cmd_t raw;
        if (!uwrosv2_kuka_kuka_fri_session_mode_cmd_decode(data, len, &raw)) return false;
        out.session_state_req = raw.session_state_req;
        out.ctrl_mode_code = raw.ctrl_mode_code;
        out.drives_enable_bit = raw.drives_enable_bit;
        out.safety_ack_bit = raw.safety_ack_bit;
        out.sample_rate_ms = raw.sample_rate_ms;
        return true;
    }
};

struct KukaFriJointTorqueCmd {
    static const int32_t MAGIC = INT32_C(1464996098);
    static const size_t WIRE_BYTES = 24u;
    int32_t axis_index;
    int32_t pos_q_mrad;
    int32_t stiffness_nm_rad;
    int32_t damping_permille;
    int32_t torque_overlay_mnm;
    static inline KukaFriJointTorqueCmd sample() {
        KukaFriJointTorqueCmd v;
        v.axis_index = INT32_C(3);
        v.pos_q_mrad = INT32_C(500);
        v.stiffness_nm_rad = INT32_C(450);
        v.damping_permille = INT32_C(700);
        v.torque_overlay_mnm = INT32_C(8000);
        return v;
    }
    inline bool validate() const {
        uwrosv2_kuka_kuka_fri_joint_torque_cmd_t raw;
        raw.axis_index = axis_index;
        raw.pos_q_mrad = pos_q_mrad;
        raw.stiffness_nm_rad = stiffness_nm_rad;
        raw.damping_permille = damping_permille;
        raw.torque_overlay_mnm = torque_overlay_mnm;
        return uwrosv2_kuka_kuka_fri_joint_torque_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_kuka_kuka_fri_joint_torque_cmd_t raw;
        raw.axis_index = axis_index;
        raw.pos_q_mrad = pos_q_mrad;
        raw.stiffness_nm_rad = stiffness_nm_rad;
        raw.damping_permille = damping_permille;
        raw.torque_overlay_mnm = torque_overlay_mnm;
        return uwrosv2_kuka_kuka_fri_joint_torque_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, KukaFriJointTorqueCmd &out) {
        uwrosv2_kuka_kuka_fri_joint_torque_cmd_t raw;
        if (!uwrosv2_kuka_kuka_fri_joint_torque_cmd_decode(data, len, &raw)) return false;
        out.axis_index = raw.axis_index;
        out.pos_q_mrad = raw.pos_q_mrad;
        out.stiffness_nm_rad = raw.stiffness_nm_rad;
        out.damping_permille = raw.damping_permille;
        out.torque_overlay_mnm = raw.torque_overlay_mnm;
        return true;
    }
};

struct KukaRsiCartesianCmd {
    static const int32_t MAGIC = INT32_C(1464996099);
    static const size_t WIRE_BYTES = 24u;
    int32_t rsi_frame_id;
    int32_t dx_um;
    int32_t dy_um;
    int32_t dz_um;
    int32_t krc_dout_mask;
    static inline KukaRsiCartesianCmd sample() {
        KukaRsiCartesianCmd v;
        v.rsi_frame_id = INT32_C(42);
        v.dx_um = INT32_C(1200);
        v.dy_um = INT32_C(-500);
        v.dz_um = INT32_C(800);
        v.krc_dout_mask = INT32_C(1);
        return v;
    }
    inline bool validate() const {
        uwrosv2_kuka_kuka_rsi_cartesian_cmd_t raw;
        raw.rsi_frame_id = rsi_frame_id;
        raw.dx_um = dx_um;
        raw.dy_um = dy_um;
        raw.dz_um = dz_um;
        raw.krc_dout_mask = krc_dout_mask;
        return uwrosv2_kuka_kuka_rsi_cartesian_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_kuka_kuka_rsi_cartesian_cmd_t raw;
        raw.rsi_frame_id = rsi_frame_id;
        raw.dx_um = dx_um;
        raw.dy_um = dy_um;
        raw.dz_um = dz_um;
        raw.krc_dout_mask = krc_dout_mask;
        return uwrosv2_kuka_kuka_rsi_cartesian_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, KukaRsiCartesianCmd &out) {
        uwrosv2_kuka_kuka_rsi_cartesian_cmd_t raw;
        if (!uwrosv2_kuka_kuka_rsi_cartesian_cmd_decode(data, len, &raw)) return false;
        out.rsi_frame_id = raw.rsi_frame_id;
        out.dx_um = raw.dx_um;
        out.dy_um = raw.dy_um;
        out.dz_um = raw.dz_um;
        out.krc_dout_mask = raw.krc_dout_mask;
        return true;
    }
};

struct KukaFriMonitorTelemetry {
    static const int32_t MAGIC = INT32_C(1464996100);
    static const size_t WIRE_BYTES = 24u;
    int32_t session_state_code;
    int32_t tracking_perf_pct;
    int32_t meas_q_mrad;
    int32_t ext_tau_mnm;
    int32_t kss_drives_on_bit;
    static inline KukaFriMonitorTelemetry sample() {
        KukaFriMonitorTelemetry v;
        v.session_state_code = INT32_C(4);
        v.tracking_perf_pct = INT32_C(98);
        v.meas_q_mrad = INT32_C(499);
        v.ext_tau_mnm = INT32_C(650);
        v.kss_drives_on_bit = INT32_C(1);
        return v;
    }
    inline bool validate() const {
        uwrosv2_kuka_kuka_fri_monitor_telemetry_t raw;
        raw.session_state_code = session_state_code;
        raw.tracking_perf_pct = tracking_perf_pct;
        raw.meas_q_mrad = meas_q_mrad;
        raw.ext_tau_mnm = ext_tau_mnm;
        raw.kss_drives_on_bit = kss_drives_on_bit;
        return uwrosv2_kuka_kuka_fri_monitor_telemetry_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_kuka_kuka_fri_monitor_telemetry_t raw;
        raw.session_state_code = session_state_code;
        raw.tracking_perf_pct = tracking_perf_pct;
        raw.meas_q_mrad = meas_q_mrad;
        raw.ext_tau_mnm = ext_tau_mnm;
        raw.kss_drives_on_bit = kss_drives_on_bit;
        return uwrosv2_kuka_kuka_fri_monitor_telemetry_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, KukaFriMonitorTelemetry &out) {
        uwrosv2_kuka_kuka_fri_monitor_telemetry_t raw;
        if (!uwrosv2_kuka_kuka_fri_monitor_telemetry_decode(data, len, &raw)) return false;
        out.session_state_code = raw.session_state_code;
        out.tracking_perf_pct = raw.tracking_perf_pct;
        out.meas_q_mrad = raw.meas_q_mrad;
        out.ext_tau_mnm = raw.ext_tau_mnm;
        out.kss_drives_on_bit = raw.kss_drives_on_bit;
        return true;
    }
};

class KukaFriSessionClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit KukaFriSessionClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t configure_fri_session_mode(const KukaFriSessionModeCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class KukaFriJointOverlayClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit KukaFriJointOverlayClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t send_fri_joint_impedance_cmd(const KukaFriJointTorqueCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class KukaRsiCartesianIoClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit KukaRsiCartesianIoClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t send_rsi_cartesian_corr(const KukaRsiCartesianCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class KukaFriMonitorClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit KukaFriMonitorClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t read_kss_and_fri_telemetry(const KukaFriMonitorTelemetry &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_feedback_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

static const size_t MUJOCO_SUBMIT_BYTES = UWROSV2_KUKA_MUJOCO_SUBMIT_BYTES;
static const size_t MUJOCO_RESULT_BYTES = UWROSV2_KUKA_MUJOCO_RESULT_BYTES;
static const uint32_t MUJOCO_STATUS_OUT_OF_RANGE = UWROSV2_KUKA_MUJOCO_STATUS_OUT_OF_RANGE;
static const size_t MUJOCO_NQ = UWROSV2_KUKA_MUJOCO_NQ;
static const size_t MUJOCO_NV = UWROSV2_KUKA_MUJOCO_NV;
static const size_t MUJOCO_NU = UWROSV2_KUKA_MUJOCO_NU;
static const size_t MUJOCO_DIRECT_STEPS = UWROSV2_KUKA_MUJOCO_DIRECT_STEPS;
static inline bool has_native_method(const char *name) { return uwrosv2_kuka_has_native_method(name) != 0; }
static inline bool has_native_group(const char *name) { return uwrosv2_kuka_has_native_group(name) != 0; }
static inline bool mujoco_admit_target_mrad(int32_t angle_mrad) { return uwrosv2_kuka_mujoco_admit_target_mrad(angle_mrad) != 0; }
static inline int32_t mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    return uwrosv2_kuka_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s);
}
static inline size_t mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
    return uwrosv2_kuka_mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out, cap);
}
static inline bool mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t &status_out, uint64_t &body_len_out, uint64_t &seq_out) {
    return uwrosv2_kuka_mujoco_decode_driver_result(frame, len, &status_out, &body_len_out, &seq_out) != 0;
}

}}
