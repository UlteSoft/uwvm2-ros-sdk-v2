/* C++98+ robotis interface, ObservationRecord, DriverEnvelope, and RobotClient. */
#pragma once
#include <uwrosv2/robotis/robot.h>
#include <uwrosv2/robotis/observation.hpp>

namespace uwrosv2 { namespace robotis {

using ::u2ros_robotis_version;
using ::u2ros_robotis_profile;
using ::u2ros_robotis_encode;
using ::u2ros_robotis_decode;
using ::u2ros_robotis_feedback_submit;
using ::u2ros_robotis_feedback_take;
using ::u2ros_robotis_command_submit;
using ::u2ros_robotis_command_result;

static const uint32_t DEFAULT_VERSION = UWROSV2_ROBOTIS_DEFAULT_VERSION;
static const uint32_t DEFAULT_PROFILE_ID = UWROSV2_ROBOTIS_DEFAULT_PROFILE_ID;
static const uint64_t BIG_ENDIAN_CDR_FLAG = UWROSV2_ROBOTIS_BIG_ENDIAN_CDR;
static const uint64_t RMW_BUFFER_FLAG = UWROSV2_ROBOTIS_RMW_BUFFER;
static const size_t WIRE_TYPE_COUNT = UWROSV2_ROBOTIS_WIRE_TYPE_COUNT;
static const size_t PROFILE_COUNT = UWROSV2_ROBOTIS_PROFILE_COUNT;
static const size_t OFFICIAL_RECORD_COUNT = UWROSV2_ROBOTIS_OFFICIAL_RECORD_COUNT;
static const size_t OFFICIAL_CONSTANT_COUNT = UWROSV2_ROBOTIS_OFFICIAL_CONSTANT_COUNT;
static const size_t ROUTE_COUNT = UWROSV2_ROBOTIS_ROUTE_COUNT;
static const size_t ROUTE_SAMPLE_COUNT = UWROSV2_ROBOTIS_ROUTE_SAMPLE_COUNT;
static const size_t FEEDBACK_ROUTE_COUNT = UWROSV2_ROBOTIS_FEEDBACK_ROUTE_COUNT;
static const size_t COMMAND_ROUTE_COUNT = UWROSV2_ROBOTIS_COMMAND_ROUTE_COUNT;
static const size_t RT_OP_COUNT = UWROSV2_ROBOTIS_RT_OP_COUNT;
static const size_t NATIVE_METHOD_COUNT = UWROSV2_ROBOTIS_NATIVE_METHOD_COUNT;

static inline bool has_official_record(const char *name) { return uwrosv2_robotis_has_official_record(name) != 0; }
static inline bool has_route(const char *endpoint) { return uwrosv2_robotis_has_route(endpoint) != 0; }
static inline const char *route_role(const char *endpoint) { return uwrosv2_robotis_route_role(endpoint); }
static inline uint64_t agp_page_count(uint64_t total_len, uint32_t page_cap) { return uwrosv2_robotis_agp_page_count(total_len, page_cap); }
static inline const char *rt_op_name(uint32_t type_id) { return uwrosv2_robotis_rt_op_name(type_id); }

struct AgpPage {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
    static inline size_t encode(uint32_t flags, uint64_t total_len, uint32_t page_offset, const uint8_t *payload, uint32_t page_len, uint8_t *out, size_t capacity) {
        return uwrosv2_robotis_agp_encode_page(flags, total_len, page_offset, payload, page_len, out, capacity);
    }
    static inline bool decode(const uint8_t *frame, size_t frame_len, AgpPage &out) {
        uwrosv2_robotis_agp_page_t raw_p;
        if (!uwrosv2_robotis_agp_decode_page(frame, frame_len, &raw_p)) return false;
        out.flags = raw_p.flags; out.total_len = raw_p.total_len; out.page_offset = raw_p.page_offset;
        out.page_len = raw_p.page_len; out.payload = raw_p.payload;
        return true;
    }
};

struct ObservationRecord {
    uwrosv2_robotis_observation_t raw;
    static inline ObservationRecord sample() {
        ObservationRecord r; uwrosv2_robotis_observation_init(&r.raw); return r;
    }
    static inline bool decode(const uint8_t *data, size_t size, ObservationRecord &out) {
        return uwrosv2_robotis_observation_decode(data, size, &out.raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        return uwrosv2_robotis_observation_encode(&raw, out, capacity);
    }
};

struct DriverEnvelope {
    static inline size_t encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
        return uwrosv2_robotis_driver_encode_command(sequence, payload, payload_len, out, capacity);
    }
    static inline bool decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t &sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
        return uwrosv2_robotis_driver_decode_feedback(frame, frame_len, &sequence_out, payload_out, payload_len_out) != 0;
    }
};

class RobotClient {
    uwrosv2_robotis_client_t inner_;
public:
    inline explicit RobotClient(uint32_t memory_index = 0u, uint64_t capability = 0ULL)
        : inner_(uwrosv2_robotis_client_init(memory_index, capability)) {}
    inline uint32_t version() const { return uwrosv2_robotis_client_version(); }
    inline uint32_t profile() const { return uwrosv2_robotis_client_profile(); }
    inline uint32_t encode_wire(uint32_t type_id, bool big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_robotis_client_encode_wire(&inner_, type_id, big_endian ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t decode_wire(uint32_t type_id, bool rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_robotis_client_decode_wire(&inner_, type_id, rmw_buffer ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_robotis_client_feedback_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_take(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_robotis_client_feedback_take(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_robotis_client_command_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_result(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_robotis_client_command_result(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_robotis_client_encode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t decode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_robotis_client_decode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_robotis_client_feedback_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_take_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_robotis_client_feedback_take_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_robotis_client_command_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_result_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_robotis_client_command_result_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t submit_command_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_robotis_client_submit_command_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t submit_feedback_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_robotis_client_submit_feedback_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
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

static const size_t DOMAIN_DOF = UWROSV2_ROBOTIS_DOMAIN_DOF;
static const uint32_t DOMAIN_CONTROL_HZ = UWROSV2_ROBOTIS_DOMAIN_CONTROL_HZ;
static const int32_t DXL_TORQUE_DISABLE = UWROSV2_ROBOTIS_DXL_TORQUE_DISABLE;
static const int32_t DXL_TORQUE_ENABLE = UWROSV2_ROBOTIS_DXL_TORQUE_ENABLE;
static const int32_t DXL_MODE_CURRENT = UWROSV2_ROBOTIS_DXL_MODE_CURRENT;
static const int32_t DXL_MODE_VELOCITY = UWROSV2_ROBOTIS_DXL_MODE_VELOCITY;
static const int32_t DXL_MODE_POSITION = UWROSV2_ROBOTIS_DXL_MODE_POSITION;
static const int32_t DXL_MODE_EXT_POSITION = UWROSV2_ROBOTIS_DXL_MODE_EXT_POSITION;
static const int32_t TB3_BUMPER_NONE = UWROSV2_ROBOTIS_TB3_BUMPER_NONE;
static const int32_t DXL_COMM_SUCCESS = UWROSV2_ROBOTIS_DXL_COMM_SUCCESS;

struct DynamixelOperatingModeCmd {
    static const int32_t MAGIC = INT32_C(1464998401);
    static const size_t WIRE_BYTES = 24u;
    int32_t dxl_motor_id;
    int32_t operating_mode;
    int32_t torque_enable_bit;
    int32_t protocol_ver;
    int32_t baudrate_code;
    static inline DynamixelOperatingModeCmd sample() {
        DynamixelOperatingModeCmd v;
        v.dxl_motor_id = INT32_C(1);
        v.operating_mode = INT32_C(3);
        v.torque_enable_bit = INT32_C(1);
        v.protocol_ver = INT32_C(2);
        v.baudrate_code = INT32_C(3);
        return v;
    }
    inline bool validate() const {
        uwrosv2_robotis_dynamixel_operating_mode_cmd_t raw;
        raw.dxl_motor_id = dxl_motor_id;
        raw.operating_mode = operating_mode;
        raw.torque_enable_bit = torque_enable_bit;
        raw.protocol_ver = protocol_ver;
        raw.baudrate_code = baudrate_code;
        return uwrosv2_robotis_dynamixel_operating_mode_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_robotis_dynamixel_operating_mode_cmd_t raw;
        raw.dxl_motor_id = dxl_motor_id;
        raw.operating_mode = operating_mode;
        raw.torque_enable_bit = torque_enable_bit;
        raw.protocol_ver = protocol_ver;
        raw.baudrate_code = baudrate_code;
        return uwrosv2_robotis_dynamixel_operating_mode_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, DynamixelOperatingModeCmd &out) {
        uwrosv2_robotis_dynamixel_operating_mode_cmd_t raw;
        if (!uwrosv2_robotis_dynamixel_operating_mode_cmd_decode(data, len, &raw)) return false;
        out.dxl_motor_id = raw.dxl_motor_id;
        out.operating_mode = raw.operating_mode;
        out.torque_enable_bit = raw.torque_enable_bit;
        out.protocol_ver = raw.protocol_ver;
        out.baudrate_code = raw.baudrate_code;
        return true;
    }
};

struct DynamixelSyncGoalCmd {
    static const int32_t MAGIC = INT32_C(1464998402);
    static const size_t WIRE_BYTES = 24u;
    int32_t servo_count;
    int32_t target_motor_id;
    int32_t goal_tick_pos;
    int32_t profile_vel_ticks;
    int32_t goal_current_ma;
    static inline DynamixelSyncGoalCmd sample() {
        DynamixelSyncGoalCmd v;
        v.servo_count = INT32_C(4);
        v.target_motor_id = INT32_C(2);
        v.goal_tick_pos = INT32_C(2048);
        v.profile_vel_ticks = INT32_C(150);
        v.goal_current_ma = INT32_C(600);
        return v;
    }
    inline bool validate() const {
        uwrosv2_robotis_dynamixel_sync_goal_cmd_t raw;
        raw.servo_count = servo_count;
        raw.target_motor_id = target_motor_id;
        raw.goal_tick_pos = goal_tick_pos;
        raw.profile_vel_ticks = profile_vel_ticks;
        raw.goal_current_ma = goal_current_ma;
        return uwrosv2_robotis_dynamixel_sync_goal_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_robotis_dynamixel_sync_goal_cmd_t raw;
        raw.servo_count = servo_count;
        raw.target_motor_id = target_motor_id;
        raw.goal_tick_pos = goal_tick_pos;
        raw.profile_vel_ticks = profile_vel_ticks;
        raw.goal_current_ma = goal_current_ma;
        return uwrosv2_robotis_dynamixel_sync_goal_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, DynamixelSyncGoalCmd &out) {
        uwrosv2_robotis_dynamixel_sync_goal_cmd_t raw;
        if (!uwrosv2_robotis_dynamixel_sync_goal_cmd_decode(data, len, &raw)) return false;
        out.servo_count = raw.servo_count;
        out.target_motor_id = raw.target_motor_id;
        out.goal_tick_pos = raw.goal_tick_pos;
        out.profile_vel_ticks = raw.profile_vel_ticks;
        out.goal_current_ma = raw.goal_current_ma;
        return true;
    }
};

struct DynamixelRegisterIoCmd {
    static const int32_t MAGIC = INT32_C(1464998403);
    static const size_t WIRE_BYTES = 24u;
    int32_t reg_addr;
    int32_t reg_width_bytes;
    int32_t reg_val;
    int32_t tb3_sound_id;
    int32_t led_status_bit;
    static inline DynamixelRegisterIoCmd sample() {
        DynamixelRegisterIoCmd v;
        v.reg_addr = INT32_C(116);
        v.reg_width_bytes = INT32_C(4);
        v.reg_val = INT32_C(2048);
        v.tb3_sound_id = INT32_C(1);
        v.led_status_bit = INT32_C(1);
        return v;
    }
    inline bool validate() const {
        uwrosv2_robotis_dynamixel_register_io_cmd_t raw;
        raw.reg_addr = reg_addr;
        raw.reg_width_bytes = reg_width_bytes;
        raw.reg_val = reg_val;
        raw.tb3_sound_id = tb3_sound_id;
        raw.led_status_bit = led_status_bit;
        return uwrosv2_robotis_dynamixel_register_io_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_robotis_dynamixel_register_io_cmd_t raw;
        raw.reg_addr = reg_addr;
        raw.reg_width_bytes = reg_width_bytes;
        raw.reg_val = reg_val;
        raw.tb3_sound_id = tb3_sound_id;
        raw.led_status_bit = led_status_bit;
        return uwrosv2_robotis_dynamixel_register_io_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, DynamixelRegisterIoCmd &out) {
        uwrosv2_robotis_dynamixel_register_io_cmd_t raw;
        if (!uwrosv2_robotis_dynamixel_register_io_cmd_decode(data, len, &raw)) return false;
        out.reg_addr = raw.reg_addr;
        out.reg_width_bytes = raw.reg_width_bytes;
        out.reg_val = raw.reg_val;
        out.tb3_sound_id = raw.tb3_sound_id;
        out.led_status_bit = raw.led_status_bit;
        return true;
    }
};

struct DynamixelBusTelemetry {
    static const int32_t MAGIC = INT32_C(1464998404);
    static const size_t WIRE_BYTES = 24u;
    int32_t bumper_state_mask;
    int32_t batt_voltage_mv;
    int32_t left_enc_ticks;
    int32_t right_enc_ticks;
    int32_t hw_err_status;
    static inline DynamixelBusTelemetry sample() {
        DynamixelBusTelemetry v;
        v.bumper_state_mask = INT32_C(0);
        v.batt_voltage_mv = INT32_C(11800);
        v.left_enc_ticks = INT32_C(4096);
        v.right_enc_ticks = INT32_C(4100);
        v.hw_err_status = INT32_C(0);
        return v;
    }
    inline bool validate() const {
        uwrosv2_robotis_dynamixel_bus_telemetry_t raw;
        raw.bumper_state_mask = bumper_state_mask;
        raw.batt_voltage_mv = batt_voltage_mv;
        raw.left_enc_ticks = left_enc_ticks;
        raw.right_enc_ticks = right_enc_ticks;
        raw.hw_err_status = hw_err_status;
        return uwrosv2_robotis_dynamixel_bus_telemetry_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_robotis_dynamixel_bus_telemetry_t raw;
        raw.bumper_state_mask = bumper_state_mask;
        raw.batt_voltage_mv = batt_voltage_mv;
        raw.left_enc_ticks = left_enc_ticks;
        raw.right_enc_ticks = right_enc_ticks;
        raw.hw_err_status = hw_err_status;
        return uwrosv2_robotis_dynamixel_bus_telemetry_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, DynamixelBusTelemetry &out) {
        uwrosv2_robotis_dynamixel_bus_telemetry_t raw;
        if (!uwrosv2_robotis_dynamixel_bus_telemetry_decode(data, len, &raw)) return false;
        out.bumper_state_mask = raw.bumper_state_mask;
        out.batt_voltage_mv = raw.batt_voltage_mv;
        out.left_enc_ticks = raw.left_enc_ticks;
        out.right_enc_ticks = raw.right_enc_ticks;
        out.hw_err_status = raw.hw_err_status;
        return true;
    }
};

class DynamixelTorqueModeClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit DynamixelTorqueModeClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t set_operating_mode_and_torque(const DynamixelOperatingModeCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class DynamixelSyncWriteClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit DynamixelSyncWriteClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t group_sync_write_goal_positions(const DynamixelSyncGoalCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class DynamixelControlTableClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit DynamixelControlTableClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t write_control_table_register(const DynamixelRegisterIoCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class DynamixelBusTelemetryClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit DynamixelBusTelemetryClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t decode_turtle_bot3_sensor_state(const DynamixelBusTelemetry &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_feedback_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

static const size_t MUJOCO_SUBMIT_BYTES = UWROSV2_ROBOTIS_MUJOCO_SUBMIT_BYTES;
static const size_t MUJOCO_RESULT_BYTES = UWROSV2_ROBOTIS_MUJOCO_RESULT_BYTES;
static const uint32_t MUJOCO_STATUS_OUT_OF_RANGE = UWROSV2_ROBOTIS_MUJOCO_STATUS_OUT_OF_RANGE;
static const size_t MUJOCO_NQ = UWROSV2_ROBOTIS_MUJOCO_NQ;
static const size_t MUJOCO_NV = UWROSV2_ROBOTIS_MUJOCO_NV;
static const size_t MUJOCO_NU = UWROSV2_ROBOTIS_MUJOCO_NU;
static const size_t MUJOCO_DIRECT_STEPS = UWROSV2_ROBOTIS_MUJOCO_DIRECT_STEPS;
static inline bool has_native_method(const char *name) { return uwrosv2_robotis_has_native_method(name) != 0; }
static inline bool has_native_group(const char *name) { return uwrosv2_robotis_has_native_group(name) != 0; }
static inline bool mujoco_admit_target_mrad(int32_t angle_mrad) { return uwrosv2_robotis_mujoco_admit_target_mrad(angle_mrad) != 0; }
static inline int32_t mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    return uwrosv2_robotis_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s);
}
static inline size_t mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
    return uwrosv2_robotis_mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out, cap);
}
static inline bool mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t &status_out, uint64_t &body_len_out, uint64_t &seq_out) {
    return uwrosv2_robotis_mujoco_decode_driver_result(frame, len, &status_out, &body_len_out, &seq_out) != 0;
}

}}
