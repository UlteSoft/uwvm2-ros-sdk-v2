/* C++98+ hello_robot interface, ObservationRecord, DriverEnvelope, and RobotClient. */
#pragma once
#include <uwrosv2/hello_robot/robot.h>
#include <uwrosv2/hello_robot/observation.hpp>

namespace uwrosv2 { namespace hello_robot {

using ::u2ros_hello_robot_version;
using ::u2ros_hello_robot_profile;
using ::u2ros_hello_robot_encode;
using ::u2ros_hello_robot_decode;
using ::u2ros_hello_robot_feedback_submit;
using ::u2ros_hello_robot_feedback_take;
using ::u2ros_hello_robot_command_submit;
using ::u2ros_hello_robot_command_result;

static const uint32_t DEFAULT_VERSION = UWROSV2_HELLO_ROBOT_DEFAULT_VERSION;
static const uint32_t DEFAULT_PROFILE_ID = UWROSV2_HELLO_ROBOT_DEFAULT_PROFILE_ID;
static const uint64_t BIG_ENDIAN_CDR_FLAG = UWROSV2_HELLO_ROBOT_BIG_ENDIAN_CDR;
static const uint64_t RMW_BUFFER_FLAG = UWROSV2_HELLO_ROBOT_RMW_BUFFER;
static const size_t WIRE_TYPE_COUNT = UWROSV2_HELLO_ROBOT_WIRE_TYPE_COUNT;
static const size_t PROFILE_COUNT = UWROSV2_HELLO_ROBOT_PROFILE_COUNT;
static const size_t OFFICIAL_RECORD_COUNT = UWROSV2_HELLO_ROBOT_OFFICIAL_RECORD_COUNT;
static const size_t OFFICIAL_CONSTANT_COUNT = UWROSV2_HELLO_ROBOT_OFFICIAL_CONSTANT_COUNT;
static const size_t ROUTE_COUNT = UWROSV2_HELLO_ROBOT_ROUTE_COUNT;
static const size_t ROUTE_SAMPLE_COUNT = UWROSV2_HELLO_ROBOT_ROUTE_SAMPLE_COUNT;
static const size_t FEEDBACK_ROUTE_COUNT = UWROSV2_HELLO_ROBOT_FEEDBACK_ROUTE_COUNT;
static const size_t COMMAND_ROUTE_COUNT = UWROSV2_HELLO_ROBOT_COMMAND_ROUTE_COUNT;
static const size_t RT_OP_COUNT = UWROSV2_HELLO_ROBOT_RT_OP_COUNT;
static const size_t NATIVE_METHOD_COUNT = UWROSV2_HELLO_ROBOT_NATIVE_METHOD_COUNT;

static inline bool has_official_record(const char *name) { return uwrosv2_hello_robot_has_official_record(name) != 0; }
static inline bool has_route(const char *endpoint) { return uwrosv2_hello_robot_has_route(endpoint) != 0; }
static inline const char *route_role(const char *endpoint) { return uwrosv2_hello_robot_route_role(endpoint); }
static inline uint64_t agp_page_count(uint64_t total_len, uint32_t page_cap) { return uwrosv2_hello_robot_agp_page_count(total_len, page_cap); }
static inline const char *rt_op_name(uint32_t type_id) { return uwrosv2_hello_robot_rt_op_name(type_id); }

struct AgpPage {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
    static inline size_t encode(uint32_t flags, uint64_t total_len, uint32_t page_offset, const uint8_t *payload, uint32_t page_len, uint8_t *out, size_t capacity) {
        return uwrosv2_hello_robot_agp_encode_page(flags, total_len, page_offset, payload, page_len, out, capacity);
    }
    static inline bool decode(const uint8_t *frame, size_t frame_len, AgpPage &out) {
        uwrosv2_hello_robot_agp_page_t raw_p;
        if (!uwrosv2_hello_robot_agp_decode_page(frame, frame_len, &raw_p)) return false;
        out.flags = raw_p.flags; out.total_len = raw_p.total_len; out.page_offset = raw_p.page_offset;
        out.page_len = raw_p.page_len; out.payload = raw_p.payload;
        return true;
    }
};

struct ObservationRecord {
    uwrosv2_hello_robot_observation_t raw;
    static inline ObservationRecord sample() {
        ObservationRecord r; uwrosv2_hello_robot_observation_init(&r.raw); return r;
    }
    static inline bool decode(const uint8_t *data, size_t size, ObservationRecord &out) {
        return uwrosv2_hello_robot_observation_decode(data, size, &out.raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        return uwrosv2_hello_robot_observation_encode(&raw, out, capacity);
    }
};

struct DriverEnvelope {
    static inline size_t encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
        return uwrosv2_hello_robot_driver_encode_command(sequence, payload, payload_len, out, capacity);
    }
    static inline bool decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t &sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
        return uwrosv2_hello_robot_driver_decode_feedback(frame, frame_len, &sequence_out, payload_out, payload_len_out) != 0;
    }
};

class RobotClient {
    uwrosv2_hello_robot_client_t inner_;
public:
    inline explicit RobotClient(uint32_t memory_index = 0u, uint64_t capability = 0ULL)
        : inner_(uwrosv2_hello_robot_client_init(memory_index, capability)) {}
    inline uint32_t version() const { return uwrosv2_hello_robot_client_version(); }
    inline uint32_t profile() const { return uwrosv2_hello_robot_client_profile(); }
    inline uint32_t encode_wire(uint32_t type_id, bool big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_hello_robot_client_encode_wire(&inner_, type_id, big_endian ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t decode_wire(uint32_t type_id, bool rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_hello_robot_client_decode_wire(&inner_, type_id, rmw_buffer ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_hello_robot_client_feedback_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_take(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_hello_robot_client_feedback_take(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_hello_robot_client_command_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_result(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_hello_robot_client_command_result(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_hello_robot_client_encode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t decode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_hello_robot_client_decode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_hello_robot_client_feedback_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_take_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_hello_robot_client_feedback_take_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_hello_robot_client_command_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_result_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_hello_robot_client_command_result_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t submit_command_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_hello_robot_client_submit_command_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t submit_feedback_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_hello_robot_client_submit_feedback_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_observation_wire(const ObservationRecord &rec, uint32_t type_id, bool big_endian, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        uint8_t raw[34];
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

static const size_t DOMAIN_DOF = UWROSV2_HELLO_ROBOT_DOMAIN_DOF;
static const uint32_t DOMAIN_CONTROL_HZ = UWROSV2_HELLO_ROBOT_DOMAIN_CONTROL_HZ;
static const int32_t STRETCH_RUNSTOP_OFF = UWROSV2_HELLO_ROBOT_STRETCH_RUNSTOP_OFF;
static const int32_t STRETCH_RUNSTOP_ON = UWROSV2_HELLO_ROBOT_STRETCH_RUNSTOP_ON;
static const int32_t STRETCH_MODE_POSITION = UWROSV2_HELLO_ROBOT_STRETCH_MODE_POSITION;
static const int32_t STRETCH_MODE_NAVIGATION = UWROSV2_HELLO_ROBOT_STRETCH_MODE_NAVIGATION;
static const int32_t STRETCH_MODE_TRAJECTORY = UWROSV2_HELLO_ROBOT_STRETCH_MODE_TRAJECTORY;
static const int32_t STRETCH_HOMED_TRUE = UWROSV2_HELLO_ROBOT_STRETCH_HOMED_TRUE;
static const int32_t STRETCH_GRIPPER_CLOSE = UWROSV2_HELLO_ROBOT_STRETCH_GRIPPER_CLOSE;
static const int32_t STRETCH_GRIPPER_OPEN = UWROSV2_HELLO_ROBOT_STRETCH_GRIPPER_OPEN;

struct StretchRunstopModeCmd {
    static const int32_t MAGIC = INT32_C(1464995585);
    static const size_t WIRE_BYTES = 24u;
    int32_t ctrl_mode_code;
    int32_t runstop_engage_bit;
    int32_t home_lift_arm_bit;
    int32_t wacc_safety_flag;
    int32_t watchdog_ms;
    static inline StretchRunstopModeCmd sample() {
        StretchRunstopModeCmd v;
        v.ctrl_mode_code = INT32_C(1);
        v.runstop_engage_bit = INT32_C(0);
        v.home_lift_arm_bit = INT32_C(1);
        v.wacc_safety_flag = INT32_C(1);
        v.watchdog_ms = INT32_C(200);
        return v;
    }
    inline bool validate() const {
        uwrosv2_hello_robot_stretch_runstop_mode_cmd_t raw;
        raw.ctrl_mode_code = ctrl_mode_code;
        raw.runstop_engage_bit = runstop_engage_bit;
        raw.home_lift_arm_bit = home_lift_arm_bit;
        raw.wacc_safety_flag = wacc_safety_flag;
        raw.watchdog_ms = watchdog_ms;
        return uwrosv2_hello_robot_stretch_runstop_mode_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_hello_robot_stretch_runstop_mode_cmd_t raw;
        raw.ctrl_mode_code = ctrl_mode_code;
        raw.runstop_engage_bit = runstop_engage_bit;
        raw.home_lift_arm_bit = home_lift_arm_bit;
        raw.wacc_safety_flag = wacc_safety_flag;
        raw.watchdog_ms = watchdog_ms;
        return uwrosv2_hello_robot_stretch_runstop_mode_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, StretchRunstopModeCmd &out) {
        uwrosv2_hello_robot_stretch_runstop_mode_cmd_t raw;
        if (!uwrosv2_hello_robot_stretch_runstop_mode_cmd_decode(data, len, &raw)) return false;
        out.ctrl_mode_code = raw.ctrl_mode_code;
        out.runstop_engage_bit = raw.runstop_engage_bit;
        out.home_lift_arm_bit = raw.home_lift_arm_bit;
        out.wacc_safety_flag = raw.wacc_safety_flag;
        out.watchdog_ms = raw.watchdog_ms;
        return true;
    }
};

struct StretchMobileArmCmd {
    static const int32_t MAGIC = INT32_C(1464995586);
    static const size_t WIRE_BYTES = 24u;
    int32_t axis_group_code;
    int32_t base_vx_mm_s;
    int32_t lift_pos_mm;
    int32_t arm_ext_mm;
    int32_t base_wz_mrad_s;
    static inline StretchMobileArmCmd sample() {
        StretchMobileArmCmd v;
        v.axis_group_code = INT32_C(1);
        v.base_vx_mm_s = INT32_C(220);
        v.lift_pos_mm = INT32_C(620);
        v.arm_ext_mm = INT32_C(280);
        v.base_wz_mrad_s = INT32_C(0);
        return v;
    }
    inline bool validate() const {
        uwrosv2_hello_robot_stretch_mobile_arm_cmd_t raw;
        raw.axis_group_code = axis_group_code;
        raw.base_vx_mm_s = base_vx_mm_s;
        raw.lift_pos_mm = lift_pos_mm;
        raw.arm_ext_mm = arm_ext_mm;
        raw.base_wz_mrad_s = base_wz_mrad_s;
        return uwrosv2_hello_robot_stretch_mobile_arm_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_hello_robot_stretch_mobile_arm_cmd_t raw;
        raw.axis_group_code = axis_group_code;
        raw.base_vx_mm_s = base_vx_mm_s;
        raw.lift_pos_mm = lift_pos_mm;
        raw.arm_ext_mm = arm_ext_mm;
        raw.base_wz_mrad_s = base_wz_mrad_s;
        return uwrosv2_hello_robot_stretch_mobile_arm_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, StretchMobileArmCmd &out) {
        uwrosv2_hello_robot_stretch_mobile_arm_cmd_t raw;
        if (!uwrosv2_hello_robot_stretch_mobile_arm_cmd_decode(data, len, &raw)) return false;
        out.axis_group_code = raw.axis_group_code;
        out.base_vx_mm_s = raw.base_vx_mm_s;
        out.lift_pos_mm = raw.lift_pos_mm;
        out.arm_ext_mm = raw.arm_ext_mm;
        out.base_wz_mrad_s = raw.base_wz_mrad_s;
        return true;
    }
};

struct StretchDexWristGripperCmd {
    static const int32_t MAGIC = INT32_C(1464995587);
    static const size_t WIRE_BYTES = 24u;
    int32_t wrist_yaw_mrad;
    int32_t wrist_pitch_mrad;
    int32_t gripper_pct;
    int32_t head_pan_mrad;
    int32_t head_tilt_mrad;
    static inline StretchDexWristGripperCmd sample() {
        StretchDexWristGripperCmd v;
        v.wrist_yaw_mrad = INT32_C(120);
        v.wrist_pitch_mrad = INT32_C(-250);
        v.gripper_pct = INT32_C(50);
        v.head_pan_mrad = INT32_C(0);
        v.head_tilt_mrad = INT32_C(-400);
        return v;
    }
    inline bool validate() const {
        uwrosv2_hello_robot_stretch_dex_wrist_gripper_cmd_t raw;
        raw.wrist_yaw_mrad = wrist_yaw_mrad;
        raw.wrist_pitch_mrad = wrist_pitch_mrad;
        raw.gripper_pct = gripper_pct;
        raw.head_pan_mrad = head_pan_mrad;
        raw.head_tilt_mrad = head_tilt_mrad;
        return uwrosv2_hello_robot_stretch_dex_wrist_gripper_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_hello_robot_stretch_dex_wrist_gripper_cmd_t raw;
        raw.wrist_yaw_mrad = wrist_yaw_mrad;
        raw.wrist_pitch_mrad = wrist_pitch_mrad;
        raw.gripper_pct = gripper_pct;
        raw.head_pan_mrad = head_pan_mrad;
        raw.head_tilt_mrad = head_tilt_mrad;
        return uwrosv2_hello_robot_stretch_dex_wrist_gripper_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, StretchDexWristGripperCmd &out) {
        uwrosv2_hello_robot_stretch_dex_wrist_gripper_cmd_t raw;
        if (!uwrosv2_hello_robot_stretch_dex_wrist_gripper_cmd_decode(data, len, &raw)) return false;
        out.wrist_yaw_mrad = raw.wrist_yaw_mrad;
        out.wrist_pitch_mrad = raw.wrist_pitch_mrad;
        out.gripper_pct = raw.gripper_pct;
        out.head_pan_mrad = raw.head_pan_mrad;
        out.head_tilt_mrad = raw.head_tilt_mrad;
        return true;
    }
};

struct StretchRobotTelemetry {
    static const int32_t MAGIC = INT32_C(1464995588);
    static const size_t WIRE_BYTES = 24u;
    int32_t runstop_active_bit;
    int32_t homed_ready_bit;
    int32_t pack_voltage_mv;
    int32_t lift_meas_mm;
    int32_t arm_meas_mm;
    static inline StretchRobotTelemetry sample() {
        StretchRobotTelemetry v;
        v.runstop_active_bit = INT32_C(0);
        v.homed_ready_bit = INT32_C(1);
        v.pack_voltage_mv = INT32_C(12800);
        v.lift_meas_mm = INT32_C(618);
        v.arm_meas_mm = INT32_C(279);
        return v;
    }
    inline bool validate() const {
        uwrosv2_hello_robot_stretch_robot_telemetry_t raw;
        raw.runstop_active_bit = runstop_active_bit;
        raw.homed_ready_bit = homed_ready_bit;
        raw.pack_voltage_mv = pack_voltage_mv;
        raw.lift_meas_mm = lift_meas_mm;
        raw.arm_meas_mm = arm_meas_mm;
        return uwrosv2_hello_robot_stretch_robot_telemetry_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_hello_robot_stretch_robot_telemetry_t raw;
        raw.runstop_active_bit = runstop_active_bit;
        raw.homed_ready_bit = homed_ready_bit;
        raw.pack_voltage_mv = pack_voltage_mv;
        raw.lift_meas_mm = lift_meas_mm;
        raw.arm_meas_mm = arm_meas_mm;
        return uwrosv2_hello_robot_stretch_robot_telemetry_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, StretchRobotTelemetry &out) {
        uwrosv2_hello_robot_stretch_robot_telemetry_t raw;
        if (!uwrosv2_hello_robot_stretch_robot_telemetry_decode(data, len, &raw)) return false;
        out.runstop_active_bit = raw.runstop_active_bit;
        out.homed_ready_bit = raw.homed_ready_bit;
        out.pack_voltage_mv = raw.pack_voltage_mv;
        out.lift_meas_mm = raw.lift_meas_mm;
        out.arm_meas_mm = raw.arm_meas_mm;
        return true;
    }
};

class StretchHomingModeClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit StretchHomingModeClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t home_and_set_runstop(const StretchRunstopModeCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class StretchBaseLiftArmClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit StretchBaseLiftArmClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t move_base_lift_and_arm(const StretchMobileArmCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class StretchWristGripperHeadClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit StretchWristGripperHeadClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t set_dex_wrist_and_gripper(const StretchDexWristGripperCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class StretchTelemetryClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit StretchTelemetryClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t unpack_wacc_status(const StretchRobotTelemetry &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_feedback_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

static const size_t MUJOCO_SUBMIT_BYTES = UWROSV2_HELLO_ROBOT_MUJOCO_SUBMIT_BYTES;
static const size_t MUJOCO_RESULT_BYTES = UWROSV2_HELLO_ROBOT_MUJOCO_RESULT_BYTES;
static const uint32_t MUJOCO_STATUS_OUT_OF_RANGE = UWROSV2_HELLO_ROBOT_MUJOCO_STATUS_OUT_OF_RANGE;
static const size_t MUJOCO_NQ = UWROSV2_HELLO_ROBOT_MUJOCO_NQ;
static const size_t MUJOCO_NV = UWROSV2_HELLO_ROBOT_MUJOCO_NV;
static const size_t MUJOCO_NU = UWROSV2_HELLO_ROBOT_MUJOCO_NU;
static const size_t MUJOCO_DIRECT_STEPS = UWROSV2_HELLO_ROBOT_MUJOCO_DIRECT_STEPS;
static inline bool has_native_method(const char *name) { return uwrosv2_hello_robot_has_native_method(name) != 0; }
static inline bool has_native_group(const char *name) { return uwrosv2_hello_robot_has_native_group(name) != 0; }
static inline bool mujoco_admit_target_mrad(int32_t angle_mrad) { return uwrosv2_hello_robot_mujoco_admit_target_mrad(angle_mrad) != 0; }
static inline int32_t mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    return uwrosv2_hello_robot_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s);
}
static inline size_t mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
    return uwrosv2_hello_robot_mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out, cap);
}
static inline bool mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t &status_out, uint64_t &body_len_out, uint64_t &seq_out) {
    return uwrosv2_hello_robot_mujoco_decode_driver_result(frame, len, &status_out, &body_len_out, &seq_out) != 0;
}

}}
