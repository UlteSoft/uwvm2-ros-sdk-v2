#ifndef UWROSV2_OBJC_UBTECH_ROBOT_H
#define UWROSV2_OBJC_UBTECH_ROBOT_H
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/ubtech/robot.h>
#include <uwrosv2/ubtech/Observation.h>

@interface UWRRobotUbtech : UWRObject
+ (uint32_t)defaultVersion;
+ (uint32_t)defaultProfileId;
+ (uint32_t)hostVersion;
+ (uint32_t)hostProfile;
+ (size_t)wireTypeCount;
+ (size_t)profileCount;
+ (size_t)officialRecordCount;
+ (size_t)officialConstantCount;
+ (size_t)routeCount;
+ (size_t)feedbackRouteCount;
+ (size_t)commandRouteCount;
+ (int)hasOfficialRecord:(const char *)name;
+ (int)hasRoute:(const char *)endpoint;
+ (const char *)routeRole:(const char *)endpoint;
+ (uint64_t)agpPageCount:(uint64_t)totalLen pageCap:(uint32_t)pageCap;
+ (int)verifyAgpPaging;
+ (int)verifyObservationRoundTrip;
+ (int)verifyDriverEnvelope;
+ (int)verifyWireRoundTrip;
@end

@implementation UWRRobotUbtech
+ (uint32_t)defaultVersion { return UWROSV2_UBTECH_DEFAULT_VERSION; }
+ (uint32_t)defaultProfileId { return UWROSV2_UBTECH_DEFAULT_PROFILE_ID; }
+ (uint32_t)hostVersion { return uwrosv2_ubtech_client_version(); }
+ (uint32_t)hostProfile { return uwrosv2_ubtech_client_profile(); }
+ (size_t)wireTypeCount { return UWROSV2_UBTECH_WIRE_TYPE_COUNT; }
+ (size_t)profileCount { return UWROSV2_UBTECH_PROFILE_COUNT; }
+ (size_t)officialRecordCount { return UWROSV2_UBTECH_OFFICIAL_RECORD_COUNT; }
+ (size_t)officialConstantCount { return UWROSV2_UBTECH_OFFICIAL_CONSTANT_COUNT; }
+ (size_t)routeCount { return UWROSV2_UBTECH_ROUTE_COUNT; }
+ (size_t)feedbackRouteCount { return UWROSV2_UBTECH_FEEDBACK_ROUTE_COUNT; }
+ (size_t)commandRouteCount { return UWROSV2_UBTECH_COMMAND_ROUTE_COUNT; }
+ (int)hasOfficialRecord:(const char *)name { return uwrosv2_ubtech_has_official_record(name); }
+ (int)hasRoute:(const char *)endpoint { return uwrosv2_ubtech_has_route(endpoint); }
+ (const char *)routeRole:(const char *)endpoint { return uwrosv2_ubtech_route_role(endpoint); }
+ (uint64_t)agpPageCount:(uint64_t)totalLen pageCap:(uint32_t)pageCap { return uwrosv2_ubtech_agp_page_count(totalLen, pageCap); }
+ (int)verifyAgpPaging {
    const uint8_t payload[4] = {0xaaU, 0xbbU, 0xccU, 0xddU};
    uint8_t frame[28];
    size_t n = uwrosv2_ubtech_agp_encode_page(1U, UINT64_C(4), 0U, payload, 4U, frame, sizeof frame);
    if (n != 28U) return 0;
    uwrosv2_ubtech_agp_page_t dec;
    if (!uwrosv2_ubtech_agp_decode_page(frame, n, &dec)) return 0;
    if (dec.flags != 1U || dec.total_len != UINT64_C(4) || dec.page_len != 4U || memcmp(dec.payload, payload, 4U) != 0) return 0;
    frame[0] = 0x42U;
    if (uwrosv2_ubtech_agp_decode_page(frame, n, &dec)) return 0;
    return 1;
}
+ (int)verifyObservationRoundTrip {
    uwrosv2_ubtech_observation_t dec;
    if (!uwrosv2_ubtech_observation_decode(uwrosv2_ubtech_sample_frame, sizeof uwrosv2_ubtech_sample_frame, &dec)) return 0;
    uint8_t buf[sizeof uwrosv2_ubtech_sample_frame];
    size_t n = uwrosv2_ubtech_observation_encode(&dec, buf, sizeof buf);
    if (n != sizeof uwrosv2_ubtech_sample_frame || memcmp(buf, uwrosv2_ubtech_sample_frame, n) != 0) return 0;
    return 1;
}
+ (int)verifyDriverEnvelope {
    const uint8_t payload[4] = {1u, 2u, 3u, 4u};
    uint8_t env[12];
    size_t n = uwrosv2_ubtech_driver_encode_command(UINT64_C(7), payload, sizeof payload, env, sizeof env);
    if (n != 12u) return 0;
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2_ubtech_driver_decode_feedback(env, n, &seq, &back, &blen)) return 0;
    if (seq != UINT64_C(7) || blen != 4u || memcmp(back, payload, 4u) != 0) return 0;
    return 1;
}
+ (int)verifyWireRoundTrip {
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
    uwrosv2_ubtech_client_t client = uwrosv2_ubtech_client_init(0u, UINT64_C(0));
    uint8_t gbuf[sizeof guest + 64u]; uint8_t wbuf[sizeof wire + 64u];
    uint64_t gw = 0u; uint64_t ww = 0u;
    if (uwrosv2_ubtech_client_decode_wire(&client, UINT32_C(1), 0, wire, sizeof wire, gbuf, sizeof gbuf, &gw) != 0u) return 0;
    if (gw != sizeof guest || memcmp(gbuf, guest, sizeof guest) != 0) return 0;
    if (uwrosv2_ubtech_client_encode_wire(&client, UINT32_C(1), 0, gbuf, (size_t)gw, wbuf, sizeof wbuf, &ww) != 0u) return 0;
    if (ww != sizeof wire || memcmp(wbuf, wire, sizeof wire) != 0) return 0;
    uint64_t rw = 0u; uint8_t rb[8] = {0};
    if (uwrosv2_ubtech_client_feedback_submit(&client, guest, sizeof guest, rb, sizeof rb, &rw) == 0u) return 0;
    return 1;
}
@end

@interface UWRWalkerGaitLifecycleClient : UWRObject
+ (uint32_t)switchWalkerGaitModeDefault:(uint64_t)capability;
+ (uint32_t)switchWalkerGaitMode:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateSample;
@end

@interface UWRWalkerLimbMotionClient : UWRObject
+ (uint32_t)publishLimbJointTargetDefault:(uint64_t)capability;
+ (uint32_t)publishLimbJointTarget:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateSample;
@end

@interface UWRWalkerHandGraspClient : UWRObject
+ (uint32_t)executeGraspCandidateDefault:(uint64_t)capability;
+ (uint32_t)executeGraspCandidate:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateSample;
@end

@interface UWRWalkerHumanoidTelemetryClient : UWRObject
+ (uint32_t)decodeWalkerTelemetryDefault:(uint64_t)capability;
+ (uint32_t)decodeWalkerTelemetry:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateSample;
@end

@interface UWRMujocoUbtech : UWRObject
+ (int)hasNativeMethod:(const char *)name;
+ (int)hasNativeGroup:(const char *)name;
+ (size_t)submitBytes;
+ (size_t)resultBytes;
+ (int)admitTargetMrad:(int32_t)angleMrad;
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS;
+ (size_t)encodeDriverSubmit:(uint64_t)seq deadlineNs:(uint64_t)deadlineNs angleMrad:(int32_t)angleMrad out:(uint8_t *)out cap:(size_t)cap;
+ (int)decodeDriverResult:(const uint8_t *)frame len:(size_t)len statusOut:(uint64_t *)statusOut bodyLenOut:(uint64_t *)bodyLenOut seqOut:(uint64_t *)seqOut;
+ (int)verifyProtocol;
@end

@implementation UWRWalkerGaitLifecycleClient
+ (uint32_t)switchWalkerGaitModeDefault:(uint64_t)capability {
    uwrosv2_ubtech_client_t c = uwrosv2_ubtech_client_init(0u, capability);
    uwrosv2_ubtech_walker_gait_lifecycle_client_t sub = uwrosv2_ubtech_walker_gait_lifecycle_client_init(&c);
    uwrosv2_ubtech_walker_gait_mode_cmd_t rec = uwrosv2_ubtech_walker_gait_mode_cmd_sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return uwrosv2_ubtech_walker_gait_lifecycle_client_switch_walker_gait_mode(&sub, &rec, rb, sizeof rb, &rw);
}
+ (uint32_t)switchWalkerGaitMode:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2_ubtech_client_t c = uwrosv2_ubtech_client_init(0u, capability);
    uwrosv2_ubtech_walker_gait_lifecycle_client_t sub = uwrosv2_ubtech_walker_gait_lifecycle_client_init(&c);
    sub.next_seq = seq;
    uwrosv2_ubtech_walker_gait_mode_cmd_t rec = { f5[0], f5[1], f5[2], f5[3], f5[4] };
    return uwrosv2_ubtech_walker_gait_lifecycle_client_switch_walker_gait_mode(&sub, &rec, dst, cap, writtenOut);
}
+ (int)validateSample {
    uwrosv2_ubtech_walker_gait_mode_cmd_t s = uwrosv2_ubtech_walker_gait_mode_cmd_sample(); uwrosv2_ubtech_walker_gait_mode_cmd_t d;
    uint8_t w[24];
    if (uwrosv2_ubtech_walker_gait_mode_cmd_encode(&s, w, sizeof w) != 24u) return 0;
    if (!uwrosv2_ubtech_walker_gait_mode_cmd_decode(w, sizeof w, &d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2_ubtech_walker_gait_mode_cmd_decode(w, sizeof w, &d)) return 0;
    return 1;
}
@end

@implementation UWRWalkerLimbMotionClient
+ (uint32_t)publishLimbJointTargetDefault:(uint64_t)capability {
    uwrosv2_ubtech_client_t c = uwrosv2_ubtech_client_init(0u, capability);
    uwrosv2_ubtech_walker_limb_motion_client_t sub = uwrosv2_ubtech_walker_limb_motion_client_init(&c);
    uwrosv2_ubtech_walker_limb_joint_cmd_t rec = uwrosv2_ubtech_walker_limb_joint_cmd_sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return uwrosv2_ubtech_walker_limb_motion_client_publish_limb_joint_target(&sub, &rec, rb, sizeof rb, &rw);
}
+ (uint32_t)publishLimbJointTarget:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2_ubtech_client_t c = uwrosv2_ubtech_client_init(0u, capability);
    uwrosv2_ubtech_walker_limb_motion_client_t sub = uwrosv2_ubtech_walker_limb_motion_client_init(&c);
    sub.next_seq = seq;
    uwrosv2_ubtech_walker_limb_joint_cmd_t rec = { f5[0], f5[1], f5[2], f5[3], f5[4] };
    return uwrosv2_ubtech_walker_limb_motion_client_publish_limb_joint_target(&sub, &rec, dst, cap, writtenOut);
}
+ (int)validateSample {
    uwrosv2_ubtech_walker_limb_joint_cmd_t s = uwrosv2_ubtech_walker_limb_joint_cmd_sample(); uwrosv2_ubtech_walker_limb_joint_cmd_t d;
    uint8_t w[24];
    if (uwrosv2_ubtech_walker_limb_joint_cmd_encode(&s, w, sizeof w) != 24u) return 0;
    if (!uwrosv2_ubtech_walker_limb_joint_cmd_decode(w, sizeof w, &d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2_ubtech_walker_limb_joint_cmd_decode(w, sizeof w, &d)) return 0;
    return 1;
}
@end

@implementation UWRWalkerHandGraspClient
+ (uint32_t)executeGraspCandidateDefault:(uint64_t)capability {
    uwrosv2_ubtech_client_t c = uwrosv2_ubtech_client_init(0u, capability);
    uwrosv2_ubtech_walker_hand_grasp_client_t sub = uwrosv2_ubtech_walker_hand_grasp_client_init(&c);
    uwrosv2_ubtech_walker_hand_grasp_cmd_t rec = uwrosv2_ubtech_walker_hand_grasp_cmd_sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return uwrosv2_ubtech_walker_hand_grasp_client_execute_grasp_candidate(&sub, &rec, rb, sizeof rb, &rw);
}
+ (uint32_t)executeGraspCandidate:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2_ubtech_client_t c = uwrosv2_ubtech_client_init(0u, capability);
    uwrosv2_ubtech_walker_hand_grasp_client_t sub = uwrosv2_ubtech_walker_hand_grasp_client_init(&c);
    sub.next_seq = seq;
    uwrosv2_ubtech_walker_hand_grasp_cmd_t rec = { f5[0], f5[1], f5[2], f5[3], f5[4] };
    return uwrosv2_ubtech_walker_hand_grasp_client_execute_grasp_candidate(&sub, &rec, dst, cap, writtenOut);
}
+ (int)validateSample {
    uwrosv2_ubtech_walker_hand_grasp_cmd_t s = uwrosv2_ubtech_walker_hand_grasp_cmd_sample(); uwrosv2_ubtech_walker_hand_grasp_cmd_t d;
    uint8_t w[24];
    if (uwrosv2_ubtech_walker_hand_grasp_cmd_encode(&s, w, sizeof w) != 24u) return 0;
    if (!uwrosv2_ubtech_walker_hand_grasp_cmd_decode(w, sizeof w, &d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2_ubtech_walker_hand_grasp_cmd_decode(w, sizeof w, &d)) return 0;
    return 1;
}
@end

@implementation UWRWalkerHumanoidTelemetryClient
+ (uint32_t)decodeWalkerTelemetryDefault:(uint64_t)capability {
    uwrosv2_ubtech_client_t c = uwrosv2_ubtech_client_init(0u, capability);
    uwrosv2_ubtech_walker_humanoid_telemetry_client_t sub = uwrosv2_ubtech_walker_humanoid_telemetry_client_init(&c);
    uwrosv2_ubtech_walker_humanoid_telemetry_t rec = uwrosv2_ubtech_walker_humanoid_telemetry_sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return uwrosv2_ubtech_walker_humanoid_telemetry_client_decode_walker_telemetry(&sub, &rec, rb, sizeof rb, &rw);
}
+ (uint32_t)decodeWalkerTelemetry:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2_ubtech_client_t c = uwrosv2_ubtech_client_init(0u, capability);
    uwrosv2_ubtech_walker_humanoid_telemetry_client_t sub = uwrosv2_ubtech_walker_humanoid_telemetry_client_init(&c);
    sub.next_seq = seq;
    uwrosv2_ubtech_walker_humanoid_telemetry_t rec = { f5[0], f5[1], f5[2], f5[3], f5[4] };
    return uwrosv2_ubtech_walker_humanoid_telemetry_client_decode_walker_telemetry(&sub, &rec, dst, cap, writtenOut);
}
+ (int)validateSample {
    uwrosv2_ubtech_walker_humanoid_telemetry_t s = uwrosv2_ubtech_walker_humanoid_telemetry_sample(); uwrosv2_ubtech_walker_humanoid_telemetry_t d;
    uint8_t w[24];
    if (uwrosv2_ubtech_walker_humanoid_telemetry_encode(&s, w, sizeof w) != 24u) return 0;
    if (!uwrosv2_ubtech_walker_humanoid_telemetry_decode(w, sizeof w, &d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2_ubtech_walker_humanoid_telemetry_decode(w, sizeof w, &d)) return 0;
    return 1;
}
@end

@implementation UWRMujocoUbtech
+ (int)hasNativeMethod:(const char *)name { return uwrosv2_ubtech_has_native_method(name); }
+ (int)hasNativeGroup:(const char *)name { return uwrosv2_ubtech_has_native_group(name); }
+ (size_t)submitBytes { return UWROSV2_UBTECH_MUJOCO_SUBMIT_BYTES; }
+ (size_t)resultBytes { return UWROSV2_UBTECH_MUJOCO_RESULT_BYTES; }
+ (int)admitTargetMrad:(int32_t)angleMrad { return uwrosv2_ubtech_mujoco_admit_target_mrad(angleMrad); }
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS {
    return uwrosv2_ubtech_mujoco_compute_pd_milli(targetMrad, qposMrad, qvelMradS);
}
+ (size_t)encodeDriverSubmit:(uint64_t)seq deadlineNs:(uint64_t)deadlineNs angleMrad:(int32_t)angleMrad out:(uint8_t *)out cap:(size_t)cap {
    return uwrosv2_ubtech_mujoco_encode_driver_submit(seq, deadlineNs, angleMrad, out, cap);
}
+ (int)decodeDriverResult:(const uint8_t *)frame len:(size_t)len statusOut:(uint64_t *)statusOut bodyLenOut:(uint64_t *)bodyLenOut seqOut:(uint64_t *)seqOut {
    return uwrosv2_ubtech_mujoco_decode_driver_result(frame, len, statusOut, bodyLenOut, seqOut);
}
+ (int)verifyProtocol {
    if (![self hasNativeMethod:"WalkerSdk::Connect"] || [self hasNativeMethod:"__wros_nonexistent__"]) return 0;
    if (![self hasNativeGroup:"grab_demo_msgs"]) return 0;
    if (![self admitTargetMrad:500] || [self admitTargetMrad:2000]) return 0;
    if ([self computePdMilli:500 qposMrad:100 qvelMradS:200] != 780) return 0;
    uint8_t buf[288];
    if ([self encodeDriverSubmit:UINT64_C(7) deadlineNs:UINT64_C(1000000) angleMrad:2000 out:buf cap:288u] != 0u) return 0;
    if ([self encodeDriverSubmit:UINT64_C(7) deadlineNs:UINT64_C(1000000) angleMrad:500 out:buf cap:288u] != 288u) return 0;
    if (buf[262] != 0xe0u || buf[263] != 0x3fu) return 0;
    uint8_t r40[40] = {0}; r40[8] = 16u; r40[16] = 7u;
    uint64_t st = 1u, bl = 0u, sq = 0u;
    if (![self decodeDriverResult:r40 len:40u statusOut:&st bodyLenOut:&bl seqOut:&sq]) return 0;
    if (st != 0u || bl != 16u || sq != 7u) return 0;
    return 1;
}
@end
#endif
