/* C++98+ yaskawa interface, ObservationRecord, DriverEnvelope, and RobotClient. */
#pragma once
#include <uwrosv2/yaskawa/robot.h>
#include <uwrosv2/yaskawa/observation.hpp>

namespace uwrosv2 { namespace yaskawa {

using ::u2ros_yaskawa_version;
using ::u2ros_yaskawa_profile;
using ::u2ros_yaskawa_encode;
using ::u2ros_yaskawa_decode;
using ::u2ros_yaskawa_feedback_submit;
using ::u2ros_yaskawa_feedback_take;
using ::u2ros_yaskawa_command_submit;
using ::u2ros_yaskawa_command_result;

static const uint32_t DEFAULT_VERSION = UWROSV2_YASKAWA_DEFAULT_VERSION;
static const uint32_t DEFAULT_PROFILE_ID = UWROSV2_YASKAWA_DEFAULT_PROFILE_ID;
static const uint64_t BIG_ENDIAN_CDR_FLAG = UWROSV2_YASKAWA_BIG_ENDIAN_CDR;
static const uint64_t RMW_BUFFER_FLAG = UWROSV2_YASKAWA_RMW_BUFFER;
static const size_t WIRE_TYPE_COUNT = UWROSV2_YASKAWA_WIRE_TYPE_COUNT;
static const size_t PROFILE_COUNT = UWROSV2_YASKAWA_PROFILE_COUNT;
static const size_t OFFICIAL_RECORD_COUNT = UWROSV2_YASKAWA_OFFICIAL_RECORD_COUNT;
static const size_t OFFICIAL_CONSTANT_COUNT = UWROSV2_YASKAWA_OFFICIAL_CONSTANT_COUNT;
static const size_t ROUTE_COUNT = UWROSV2_YASKAWA_ROUTE_COUNT;
static const size_t ROUTE_SAMPLE_COUNT = UWROSV2_YASKAWA_ROUTE_SAMPLE_COUNT;
static const size_t FEEDBACK_ROUTE_COUNT = UWROSV2_YASKAWA_FEEDBACK_ROUTE_COUNT;
static const size_t COMMAND_ROUTE_COUNT = UWROSV2_YASKAWA_COMMAND_ROUTE_COUNT;
static const size_t RT_OP_COUNT = UWROSV2_YASKAWA_RT_OP_COUNT;
static const size_t NATIVE_METHOD_COUNT = UWROSV2_YASKAWA_NATIVE_METHOD_COUNT;

static inline bool has_official_record(const char *name) { return uwrosv2_yaskawa_has_official_record(name) != 0; }
static inline bool has_route(const char *endpoint) { return uwrosv2_yaskawa_has_route(endpoint) != 0; }
static inline const char *route_role(const char *endpoint) { return uwrosv2_yaskawa_route_role(endpoint); }
static inline uint64_t agp_page_count(uint64_t total_len, uint32_t page_cap) { return uwrosv2_yaskawa_agp_page_count(total_len, page_cap); }
static inline const char *rt_op_name(uint32_t type_id) { return uwrosv2_yaskawa_rt_op_name(type_id); }

struct AgpPage {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
    static inline size_t encode(uint32_t flags, uint64_t total_len, uint32_t page_offset, const uint8_t *payload, uint32_t page_len, uint8_t *out, size_t capacity) {
        return uwrosv2_yaskawa_agp_encode_page(flags, total_len, page_offset, payload, page_len, out, capacity);
    }
    static inline bool decode(const uint8_t *frame, size_t frame_len, AgpPage &out) {
        uwrosv2_yaskawa_agp_page_t raw_p;
        if (!uwrosv2_yaskawa_agp_decode_page(frame, frame_len, &raw_p)) return false;
        out.flags = raw_p.flags; out.total_len = raw_p.total_len; out.page_offset = raw_p.page_offset;
        out.page_len = raw_p.page_len; out.payload = raw_p.payload;
        return true;
    }
};

struct ObservationRecord {
    uwrosv2_yaskawa_observation_t raw;
    static inline ObservationRecord sample() {
        ObservationRecord r; uwrosv2_yaskawa_observation_init(&r.raw); return r;
    }
    static inline bool decode(const uint8_t *data, size_t size, ObservationRecord &out) {
        return uwrosv2_yaskawa_observation_decode(data, size, &out.raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        return uwrosv2_yaskawa_observation_encode(&raw, out, capacity);
    }
};

struct DriverEnvelope {
    static inline size_t encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
        return uwrosv2_yaskawa_driver_encode_command(sequence, payload, payload_len, out, capacity);
    }
    static inline bool decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t &sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
        return uwrosv2_yaskawa_driver_decode_feedback(frame, frame_len, &sequence_out, payload_out, payload_len_out) != 0;
    }
};

class RobotClient {
    uwrosv2_yaskawa_client_t inner_;
public:
    inline explicit RobotClient(uint32_t memory_index = 0u, uint64_t capability = 0ULL)
        : inner_(uwrosv2_yaskawa_client_init(memory_index, capability)) {}
    inline uint32_t version() const { return uwrosv2_yaskawa_client_version(); }
    inline uint32_t profile() const { return uwrosv2_yaskawa_client_profile(); }
    inline uint32_t encode_wire(uint32_t type_id, bool big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_yaskawa_client_encode_wire(&inner_, type_id, big_endian ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t decode_wire(uint32_t type_id, bool rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_yaskawa_client_decode_wire(&inner_, type_id, rmw_buffer ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_yaskawa_client_feedback_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_take(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_yaskawa_client_feedback_take(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_yaskawa_client_command_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_result(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_yaskawa_client_command_result(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_yaskawa_client_encode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t decode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_yaskawa_client_decode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_yaskawa_client_feedback_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_take_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_yaskawa_client_feedback_take_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_yaskawa_client_command_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_result_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_yaskawa_client_command_result_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t submit_command_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_yaskawa_client_submit_command_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t submit_feedback_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_yaskawa_client_submit_feedback_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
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

static const size_t DOMAIN_DOF = UWROSV2_YASKAWA_DOMAIN_DOF;
static const uint32_t DOMAIN_CONTROL_HZ = UWROSV2_YASKAWA_DOMAIN_CONTROL_HZ;
static const int32_t MOTOROS2_READY_CODE = UWROSV2_YASKAWA_MOTOROS2_READY_CODE;
static const int32_t MOTOROS2_SERVOS_ON = UWROSV2_YASKAWA_MOTOROS2_SERVOS_ON;
static const int32_t MOTOROS2_TRAJ_ACTIVE = UWROSV2_YASKAWA_MOTOROS2_TRAJ_ACTIVE;
static const int32_t MOTOROS2_TRAJ_ABORT = UWROSV2_YASKAWA_MOTOROS2_TRAJ_ABORT;
static const int32_t MOTOROS2_ERR_NOT_READY = UWROSV2_YASKAWA_MOTOROS2_ERR_NOT_READY;
static const int32_t MOTOROS2_IO_INPUT = UWROSV2_YASKAWA_MOTOROS2_IO_INPUT;
static const int32_t MOTOROS2_IO_OUTPUT = UWROSV2_YASKAWA_MOTOROS2_IO_OUTPUT;
static const int32_t MOTOROS2_GROUP_R1 = UWROSV2_YASKAWA_MOTOROS2_GROUP_R1;

struct MotoRos2TrajModeCmd {
    static const int32_t MAGIC = INT32_C(1465000961);
    static const size_t WIRE_BYTES = 24u;
    int32_t traj_mode_op;
    int32_t servo_enable_bit;
    int32_t motion_group_idx;
    int32_t clear_alarm_bit;
    int32_t watchdog_ms;
    static inline MotoRos2TrajModeCmd sample() {
        MotoRos2TrajModeCmd v;
        v.traj_mode_op = INT32_C(1);
        v.servo_enable_bit = INT32_C(1);
        v.motion_group_idx = INT32_C(0);
        v.clear_alarm_bit = INT32_C(1);
        v.watchdog_ms = INT32_C(100);
        return v;
    }
    inline bool validate() const {
        uwrosv2_yaskawa_moto_ros2_traj_mode_cmd_t raw;
        raw.traj_mode_op = traj_mode_op;
        raw.servo_enable_bit = servo_enable_bit;
        raw.motion_group_idx = motion_group_idx;
        raw.clear_alarm_bit = clear_alarm_bit;
        raw.watchdog_ms = watchdog_ms;
        return uwrosv2_yaskawa_moto_ros2_traj_mode_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_yaskawa_moto_ros2_traj_mode_cmd_t raw;
        raw.traj_mode_op = traj_mode_op;
        raw.servo_enable_bit = servo_enable_bit;
        raw.motion_group_idx = motion_group_idx;
        raw.clear_alarm_bit = clear_alarm_bit;
        raw.watchdog_ms = watchdog_ms;
        return uwrosv2_yaskawa_moto_ros2_traj_mode_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, MotoRos2TrajModeCmd &out) {
        uwrosv2_yaskawa_moto_ros2_traj_mode_cmd_t raw;
        if (!uwrosv2_yaskawa_moto_ros2_traj_mode_cmd_decode(data, len, &raw)) return false;
        out.traj_mode_op = raw.traj_mode_op;
        out.servo_enable_bit = raw.servo_enable_bit;
        out.motion_group_idx = raw.motion_group_idx;
        out.clear_alarm_bit = raw.clear_alarm_bit;
        out.watchdog_ms = raw.watchdog_ms;
        return true;
    }
};

struct MotoRos2JointTrajPtCmd {
    static const int32_t MAGIC = INT32_C(1465000962);
    static const size_t WIRE_BYTES = 24u;
    int32_t group_idx;
    int32_t joint_idx;
    int32_t pos_mrad;
    int32_t vel_mrad_s;
    int32_t time_from_start_ms;
    static inline MotoRos2JointTrajPtCmd sample() {
        MotoRos2JointTrajPtCmd v;
        v.group_idx = INT32_C(0);
        v.joint_idx = INT32_C(2);
        v.pos_mrad = INT32_C(523);
        v.vel_mrad_s = INT32_C(800);
        v.time_from_start_ms = INT32_C(40);
        return v;
    }
    inline bool validate() const {
        uwrosv2_yaskawa_moto_ros2_joint_traj_pt_cmd_t raw;
        raw.group_idx = group_idx;
        raw.joint_idx = joint_idx;
        raw.pos_mrad = pos_mrad;
        raw.vel_mrad_s = vel_mrad_s;
        raw.time_from_start_ms = time_from_start_ms;
        return uwrosv2_yaskawa_moto_ros2_joint_traj_pt_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_yaskawa_moto_ros2_joint_traj_pt_cmd_t raw;
        raw.group_idx = group_idx;
        raw.joint_idx = joint_idx;
        raw.pos_mrad = pos_mrad;
        raw.vel_mrad_s = vel_mrad_s;
        raw.time_from_start_ms = time_from_start_ms;
        return uwrosv2_yaskawa_moto_ros2_joint_traj_pt_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, MotoRos2JointTrajPtCmd &out) {
        uwrosv2_yaskawa_moto_ros2_joint_traj_pt_cmd_t raw;
        if (!uwrosv2_yaskawa_moto_ros2_joint_traj_pt_cmd_decode(data, len, &raw)) return false;
        out.group_idx = raw.group_idx;
        out.joint_idx = raw.joint_idx;
        out.pos_mrad = raw.pos_mrad;
        out.vel_mrad_s = raw.vel_mrad_s;
        out.time_from_start_ms = raw.time_from_start_ms;
        return true;
    }
};

struct MotoRos2SingleIoCmd {
    static const int32_t MAGIC = INT32_C(1465000963);
    static const size_t WIRE_BYTES = 24u;
    int32_t io_write_bit;
    int32_t io_address;
    int32_t io_byte_val;
    int32_t group_io_width;
    int32_t register_val;
    static inline MotoRos2SingleIoCmd sample() {
        MotoRos2SingleIoCmd v;
        v.io_write_bit = INT32_C(1);
        v.io_address = INT32_C(1001);
        v.io_byte_val = INT32_C(1);
        v.group_io_width = INT32_C(8);
        v.register_val = INT32_C(42);
        return v;
    }
    inline bool validate() const {
        uwrosv2_yaskawa_moto_ros2_single_io_cmd_t raw;
        raw.io_write_bit = io_write_bit;
        raw.io_address = io_address;
        raw.io_byte_val = io_byte_val;
        raw.group_io_width = group_io_width;
        raw.register_val = register_val;
        return uwrosv2_yaskawa_moto_ros2_single_io_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_yaskawa_moto_ros2_single_io_cmd_t raw;
        raw.io_write_bit = io_write_bit;
        raw.io_address = io_address;
        raw.io_byte_val = io_byte_val;
        raw.group_io_width = group_io_width;
        raw.register_val = register_val;
        return uwrosv2_yaskawa_moto_ros2_single_io_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, MotoRos2SingleIoCmd &out) {
        uwrosv2_yaskawa_moto_ros2_single_io_cmd_t raw;
        if (!uwrosv2_yaskawa_moto_ros2_single_io_cmd_decode(data, len, &raw)) return false;
        out.io_write_bit = raw.io_write_bit;
        out.io_address = raw.io_address;
        out.io_byte_val = raw.io_byte_val;
        out.group_io_width = raw.group_io_width;
        out.register_val = raw.register_val;
        return true;
    }
};

struct MotoRos2ControllerTelemetry {
    static const int32_t MAGIC = INT32_C(1465000964);
    static const size_t WIRE_BYTES = 24u;
    int32_t motion_ready_bit;
    int32_t error_code;
    int32_t servos_on_bit;
    int32_t meas_q_mrad;
    int32_t teach_pendant_mode;
    static inline MotoRos2ControllerTelemetry sample() {
        MotoRos2ControllerTelemetry v;
        v.motion_ready_bit = INT32_C(1);
        v.error_code = INT32_C(1027);
        v.servos_on_bit = INT32_C(1);
        v.meas_q_mrad = INT32_C(522);
        v.teach_pendant_mode = INT32_C(2);
        return v;
    }
    inline bool validate() const {
        uwrosv2_yaskawa_moto_ros2_controller_telemetry_t raw;
        raw.motion_ready_bit = motion_ready_bit;
        raw.error_code = error_code;
        raw.servos_on_bit = servos_on_bit;
        raw.meas_q_mrad = meas_q_mrad;
        raw.teach_pendant_mode = teach_pendant_mode;
        return uwrosv2_yaskawa_moto_ros2_controller_telemetry_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_yaskawa_moto_ros2_controller_telemetry_t raw;
        raw.motion_ready_bit = motion_ready_bit;
        raw.error_code = error_code;
        raw.servos_on_bit = servos_on_bit;
        raw.meas_q_mrad = meas_q_mrad;
        raw.teach_pendant_mode = teach_pendant_mode;
        return uwrosv2_yaskawa_moto_ros2_controller_telemetry_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, MotoRos2ControllerTelemetry &out) {
        uwrosv2_yaskawa_moto_ros2_controller_telemetry_t raw;
        if (!uwrosv2_yaskawa_moto_ros2_controller_telemetry_decode(data, len, &raw)) return false;
        out.motion_ready_bit = raw.motion_ready_bit;
        out.error_code = raw.error_code;
        out.servos_on_bit = raw.servos_on_bit;
        out.meas_q_mrad = raw.meas_q_mrad;
        out.teach_pendant_mode = raw.teach_pendant_mode;
        return true;
    }
};

class MotoRos2ServoModeClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit MotoRos2ServoModeClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t start_trajectory_mode(const MotoRos2TrajModeCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class MotoRos2TrajQueueClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit MotoRos2TrajQueueClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t send_joint_trajectory_point(const MotoRos2JointTrajPtCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class MotoRos2IoRegisterClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit MotoRos2IoRegisterClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t write_single_io_address(const MotoRos2SingleIoCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class MotoRos2StatusTelemetryClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit MotoRos2StatusTelemetryClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t decode_error_info_and_status(const MotoRos2ControllerTelemetry &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_feedback_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

static const size_t MUJOCO_SUBMIT_BYTES = UWROSV2_YASKAWA_MUJOCO_SUBMIT_BYTES;
static const size_t MUJOCO_RESULT_BYTES = UWROSV2_YASKAWA_MUJOCO_RESULT_BYTES;
static const uint32_t MUJOCO_STATUS_OUT_OF_RANGE = UWROSV2_YASKAWA_MUJOCO_STATUS_OUT_OF_RANGE;
static const size_t MUJOCO_NQ = UWROSV2_YASKAWA_MUJOCO_NQ;
static const size_t MUJOCO_NV = UWROSV2_YASKAWA_MUJOCO_NV;
static const size_t MUJOCO_NU = UWROSV2_YASKAWA_MUJOCO_NU;
static const size_t MUJOCO_DIRECT_STEPS = UWROSV2_YASKAWA_MUJOCO_DIRECT_STEPS;
static inline bool has_native_method(const char *name) { return uwrosv2_yaskawa_has_native_method(name) != 0; }
static inline bool has_native_group(const char *name) { return uwrosv2_yaskawa_has_native_group(name) != 0; }
static inline bool mujoco_admit_target_mrad(int32_t angle_mrad) { return uwrosv2_yaskawa_mujoco_admit_target_mrad(angle_mrad) != 0; }
static inline int32_t mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    return uwrosv2_yaskawa_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s);
}
static inline size_t mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
    return uwrosv2_yaskawa_mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out, cap);
}
static inline bool mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t &status_out, uint64_t &body_len_out, uint64_t &seq_out) {
    return uwrosv2_yaskawa_mujoco_decode_driver_result(frame, len, &status_out, &body_len_out, &seq_out) != 0;
}

}}
