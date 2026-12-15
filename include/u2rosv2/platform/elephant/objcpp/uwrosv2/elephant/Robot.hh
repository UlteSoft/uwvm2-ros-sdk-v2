#ifndef UWROSV2_OBJCPP_ELEPHANT_ROBOT_HH
#define UWROSV2_OBJCPP_ELEPHANT_ROBOT_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/elephant/robot.hpp>
#include <uwrosv2/elephant/Observation.hh>

@interface UWRRobotElephantCpp : UWRObject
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

@implementation UWRRobotElephantCpp
+ (uint32_t)defaultVersion { return uwrosv2::elephant::DEFAULT_VERSION; }
+ (uint32_t)defaultProfileId { return uwrosv2::elephant::DEFAULT_PROFILE_ID; }
+ (uint32_t)hostVersion { uwrosv2::elephant::RobotClient c; return c.version(); }
+ (uint32_t)hostProfile { uwrosv2::elephant::RobotClient c; return c.profile(); }
+ (size_t)wireTypeCount { return uwrosv2::elephant::WIRE_TYPE_COUNT; }
+ (size_t)officialRecordCount { return uwrosv2::elephant::OFFICIAL_RECORD_COUNT; }
+ (size_t)routeCount { return uwrosv2::elephant::ROUTE_COUNT; }
+ (size_t)feedbackRouteCount { return uwrosv2::elephant::FEEDBACK_ROUTE_COUNT; }
+ (size_t)commandRouteCount { return uwrosv2::elephant::COMMAND_ROUTE_COUNT; }
+ (int)hasOfficialRecord:(const char *)name { return uwrosv2::elephant::has_official_record(name) ? 1 : 0; }
+ (int)hasRoute:(const char *)endpoint { return uwrosv2::elephant::has_route(endpoint) ? 1 : 0; }
+ (const char *)routeRole:(const char *)endpoint { return uwrosv2::elephant::route_role(endpoint); }
+ (uint64_t)agpPageCount:(uint64_t)totalLen pageCap:(uint32_t)pageCap { return uwrosv2::elephant::agp_page_count(totalLen, pageCap); }
+ (int)verifyAgpPaging {
    const uint8_t payload[4] = {0xaaU, 0xbbU, 0xccU, 0xddU}; uint8_t frame[28];
    if (uwrosv2::elephant::AgpPage::encode(1u, UINT64_C(4), 0u, payload, 4u, frame, sizeof frame) != 28u) return 0;
    uwrosv2::elephant::AgpPage dec;
    if (!uwrosv2::elephant::AgpPage::decode(frame, sizeof frame, dec) || dec.flags != 1u || dec.total_len != UINT64_C(4) || memcmp(dec.payload, payload, 4u) != 0) return 0;
    frame[0] = 0x42u;
    if (uwrosv2::elephant::AgpPage::decode(frame, sizeof frame, dec)) return 0;
    return 1;
}
+ (int)verifyAll {
    static const uint8_t sample[] = {
        0x01, 0xff, 0x02
    };
    uwrosv2::elephant::RobotClient client;
    uwrosv2::elephant::ObservationRecord obs;
    if (!client.decode_observation(sample, sizeof sample, obs)) return 0;
    uint8_t encoded[sizeof sample];
    if (client.encode_observation(obs, encoded, sizeof encoded) != sizeof sample) return 0;
    if (memcmp(encoded, sample, sizeof sample) != 0) return 0;
    const uint8_t payload[4] = {1u, 2u, 3u, 4u}; uint8_t env[12];
    size_t elen = uwrosv2::elephant::DriverEnvelope::encode_command(UINT64_C(7), payload, 4u, env, sizeof env);
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2::elephant::DriverEnvelope::decode_feedback(env, elen, seq, &back, &blen)) return 0;
    if (seq != UINT64_C(7) || blen != 4u || memcmp(back, payload, 4u) != 0) return 0;
    static const uint8_t guest[] = {
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00
    };
    static const uint8_t wire[] = {
        0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    };
    uint8_t gbuf[sizeof guest + 64u]; uint8_t wbuf[sizeof wire + 64u];
    uint64_t gw = 0u; uint64_t ww = 0u;
    if (client.decode_wire(UINT32_C(5037111), false, wire, sizeof wire, gbuf, sizeof gbuf, &gw) != 0u) return 0;
    if (gw != sizeof guest || memcmp(gbuf, guest, sizeof guest) != 0) return 0;
    if (client.encode_wire(UINT32_C(5037111), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) return 0;
    if (ww != sizeof wire || memcmp(wbuf, wire, sizeof wire) != 0) return 0;
    uint64_t rw = 0u; uint8_t rb[8] = {0};
    if (client.feedback_submit(guest, sizeof guest, rb, sizeof rb, &rw) == 0u) return 0;
    return 1;
}
@end

@interface UWRMyCobotPowerServoClientCpp : UWRObject
+ (uint32_t)powerOnAndEnableFreshModeDefault:(uint64_t)capability;
+ (uint32_t)powerOnAndEnableFreshMode:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRMyCobotJointAnglesClientCpp : UWRObject
+ (uint32_t)sendJointAnglesDefault:(uint64_t)capability;
+ (uint32_t)sendJointAngles:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRMyCobotGripperPumpClientCpp : UWRObject
+ (uint32_t)controlGripperAndPumpDefault:(uint64_t)capability;
+ (uint32_t)controlGripperAndPump:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRMyCobotStatusTelemetryClientCpp : UWRObject
+ (uint32_t)decodePumpAndServoStateDefault:(uint64_t)capability;
+ (uint32_t)decodePumpAndServoState:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRMujocoElephantCpp : UWRObject
+ (int)hasNativeMethod:(const char *)name;
+ (int)hasNativeGroup:(const char *)name;
+ (size_t)submitBytes;
+ (int)admitTargetMrad:(int32_t)angleMrad;
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS;
+ (int)verifyProtocol;
@end

@implementation UWRMyCobotPowerServoClientCpp
+ (uint32_t)powerOnAndEnableFreshModeDefault:(uint64_t)capability {
    uwrosv2::elephant::RobotClient c(0u, capability);
    uwrosv2::elephant::MyCobotPowerServoClient sub(c);
    uwrosv2::elephant::MyCobotPowerModeCmd cmd = uwrosv2::elephant::MyCobotPowerModeCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.power_on_and_enable_fresh_mode(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)powerOnAndEnableFreshMode:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::elephant::RobotClient c(0u, capability);
    uwrosv2::elephant::MyCobotPowerModeCmd cmd = uwrosv2::elephant::MyCobotPowerModeCmd::sample();
    cmd.power_on_bit = f5[0];
    cmd.fresh_mode_code = f5[1];
    cmd.servo_focus_bit = f5[2];
    cmd.baud_preset_code = f5[3];
    cmd.rgb_led_code = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::elephant::MyCobotPowerModeCmd s = uwrosv2::elephant::MyCobotPowerModeCmd::sample();
    uwrosv2::elephant::MyCobotPowerModeCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::elephant::MyCobotPowerModeCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::elephant::MyCobotPowerModeCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRMyCobotJointAnglesClientCpp
+ (uint32_t)sendJointAnglesDefault:(uint64_t)capability {
    uwrosv2::elephant::RobotClient c(0u, capability);
    uwrosv2::elephant::MyCobotJointAnglesClient sub(c);
    uwrosv2::elephant::MyCobotAnglesSpeedCmd cmd = uwrosv2::elephant::MyCobotAnglesSpeedCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.send_joint_angles(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)sendJointAngles:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::elephant::RobotClient c(0u, capability);
    uwrosv2::elephant::MyCobotAnglesSpeedCmd cmd = uwrosv2::elephant::MyCobotAnglesSpeedCmd::sample();
    cmd.servo_id = f5[0];
    cmd.coord_mode = f5[1];
    cmd.angle_mdeg = f5[2];
    cmd.speed_pct = f5[3];
    cmd.interp_mode = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::elephant::MyCobotAnglesSpeedCmd s = uwrosv2::elephant::MyCobotAnglesSpeedCmd::sample();
    uwrosv2::elephant::MyCobotAnglesSpeedCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::elephant::MyCobotAnglesSpeedCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::elephant::MyCobotAnglesSpeedCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRMyCobotGripperPumpClientCpp
+ (uint32_t)controlGripperAndPumpDefault:(uint64_t)capability {
    uwrosv2::elephant::RobotClient c(0u, capability);
    uwrosv2::elephant::MyCobotGripperPumpClient sub(c);
    uwrosv2::elephant::MyCobotGripperIoCmd cmd = uwrosv2::elephant::MyCobotGripperIoCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.control_gripper_and_pump(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)controlGripperAndPump:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::elephant::RobotClient c(0u, capability);
    uwrosv2::elephant::MyCobotGripperIoCmd cmd = uwrosv2::elephant::MyCobotGripperIoCmd::sample();
    cmd.gripper_state_code = f5[0];
    cmd.gripper_value_u8 = f5[1];
    cmd.gripper_speed_pct = f5[2];
    cmd.pump_enable_bit = f5[3];
    cmd.pin_io_mask = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::elephant::MyCobotGripperIoCmd s = uwrosv2::elephant::MyCobotGripperIoCmd::sample();
    uwrosv2::elephant::MyCobotGripperIoCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::elephant::MyCobotGripperIoCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::elephant::MyCobotGripperIoCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRMyCobotStatusTelemetryClientCpp
+ (uint32_t)decodePumpAndServoStateDefault:(uint64_t)capability {
    uwrosv2::elephant::RobotClient c(0u, capability);
    uwrosv2::elephant::MyCobotStatusTelemetryClient sub(c);
    uwrosv2::elephant::MyCobotStatusTelemetry cmd = uwrosv2::elephant::MyCobotStatusTelemetry::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.decode_pump_and_servo_state(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)decodePumpAndServoState:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::elephant::RobotClient c(0u, capability);
    uwrosv2::elephant::MyCobotStatusTelemetry cmd = uwrosv2::elephant::MyCobotStatusTelemetry::sample();
    cmd.power_status_bit = f5[0];
    cmd.pump_active_bit = f5[1];
    cmd.meas_angle_mdeg = f5[2];
    cmd.servo_temp_mc = f5[3];
    cmd.error_flag_word = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_feedback_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::elephant::MyCobotStatusTelemetry s = uwrosv2::elephant::MyCobotStatusTelemetry::sample();
    uwrosv2::elephant::MyCobotStatusTelemetry d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::elephant::MyCobotStatusTelemetry::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::elephant::MyCobotStatusTelemetry::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRMujocoElephantCpp
+ (int)hasNativeMethod:(const char *)name { return uwrosv2::elephant::has_native_method(name) ? 1 : 0; }
+ (int)hasNativeGroup:(const char *)name { return uwrosv2::elephant::has_native_group(name) ? 1 : 0; }
+ (size_t)submitBytes { return uwrosv2::elephant::MUJOCO_SUBMIT_BYTES; }
+ (int)admitTargetMrad:(int32_t)angleMrad { return uwrosv2::elephant::mujoco_admit_target_mrad(angleMrad) ? 1 : 0; }
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS {
    return uwrosv2::elephant::mujoco_compute_pd_milli(targetMrad, qposMrad, qvelMradS);
}
+ (int)verifyProtocol {
    if (![self hasNativeMethod:"ChassisControl/close"] || [self hasNativeMethod:"__wros_nonexistent__"]) return 0;
    if (![self admitTargetMrad:500] || [self admitTargetMrad:2000] || [self computePdMilli:500 qposMrad:100 qvelMradS:200] != 780) return 0;
    uint8_t buf[288]; uint64_t st = 1u, bl = 0u, sq = 0u;
    if (uwrosv2::elephant::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, buf, 288u) != 288u) return 0;
    if (buf[262] != 0xe0u || buf[263] != 0x3fu) return 0;
    uint8_t r40[40] = {0}; r40[8] = 16u; r40[16] = 7u;
    if (!uwrosv2::elephant::mujoco_decode_driver_result(r40, 40u, st, bl, sq)) return 0;
    return (st == 0u && bl == 16u && sq == 7u) ? 1 : 0;
}
@end
#endif
