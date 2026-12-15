#ifndef UWROSV2_OBJCPP_DOOSAN_ROBOT_HH
#define UWROSV2_OBJCPP_DOOSAN_ROBOT_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/doosan/robot.hpp>
#include <uwrosv2/doosan/Observation.hh>

@interface UWRRobotDoosanCpp : UWRObject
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

@implementation UWRRobotDoosanCpp
+ (uint32_t)defaultVersion { return uwrosv2::doosan::DEFAULT_VERSION; }
+ (uint32_t)defaultProfileId { return uwrosv2::doosan::DEFAULT_PROFILE_ID; }
+ (uint32_t)hostVersion { uwrosv2::doosan::RobotClient c; return c.version(); }
+ (uint32_t)hostProfile { uwrosv2::doosan::RobotClient c; return c.profile(); }
+ (size_t)wireTypeCount { return uwrosv2::doosan::WIRE_TYPE_COUNT; }
+ (size_t)officialRecordCount { return uwrosv2::doosan::OFFICIAL_RECORD_COUNT; }
+ (size_t)routeCount { return uwrosv2::doosan::ROUTE_COUNT; }
+ (size_t)feedbackRouteCount { return uwrosv2::doosan::FEEDBACK_ROUTE_COUNT; }
+ (size_t)commandRouteCount { return uwrosv2::doosan::COMMAND_ROUTE_COUNT; }
+ (int)hasOfficialRecord:(const char *)name { return uwrosv2::doosan::has_official_record(name) ? 1 : 0; }
+ (int)hasRoute:(const char *)endpoint { return uwrosv2::doosan::has_route(endpoint) ? 1 : 0; }
+ (const char *)routeRole:(const char *)endpoint { return uwrosv2::doosan::route_role(endpoint); }
+ (uint64_t)agpPageCount:(uint64_t)totalLen pageCap:(uint32_t)pageCap { return uwrosv2::doosan::agp_page_count(totalLen, pageCap); }
+ (int)verifyAgpPaging {
    const uint8_t payload[4] = {0xaaU, 0xbbU, 0xccU, 0xddU}; uint8_t frame[28];
    if (uwrosv2::doosan::AgpPage::encode(1u, UINT64_C(4), 0u, payload, 4u, frame, sizeof frame) != 28u) return 0;
    uwrosv2::doosan::AgpPage dec;
    if (!uwrosv2::doosan::AgpPage::decode(frame, sizeof frame, dec) || dec.flags != 1u || dec.total_len != UINT64_C(4) || memcmp(dec.payload, payload, 4u) != 0) return 0;
    frame[0] = 0x42u;
    if (uwrosv2::doosan::AgpPage::decode(frame, sizeof frame, dec)) return 0;
    return 1;
}
+ (int)verifyAll {
    static const uint8_t sample[] = {
        0x02, 0x00, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0xf9, 0xff, 0xff, 0xff,
        0x06, 0x00, 0x00, 0x00, 0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x30, 0x06, 0x00,
        0x00, 0x00, 0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x31, 0x06, 0x00, 0x00, 0x00,
        0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x32
    };
    uwrosv2::doosan::RobotClient client;
    uwrosv2::doosan::ObservationRecord obs;
    if (!client.decode_observation(sample, sizeof sample, obs)) return 0;
    uint8_t encoded[sizeof sample];
    if (client.encode_observation(obs, encoded, sizeof encoded) != sizeof sample) return 0;
    if (memcmp(encoded, sample, sizeof sample) != 0) return 0;
    const uint8_t payload[4] = {1u, 2u, 3u, 4u}; uint8_t env[12];
    size_t elen = uwrosv2::doosan::DriverEnvelope::encode_command(UINT64_C(7), payload, 4u, env, sizeof env);
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2::doosan::DriverEnvelope::decode_feedback(env, elen, seq, &back, &blen)) return 0;
    if (seq != UINT64_C(7) || blen != 4u || memcmp(back, payload, 4u) != 0) return 0;
    static const uint8_t guest[] = {
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    };
    static const uint8_t wire[] = {
        0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    };
    uint8_t gbuf[sizeof guest + 64u]; uint8_t wbuf[sizeof wire + 64u];
    uint64_t gw = 0u; uint64_t ww = 0u;
    if (client.decode_wire(UINT32_C(5509679), false, wire, sizeof wire, gbuf, sizeof gbuf, &gw) != 0u) return 0;
    if (gw != sizeof guest || memcmp(gbuf, guest, sizeof guest) != 0) return 0;
    if (client.encode_wire(UINT32_C(5509679), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) return 0;
    if (ww != sizeof wire || memcmp(wbuf, wire, sizeof wire) != 0) return 0;
    uint64_t rw = 0u; uint8_t rb[8] = {0};
    if (client.feedback_submit(guest, sizeof guest, rb, sizeof rb, &rw) == 0u) return 0;
    return 1;
}
@end

@interface UWRDoosanAccessControlClientCpp : UWRObject
+ (uint32_t)requestAccessAndModeDefault:(uint64_t)capability;
+ (uint32_t)requestAccessAndMode:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRDoosanRtMotionClientCpp : UWRObject
+ (uint32_t)sendRtServoJointDefault:(uint64_t)capability;
+ (uint32_t)sendRtServoJoint:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRDoosanForceComplianceClientCpp : UWRObject
+ (uint32_t)configureTaskComplianceDefault:(uint64_t)capability;
+ (uint32_t)configureTaskCompliance:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRDoosanMonitoringTelemetryClientCpp : UWRObject
+ (uint32_t)pollMonitoringAndAlarmDefault:(uint64_t)capability;
+ (uint32_t)pollMonitoringAndAlarm:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRMujocoDoosanCpp : UWRObject
+ (int)hasNativeMethod:(const char *)name;
+ (int)hasNativeGroup:(const char *)name;
+ (size_t)submitBytes;
+ (int)admitTargetMrad:(int32_t)angleMrad;
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS;
+ (int)verifyProtocol;
@end

@implementation UWRDoosanAccessControlClientCpp
+ (uint32_t)requestAccessAndModeDefault:(uint64_t)capability {
    uwrosv2::doosan::RobotClient c(0u, capability);
    uwrosv2::doosan::DoosanAccessControlClient sub(c);
    uwrosv2::doosan::DoosanAccessModeCmd cmd = uwrosv2::doosan::DoosanAccessModeCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.request_access_and_mode(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)requestAccessAndMode:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::doosan::RobotClient c(0u, capability);
    uwrosv2::doosan::DoosanAccessModeCmd cmd = uwrosv2::doosan::DoosanAccessModeCmd::sample();
    cmd.access_ctrl_code = f5[0];
    cmd.robot_mode_code = f5[1];
    cmd.safety_mode_code = f5[2];
    cmd.servo_power_bit = f5[3];
    cmd.speed_mode_pct = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::doosan::DoosanAccessModeCmd s = uwrosv2::doosan::DoosanAccessModeCmd::sample();
    uwrosv2::doosan::DoosanAccessModeCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::doosan::DoosanAccessModeCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::doosan::DoosanAccessModeCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRDoosanRtMotionClientCpp
+ (uint32_t)sendRtServoJointDefault:(uint64_t)capability {
    uwrosv2::doosan::RobotClient c(0u, capability);
    uwrosv2::doosan::DoosanRtMotionClient sub(c);
    uwrosv2::doosan::DoosanMoveJRtCmd cmd = uwrosv2::doosan::DoosanMoveJRtCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.send_rt_servo_joint(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)sendRtServoJoint:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::doosan::RobotClient c(0u, capability);
    uwrosv2::doosan::DoosanMoveJRtCmd cmd = uwrosv2::doosan::DoosanMoveJRtCmd::sample();
    cmd.traj_coord_mode = f5[0];
    cmd.axis_index = f5[1];
    cmd.pos_j_mdeg = f5[2];
    cmd.vel_j_mdeg_s = f5[3];
    cmd.acc_j_mdeg_s2 = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::doosan::DoosanMoveJRtCmd s = uwrosv2::doosan::DoosanMoveJRtCmd::sample();
    uwrosv2::doosan::DoosanMoveJRtCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::doosan::DoosanMoveJRtCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::doosan::DoosanMoveJRtCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRDoosanForceComplianceClientCpp
+ (uint32_t)configureTaskComplianceDefault:(uint64_t)capability {
    uwrosv2::doosan::RobotClient c(0u, capability);
    uwrosv2::doosan::DoosanForceComplianceClient sub(c);
    uwrosv2::doosan::DoosanForceControlCmd cmd = uwrosv2::doosan::DoosanForceControlCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.configure_task_compliance(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)configureTaskCompliance:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::doosan::RobotClient c(0u, capability);
    uwrosv2::doosan::DoosanForceControlCmd cmd = uwrosv2::doosan::DoosanForceControlCmd::sample();
    cmd.compliance_enable = f5[0];
    cmd.force_axis_mask = f5[1];
    cmd.target_force_mn = f5[2];
    cmd.stiffness_n_m = f5[3];
    cmd.tool_do_idx = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::doosan::DoosanForceControlCmd s = uwrosv2::doosan::DoosanForceControlCmd::sample();
    uwrosv2::doosan::DoosanForceControlCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::doosan::DoosanForceControlCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::doosan::DoosanForceControlCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRDoosanMonitoringTelemetryClientCpp
+ (uint32_t)pollMonitoringAndAlarmDefault:(uint64_t)capability {
    uwrosv2::doosan::RobotClient c(0u, capability);
    uwrosv2::doosan::DoosanMonitoringTelemetryClient sub(c);
    uwrosv2::doosan::DoosanMonitoringTelemetry cmd = uwrosv2::doosan::DoosanMonitoringTelemetry::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.poll_monitoring_and_alarm(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)pollMonitoringAndAlarm:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::doosan::RobotClient c(0u, capability);
    uwrosv2::doosan::DoosanMonitoringTelemetry cmd = uwrosv2::doosan::DoosanMonitoringTelemetry::sample();
    cmd.robot_state_code = f5[0];
    cmd.alarm_level_code = f5[1];
    cmd.joint_pos_mdeg = f5[2];
    cmd.joint_torque_mnm = f5[3];
    cmd.safety_stop_bit = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_feedback_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::doosan::DoosanMonitoringTelemetry s = uwrosv2::doosan::DoosanMonitoringTelemetry::sample();
    uwrosv2::doosan::DoosanMonitoringTelemetry d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::doosan::DoosanMonitoringTelemetry::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::doosan::DoosanMonitoringTelemetry::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRMujocoDoosanCpp
+ (int)hasNativeMethod:(const char *)name { return uwrosv2::doosan::has_native_method(name) ? 1 : 0; }
+ (int)hasNativeGroup:(const char *)name { return uwrosv2::doosan::has_native_group(name) ? 1 : 0; }
+ (size_t)submitBytes { return uwrosv2::doosan::MUJOCO_SUBMIT_BYTES; }
+ (int)admitTargetMrad:(int32_t)angleMrad { return uwrosv2::doosan::mujoco_admit_target_mrad(angleMrad) ? 1 : 0; }
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS {
    return uwrosv2::doosan::mujoco_compute_pd_milli(targetMrad, qposMrad, qvelMradS);
}
+ (int)verifyProtocol {
    if (![self hasNativeMethod:"c/CheckNewFlange"] || [self hasNativeMethod:"__wros_nonexistent__"]) return 0;
    if (![self admitTargetMrad:500] || [self admitTargetMrad:2000] || [self computePdMilli:500 qposMrad:100 qvelMradS:200] != 780) return 0;
    uint8_t buf[288]; uint64_t st = 1u, bl = 0u, sq = 0u;
    if (uwrosv2::doosan::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, buf, 288u) != 288u) return 0;
    if (buf[262] != 0xe0u || buf[263] != 0x3fu) return 0;
    uint8_t r40[40] = {0}; r40[8] = 16u; r40[16] = 7u;
    if (!uwrosv2::doosan::mujoco_decode_driver_result(r40, 40u, st, bl, sq)) return 0;
    return (st == 0u && bl == 16u && sq == 7u) ? 1 : 0;
}
@end
#endif
