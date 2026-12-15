/* C++98+ elephant interface, ObservationRecord, DriverEnvelope, and RobotClient. */
#pragma once
#include <uwrosv2/elephant/robot.h>
#include <uwrosv2/elephant/observation.hpp>

namespace uwrosv2 { namespace elephant {

using ::u2ros_elephant_version;
using ::u2ros_elephant_profile;
using ::u2ros_elephant_encode;
using ::u2ros_elephant_decode;
using ::u2ros_elephant_feedback_submit;
using ::u2ros_elephant_feedback_take;
using ::u2ros_elephant_command_submit;
using ::u2ros_elephant_command_result;

static const uint32_t DEFAULT_VERSION = UWROSV2_ELEPHANT_DEFAULT_VERSION;
static const uint32_t DEFAULT_PROFILE_ID = UWROSV2_ELEPHANT_DEFAULT_PROFILE_ID;
static const uint64_t BIG_ENDIAN_CDR_FLAG = UWROSV2_ELEPHANT_BIG_ENDIAN_CDR;
static const uint64_t RMW_BUFFER_FLAG = UWROSV2_ELEPHANT_RMW_BUFFER;
static const size_t WIRE_TYPE_COUNT = UWROSV2_ELEPHANT_WIRE_TYPE_COUNT;
static const size_t PROFILE_COUNT = UWROSV2_ELEPHANT_PROFILE_COUNT;
static const size_t OFFICIAL_RECORD_COUNT = UWROSV2_ELEPHANT_OFFICIAL_RECORD_COUNT;
static const size_t OFFICIAL_CONSTANT_COUNT = UWROSV2_ELEPHANT_OFFICIAL_CONSTANT_COUNT;
static const size_t ROUTE_COUNT = UWROSV2_ELEPHANT_ROUTE_COUNT;
static const size_t ROUTE_SAMPLE_COUNT = UWROSV2_ELEPHANT_ROUTE_SAMPLE_COUNT;
static const size_t FEEDBACK_ROUTE_COUNT = UWROSV2_ELEPHANT_FEEDBACK_ROUTE_COUNT;
static const size_t COMMAND_ROUTE_COUNT = UWROSV2_ELEPHANT_COMMAND_ROUTE_COUNT;
static const size_t RT_OP_COUNT = UWROSV2_ELEPHANT_RT_OP_COUNT;
static const size_t NATIVE_METHOD_COUNT = UWROSV2_ELEPHANT_NATIVE_METHOD_COUNT;

static inline bool has_official_record(const char *name) { return uwrosv2_elephant_has_official_record(name) != 0; }
static inline bool has_route(const char *endpoint) { return uwrosv2_elephant_has_route(endpoint) != 0; }
static inline const char *route_role(const char *endpoint) { return uwrosv2_elephant_route_role(endpoint); }
static inline uint64_t agp_page_count(uint64_t total_len, uint32_t page_cap) { return uwrosv2_elephant_agp_page_count(total_len, page_cap); }
static inline const char *rt_op_name(uint32_t type_id) { return uwrosv2_elephant_rt_op_name(type_id); }

struct AgpPage {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
    static inline size_t encode(uint32_t flags, uint64_t total_len, uint32_t page_offset, const uint8_t *payload, uint32_t page_len, uint8_t *out, size_t capacity) {
        return uwrosv2_elephant_agp_encode_page(flags, total_len, page_offset, payload, page_len, out, capacity);
    }
    static inline bool decode(const uint8_t *frame, size_t frame_len, AgpPage &out) {
        uwrosv2_elephant_agp_page_t raw_p;
        if (!uwrosv2_elephant_agp_decode_page(frame, frame_len, &raw_p)) return false;
        out.flags = raw_p.flags; out.total_len = raw_p.total_len; out.page_offset = raw_p.page_offset;
        out.page_len = raw_p.page_len; out.payload = raw_p.payload;
        return true;
    }
};

struct ObservationRecord {
    uwrosv2_elephant_observation_t raw;
    static inline ObservationRecord sample() {
        ObservationRecord r; uwrosv2_elephant_observation_init(&r.raw); return r;
    }
    static inline bool decode(const uint8_t *data, size_t size, ObservationRecord &out) {
        return uwrosv2_elephant_observation_decode(data, size, &out.raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        return uwrosv2_elephant_observation_encode(&raw, out, capacity);
    }
};

struct DriverEnvelope {
    static inline size_t encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
        return uwrosv2_elephant_driver_encode_command(sequence, payload, payload_len, out, capacity);
    }
    static inline bool decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t &sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
        return uwrosv2_elephant_driver_decode_feedback(frame, frame_len, &sequence_out, payload_out, payload_len_out) != 0;
    }
};

class RobotClient {
    uwrosv2_elephant_client_t inner_;
public:
    inline explicit RobotClient(uint32_t memory_index = 0u, uint64_t capability = 0ULL)
        : inner_(uwrosv2_elephant_client_init(memory_index, capability)) {}
    inline uint32_t version() const { return uwrosv2_elephant_client_version(); }
    inline uint32_t profile() const { return uwrosv2_elephant_client_profile(); }
    inline uint32_t encode_wire(uint32_t type_id, bool big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_elephant_client_encode_wire(&inner_, type_id, big_endian ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t decode_wire(uint32_t type_id, bool rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_elephant_client_decode_wire(&inner_, type_id, rmw_buffer ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_elephant_client_feedback_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_take(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_elephant_client_feedback_take(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_elephant_client_command_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_result(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_elephant_client_command_result(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_elephant_client_encode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t decode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_elephant_client_decode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_elephant_client_feedback_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_take_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_elephant_client_feedback_take_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_elephant_client_command_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_result_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_elephant_client_command_result_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t submit_command_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_elephant_client_submit_command_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t submit_feedback_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_elephant_client_submit_feedback_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_observation_wire(const ObservationRecord &rec, uint32_t type_id, bool big_endian, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        uint8_t raw[3];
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

static const size_t DOMAIN_DOF = UWROSV2_ELEPHANT_DOMAIN_DOF;
static const uint32_t DOMAIN_CONTROL_HZ = UWROSV2_ELEPHANT_DOMAIN_CONTROL_HZ;
static const int32_t MYCOBOT_POWER_OFF = UWROSV2_ELEPHANT_MYCOBOT_POWER_OFF;
static const int32_t MYCOBOT_POWER_ON = UWROSV2_ELEPHANT_MYCOBOT_POWER_ON;
static const int32_t MYCOBOT_SERVO_FOCUS_ALL = UWROSV2_ELEPHANT_MYCOBOT_SERVO_FOCUS_ALL;
static const int32_t MYCOBOT_GRIPPER_OPEN = UWROSV2_ELEPHANT_MYCOBOT_GRIPPER_OPEN;
static const int32_t MYCOBOT_GRIPPER_CLOSE = UWROSV2_ELEPHANT_MYCOBOT_GRIPPER_CLOSE;
static const int32_t MYARM_PUMP_OFF = UWROSV2_ELEPHANT_MYARM_PUMP_OFF;
static const int32_t MYARM_PUMP_ON = UWROSV2_ELEPHANT_MYARM_PUMP_ON;
static const int32_t MYCOBOT_FRESH_MODE_RT = UWROSV2_ELEPHANT_MYCOBOT_FRESH_MODE_RT;

struct MyCobotPowerModeCmd {
    static const int32_t MAGIC = INT32_C(1464994305);
    static const size_t WIRE_BYTES = 24u;
    int32_t power_on_bit;
    int32_t fresh_mode_code;
    int32_t servo_focus_bit;
    int32_t baud_preset_code;
    int32_t rgb_led_code;
    static inline MyCobotPowerModeCmd sample() {
        MyCobotPowerModeCmd v;
        v.power_on_bit = INT32_C(1);
        v.fresh_mode_code = INT32_C(1);
        v.servo_focus_bit = INT32_C(1);
        v.baud_preset_code = INT32_C(2);
        v.rgb_led_code = INT32_C(2);
        return v;
    }
    inline bool validate() const {
        uwrosv2_elephant_my_cobot_power_mode_cmd_t raw;
        raw.power_on_bit = power_on_bit;
        raw.fresh_mode_code = fresh_mode_code;
        raw.servo_focus_bit = servo_focus_bit;
        raw.baud_preset_code = baud_preset_code;
        raw.rgb_led_code = rgb_led_code;
        return uwrosv2_elephant_my_cobot_power_mode_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_elephant_my_cobot_power_mode_cmd_t raw;
        raw.power_on_bit = power_on_bit;
        raw.fresh_mode_code = fresh_mode_code;
        raw.servo_focus_bit = servo_focus_bit;
        raw.baud_preset_code = baud_preset_code;
        raw.rgb_led_code = rgb_led_code;
        return uwrosv2_elephant_my_cobot_power_mode_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, MyCobotPowerModeCmd &out) {
        uwrosv2_elephant_my_cobot_power_mode_cmd_t raw;
        if (!uwrosv2_elephant_my_cobot_power_mode_cmd_decode(data, len, &raw)) return false;
        out.power_on_bit = raw.power_on_bit;
        out.fresh_mode_code = raw.fresh_mode_code;
        out.servo_focus_bit = raw.servo_focus_bit;
        out.baud_preset_code = raw.baud_preset_code;
        out.rgb_led_code = raw.rgb_led_code;
        return true;
    }
};

struct MyCobotAnglesSpeedCmd {
    static const int32_t MAGIC = INT32_C(1464994306);
    static const size_t WIRE_BYTES = 24u;
    int32_t servo_id;
    int32_t coord_mode;
    int32_t angle_mdeg;
    int32_t speed_pct;
    int32_t interp_mode;
    static inline MyCobotAnglesSpeedCmd sample() {
        MyCobotAnglesSpeedCmd v;
        v.servo_id = INT32_C(1);
        v.coord_mode = INT32_C(0);
        v.angle_mdeg = INT32_C(30000);
        v.speed_pct = INT32_C(50);
        v.interp_mode = INT32_C(0);
        return v;
    }
    inline bool validate() const {
        uwrosv2_elephant_my_cobot_angles_speed_cmd_t raw;
        raw.servo_id = servo_id;
        raw.coord_mode = coord_mode;
        raw.angle_mdeg = angle_mdeg;
        raw.speed_pct = speed_pct;
        raw.interp_mode = interp_mode;
        return uwrosv2_elephant_my_cobot_angles_speed_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_elephant_my_cobot_angles_speed_cmd_t raw;
        raw.servo_id = servo_id;
        raw.coord_mode = coord_mode;
        raw.angle_mdeg = angle_mdeg;
        raw.speed_pct = speed_pct;
        raw.interp_mode = interp_mode;
        return uwrosv2_elephant_my_cobot_angles_speed_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, MyCobotAnglesSpeedCmd &out) {
        uwrosv2_elephant_my_cobot_angles_speed_cmd_t raw;
        if (!uwrosv2_elephant_my_cobot_angles_speed_cmd_decode(data, len, &raw)) return false;
        out.servo_id = raw.servo_id;
        out.coord_mode = raw.coord_mode;
        out.angle_mdeg = raw.angle_mdeg;
        out.speed_pct = raw.speed_pct;
        out.interp_mode = raw.interp_mode;
        return true;
    }
};

struct MyCobotGripperIoCmd {
    static const int32_t MAGIC = INT32_C(1464994307);
    static const size_t WIRE_BYTES = 24u;
    int32_t gripper_state_code;
    int32_t gripper_value_u8;
    int32_t gripper_speed_pct;
    int32_t pump_enable_bit;
    int32_t pin_io_mask;
    static inline MyCobotGripperIoCmd sample() {
        MyCobotGripperIoCmd v;
        v.gripper_state_code = INT32_C(1);
        v.gripper_value_u8 = INT32_C(45);
        v.gripper_speed_pct = INT32_C(60);
        v.pump_enable_bit = INT32_C(1);
        v.pin_io_mask = INT32_C(3);
        return v;
    }
    inline bool validate() const {
        uwrosv2_elephant_my_cobot_gripper_io_cmd_t raw;
        raw.gripper_state_code = gripper_state_code;
        raw.gripper_value_u8 = gripper_value_u8;
        raw.gripper_speed_pct = gripper_speed_pct;
        raw.pump_enable_bit = pump_enable_bit;
        raw.pin_io_mask = pin_io_mask;
        return uwrosv2_elephant_my_cobot_gripper_io_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_elephant_my_cobot_gripper_io_cmd_t raw;
        raw.gripper_state_code = gripper_state_code;
        raw.gripper_value_u8 = gripper_value_u8;
        raw.gripper_speed_pct = gripper_speed_pct;
        raw.pump_enable_bit = pump_enable_bit;
        raw.pin_io_mask = pin_io_mask;
        return uwrosv2_elephant_my_cobot_gripper_io_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, MyCobotGripperIoCmd &out) {
        uwrosv2_elephant_my_cobot_gripper_io_cmd_t raw;
        if (!uwrosv2_elephant_my_cobot_gripper_io_cmd_decode(data, len, &raw)) return false;
        out.gripper_state_code = raw.gripper_state_code;
        out.gripper_value_u8 = raw.gripper_value_u8;
        out.gripper_speed_pct = raw.gripper_speed_pct;
        out.pump_enable_bit = raw.pump_enable_bit;
        out.pin_io_mask = raw.pin_io_mask;
        return true;
    }
};

struct MyCobotStatusTelemetry {
    static const int32_t MAGIC = INT32_C(1464994308);
    static const size_t WIRE_BYTES = 24u;
    int32_t power_status_bit;
    int32_t pump_active_bit;
    int32_t meas_angle_mdeg;
    int32_t servo_temp_mc;
    int32_t error_flag_word;
    static inline MyCobotStatusTelemetry sample() {
        MyCobotStatusTelemetry v;
        v.power_status_bit = INT32_C(1);
        v.pump_active_bit = INT32_C(1);
        v.meas_angle_mdeg = INT32_C(29950);
        v.servo_temp_mc = INT32_C(36500);
        v.error_flag_word = INT32_C(0);
        return v;
    }
    inline bool validate() const {
        uwrosv2_elephant_my_cobot_status_telemetry_t raw;
        raw.power_status_bit = power_status_bit;
        raw.pump_active_bit = pump_active_bit;
        raw.meas_angle_mdeg = meas_angle_mdeg;
        raw.servo_temp_mc = servo_temp_mc;
        raw.error_flag_word = error_flag_word;
        return uwrosv2_elephant_my_cobot_status_telemetry_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_elephant_my_cobot_status_telemetry_t raw;
        raw.power_status_bit = power_status_bit;
        raw.pump_active_bit = pump_active_bit;
        raw.meas_angle_mdeg = meas_angle_mdeg;
        raw.servo_temp_mc = servo_temp_mc;
        raw.error_flag_word = error_flag_word;
        return uwrosv2_elephant_my_cobot_status_telemetry_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, MyCobotStatusTelemetry &out) {
        uwrosv2_elephant_my_cobot_status_telemetry_t raw;
        if (!uwrosv2_elephant_my_cobot_status_telemetry_decode(data, len, &raw)) return false;
        out.power_status_bit = raw.power_status_bit;
        out.pump_active_bit = raw.pump_active_bit;
        out.meas_angle_mdeg = raw.meas_angle_mdeg;
        out.servo_temp_mc = raw.servo_temp_mc;
        out.error_flag_word = raw.error_flag_word;
        return true;
    }
};

class MyCobotPowerServoClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit MyCobotPowerServoClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t power_on_and_enable_fresh_mode(const MyCobotPowerModeCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class MyCobotJointAnglesClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit MyCobotJointAnglesClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t send_joint_angles(const MyCobotAnglesSpeedCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class MyCobotGripperPumpClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit MyCobotGripperPumpClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t control_gripper_and_pump(const MyCobotGripperIoCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class MyCobotStatusTelemetryClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit MyCobotStatusTelemetryClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t decode_pump_and_servo_state(const MyCobotStatusTelemetry &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_feedback_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

static const size_t MUJOCO_SUBMIT_BYTES = UWROSV2_ELEPHANT_MUJOCO_SUBMIT_BYTES;
static const size_t MUJOCO_RESULT_BYTES = UWROSV2_ELEPHANT_MUJOCO_RESULT_BYTES;
static const uint32_t MUJOCO_STATUS_OUT_OF_RANGE = UWROSV2_ELEPHANT_MUJOCO_STATUS_OUT_OF_RANGE;
static const size_t MUJOCO_NQ = UWROSV2_ELEPHANT_MUJOCO_NQ;
static const size_t MUJOCO_NV = UWROSV2_ELEPHANT_MUJOCO_NV;
static const size_t MUJOCO_NU = UWROSV2_ELEPHANT_MUJOCO_NU;
static const size_t MUJOCO_DIRECT_STEPS = UWROSV2_ELEPHANT_MUJOCO_DIRECT_STEPS;
static inline bool has_native_method(const char *name) { return uwrosv2_elephant_has_native_method(name) != 0; }
static inline bool has_native_group(const char *name) { return uwrosv2_elephant_has_native_group(name) != 0; }
static inline bool mujoco_admit_target_mrad(int32_t angle_mrad) { return uwrosv2_elephant_mujoco_admit_target_mrad(angle_mrad) != 0; }
static inline int32_t mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    return uwrosv2_elephant_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s);
}
static inline size_t mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
    return uwrosv2_elephant_mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out, cap);
}
static inline bool mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t &status_out, uint64_t &body_len_out, uint64_t &seq_out) {
    return uwrosv2_elephant_mujoco_decode_driver_result(frame, len, &status_out, &body_len_out, &seq_out) != 0;
}

}}
