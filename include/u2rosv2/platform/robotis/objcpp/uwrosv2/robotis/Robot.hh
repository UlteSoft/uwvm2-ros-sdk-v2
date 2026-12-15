#ifndef UWROSV2_OBJCPP_ROBOTIS_ROBOT_HH
#define UWROSV2_OBJCPP_ROBOTIS_ROBOT_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/robotis/robot.hpp>
#include <uwrosv2/robotis/Observation.hh>

@interface UWRRobotRobotisCpp : UWRObject
+ (uint32_t)defaultVersion;
+ (uint32_t)defaultProfileId;
+ (uint32_t)hostVersion;
+ (uint32_t)hostProfile;
+ (size_t)wireTypeCount;
+ (size_t)officialRecordCount;
+ (size_t)routeCount;
+ (size_t)feedbackRouteCount;
+ (size_t)commandRouteCount;
+ (int)hasOfficialRecord:(const char *)name;
+ (int)hasRoute:(const char *)endpoint;
+ (const char *)routeRole:(const char *)endpoint;
+ (uint64_t)agpPageCount:(uint64_t)totalLen pageCap:(uint32_t)pageCap;
+ (int)verifyAgpPaging;
+ (int)verifyAll;
@end

@implementation UWRRobotRobotisCpp
+ (uint32_t)defaultVersion { return uwrosv2::robotis::DEFAULT_VERSION; }
+ (uint32_t)defaultProfileId { return uwrosv2::robotis::DEFAULT_PROFILE_ID; }
+ (uint32_t)hostVersion { uwrosv2::robotis::RobotClient c; return c.version(); }
+ (uint32_t)hostProfile { uwrosv2::robotis::RobotClient c; return c.profile(); }
+ (size_t)wireTypeCount { return uwrosv2::robotis::WIRE_TYPE_COUNT; }
+ (size_t)officialRecordCount { return uwrosv2::robotis::OFFICIAL_RECORD_COUNT; }
+ (size_t)routeCount { return uwrosv2::robotis::ROUTE_COUNT; }
+ (size_t)feedbackRouteCount { return uwrosv2::robotis::FEEDBACK_ROUTE_COUNT; }
+ (size_t)commandRouteCount { return uwrosv2::robotis::COMMAND_ROUTE_COUNT; }
+ (int)hasOfficialRecord:(const char *)name { return uwrosv2::robotis::has_official_record(name) ? 1 : 0; }
+ (int)hasRoute:(const char *)endpoint { return uwrosv2::robotis::has_route(endpoint) ? 1 : 0; }
+ (const char *)routeRole:(const char *)endpoint { return uwrosv2::robotis::route_role(endpoint); }
+ (uint64_t)agpPageCount:(uint64_t)totalLen pageCap:(uint32_t)pageCap { return uwrosv2::robotis::agp_page_count(totalLen, pageCap); }
+ (int)verifyAgpPaging {
    const uint8_t payload[4] = {0xaaU, 0xbbU, 0xccU, 0xddU}; uint8_t frame[28];
    if (uwrosv2::robotis::AgpPage::encode(1u, UINT64_C(4), 0u, payload, 4u, frame, sizeof frame) != 28u) return 0;
    uwrosv2::robotis::AgpPage dec;
    if (!uwrosv2::robotis::AgpPage::decode(frame, sizeof frame, dec) || dec.flags != 1u || dec.total_len != UINT64_C(4) || memcmp(dec.payload, payload, 4u) != 0) return 0;
    frame[0] = 0x42u;
    if (uwrosv2::robotis::AgpPage::decode(frame, sizeof frame, dec)) return 0;
    return 1;
}
+ (int)verifyAll {
    static const uint8_t sample[] = {
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x05, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x03, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x97, 0xff, 0xff, 0xff, 0x2c, 0x01, 0x00, 0x00, 0x00, 0x00, 0x44,
        0x41
    };
    uwrosv2::robotis::RobotClient client;
    uwrosv2::robotis::ObservationRecord obs;
    if (!client.decode_observation(sample, sizeof sample, obs)) return 0;
    uint8_t encoded[sizeof sample];
    if (client.encode_observation(obs, encoded, sizeof encoded) != sizeof sample) return 0;
    if (memcmp(encoded, sample, sizeof sample) != 0) return 0;
    const uint8_t payload[4] = {1u, 2u, 3u, 4u}; uint8_t env[12];
    size_t elen = uwrosv2::robotis::DriverEnvelope::encode_command(UINT64_C(7), payload, 4u, env, sizeof env);
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2::robotis::DriverEnvelope::decode_feedback(env, elen, seq, &back, &blen)) return 0;
    if (seq != UINT64_C(7) || blen != 4u || memcmp(back, payload, 4u) != 0) return 0;
    static const uint8_t guest[] = {
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x04, 0x00, 0x00, 0x00, 0x62, 0x61, 0x73, 0x65, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    };
    static const uint8_t wire[] = {
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x04, 0x00, 0x00, 0x00, 0x62, 0x61, 0x73, 0x65, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    };
    uint8_t gbuf[sizeof guest + 64u]; uint8_t wbuf[sizeof wire + 64u];
    uint64_t gw = 0u; uint64_t ww = 0u;
    if (client.decode_wire(UINT32_C(1), false, wire, sizeof wire, gbuf, sizeof gbuf, &gw) != 0u) return 0;
    if (gw != sizeof guest || memcmp(gbuf, guest, sizeof guest) != 0) return 0;
    if (client.encode_wire(UINT32_C(1), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) return 0;
    if (ww != sizeof wire || memcmp(wbuf, wire, sizeof wire) != 0) return 0;
    uint64_t rw = 0u; uint8_t rb[8] = {0};
    if (client.feedback_submit(guest, sizeof guest, rb, sizeof rb, &rw) == 0u) return 0;
    return 1;
}
@end

@interface UWRDynamixelTorqueModeClientCpp : UWRObject
+ (uint32_t)setOperatingModeAndTorqueDefault:(uint64_t)capability;
+ (uint32_t)setOperatingModeAndTorque:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRDynamixelSyncWriteClientCpp : UWRObject
+ (uint32_t)groupSyncWriteGoalPositionsDefault:(uint64_t)capability;
+ (uint32_t)groupSyncWriteGoalPositions:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRDynamixelControlTableClientCpp : UWRObject
+ (uint32_t)writeControlTableRegisterDefault:(uint64_t)capability;
+ (uint32_t)writeControlTableRegister:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRDynamixelBusTelemetryClientCpp : UWRObject
+ (uint32_t)decodeTurtleBot3SensorStateDefault:(uint64_t)capability;
+ (uint32_t)decodeTurtleBot3SensorState:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRMujocoRobotisCpp : UWRObject
+ (int)hasNativeMethod:(const char *)name;
+ (int)hasNativeGroup:(const char *)name;
+ (size_t)submitBytes;
+ (int)admitTargetMrad:(int32_t)angleMrad;
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS;
+ (int)verifyProtocol;
@end

@implementation UWRDynamixelTorqueModeClientCpp
+ (uint32_t)setOperatingModeAndTorqueDefault:(uint64_t)capability {
    uwrosv2::robotis::RobotClient c(0u, capability);
    uwrosv2::robotis::DynamixelTorqueModeClient sub(c);
    uwrosv2::robotis::DynamixelOperatingModeCmd cmd = uwrosv2::robotis::DynamixelOperatingModeCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.set_operating_mode_and_torque(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)setOperatingModeAndTorque:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::robotis::RobotClient c(0u, capability);
    uwrosv2::robotis::DynamixelOperatingModeCmd cmd = uwrosv2::robotis::DynamixelOperatingModeCmd::sample();
    cmd.dxl_motor_id = f5[0];
    cmd.operating_mode = f5[1];
    cmd.torque_enable_bit = f5[2];
    cmd.protocol_ver = f5[3];
    cmd.baudrate_code = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::robotis::DynamixelOperatingModeCmd s = uwrosv2::robotis::DynamixelOperatingModeCmd::sample();
    uwrosv2::robotis::DynamixelOperatingModeCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::robotis::DynamixelOperatingModeCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::robotis::DynamixelOperatingModeCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRDynamixelSyncWriteClientCpp
+ (uint32_t)groupSyncWriteGoalPositionsDefault:(uint64_t)capability {
    uwrosv2::robotis::RobotClient c(0u, capability);
    uwrosv2::robotis::DynamixelSyncWriteClient sub(c);
    uwrosv2::robotis::DynamixelSyncGoalCmd cmd = uwrosv2::robotis::DynamixelSyncGoalCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.group_sync_write_goal_positions(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)groupSyncWriteGoalPositions:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::robotis::RobotClient c(0u, capability);
    uwrosv2::robotis::DynamixelSyncGoalCmd cmd = uwrosv2::robotis::DynamixelSyncGoalCmd::sample();
    cmd.servo_count = f5[0];
    cmd.target_motor_id = f5[1];
    cmd.goal_tick_pos = f5[2];
    cmd.profile_vel_ticks = f5[3];
    cmd.goal_current_ma = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::robotis::DynamixelSyncGoalCmd s = uwrosv2::robotis::DynamixelSyncGoalCmd::sample();
    uwrosv2::robotis::DynamixelSyncGoalCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::robotis::DynamixelSyncGoalCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::robotis::DynamixelSyncGoalCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRDynamixelControlTableClientCpp
+ (uint32_t)writeControlTableRegisterDefault:(uint64_t)capability {
    uwrosv2::robotis::RobotClient c(0u, capability);
    uwrosv2::robotis::DynamixelControlTableClient sub(c);
    uwrosv2::robotis::DynamixelRegisterIoCmd cmd = uwrosv2::robotis::DynamixelRegisterIoCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.write_control_table_register(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)writeControlTableRegister:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::robotis::RobotClient c(0u, capability);
    uwrosv2::robotis::DynamixelRegisterIoCmd cmd = uwrosv2::robotis::DynamixelRegisterIoCmd::sample();
    cmd.reg_addr = f5[0];
    cmd.reg_width_bytes = f5[1];
    cmd.reg_val = f5[2];
    cmd.tb3_sound_id = f5[3];
    cmd.led_status_bit = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::robotis::DynamixelRegisterIoCmd s = uwrosv2::robotis::DynamixelRegisterIoCmd::sample();
    uwrosv2::robotis::DynamixelRegisterIoCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::robotis::DynamixelRegisterIoCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::robotis::DynamixelRegisterIoCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRDynamixelBusTelemetryClientCpp
+ (uint32_t)decodeTurtleBot3SensorStateDefault:(uint64_t)capability {
    uwrosv2::robotis::RobotClient c(0u, capability);
    uwrosv2::robotis::DynamixelBusTelemetryClient sub(c);
    uwrosv2::robotis::DynamixelBusTelemetry cmd = uwrosv2::robotis::DynamixelBusTelemetry::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.decode_turtle_bot3_sensor_state(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)decodeTurtleBot3SensorState:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::robotis::RobotClient c(0u, capability);
    uwrosv2::robotis::DynamixelBusTelemetry cmd = uwrosv2::robotis::DynamixelBusTelemetry::sample();
    cmd.bumper_state_mask = f5[0];
    cmd.batt_voltage_mv = f5[1];
    cmd.left_enc_ticks = f5[2];
    cmd.right_enc_ticks = f5[3];
    cmd.hw_err_status = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_feedback_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::robotis::DynamixelBusTelemetry s = uwrosv2::robotis::DynamixelBusTelemetry::sample();
    uwrosv2::robotis::DynamixelBusTelemetry d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::robotis::DynamixelBusTelemetry::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::robotis::DynamixelBusTelemetry::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRMujocoRobotisCpp
+ (int)hasNativeMethod:(const char *)name { return uwrosv2::robotis::has_native_method(name) ? 1 : 0; }
+ (int)hasNativeGroup:(const char *)name { return uwrosv2::robotis::has_native_group(name) ? 1 : 0; }
+ (size_t)submitBytes { return uwrosv2::robotis::MUJOCO_SUBMIT_BYTES; }
+ (int)admitTargetMrad:(int32_t)angleMrad { return uwrosv2::robotis::mujoco_admit_target_mrad(angleMrad) ? 1 : 0; }
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS {
    return uwrosv2::robotis::mujoco_compute_pd_milli(targetMrad, qposMrad, qvelMradS);
}
+ (int)verifyProtocol {
    if (![self hasNativeMethod:"PortHandler::openPort"] || [self hasNativeMethod:"__wros_nonexistent__"]) return 0;
    if (![self admitTargetMrad:500] || [self admitTargetMrad:2000] || [self computePdMilli:500 qposMrad:100 qvelMradS:200] != 780) return 0;
    uint8_t buf[288]; uint64_t st = 1u, bl = 0u, sq = 0u;
    if (uwrosv2::robotis::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, buf, 288u) != 288u) return 0;
    if (buf[262] != 0xe0u || buf[263] != 0x3fu) return 0;
    uint8_t r40[40] = {0}; r40[8] = 16u; r40[16] = 7u;
    if (!uwrosv2::robotis::mujoco_decode_driver_result(r40, 40u, st, bl, sq)) return 0;
    return (st == 0u && bl == 16u && sq == 7u) ? 1 : 0;
}
@end
#endif
