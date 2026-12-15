#ifndef UWROSV2_OBJCPP_AGIBOT_ROBOT_HH
#define UWROSV2_OBJCPP_AGIBOT_ROBOT_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/agibot/robot.hpp>
#include <uwrosv2/agibot/Observation.hh>

@interface UWRRobotAgibotCpp : UWRObject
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

@implementation UWRRobotAgibotCpp
+ (uint32_t)defaultVersion { return uwrosv2::agibot::DEFAULT_VERSION; }
+ (uint32_t)defaultProfileId { return uwrosv2::agibot::DEFAULT_PROFILE_ID; }
+ (uint32_t)hostVersion { uwrosv2::agibot::RobotClient c; return c.version(); }
+ (uint32_t)hostProfile { uwrosv2::agibot::RobotClient c; return c.profile(); }
+ (size_t)wireTypeCount { return uwrosv2::agibot::WIRE_TYPE_COUNT; }
+ (size_t)officialRecordCount { return uwrosv2::agibot::OFFICIAL_RECORD_COUNT; }
+ (size_t)routeCount { return uwrosv2::agibot::ROUTE_COUNT; }
+ (size_t)feedbackRouteCount { return uwrosv2::agibot::FEEDBACK_ROUTE_COUNT; }
+ (size_t)commandRouteCount { return uwrosv2::agibot::COMMAND_ROUTE_COUNT; }
+ (int)hasOfficialRecord:(const char *)name { return uwrosv2::agibot::has_official_record(name) ? 1 : 0; }
+ (int)hasRoute:(const char *)endpoint { return uwrosv2::agibot::has_route(endpoint) ? 1 : 0; }
+ (const char *)routeRole:(const char *)endpoint { return uwrosv2::agibot::route_role(endpoint); }
+ (uint64_t)agpPageCount:(uint64_t)totalLen pageCap:(uint32_t)pageCap { return uwrosv2::agibot::agp_page_count(totalLen, pageCap); }
+ (int)verifyAgpPaging {
    const uint8_t payload[4] = {0xaaU, 0xbbU, 0xccU, 0xddU}; uint8_t frame[28];
    if (uwrosv2::agibot::AgpPage::encode(1u, UINT64_C(4), 0u, payload, 4u, frame, sizeof frame) != 28u) return 0;
    uwrosv2::agibot::AgpPage dec;
    if (!uwrosv2::agibot::AgpPage::decode(frame, sizeof frame, dec) || dec.flags != 1u || dec.total_len != UINT64_C(4) || memcmp(dec.payload, payload, 4u) != 0) return 0;
    frame[0] = 0x42u;
    if (uwrosv2::agibot::AgpPage::decode(frame, sizeof frame, dec)) return 0;
    return 1;
}
+ (int)verifyAll {
    static const uint8_t sample[] = {
        0x00, 0x01, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d,
        0x65, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0xe0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xd0, 0xbf,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xfc, 0x3f, 0x01, 0x01
    };
    uwrosv2::agibot::RobotClient client;
    uwrosv2::agibot::ObservationRecord obs;
    if (!client.decode_observation(sample, sizeof sample, obs)) return 0;
    uint8_t encoded[sizeof sample];
    if (client.encode_observation(obs, encoded, sizeof encoded) != sizeof sample) return 0;
    if (memcmp(encoded, sample, sizeof sample) != 0) return 0;
    const uint8_t payload[4] = {1u, 2u, 3u, 4u}; uint8_t env[12];
    size_t elen = uwrosv2::agibot::DriverEnvelope::encode_command(UINT64_C(7), payload, 4u, env, sizeof env);
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2::agibot::DriverEnvelope::decode_feedback(env, elen, seq, &back, &blen)) return 0;
    if (seq != UINT64_C(7) || blen != 4u || memcmp(back, payload, 4u) != 0) return 0;
    static const uint8_t guest[] = {
        0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0x6f, 0x6b, 0x00, 0x01, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00
    };
    static const uint8_t wire[] = {
        0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00,
        0x6f, 0x6b, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    };
    uint8_t gbuf[sizeof guest + 64u]; uint8_t wbuf[sizeof wire + 64u];
    uint64_t gw = 0u; uint64_t ww = 0u;
    if (client.decode_wire(UINT32_C(29535449), false, wire, sizeof wire, gbuf, sizeof gbuf, &gw) != 0u) return 0;
    if (gw != sizeof guest || memcmp(gbuf, guest, sizeof guest) != 0) return 0;
    if (client.encode_wire(UINT32_C(29535449), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) return 0;
    if (ww != sizeof wire || memcmp(wbuf, wire, sizeof wire) != 0) return 0;
    uint64_t rw = 0u; uint8_t rb[8] = {0};
    if (client.feedback_submit(guest, sizeof guest, rb, sizeof rb, &rw) == 0u) return 0;
    return 1;
}
@end

@interface UWRAimdkLifecycleClientCpp : UWRObject
+ (uint32_t)transitionMcActionDefault:(uint64_t)capability;
+ (uint32_t)transitionMcAction:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRAimdkWholeBodyMotionClientCpp : UWRObject
+ (uint32_t)publishWholeBodyJointsDefault:(uint64_t)capability;
+ (uint32_t)publishWholeBodyJoints:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRAimdkDexHandEffectorClientCpp : UWRObject
+ (uint32_t)setDexHandGraspDefault:(uint64_t)capability;
+ (uint32_t)setDexHandGrasp:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRAimdkSystemTelemetryClientCpp : UWRObject
+ (uint32_t)decodeSystemTelemetryDefault:(uint64_t)capability;
+ (uint32_t)decodeSystemTelemetry:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRMujocoAgibotCpp : UWRObject
+ (int)hasNativeMethod:(const char *)name;
+ (int)hasNativeGroup:(const char *)name;
+ (size_t)submitBytes;
+ (int)admitTargetMrad:(int32_t)angleMrad;
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS;
+ (int)verifyProtocol;
@end

@implementation UWRAimdkLifecycleClientCpp
+ (uint32_t)transitionMcActionDefault:(uint64_t)capability {
    uwrosv2::agibot::RobotClient c(0u, capability);
    uwrosv2::agibot::AimdkLifecycleClient sub(c);
    uwrosv2::agibot::AimdkLifecycleCmd cmd = uwrosv2::agibot::AimdkLifecycleCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.transition_mc_action(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)transitionMcAction:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::agibot::RobotClient c(0u, capability);
    uwrosv2::agibot::AimdkLifecycleCmd cmd = uwrosv2::agibot::AimdkLifecycleCmd::sample();
    cmd.action_mode_code = f5[0];
    cmd.power_domain_idx = f5[1];
    cmd.enable_motion_bit = f5[2];
    cmd.head_follow_bit = f5[3];
    cmd.watchdog_ms = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::agibot::AimdkLifecycleCmd s = uwrosv2::agibot::AimdkLifecycleCmd::sample();
    uwrosv2::agibot::AimdkLifecycleCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::agibot::AimdkLifecycleCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::agibot::AimdkLifecycleCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRAimdkWholeBodyMotionClientCpp
+ (uint32_t)publishWholeBodyJointsDefault:(uint64_t)capability {
    uwrosv2::agibot::RobotClient c(0u, capability);
    uwrosv2::agibot::AimdkWholeBodyMotionClient sub(c);
    uwrosv2::agibot::AimdkWholeBodyJointCmd cmd = uwrosv2::agibot::AimdkWholeBodyJointCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.publish_whole_body_joints(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)publishWholeBodyJoints:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::agibot::RobotClient c(0u, capability);
    uwrosv2::agibot::AimdkWholeBodyJointCmd cmd = uwrosv2::agibot::AimdkWholeBodyJointCmd::sample();
    cmd.limb_group_idx = f5[0];
    cmd.joint_slot_idx = f5[1];
    cmd.pos_target_mrad = f5[2];
    cmd.vel_limit_mrad_s = f5[3];
    cmd.effort_limit_mnm = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::agibot::AimdkWholeBodyJointCmd s = uwrosv2::agibot::AimdkWholeBodyJointCmd::sample();
    uwrosv2::agibot::AimdkWholeBodyJointCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::agibot::AimdkWholeBodyJointCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::agibot::AimdkWholeBodyJointCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRAimdkDexHandEffectorClientCpp
+ (uint32_t)setDexHandGraspDefault:(uint64_t)capability {
    uwrosv2::agibot::RobotClient c(0u, capability);
    uwrosv2::agibot::AimdkDexHandEffectorClient sub(c);
    uwrosv2::agibot::AimdkDexHandCmd cmd = uwrosv2::agibot::AimdkDexHandCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.set_dex_hand_grasp(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)setDexHandGrasp:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::agibot::RobotClient c(0u, capability);
    uwrosv2::agibot::AimdkDexHandCmd cmd = uwrosv2::agibot::AimdkDexHandCmd::sample();
    cmd.hand_side_code = f5[0];
    cmd.finger_mask = f5[1];
    cmd.closure_permille = f5[2];
    cmd.speed_permille = f5[3];
    cmd.tactile_cap_mn = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::agibot::AimdkDexHandCmd s = uwrosv2::agibot::AimdkDexHandCmd::sample();
    uwrosv2::agibot::AimdkDexHandCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::agibot::AimdkDexHandCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::agibot::AimdkDexHandCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRAimdkSystemTelemetryClientCpp
+ (uint32_t)decodeSystemTelemetryDefault:(uint64_t)capability {
    uwrosv2::agibot::RobotClient c(0u, capability);
    uwrosv2::agibot::AimdkSystemTelemetryClient sub(c);
    uwrosv2::agibot::AimdkSystemTelemetry cmd = uwrosv2::agibot::AimdkSystemTelemetry::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.decode_system_telemetry(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)decodeSystemTelemetry:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::agibot::RobotClient c(0u, capability);
    uwrosv2::agibot::AimdkSystemTelemetry cmd = uwrosv2::agibot::AimdkSystemTelemetry::sample();
    cmd.system_state_code = f5[0];
    cmd.active_dof_cnt = f5[1];
    cmd.pack_voltage_mv = f5[2];
    cmd.joint_pos_mrad = f5[3];
    cmd.safety_fault_mask = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_feedback_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::agibot::AimdkSystemTelemetry s = uwrosv2::agibot::AimdkSystemTelemetry::sample();
    uwrosv2::agibot::AimdkSystemTelemetry d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::agibot::AimdkSystemTelemetry::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::agibot::AimdkSystemTelemetry::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRMujocoAgibotCpp
+ (int)hasNativeMethod:(const char *)name { return uwrosv2::agibot::has_native_method(name) ? 1 : 0; }
+ (int)hasNativeGroup:(const char *)name { return uwrosv2::agibot::has_native_group(name) ? 1 : 0; }
+ (size_t)submitBytes { return uwrosv2::agibot::MUJOCO_SUBMIT_BYTES; }
+ (int)admitTargetMrad:(int32_t)angleMrad { return uwrosv2::agibot::mujoco_admit_target_mrad(angleMrad) ? 1 : 0; }
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS {
    return uwrosv2::agibot::mujoco_compute_pd_milli(targetMrad, qposMrad, qvelMradS);
}
+ (int)verifyProtocol {
    if (![self hasNativeMethod:"AimdkClient::GetMcAction"] || [self hasNativeMethod:"__wros_nonexistent__"]) return 0;
    if (![self admitTargetMrad:500] || [self admitTargetMrad:2000] || [self computePdMilli:500 qposMrad:100 qvelMradS:200] != 780) return 0;
    uint8_t buf[288]; uint64_t st = 1u, bl = 0u, sq = 0u;
    if (uwrosv2::agibot::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, buf, 288u) != 288u) return 0;
    if (buf[262] != 0xe0u || buf[263] != 0x3fu) return 0;
    uint8_t r40[40] = {0}; r40[8] = 16u; r40[16] = 7u;
    if (!uwrosv2::agibot::mujoco_decode_driver_result(r40, 40u, st, bl, sq)) return 0;
    return (st == 0u && bl == 16u && sq == 7u) ? 1 : 0;
}
@end
#endif
