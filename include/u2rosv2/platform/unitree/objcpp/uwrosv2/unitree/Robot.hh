#ifndef UWROSV2_OBJCPP_UNITREE_ROBOT_HH
#define UWROSV2_OBJCPP_UNITREE_ROBOT_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/unitree/robot.hpp>
#include <uwrosv2/unitree/Observation.hh>

@interface UWRRobotUnitreeCpp : UWRObject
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

@implementation UWRRobotUnitreeCpp
+ (uint32_t)defaultVersion { return uwrosv2::unitree::DEFAULT_VERSION; }
+ (uint32_t)defaultProfileId { return uwrosv2::unitree::DEFAULT_PROFILE_ID; }
+ (uint32_t)hostVersion { uwrosv2::unitree::RobotClient c; return c.version(); }
+ (uint32_t)hostProfile { uwrosv2::unitree::RobotClient c; return c.profile(); }
+ (size_t)wireTypeCount { return uwrosv2::unitree::WIRE_TYPE_COUNT; }
+ (size_t)officialRecordCount { return uwrosv2::unitree::OFFICIAL_RECORD_COUNT; }
+ (size_t)routeCount { return uwrosv2::unitree::ROUTE_COUNT; }
+ (size_t)feedbackRouteCount { return uwrosv2::unitree::FEEDBACK_ROUTE_COUNT; }
+ (size_t)commandRouteCount { return uwrosv2::unitree::COMMAND_ROUTE_COUNT; }
+ (int)hasOfficialRecord:(const char *)name { return uwrosv2::unitree::has_official_record(name) ? 1 : 0; }
+ (int)hasRoute:(const char *)endpoint { return uwrosv2::unitree::has_route(endpoint) ? 1 : 0; }
+ (const char *)routeRole:(const char *)endpoint { return uwrosv2::unitree::route_role(endpoint); }
+ (uint64_t)agpPageCount:(uint64_t)totalLen pageCap:(uint32_t)pageCap { return uwrosv2::unitree::agp_page_count(totalLen, pageCap); }
+ (int)verifyAgpPaging {
    const uint8_t payload[4] = {0xaaU, 0xbbU, 0xccU, 0xddU}; uint8_t frame[28];
    if (uwrosv2::unitree::AgpPage::encode(1u, UINT64_C(4), 0u, payload, 4u, frame, sizeof frame) != 28u) return 0;
    uwrosv2::unitree::AgpPage dec;
    if (!uwrosv2::unitree::AgpPage::decode(frame, sizeof frame, dec) || dec.flags != 1u || dec.total_len != UINT64_C(4) || memcmp(dec.payload, payload, 4u) != 0) return 0;
    frame[0] = 0x42u;
    if (uwrosv2::unitree::AgpPage::decode(frame, sizeof frame, dec)) return 0;
    return 1;
}
+ (int)verifyAll {
    static const uint8_t sample[] = {
        0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x55, 0x1e, 0xfb, 0xff, 0xff,
        0x2a, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x8c, 0x0f, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    };
    uwrosv2::unitree::RobotClient client;
    uwrosv2::unitree::ObservationRecord obs;
    if (!client.decode_observation(sample, sizeof sample, obs)) return 0;
    uint8_t encoded[sizeof sample];
    if (client.encode_observation(obs, encoded, sizeof encoded) != sizeof sample) return 0;
    if (memcmp(encoded, sample, sizeof sample) != 0) return 0;
    const uint8_t payload[4] = {1u, 2u, 3u, 4u}; uint8_t env[12];
    size_t elen = uwrosv2::unitree::DriverEnvelope::encode_command(UINT64_C(7), payload, 4u, env, sizeof env);
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2::unitree::DriverEnvelope::decode_feedback(env, elen, seq, &back, &blen)) return 0;
    if (seq != UINT64_C(7) || blen != 4u || memcmp(back, payload, 4u) != 0) return 0;
    static const uint8_t guest[] = {
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    };
    static const uint8_t wire[] = {
        0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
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

@interface UWRUnitreeSportClientCpp : UWRObject
+ (uint32_t)callSportApiCommandDefault:(uint64_t)capability;
+ (uint32_t)callSportApiCommand:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRUnitreeLowLevelMotorClientCpp : UWRObject
+ (uint32_t)publishLowCmdMotorDefault:(uint64_t)capability;
+ (uint32_t)publishLowCmdMotor:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRUnitreeVuiObstacleClientCpp : UWRObject
+ (uint32_t)configureVuiAndAvoidanceDefault:(uint64_t)capability;
+ (uint32_t)configureVuiAndAvoidance:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRUnitreeBmsTelemetryClientCpp : UWRObject
+ (uint32_t)decodeBmsAndSportStateDefault:(uint64_t)capability;
+ (uint32_t)decodeBmsAndSportState:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRMujocoUnitreeCpp : UWRObject
+ (int)hasNativeMethod:(const char *)name;
+ (int)hasNativeGroup:(const char *)name;
+ (size_t)submitBytes;
+ (int)admitTargetMrad:(int32_t)angleMrad;
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS;
+ (int)verifyProtocol;
@end

@implementation UWRUnitreeSportClientCpp
+ (uint32_t)callSportApiCommandDefault:(uint64_t)capability {
    uwrosv2::unitree::RobotClient c(0u, capability);
    uwrosv2::unitree::UnitreeSportClient sub(c);
    uwrosv2::unitree::UnitreeSportModeCmd cmd = uwrosv2::unitree::UnitreeSportModeCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.call_sport_api_command(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)callSportApiCommand:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::unitree::RobotClient c(0u, capability);
    uwrosv2::unitree::UnitreeSportModeCmd cmd = uwrosv2::unitree::UnitreeSportModeCmd::sample();
    cmd.sport_api_id = f5[0];
    cmd.speed_level = f5[1];
    cmd.vx_mm_s = f5[2];
    cmd.vy_mm_s = f5[3];
    cmd.vyaw_mrad_s = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::unitree::UnitreeSportModeCmd s = uwrosv2::unitree::UnitreeSportModeCmd::sample();
    uwrosv2::unitree::UnitreeSportModeCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::unitree::UnitreeSportModeCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::unitree::UnitreeSportModeCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRUnitreeLowLevelMotorClientCpp
+ (uint32_t)publishLowCmdMotorDefault:(uint64_t)capability {
    uwrosv2::unitree::RobotClient c(0u, capability);
    uwrosv2::unitree::UnitreeLowLevelMotorClient sub(c);
    uwrosv2::unitree::UnitreeLowMotorCmd cmd = uwrosv2::unitree::UnitreeLowMotorCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.publish_low_cmd_motor(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)publishLowCmdMotor:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::unitree::RobotClient c(0u, capability);
    uwrosv2::unitree::UnitreeLowMotorCmd cmd = uwrosv2::unitree::UnitreeLowMotorCmd::sample();
    cmd.motor_index = f5[0];
    cmd.q_mrad = f5[1];
    cmd.dq_mrad_s = f5[2];
    cmd.tau_mnm = f5[3];
    cmd.kp_milli = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::unitree::UnitreeLowMotorCmd s = uwrosv2::unitree::UnitreeLowMotorCmd::sample();
    uwrosv2::unitree::UnitreeLowMotorCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::unitree::UnitreeLowMotorCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::unitree::UnitreeLowMotorCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRUnitreeVuiObstacleClientCpp
+ (uint32_t)configureVuiAndAvoidanceDefault:(uint64_t)capability {
    uwrosv2::unitree::RobotClient c(0u, capability);
    uwrosv2::unitree::UnitreeVuiObstacleClient sub(c);
    uwrosv2::unitree::UnitreeVuiAvoidCmd cmd = uwrosv2::unitree::UnitreeVuiAvoidCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.configure_vui_and_avoidance(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)configureVuiAndAvoidance:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::unitree::RobotClient c(0u, capability);
    uwrosv2::unitree::UnitreeVuiAvoidCmd cmd = uwrosv2::unitree::UnitreeVuiAvoidCmd::sample();
    cmd.vui_volume_lvl = f5[0];
    cmd.led_brightness = f5[1];
    cmd.led_color_code = f5[2];
    cmd.avoid_enable_bit = f5[3];
    cmd.radar_freq_hz = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::unitree::UnitreeVuiAvoidCmd s = uwrosv2::unitree::UnitreeVuiAvoidCmd::sample();
    uwrosv2::unitree::UnitreeVuiAvoidCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::unitree::UnitreeVuiAvoidCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::unitree::UnitreeVuiAvoidCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRUnitreeBmsTelemetryClientCpp
+ (uint32_t)decodeBmsAndSportStateDefault:(uint64_t)capability {
    uwrosv2::unitree::RobotClient c(0u, capability);
    uwrosv2::unitree::UnitreeBmsTelemetryClient sub(c);
    uwrosv2::unitree::UnitreeBmsSportTelemetry cmd = uwrosv2::unitree::UnitreeBmsSportTelemetry::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.decode_bms_and_sport_state(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)decodeBmsAndSportState:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::unitree::RobotClient c(0u, capability);
    uwrosv2::unitree::UnitreeBmsSportTelemetry cmd = uwrosv2::unitree::UnitreeBmsSportTelemetry::sample();
    cmd.bms_soc_pct = f5[0];
    cmd.bms_current_ma = f5[1];
    cmd.bms_cycle_cnt = f5[2];
    cmd.cell_temp_c = f5[3];
    cmd.tick_ms = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_feedback_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::unitree::UnitreeBmsSportTelemetry s = uwrosv2::unitree::UnitreeBmsSportTelemetry::sample();
    uwrosv2::unitree::UnitreeBmsSportTelemetry d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::unitree::UnitreeBmsSportTelemetry::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::unitree::UnitreeBmsSportTelemetry::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRMujocoUnitreeCpp
+ (int)hasNativeMethod:(const char *)name { return uwrosv2::unitree::has_native_method(name) ? 1 : 0; }
+ (int)hasNativeGroup:(const char *)name { return uwrosv2::unitree::has_native_group(name) ? 1 : 0; }
+ (size_t)submitBytes { return uwrosv2::unitree::MUJOCO_SUBMIT_BYTES; }
+ (int)admitTargetMrad:(int32_t)angleMrad { return uwrosv2::unitree::mujoco_admit_target_mrad(angleMrad) ? 1 : 0; }
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS {
    return uwrosv2::unitree::mujoco_compute_pd_milli(targetMrad, qposMrad, qvelMradS);
}
+ (int)verifyProtocol {
    if (![self hasNativeMethod:"SportClient::Init"] || [self hasNativeMethod:"__wros_nonexistent__"]) return 0;
    if (![self admitTargetMrad:500] || [self admitTargetMrad:2000] || [self computePdMilli:500 qposMrad:100 qvelMradS:200] != 780) return 0;
    uint8_t buf[288]; uint64_t st = 1u, bl = 0u, sq = 0u;
    if (uwrosv2::unitree::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, buf, 288u) != 288u) return 0;
    if (buf[262] != 0xe0u || buf[263] != 0x3fu) return 0;
    uint8_t r40[40] = {0}; r40[8] = 16u; r40[16] = 7u;
    if (!uwrosv2::unitree::mujoco_decode_driver_result(r40, 40u, st, bl, sq)) return 0;
    return (st == 0u && bl == 16u && sq == 7u) ? 1 : 0;
}
@end
#endif
