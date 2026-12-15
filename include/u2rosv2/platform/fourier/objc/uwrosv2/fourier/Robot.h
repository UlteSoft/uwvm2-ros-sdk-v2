#ifndef UWROSV2_OBJC_FOURIER_ROBOT_H
#define UWROSV2_OBJC_FOURIER_ROBOT_H
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/fourier/robot.h>
#include <uwrosv2/fourier/Observation.h>

@interface UWRRobotFourier : UWRObject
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

@implementation UWRRobotFourier
+ (uint32_t)defaultVersion { return UWROSV2_FOURIER_DEFAULT_VERSION; }
+ (uint32_t)defaultProfileId { return UWROSV2_FOURIER_DEFAULT_PROFILE_ID; }
+ (uint32_t)hostVersion { return uwrosv2_fourier_client_version(); }
+ (uint32_t)hostProfile { return uwrosv2_fourier_client_profile(); }
+ (size_t)wireTypeCount { return UWROSV2_FOURIER_WIRE_TYPE_COUNT; }
+ (size_t)profileCount { return UWROSV2_FOURIER_PROFILE_COUNT; }
+ (size_t)officialRecordCount { return UWROSV2_FOURIER_OFFICIAL_RECORD_COUNT; }
+ (size_t)officialConstantCount { return UWROSV2_FOURIER_OFFICIAL_CONSTANT_COUNT; }
+ (size_t)routeCount { return UWROSV2_FOURIER_ROUTE_COUNT; }
+ (size_t)feedbackRouteCount { return UWROSV2_FOURIER_FEEDBACK_ROUTE_COUNT; }
+ (size_t)commandRouteCount { return UWROSV2_FOURIER_COMMAND_ROUTE_COUNT; }
+ (int)hasOfficialRecord:(const char *)name { return uwrosv2_fourier_has_official_record(name); }
+ (int)hasRoute:(const char *)endpoint { return uwrosv2_fourier_has_route(endpoint); }
+ (const char *)routeRole:(const char *)endpoint { return uwrosv2_fourier_route_role(endpoint); }
+ (uint64_t)agpPageCount:(uint64_t)totalLen pageCap:(uint32_t)pageCap { return uwrosv2_fourier_agp_page_count(totalLen, pageCap); }
+ (int)verifyAgpPaging {
    const uint8_t payload[4] = {0xaaU, 0xbbU, 0xccU, 0xddU};
    uint8_t frame[28];
    size_t n = uwrosv2_fourier_agp_encode_page(1U, UINT64_C(4), 0U, payload, 4U, frame, sizeof frame);
    if (n != 28U) return 0;
    uwrosv2_fourier_agp_page_t dec;
    if (!uwrosv2_fourier_agp_decode_page(frame, n, &dec)) return 0;
    if (dec.flags != 1U || dec.total_len != UINT64_C(4) || dec.page_len != 4U || memcmp(dec.payload, payload, 4U) != 0) return 0;
    frame[0] = 0x42U;
    if (uwrosv2_fourier_agp_decode_page(frame, n, &dec)) return 0;
    return 1;
}
+ (int)verifyObservationRoundTrip {
    uwrosv2_fourier_observation_t dec;
    if (!uwrosv2_fourier_observation_decode(uwrosv2_fourier_sample_frame, sizeof uwrosv2_fourier_sample_frame, &dec)) return 0;
    uint8_t buf[sizeof uwrosv2_fourier_sample_frame];
    size_t n = uwrosv2_fourier_observation_encode(&dec, buf, sizeof buf);
    if (n != sizeof uwrosv2_fourier_sample_frame || memcmp(buf, uwrosv2_fourier_sample_frame, n) != 0) return 0;
    return 1;
}
+ (int)verifyDriverEnvelope {
    const uint8_t payload[4] = {1u, 2u, 3u, 4u};
    uint8_t env[12];
    size_t n = uwrosv2_fourier_driver_encode_command(UINT64_C(7), payload, sizeof payload, env, sizeof env);
    if (n != 12u) return 0;
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2_fourier_driver_decode_feedback(env, n, &seq, &back, &blen)) return 0;
    if (seq != UINT64_C(7) || blen != 4u || memcmp(back, payload, 4u) != 0) return 0;
    return 1;
}
+ (int)verifyWireRoundTrip {
    static const uint8_t guest[] = {
        0x00, 0x00, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0x6f, 0x6b, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0x6f,
        0x6b, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00
    };
    static const uint8_t wire[] = {
        0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00,
        0x6f, 0x6b, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0x6f, 0x6b, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00
    };
    uwrosv2_fourier_client_t client = uwrosv2_fourier_client_init(0u, UINT64_C(0));
    uint8_t gbuf[sizeof guest + 64u]; uint8_t wbuf[sizeof wire + 64u];
    uint64_t gw = 0u; uint64_t ww = 0u;
    if (uwrosv2_fourier_client_decode_wire(&client, UINT32_C(55612778), 0, wire, sizeof wire, gbuf, sizeof gbuf, &gw) != 0u) return 0;
    if (gw != sizeof guest || memcmp(gbuf, guest, sizeof guest) != 0) return 0;
    if (uwrosv2_fourier_client_encode_wire(&client, UINT32_C(55612778), 0, gbuf, (size_t)gw, wbuf, sizeof wbuf, &ww) != 0u) return 0;
    if (ww != sizeof wire || memcmp(wbuf, wire, sizeof wire) != 0) return 0;
    uint64_t rw = 0u; uint8_t rb[8] = {0};
    if (uwrosv2_fourier_client_feedback_submit(&client, guest, sizeof guest, rb, sizeof rb, &rw) == 0u) return 0;
    return 1;
}
@end

@interface UWRFourierFsmLifecycleClient : UWRObject
+ (uint32_t)setAuroraFsmStateDefault:(uint64_t)capability;
+ (uint32_t)setAuroraFsmState:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateSample;
@end

@interface UWRFourierWholeBodyPdClient : UWRObject
+ (uint32_t)setJointPdCommandDefault:(uint64_t)capability;
+ (uint32_t)setJointPdCommand:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateSample;
@end

@interface UWRFourierDexHandClient : UWRObject
+ (uint32_t)setDexHandFingersDefault:(uint64_t)capability;
+ (uint32_t)setDexHandFingers:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateSample;
@end

@interface UWRFourierAuroraTelemetryClient : UWRObject
+ (uint32_t)decodeAuroraStateDefault:(uint64_t)capability;
+ (uint32_t)decodeAuroraState:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateSample;
@end

@interface UWRMujocoFourier : UWRObject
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

@implementation UWRFourierFsmLifecycleClient
+ (uint32_t)setAuroraFsmStateDefault:(uint64_t)capability {
    uwrosv2_fourier_client_t c = uwrosv2_fourier_client_init(0u, capability);
    uwrosv2_fourier_fourier_fsm_lifecycle_client_t sub = uwrosv2_fourier_fourier_fsm_lifecycle_client_init(&c);
    uwrosv2_fourier_fourier_fsm_state_cmd_t rec = uwrosv2_fourier_fourier_fsm_state_cmd_sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return uwrosv2_fourier_fourier_fsm_lifecycle_client_set_aurora_fsm_state(&sub, &rec, rb, sizeof rb, &rw);
}
+ (uint32_t)setAuroraFsmState:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2_fourier_client_t c = uwrosv2_fourier_client_init(0u, capability);
    uwrosv2_fourier_fourier_fsm_lifecycle_client_t sub = uwrosv2_fourier_fourier_fsm_lifecycle_client_init(&c);
    sub.next_seq = seq;
    uwrosv2_fourier_fourier_fsm_state_cmd_t rec = { f5[0], f5[1], f5[2], f5[3], f5[4] };
    return uwrosv2_fourier_fourier_fsm_lifecycle_client_set_aurora_fsm_state(&sub, &rec, dst, cap, writtenOut);
}
+ (int)validateSample {
    uwrosv2_fourier_fourier_fsm_state_cmd_t s = uwrosv2_fourier_fourier_fsm_state_cmd_sample(); uwrosv2_fourier_fourier_fsm_state_cmd_t d;
    uint8_t w[24];
    if (uwrosv2_fourier_fourier_fsm_state_cmd_encode(&s, w, sizeof w) != 24u) return 0;
    if (!uwrosv2_fourier_fourier_fsm_state_cmd_decode(w, sizeof w, &d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2_fourier_fourier_fsm_state_cmd_decode(w, sizeof w, &d)) return 0;
    return 1;
}
@end

@implementation UWRFourierWholeBodyPdClient
+ (uint32_t)setJointPdCommandDefault:(uint64_t)capability {
    uwrosv2_fourier_client_t c = uwrosv2_fourier_client_init(0u, capability);
    uwrosv2_fourier_fourier_whole_body_pd_client_t sub = uwrosv2_fourier_fourier_whole_body_pd_client_init(&c);
    uwrosv2_fourier_fourier_whole_body_pd_cmd_t rec = uwrosv2_fourier_fourier_whole_body_pd_cmd_sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return uwrosv2_fourier_fourier_whole_body_pd_client_set_joint_pd_command(&sub, &rec, rb, sizeof rb, &rw);
}
+ (uint32_t)setJointPdCommand:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2_fourier_client_t c = uwrosv2_fourier_client_init(0u, capability);
    uwrosv2_fourier_fourier_whole_body_pd_client_t sub = uwrosv2_fourier_fourier_whole_body_pd_client_init(&c);
    sub.next_seq = seq;
    uwrosv2_fourier_fourier_whole_body_pd_cmd_t rec = { f5[0], f5[1], f5[2], f5[3], f5[4] };
    return uwrosv2_fourier_fourier_whole_body_pd_client_set_joint_pd_command(&sub, &rec, dst, cap, writtenOut);
}
+ (int)validateSample {
    uwrosv2_fourier_fourier_whole_body_pd_cmd_t s = uwrosv2_fourier_fourier_whole_body_pd_cmd_sample(); uwrosv2_fourier_fourier_whole_body_pd_cmd_t d;
    uint8_t w[24];
    if (uwrosv2_fourier_fourier_whole_body_pd_cmd_encode(&s, w, sizeof w) != 24u) return 0;
    if (!uwrosv2_fourier_fourier_whole_body_pd_cmd_decode(w, sizeof w, &d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2_fourier_fourier_whole_body_pd_cmd_decode(w, sizeof w, &d)) return 0;
    return 1;
}
@end

@implementation UWRFourierDexHandClient
+ (uint32_t)setDexHandFingersDefault:(uint64_t)capability {
    uwrosv2_fourier_client_t c = uwrosv2_fourier_client_init(0u, capability);
    uwrosv2_fourier_fourier_dex_hand_client_t sub = uwrosv2_fourier_fourier_dex_hand_client_init(&c);
    uwrosv2_fourier_fourier_dex_hand_cmd_t rec = uwrosv2_fourier_fourier_dex_hand_cmd_sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return uwrosv2_fourier_fourier_dex_hand_client_set_dex_hand_fingers(&sub, &rec, rb, sizeof rb, &rw);
}
+ (uint32_t)setDexHandFingers:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2_fourier_client_t c = uwrosv2_fourier_client_init(0u, capability);
    uwrosv2_fourier_fourier_dex_hand_client_t sub = uwrosv2_fourier_fourier_dex_hand_client_init(&c);
    sub.next_seq = seq;
    uwrosv2_fourier_fourier_dex_hand_cmd_t rec = { f5[0], f5[1], f5[2], f5[3], f5[4] };
    return uwrosv2_fourier_fourier_dex_hand_client_set_dex_hand_fingers(&sub, &rec, dst, cap, writtenOut);
}
+ (int)validateSample {
    uwrosv2_fourier_fourier_dex_hand_cmd_t s = uwrosv2_fourier_fourier_dex_hand_cmd_sample(); uwrosv2_fourier_fourier_dex_hand_cmd_t d;
    uint8_t w[24];
    if (uwrosv2_fourier_fourier_dex_hand_cmd_encode(&s, w, sizeof w) != 24u) return 0;
    if (!uwrosv2_fourier_fourier_dex_hand_cmd_decode(w, sizeof w, &d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2_fourier_fourier_dex_hand_cmd_decode(w, sizeof w, &d)) return 0;
    return 1;
}
@end

@implementation UWRFourierAuroraTelemetryClient
+ (uint32_t)decodeAuroraStateDefault:(uint64_t)capability {
    uwrosv2_fourier_client_t c = uwrosv2_fourier_client_init(0u, capability);
    uwrosv2_fourier_fourier_aurora_telemetry_client_t sub = uwrosv2_fourier_fourier_aurora_telemetry_client_init(&c);
    uwrosv2_fourier_fourier_aurora_telemetry_t rec = uwrosv2_fourier_fourier_aurora_telemetry_sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return uwrosv2_fourier_fourier_aurora_telemetry_client_decode_aurora_state(&sub, &rec, rb, sizeof rb, &rw);
}
+ (uint32_t)decodeAuroraState:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2_fourier_client_t c = uwrosv2_fourier_client_init(0u, capability);
    uwrosv2_fourier_fourier_aurora_telemetry_client_t sub = uwrosv2_fourier_fourier_aurora_telemetry_client_init(&c);
    sub.next_seq = seq;
    uwrosv2_fourier_fourier_aurora_telemetry_t rec = { f5[0], f5[1], f5[2], f5[3], f5[4] };
    return uwrosv2_fourier_fourier_aurora_telemetry_client_decode_aurora_state(&sub, &rec, dst, cap, writtenOut);
}
+ (int)validateSample {
    uwrosv2_fourier_fourier_aurora_telemetry_t s = uwrosv2_fourier_fourier_aurora_telemetry_sample(); uwrosv2_fourier_fourier_aurora_telemetry_t d;
    uint8_t w[24];
    if (uwrosv2_fourier_fourier_aurora_telemetry_encode(&s, w, sizeof w) != 24u) return 0;
    if (!uwrosv2_fourier_fourier_aurora_telemetry_decode(w, sizeof w, &d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2_fourier_fourier_aurora_telemetry_decode(w, sizeof w, &d)) return 0;
    return 1;
}
@end

@implementation UWRMujocoFourier
+ (int)hasNativeMethod:(const char *)name { return uwrosv2_fourier_has_native_method(name); }
+ (int)hasNativeGroup:(const char *)name { return uwrosv2_fourier_has_native_group(name); }
+ (size_t)submitBytes { return UWROSV2_FOURIER_MUJOCO_SUBMIT_BYTES; }
+ (size_t)resultBytes { return UWROSV2_FOURIER_MUJOCO_RESULT_BYTES; }
+ (int)admitTargetMrad:(int32_t)angleMrad { return uwrosv2_fourier_mujoco_admit_target_mrad(angleMrad); }
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS {
    return uwrosv2_fourier_mujoco_compute_pd_milli(targetMrad, qposMrad, qvelMradS);
}
+ (size_t)encodeDriverSubmit:(uint64_t)seq deadlineNs:(uint64_t)deadlineNs angleMrad:(int32_t)angleMrad out:(uint8_t *)out cap:(size_t)cap {
    return uwrosv2_fourier_mujoco_encode_driver_submit(seq, deadlineNs, angleMrad, out, cap);
}
+ (int)decodeDriverResult:(const uint8_t *)frame len:(size_t)len statusOut:(uint64_t *)statusOut bodyLenOut:(uint64_t *)bodyLenOut seqOut:(uint64_t *)seqOut {
    return uwrosv2_fourier_mujoco_decode_driver_result(frame, len, statusOut, bodyLenOut, seqOut);
}
+ (int)verifyProtocol {
    if (![self hasNativeMethod:"AuroraClient::Init"] || [self hasNativeMethod:"__wros_nonexistent__"]) return 0;
    if (![self hasNativeGroup:"fourier_aurora"]) return 0;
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
