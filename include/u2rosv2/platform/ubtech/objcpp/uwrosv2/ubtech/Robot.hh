#ifndef UWROSV2_OBJCPP_UBTECH_ROBOT_HH
#define UWROSV2_OBJCPP_UBTECH_ROBOT_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/ubtech/robot.hpp>
#include <uwrosv2/ubtech/Observation.hh>

@interface UWRRobotUbtechCpp : UWRObject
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

@implementation UWRRobotUbtechCpp
+ (uint32_t)defaultVersion { return uwrosv2::ubtech::DEFAULT_VERSION; }
+ (uint32_t)defaultProfileId { return uwrosv2::ubtech::DEFAULT_PROFILE_ID; }
+ (uint32_t)hostVersion { uwrosv2::ubtech::RobotClient c; return c.version(); }
+ (uint32_t)hostProfile { uwrosv2::ubtech::RobotClient c; return c.profile(); }
+ (size_t)wireTypeCount { return uwrosv2::ubtech::WIRE_TYPE_COUNT; }
+ (size_t)officialRecordCount { return uwrosv2::ubtech::OFFICIAL_RECORD_COUNT; }
+ (size_t)routeCount { return uwrosv2::ubtech::ROUTE_COUNT; }
+ (size_t)feedbackRouteCount { return uwrosv2::ubtech::FEEDBACK_ROUTE_COUNT; }
+ (size_t)commandRouteCount { return uwrosv2::ubtech::COMMAND_ROUTE_COUNT; }
+ (int)hasOfficialRecord:(const char *)name { return uwrosv2::ubtech::has_official_record(name) ? 1 : 0; }
+ (int)hasRoute:(const char *)endpoint { return uwrosv2::ubtech::has_route(endpoint) ? 1 : 0; }
+ (const char *)routeRole:(const char *)endpoint { return uwrosv2::ubtech::route_role(endpoint); }
+ (uint64_t)agpPageCount:(uint64_t)totalLen pageCap:(uint32_t)pageCap { return uwrosv2::ubtech::agp_page_count(totalLen, pageCap); }
+ (int)verifyAgpPaging {
    const uint8_t payload[4] = {0xaaU, 0xbbU, 0xccU, 0xddU}; uint8_t frame[28];
    if (uwrosv2::ubtech::AgpPage::encode(1u, UINT64_C(4), 0u, payload, 4u, frame, sizeof frame) != 28u) return 0;
    uwrosv2::ubtech::AgpPage dec;
    if (!uwrosv2::ubtech::AgpPage::decode(frame, sizeof frame, dec) || dec.flags != 1u || dec.total_len != UINT64_C(4) || memcmp(dec.payload, payload, 4u) != 0) return 0;
    frame[0] = 0x42u;
    if (uwrosv2::ubtech::AgpPage::decode(frame, sizeof frame, dec)) return 0;
    return 1;
}
+ (int)verifyAll {
    static const uint8_t sample[] = {
        0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x06, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00,
        0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xc0, 0x3f, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d,
        0x65, 0x00, 0x00, 0x00, 0x00, 0x00, 0x40, 0x3f, 0x06, 0x00, 0x00, 0x00,
        0x66, 0x72, 0x61, 0x6d, 0x65, 0x00
    };
    uwrosv2::ubtech::RobotClient client;
    uwrosv2::ubtech::ObservationRecord obs;
    if (!client.decode_observation(sample, sizeof sample, obs)) return 0;
    uint8_t encoded[sizeof sample];
    if (client.encode_observation(obs, encoded, sizeof encoded) != sizeof sample) return 0;
    if (memcmp(encoded, sample, sizeof sample) != 0) return 0;
    const uint8_t payload[4] = {1u, 2u, 3u, 4u}; uint8_t env[12];
    size_t elen = uwrosv2::ubtech::DriverEnvelope::encode_command(UINT64_C(7), payload, 4u, env, sizeof env);
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2::ubtech::DriverEnvelope::decode_feedback(env, elen, seq, &back, &blen)) return 0;
    if (seq != UINT64_C(7) || blen != 4u || memcmp(back, payload, 4u) != 0) return 0;
    static const uint8_t guest[] = {
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x04, 0x00, 0x00, 0x00,
        0x63, 0x61, 0x6d, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x04, 0x00, 0x00, 0x00, 0x6f, 0x62, 0x6a, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x04, 0x00, 0x00, 0x00, 0x61, 0x72, 0x6d, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x04, 0x00, 0x00, 0x00, 0x63, 0x75, 0x70, 0x00
    };
    static const uint8_t wire[] = {
        0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x04, 0x00, 0x00, 0x00, 0x63, 0x61, 0x6d, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x04, 0x00, 0x00, 0x00, 0x6f, 0x62, 0x6a, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x04, 0x00, 0x00, 0x00,
        0x61, 0x72, 0x6d, 0x00, 0x00, 0x00, 0x00, 0x00, 0x04, 0x00, 0x00, 0x00,
        0x63, 0x75, 0x70, 0x00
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

@interface UWRWalkerGaitLifecycleClientCpp : UWRObject
+ (uint32_t)switchWalkerGaitModeDefault:(uint64_t)capability;
+ (uint32_t)switchWalkerGaitMode:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRWalkerLimbMotionClientCpp : UWRObject
+ (uint32_t)publishLimbJointTargetDefault:(uint64_t)capability;
+ (uint32_t)publishLimbJointTarget:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRWalkerHandGraspClientCpp : UWRObject
+ (uint32_t)executeGraspCandidateDefault:(uint64_t)capability;
+ (uint32_t)executeGraspCandidate:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRWalkerHumanoidTelemetryClientCpp : UWRObject
+ (uint32_t)decodeWalkerTelemetryDefault:(uint64_t)capability;
+ (uint32_t)decodeWalkerTelemetry:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRMujocoUbtechCpp : UWRObject
+ (int)hasNativeMethod:(const char *)name;
+ (int)hasNativeGroup:(const char *)name;
+ (size_t)submitBytes;
+ (int)admitTargetMrad:(int32_t)angleMrad;
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS;
+ (int)verifyProtocol;
@end

@implementation UWRWalkerGaitLifecycleClientCpp
+ (uint32_t)switchWalkerGaitModeDefault:(uint64_t)capability {
    uwrosv2::ubtech::RobotClient c(0u, capability);
    uwrosv2::ubtech::WalkerGaitLifecycleClient sub(c);
    uwrosv2::ubtech::WalkerGaitModeCmd cmd = uwrosv2::ubtech::WalkerGaitModeCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.switch_walker_gait_mode(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)switchWalkerGaitMode:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::ubtech::RobotClient c(0u, capability);
    uwrosv2::ubtech::WalkerGaitModeCmd cmd = uwrosv2::ubtech::WalkerGaitModeCmd::sample();
    cmd.gait_mode_code = f5[0];
    cmd.servo_power_bit = f5[1];
    cmd.walk_step_hz_x10 = f5[2];
    cmd.step_length_mm = f5[3];
    cmd.watchdog_ms = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::ubtech::WalkerGaitModeCmd s = uwrosv2::ubtech::WalkerGaitModeCmd::sample();
    uwrosv2::ubtech::WalkerGaitModeCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::ubtech::WalkerGaitModeCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::ubtech::WalkerGaitModeCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRWalkerLimbMotionClientCpp
+ (uint32_t)publishLimbJointTargetDefault:(uint64_t)capability {
    uwrosv2::ubtech::RobotClient c(0u, capability);
    uwrosv2::ubtech::WalkerLimbMotionClient sub(c);
    uwrosv2::ubtech::WalkerLimbJointCmd cmd = uwrosv2::ubtech::WalkerLimbJointCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.publish_limb_joint_target(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)publishLimbJointTarget:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::ubtech::RobotClient c(0u, capability);
    uwrosv2::ubtech::WalkerLimbJointCmd cmd = uwrosv2::ubtech::WalkerLimbJointCmd::sample();
    cmd.limb_group_code = f5[0];
    cmd.joint_index = f5[1];
    cmd.pos_q_mrad = f5[2];
    cmd.vel_dq_mrad_s = f5[3];
    cmd.stiffness_permille = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::ubtech::WalkerLimbJointCmd s = uwrosv2::ubtech::WalkerLimbJointCmd::sample();
    uwrosv2::ubtech::WalkerLimbJointCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::ubtech::WalkerLimbJointCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::ubtech::WalkerLimbJointCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRWalkerHandGraspClientCpp
+ (uint32_t)executeGraspCandidateDefault:(uint64_t)capability {
    uwrosv2::ubtech::RobotClient c(0u, capability);
    uwrosv2::ubtech::WalkerHandGraspClient sub(c);
    uwrosv2::ubtech::WalkerHandGraspCmd cmd = uwrosv2::ubtech::WalkerHandGraspCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.execute_grasp_candidate(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)executeGraspCandidate:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::ubtech::RobotClient c(0u, capability);
    uwrosv2::ubtech::WalkerHandGraspCmd cmd = uwrosv2::ubtech::WalkerHandGraspCmd::sample();
    cmd.hand_side_code = f5[0];
    cmd.candidate_score_permille = f5[1];
    cmd.grasp_width_um = f5[2];
    cmd.grasp_force_mn = f5[3];
    cmd.object_class_id = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::ubtech::WalkerHandGraspCmd s = uwrosv2::ubtech::WalkerHandGraspCmd::sample();
    uwrosv2::ubtech::WalkerHandGraspCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::ubtech::WalkerHandGraspCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::ubtech::WalkerHandGraspCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRWalkerHumanoidTelemetryClientCpp
+ (uint32_t)decodeWalkerTelemetryDefault:(uint64_t)capability {
    uwrosv2::ubtech::RobotClient c(0u, capability);
    uwrosv2::ubtech::WalkerHumanoidTelemetryClient sub(c);
    uwrosv2::ubtech::WalkerHumanoidTelemetry cmd = uwrosv2::ubtech::WalkerHumanoidTelemetry::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.decode_walker_telemetry(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)decodeWalkerTelemetry:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::ubtech::RobotClient c(0u, capability);
    uwrosv2::ubtech::WalkerHumanoidTelemetry cmd = uwrosv2::ubtech::WalkerHumanoidTelemetry::sample();
    cmd.gait_mode_code = f5[0];
    cmd.batt_soc_pct = f5[1];
    cmd.joint_q_mrad = f5[2];
    cmd.servo_temp_mc = f5[3];
    cmd.grasp_contact_bit = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_feedback_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::ubtech::WalkerHumanoidTelemetry s = uwrosv2::ubtech::WalkerHumanoidTelemetry::sample();
    uwrosv2::ubtech::WalkerHumanoidTelemetry d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::ubtech::WalkerHumanoidTelemetry::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::ubtech::WalkerHumanoidTelemetry::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRMujocoUbtechCpp
+ (int)hasNativeMethod:(const char *)name { return uwrosv2::ubtech::has_native_method(name) ? 1 : 0; }
+ (int)hasNativeGroup:(const char *)name { return uwrosv2::ubtech::has_native_group(name) ? 1 : 0; }
+ (size_t)submitBytes { return uwrosv2::ubtech::MUJOCO_SUBMIT_BYTES; }
+ (int)admitTargetMrad:(int32_t)angleMrad { return uwrosv2::ubtech::mujoco_admit_target_mrad(angleMrad) ? 1 : 0; }
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS {
    return uwrosv2::ubtech::mujoco_compute_pd_milli(targetMrad, qposMrad, qvelMradS);
}
+ (int)verifyProtocol {
    if (![self hasNativeMethod:"WalkerSdk::Connect"] || [self hasNativeMethod:"__wros_nonexistent__"]) return 0;
    if (![self admitTargetMrad:500] || [self admitTargetMrad:2000] || [self computePdMilli:500 qposMrad:100 qvelMradS:200] != 780) return 0;
    uint8_t buf[288]; uint64_t st = 1u, bl = 0u, sq = 0u;
    if (uwrosv2::ubtech::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, buf, 288u) != 288u) return 0;
    if (buf[262] != 0xe0u || buf[263] != 0x3fu) return 0;
    uint8_t r40[40] = {0}; r40[8] = 16u; r40[16] = 7u;
    if (!uwrosv2::ubtech::mujoco_decode_driver_result(r40, 40u, st, bl, sq)) return 0;
    return (st == 0u && bl == 16u && sq == 7u) ? 1 : 0;
}
@end
#endif
