#ifndef UWROSV2_OBJCPP_AGILEX_ROBOT_HH
#define UWROSV2_OBJCPP_AGILEX_ROBOT_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/agilex/robot.hpp>
#include <uwrosv2/agilex/Observation.hh>

@interface UWRRobotAgilexCpp : UWRObject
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

@implementation UWRRobotAgilexCpp
+ (uint32_t)defaultVersion { return uwrosv2::agilex::DEFAULT_VERSION; }
+ (uint32_t)defaultProfileId { return uwrosv2::agilex::DEFAULT_PROFILE_ID; }
+ (uint32_t)hostVersion { uwrosv2::agilex::RobotClient c; return c.version(); }
+ (uint32_t)hostProfile { uwrosv2::agilex::RobotClient c; return c.profile(); }
+ (size_t)wireTypeCount { return uwrosv2::agilex::WIRE_TYPE_COUNT; }
+ (size_t)officialRecordCount { return uwrosv2::agilex::OFFICIAL_RECORD_COUNT; }
+ (size_t)routeCount { return uwrosv2::agilex::ROUTE_COUNT; }
+ (size_t)feedbackRouteCount { return uwrosv2::agilex::FEEDBACK_ROUTE_COUNT; }
+ (size_t)commandRouteCount { return uwrosv2::agilex::COMMAND_ROUTE_COUNT; }
+ (int)hasOfficialRecord:(const char *)name { return uwrosv2::agilex::has_official_record(name) ? 1 : 0; }
+ (int)hasRoute:(const char *)endpoint { return uwrosv2::agilex::has_route(endpoint) ? 1 : 0; }
+ (const char *)routeRole:(const char *)endpoint { return uwrosv2::agilex::route_role(endpoint); }
+ (uint64_t)agpPageCount:(uint64_t)totalLen pageCap:(uint32_t)pageCap { return uwrosv2::agilex::agp_page_count(totalLen, pageCap); }
+ (int)verifyAgpPaging {
    const uint8_t payload[4] = {0xaaU, 0xbbU, 0xccU, 0xddU}; uint8_t frame[28];
    if (uwrosv2::agilex::AgpPage::encode(1u, UINT64_C(4), 0u, payload, 4u, frame, sizeof frame) != 28u) return 0;
    uwrosv2::agilex::AgpPage dec;
    if (!uwrosv2::agilex::AgpPage::decode(frame, sizeof frame, dec) || dec.flags != 1u || dec.total_len != UINT64_C(4) || memcmp(dec.payload, payload, 4u) != 0) return 0;
    frame[0] = 0x42u;
    if (uwrosv2::agilex::AgpPage::decode(frame, sizeof frame, dec)) return 0;
    return 1;
}
+ (int)verifyAll {
    static const uint8_t sample[] = {
        0x00, 0x00, 0x00, 0x00, 0x00, 0x60, 0x52, 0x40, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x20, 0x48, 0x40,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf8, 0xbf, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00
    };
    uwrosv2::agilex::RobotClient client;
    uwrosv2::agilex::ObservationRecord obs;
    if (!client.decode_observation(sample, sizeof sample, obs)) return 0;
    uint8_t encoded[sizeof sample];
    if (client.encode_observation(obs, encoded, sizeof encoded) != sizeof sample) return 0;
    if (memcmp(encoded, sample, sizeof sample) != 0) return 0;
    const uint8_t payload[4] = {1u, 2u, 3u, 4u}; uint8_t env[12];
    size_t elen = uwrosv2::agilex::DriverEnvelope::encode_command(UINT64_C(7), payload, 4u, env, sizeof env);
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2::agilex::DriverEnvelope::decode_feedback(env, elen, seq, &back, &blen)) return 0;
    if (seq != UINT64_C(7) || blen != 4u || memcmp(back, payload, 4u) != 0) return 0;
    static const uint8_t guest[] = {
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    };
    static const uint8_t wire[] = {
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    };
    uint8_t gbuf[sizeof guest + 64u]; uint8_t wbuf[sizeof wire + 64u];
    uint64_t gw = 0u; uint64_t ww = 0u;
    if (client.decode_wire(UINT32_C(330273489), false, wire, sizeof wire, gbuf, sizeof gbuf, &gw) != 0u) return 0;
    if (gw != sizeof guest || memcmp(gbuf, guest, sizeof guest) != 0) return 0;
    if (client.encode_wire(UINT32_C(330273489), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) return 0;
    if (ww != sizeof wire || memcmp(wbuf, wire, sizeof wire) != 0) return 0;
    uint64_t rw = 0u; uint8_t rb[8] = {0};
    if (client.feedback_submit(guest, sizeof guest, rb, sizeof rb, &rw) == 0u) return 0;
    return 1;
}
@end

@interface UWRAgilexChassisModeClientCpp : UWRObject
+ (uint32_t)enableCanControlModeDefault:(uint64_t)capability;
+ (uint32_t)enableCanControlMode:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRAgilexMobilityArmClientCpp : UWRObject
+ (uint32_t)sendMotionTwistOrJointDefault:(uint64_t)capability;
+ (uint32_t)sendMotionTwistOrJoint:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRAgilexPiperGripperClientCpp : UWRObject
+ (uint32_t)setGripperAndLightsDefault:(uint64_t)capability;
+ (uint32_t)setGripperAndLights:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRAgilexPlatformTelemetryClientCpp : UWRObject
+ (uint32_t)decodeBmsAndMotionDefault:(uint64_t)capability;
+ (uint32_t)decodeBmsAndMotion:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRMujocoAgilexCpp : UWRObject
+ (int)hasNativeMethod:(const char *)name;
+ (int)hasNativeGroup:(const char *)name;
+ (size_t)submitBytes;
+ (int)admitTargetMrad:(int32_t)angleMrad;
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS;
+ (int)verifyProtocol;
@end

@implementation UWRAgilexChassisModeClientCpp
+ (uint32_t)enableCanControlModeDefault:(uint64_t)capability {
    uwrosv2::agilex::RobotClient c(0u, capability);
    uwrosv2::agilex::AgilexChassisModeClient sub(c);
    uwrosv2::agilex::AgilexChassisModeCmd cmd = uwrosv2::agilex::AgilexChassisModeCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.enable_can_control_mode(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)enableCanControlMode:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::agilex::RobotClient c(0u, capability);
    uwrosv2::agilex::AgilexChassisModeCmd cmd = uwrosv2::agilex::AgilexChassisModeCmd::sample();
    cmd.ctrl_mode_code = f5[0];
    cmd.park_brake_flag = f5[1];
    cmd.can_bus_idx = f5[2];
    cmd.base_state_req = f5[3];
    cmd.watchdog_ms = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::agilex::AgilexChassisModeCmd s = uwrosv2::agilex::AgilexChassisModeCmd::sample();
    uwrosv2::agilex::AgilexChassisModeCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::agilex::AgilexChassisModeCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::agilex::AgilexChassisModeCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRAgilexMobilityArmClientCpp
+ (uint32_t)sendMotionTwistOrJointDefault:(uint64_t)capability {
    uwrosv2::agilex::RobotClient c(0u, capability);
    uwrosv2::agilex::AgilexMobilityArmClient sub(c);
    uwrosv2::agilex::AgilexTwistArmCmd cmd = uwrosv2::agilex::AgilexTwistArmCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.send_motion_twist_or_joint(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)sendMotionTwistOrJoint:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::agilex::RobotClient c(0u, capability);
    uwrosv2::agilex::AgilexTwistArmCmd cmd = uwrosv2::agilex::AgilexTwistArmCmd::sample();
    cmd.drive_mode_code = f5[0];
    cmd.arm_joint_idx = f5[1];
    cmd.linear_x_mm_s = f5[2];
    cmd.angular_z_mrad_s = f5[3];
    cmd.joint_pos_mrad = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::agilex::AgilexTwistArmCmd s = uwrosv2::agilex::AgilexTwistArmCmd::sample();
    uwrosv2::agilex::AgilexTwistArmCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::agilex::AgilexTwistArmCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::agilex::AgilexTwistArmCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRAgilexPiperGripperClientCpp
+ (uint32_t)setGripperAndLightsDefault:(uint64_t)capability {
    uwrosv2::agilex::RobotClient c(0u, capability);
    uwrosv2::agilex::AgilexPiperGripperClient sub(c);
    uwrosv2::agilex::AgilexPiperGripperCmd cmd = uwrosv2::agilex::AgilexPiperGripperCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.set_gripper_and_lights(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)setGripperAndLights:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::agilex::RobotClient c(0u, capability);
    uwrosv2::agilex::AgilexPiperGripperCmd cmd = uwrosv2::agilex::AgilexPiperGripperCmd::sample();
    cmd.gripper_enable_flag = f5[0];
    cmd.stroke_um = f5[1];
    cmd.effort_mn = f5[2];
    cmd.light_mode_code = f5[3];
    cmd.light_pct = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::agilex::AgilexPiperGripperCmd s = uwrosv2::agilex::AgilexPiperGripperCmd::sample();
    uwrosv2::agilex::AgilexPiperGripperCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::agilex::AgilexPiperGripperCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::agilex::AgilexPiperGripperCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRAgilexPlatformTelemetryClientCpp
+ (uint32_t)decodeBmsAndMotionDefault:(uint64_t)capability {
    uwrosv2::agilex::RobotClient c(0u, capability);
    uwrosv2::agilex::AgilexPlatformTelemetryClient sub(c);
    uwrosv2::agilex::AgilexPlatformTelemetry cmd = uwrosv2::agilex::AgilexPlatformTelemetry::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.decode_bms_and_motion(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)decodeBmsAndMotion:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::agilex::RobotClient c(0u, capability);
    uwrosv2::agilex::AgilexPlatformTelemetry cmd = uwrosv2::agilex::AgilexPlatformTelemetry::sample();
    cmd.ctrl_mode_code = f5[0];
    cmd.bms_voltage_mv = f5[1];
    cmd.bms_current_ma = f5[2];
    cmd.meas_vel_mm_s = f5[3];
    cmd.fault_code_word = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_feedback_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::agilex::AgilexPlatformTelemetry s = uwrosv2::agilex::AgilexPlatformTelemetry::sample();
    uwrosv2::agilex::AgilexPlatformTelemetry d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::agilex::AgilexPlatformTelemetry::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::agilex::AgilexPlatformTelemetry::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRMujocoAgilexCpp
+ (int)hasNativeMethod:(const char *)name { return uwrosv2::agilex::has_native_method(name) ? 1 : 0; }
+ (int)hasNativeGroup:(const char *)name { return uwrosv2::agilex::has_native_group(name) ? 1 : 0; }
+ (size_t)submitBytes { return uwrosv2::agilex::MUJOCO_SUBMIT_BYTES; }
+ (int)admitTargetMrad:(int32_t)angleMrad { return uwrosv2::agilex::mujoco_admit_target_mrad(angleMrad) ? 1 : 0; }
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS {
    return uwrosv2::agilex::mujoco_compute_pd_milli(targetMrad, qposMrad, qvelMradS);
}
+ (int)verifyProtocol {
    if (![self hasNativeMethod:"ScoutBase::Connect"] || [self hasNativeMethod:"__wros_nonexistent__"]) return 0;
    if (![self admitTargetMrad:500] || [self admitTargetMrad:2000] || [self computePdMilli:500 qposMrad:100 qvelMradS:200] != 780) return 0;
    uint8_t buf[288]; uint64_t st = 1u, bl = 0u, sq = 0u;
    if (uwrosv2::agilex::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, buf, 288u) != 288u) return 0;
    if (buf[262] != 0xe0u || buf[263] != 0x3fu) return 0;
    uint8_t r40[40] = {0}; r40[8] = 16u; r40[16] = 7u;
    if (!uwrosv2::agilex::mujoco_decode_driver_result(r40, 40u, st, bl, sq)) return 0;
    return (st == 0u && bl == 16u && sq == 7u) ? 1 : 0;
}
@end
#endif
