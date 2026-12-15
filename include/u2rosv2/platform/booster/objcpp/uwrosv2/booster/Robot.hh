#ifndef UWROSV2_OBJCPP_BOOSTER_ROBOT_HH
#define UWROSV2_OBJCPP_BOOSTER_ROBOT_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/booster/robot.hpp>
#include <uwrosv2/booster/Observation.hh>

@interface UWRRobotBoosterCpp : UWRObject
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

@implementation UWRRobotBoosterCpp
+ (uint32_t)defaultVersion { return uwrosv2::booster::DEFAULT_VERSION; }
+ (uint32_t)defaultProfileId { return uwrosv2::booster::DEFAULT_PROFILE_ID; }
+ (uint32_t)hostVersion { uwrosv2::booster::RobotClient c; return c.version(); }
+ (uint32_t)hostProfile { uwrosv2::booster::RobotClient c; return c.profile(); }
+ (size_t)wireTypeCount { return uwrosv2::booster::WIRE_TYPE_COUNT; }
+ (size_t)officialRecordCount { return uwrosv2::booster::OFFICIAL_RECORD_COUNT; }
+ (size_t)routeCount { return uwrosv2::booster::ROUTE_COUNT; }
+ (size_t)feedbackRouteCount { return uwrosv2::booster::FEEDBACK_ROUTE_COUNT; }
+ (size_t)commandRouteCount { return uwrosv2::booster::COMMAND_ROUTE_COUNT; }
+ (int)hasOfficialRecord:(const char *)name { return uwrosv2::booster::has_official_record(name) ? 1 : 0; }
+ (int)hasRoute:(const char *)endpoint { return uwrosv2::booster::has_route(endpoint) ? 1 : 0; }
+ (const char *)routeRole:(const char *)endpoint { return uwrosv2::booster::route_role(endpoint); }
+ (uint64_t)agpPageCount:(uint64_t)totalLen pageCap:(uint32_t)pageCap { return uwrosv2::booster::agp_page_count(totalLen, pageCap); }
+ (int)verifyAgpPaging {
    const uint8_t payload[4] = {0xaaU, 0xbbU, 0xccU, 0xddU}; uint8_t frame[28];
    if (uwrosv2::booster::AgpPage::encode(1u, UINT64_C(4), 0u, payload, 4u, frame, sizeof frame) != 28u) return 0;
    uwrosv2::booster::AgpPage dec;
    if (!uwrosv2::booster::AgpPage::decode(frame, sizeof frame, dec) || dec.flags != 1u || dec.total_len != UINT64_C(4) || memcmp(dec.payload, payload, 4u) != 0) return 0;
    frame[0] = 0x42u;
    if (uwrosv2::booster::AgpPage::decode(frame, sizeof frame, dec)) return 0;
    return 1;
}
+ (int)verifyAll {
    static const uint8_t sample[] = {
        0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x80, 0x3e,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xc0, 0xbf,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x1c, 0x41,
        0x00, 0x00, 0x00, 0x00
    };
    uwrosv2::booster::RobotClient client;
    uwrosv2::booster::ObservationRecord obs;
    if (!client.decode_observation(sample, sizeof sample, obs)) return 0;
    uint8_t encoded[sizeof sample];
    if (client.encode_observation(obs, encoded, sizeof encoded) != sizeof sample) return 0;
    if (memcmp(encoded, sample, sizeof sample) != 0) return 0;
    const uint8_t payload[4] = {1u, 2u, 3u, 4u}; uint8_t env[12];
    size_t elen = uwrosv2::booster::DriverEnvelope::encode_command(UINT64_C(7), payload, 4u, env, sizeof env);
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2::booster::DriverEnvelope::decode_feedback(env, elen, seq, &back, &blen)) return 0;
    if (seq != UINT64_C(7) || blen != 4u || memcmp(back, payload, 4u) != 0) return 0;
    static const uint8_t guest[] = {
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    };
    static const uint8_t wire[] = {
        0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00
    };
    uint8_t gbuf[sizeof guest + 64u]; uint8_t wbuf[sizeof wire + 64u];
    uint64_t gw = 0u; uint64_t ww = 0u;
    if (client.decode_wire(UINT32_C(133884411), false, wire, sizeof wire, gbuf, sizeof gbuf, &gw) != 0u) return 0;
    if (gw != sizeof guest || memcmp(gbuf, guest, sizeof guest) != 0) return 0;
    if (client.encode_wire(UINT32_C(133884411), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) return 0;
    if (ww != sizeof wire || memcmp(wbuf, wire, sizeof wire) != 0) return 0;
    uint64_t rw = 0u; uint8_t rb[8] = {0};
    if (client.feedback_submit(guest, sizeof guest, rb, sizeof rb, &rw) == 0u) return 0;
    return 1;
}
@end

@interface UWRBoosterLocoModeClientCpp : UWRObject
+ (uint32_t)changeLocomotionModeDefault:(uint64_t)capability;
+ (uint32_t)changeLocomotionMode:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRBoosterLowMotorClientCpp : UWRObject
+ (uint32_t)publishLowLevelMotorCmdDefault:(uint64_t)capability;
+ (uint32_t)publishLowLevelMotorCmd:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRBoosterHeadHandAuxClientCpp : UWRObject
+ (uint32_t)rotateHeadAndControlHandDefault:(uint64_t)capability;
+ (uint32_t)rotateHeadAndControlHand:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRBoosterDiagTelemetryClientCpp : UWRObject
+ (uint32_t)decodeImuAndMotorDiagDefault:(uint64_t)capability;
+ (uint32_t)decodeImuAndMotorDiag:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRMujocoBoosterCpp : UWRObject
+ (int)hasNativeMethod:(const char *)name;
+ (int)hasNativeGroup:(const char *)name;
+ (size_t)submitBytes;
+ (int)admitTargetMrad:(int32_t)angleMrad;
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS;
+ (int)verifyProtocol;
@end

@implementation UWRBoosterLocoModeClientCpp
+ (uint32_t)changeLocomotionModeDefault:(uint64_t)capability {
    uwrosv2::booster::RobotClient c(0u, capability);
    uwrosv2::booster::BoosterLocoModeClient sub(c);
    uwrosv2::booster::BoosterLocoModeCmd cmd = uwrosv2::booster::BoosterLocoModeCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.change_locomotion_mode(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)changeLocomotionMode:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::booster::RobotClient c(0u, capability);
    uwrosv2::booster::BoosterLocoModeCmd cmd = uwrosv2::booster::BoosterLocoModeCmd::sample();
    cmd.loco_mode_code = f5[0];
    cmd.prepare_height_mm = f5[1];
    cmd.gait_enable_bit = f5[2];
    cmd.recover_trigger_bit = f5[3];
    cmd.api_token_id = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::booster::BoosterLocoModeCmd s = uwrosv2::booster::BoosterLocoModeCmd::sample();
    uwrosv2::booster::BoosterLocoModeCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::booster::BoosterLocoModeCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::booster::BoosterLocoModeCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRBoosterLowMotorClientCpp
+ (uint32_t)publishLowLevelMotorCmdDefault:(uint64_t)capability {
    uwrosv2::booster::RobotClient c(0u, capability);
    uwrosv2::booster::BoosterLowMotorClient sub(c);
    uwrosv2::booster::BoosterLowMotorCmd cmd = uwrosv2::booster::BoosterLowMotorCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.publish_low_level_motor_cmd(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)publishLowLevelMotorCmd:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::booster::RobotClient c(0u, capability);
    uwrosv2::booster::BoosterLowMotorCmd cmd = uwrosv2::booster::BoosterLowMotorCmd::sample();
    cmd.motor_slot_idx = f5[0];
    cmd.pos_q_mrad = f5[1];
    cmd.vel_dq_mrad_s = f5[2];
    cmd.kp_gain_milli = f5[3];
    cmd.kd_gain_milli = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::booster::BoosterLowMotorCmd s = uwrosv2::booster::BoosterLowMotorCmd::sample();
    uwrosv2::booster::BoosterLowMotorCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::booster::BoosterLowMotorCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::booster::BoosterLowMotorCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRBoosterHeadHandAuxClientCpp
+ (uint32_t)rotateHeadAndControlHandDefault:(uint64_t)capability {
    uwrosv2::booster::RobotClient c(0u, capability);
    uwrosv2::booster::BoosterHeadHandAuxClient sub(c);
    uwrosv2::booster::BoosterHeadHandAuxCmd cmd = uwrosv2::booster::BoosterHeadHandAuxCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.rotate_head_and_control_hand(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)rotateHeadAndControlHand:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::booster::RobotClient c(0u, capability);
    uwrosv2::booster::BoosterHeadHandAuxCmd cmd = uwrosv2::booster::BoosterHeadHandAuxCmd::sample();
    cmd.hand_side_code = f5[0];
    cmd.head_pitch_mrad = f5[1];
    cmd.head_yaw_mrad = f5[2];
    cmd.hand_close_permille = f5[3];
    cmd.led_pattern_code = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::booster::BoosterHeadHandAuxCmd s = uwrosv2::booster::BoosterHeadHandAuxCmd::sample();
    uwrosv2::booster::BoosterHeadHandAuxCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::booster::BoosterHeadHandAuxCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::booster::BoosterHeadHandAuxCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRBoosterDiagTelemetryClientCpp
+ (uint32_t)decodeImuAndMotorDiagDefault:(uint64_t)capability {
    uwrosv2::booster::RobotClient c(0u, capability);
    uwrosv2::booster::BoosterDiagTelemetryClient sub(c);
    uwrosv2::booster::BoosterDiagTelemetry cmd = uwrosv2::booster::BoosterDiagTelemetry::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.decode_imu_and_motor_diag(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)decodeImuAndMotorDiag:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::booster::RobotClient c(0u, capability);
    uwrosv2::booster::BoosterDiagTelemetry cmd = uwrosv2::booster::BoosterDiagTelemetry::sample();
    cmd.loco_mode_code = f5[0];
    cmd.imu_pitch_mrad = f5[1];
    cmd.body_vx_mm_s = f5[2];
    cmd.batt_soc_pct = f5[3];
    cmd.temp_max_mc = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_feedback_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::booster::BoosterDiagTelemetry s = uwrosv2::booster::BoosterDiagTelemetry::sample();
    uwrosv2::booster::BoosterDiagTelemetry d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::booster::BoosterDiagTelemetry::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::booster::BoosterDiagTelemetry::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRMujocoBoosterCpp
+ (int)hasNativeMethod:(const char *)name { return uwrosv2::booster::has_native_method(name) ? 1 : 0; }
+ (int)hasNativeGroup:(const char *)name { return uwrosv2::booster::has_native_group(name) ? 1 : 0; }
+ (size_t)submitBytes { return uwrosv2::booster::MUJOCO_SUBMIT_BYTES; }
+ (int)admitTargetMrad:(int32_t)angleMrad { return uwrosv2::booster::mujoco_admit_target_mrad(angleMrad) ? 1 : 0; }
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS {
    return uwrosv2::booster::mujoco_compute_pd_milli(targetMrad, qposMrad, qvelMradS);
}
+ (int)verifyProtocol {
    if (![self hasNativeMethod:"B1LocoClient::Init"] || [self hasNativeMethod:"__wros_nonexistent__"]) return 0;
    if (![self admitTargetMrad:500] || [self admitTargetMrad:2000] || [self computePdMilli:500 qposMrad:100 qvelMradS:200] != 780) return 0;
    uint8_t buf[288]; uint64_t st = 1u, bl = 0u, sq = 0u;
    if (uwrosv2::booster::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, buf, 288u) != 288u) return 0;
    if (buf[262] != 0xe0u || buf[263] != 0x3fu) return 0;
    uint8_t r40[40] = {0}; r40[8] = 16u; r40[16] = 7u;
    if (!uwrosv2::booster::mujoco_decode_driver_result(r40, 40u, st, bl, sq)) return 0;
    return (st == 0u && bl == 16u && sq == 7u) ? 1 : 0;
}
@end
#endif
