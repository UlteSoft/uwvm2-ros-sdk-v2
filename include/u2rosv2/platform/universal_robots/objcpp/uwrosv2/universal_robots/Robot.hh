#ifndef UWROSV2_OBJCPP_UNIVERSAL_ROBOTS_ROBOT_HH
#define UWROSV2_OBJCPP_UNIVERSAL_ROBOTS_ROBOT_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/universal_robots/robot.hpp>
#include <uwrosv2/universal_robots/Observation.hh>

@interface UWRRobotUniversalRobotsCpp : UWRObject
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

@implementation UWRRobotUniversalRobotsCpp
+ (uint32_t)defaultVersion { return uwrosv2::universal_robots::DEFAULT_VERSION; }
+ (uint32_t)defaultProfileId { return uwrosv2::universal_robots::DEFAULT_PROFILE_ID; }
+ (uint32_t)hostVersion { uwrosv2::universal_robots::RobotClient c; return c.version(); }
+ (uint32_t)hostProfile { uwrosv2::universal_robots::RobotClient c; return c.profile(); }
+ (size_t)wireTypeCount { return uwrosv2::universal_robots::WIRE_TYPE_COUNT; }
+ (size_t)officialRecordCount { return uwrosv2::universal_robots::OFFICIAL_RECORD_COUNT; }
+ (size_t)routeCount { return uwrosv2::universal_robots::ROUTE_COUNT; }
+ (size_t)feedbackRouteCount { return uwrosv2::universal_robots::FEEDBACK_ROUTE_COUNT; }
+ (size_t)commandRouteCount { return uwrosv2::universal_robots::COMMAND_ROUTE_COUNT; }
+ (int)hasOfficialRecord:(const char *)name { return uwrosv2::universal_robots::has_official_record(name) ? 1 : 0; }
+ (int)hasRoute:(const char *)endpoint { return uwrosv2::universal_robots::has_route(endpoint) ? 1 : 0; }
+ (const char *)routeRole:(const char *)endpoint { return uwrosv2::universal_robots::route_role(endpoint); }
+ (uint64_t)agpPageCount:(uint64_t)totalLen pageCap:(uint32_t)pageCap { return uwrosv2::universal_robots::agp_page_count(totalLen, pageCap); }
+ (int)verifyAgpPaging {
    const uint8_t payload[4] = {0xaaU, 0xbbU, 0xccU, 0xddU}; uint8_t frame[28];
    if (uwrosv2::universal_robots::AgpPage::encode(1u, UINT64_C(4), 0u, payload, 4u, frame, sizeof frame) != 28u) return 0;
    uwrosv2::universal_robots::AgpPage dec;
    if (!uwrosv2::universal_robots::AgpPage::decode(frame, sizeof frame, dec) || dec.flags != 1u || dec.total_len != UINT64_C(4) || memcmp(dec.payload, payload, 4u) != 0) return 0;
    frame[0] = 0x42u;
    if (uwrosv2::universal_robots::AgpPage::decode(frame, sizeof frame, dec)) return 0;
    return 1;
}
+ (int)verifyAll {
    static const uint8_t sample[] = {
        0x00, 0x01, 0x00, 0x00, 0x03
    };
    uwrosv2::universal_robots::RobotClient client;
    uwrosv2::universal_robots::ObservationRecord obs;
    if (!client.decode_observation(sample, sizeof sample, obs)) return 0;
    uint8_t encoded[sizeof sample];
    if (client.encode_observation(obs, encoded, sizeof encoded) != sizeof sample) return 0;
    if (memcmp(encoded, sample, sizeof sample) != 0) return 0;
    const uint8_t payload[4] = {1u, 2u, 3u, 4u}; uint8_t env[12];
    size_t elen = uwrosv2::universal_robots::DriverEnvelope::encode_command(UINT64_C(7), payload, 4u, env, sizeof env);
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2::universal_robots::DriverEnvelope::decode_feedback(env, elen, seq, &back, &blen)) return 0;
    if (seq != UINT64_C(7) || blen != 4u || memcmp(back, payload, 4u) != 0) return 0;
    static const uint8_t guest[] = {
        0x03
    };
    static const uint8_t wire[] = {
        0x00, 0x01, 0x00, 0x00, 0x03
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

@interface UWRUrDashboardClientCpp : UWRObject
+ (uint32_t)powerOnAndReleaseBrakesDefault:(uint64_t)capability;
+ (int)validateRoundTrip;
@end

@interface UWRUrRtdeControlClientCpp : UWRObject
+ (uint32_t)sendRtdeServoJDefault:(uint64_t)capability;
+ (int)validateRoundTrip;
@end

@interface UWRUrToolIoClientCpp : UWRObject
+ (uint32_t)setToolVoltageAndPayloadDefault:(uint64_t)capability;
+ (int)validateRoundTrip;
@end

@interface UWRUrRtdeReceiveClientCpp : UWRObject
+ (uint32_t)readRtdeAndSafetyStatusDefault:(uint64_t)capability;
+ (int)validateRoundTrip;
@end

@interface UWRMujocoUniversalRobotsCpp : UWRObject
+ (int)hasNativeMethod:(const char *)name;
+ (int)hasNativeGroup:(const char *)name;
+ (size_t)submitBytes;
+ (int)admitTargetMrad:(int32_t)angleMrad;
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS;
+ (int)verifyProtocol;
@end

@implementation UWRUrDashboardClientCpp
+ (uint32_t)powerOnAndReleaseBrakesDefault:(uint64_t)capability {
    uwrosv2::universal_robots::RobotClient c(0u, capability);
    uwrosv2::universal_robots::UrDashboardClient sub(c);
    uwrosv2::universal_robots::UrDashboardModeCmd cmd = uwrosv2::universal_robots::UrDashboardModeCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.power_on_and_release_brakes(cmd, rb, sizeof rb, &rw);
}
+ (int)validateRoundTrip {
    uwrosv2::universal_robots::UrDashboardModeCmd s = uwrosv2::universal_robots::UrDashboardModeCmd::sample();
    uwrosv2::universal_robots::UrDashboardModeCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::universal_robots::UrDashboardModeCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::universal_robots::UrDashboardModeCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRUrRtdeControlClientCpp
+ (uint32_t)sendRtdeServoJDefault:(uint64_t)capability {
    uwrosv2::universal_robots::RobotClient c(0u, capability);
    uwrosv2::universal_robots::UrRtdeControlClient sub(c);
    uwrosv2::universal_robots::UrRtdeServoJCmd cmd = uwrosv2::universal_robots::UrRtdeServoJCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.send_rtde_servo_j(cmd, rb, sizeof rb, &rw);
}
+ (int)validateRoundTrip {
    uwrosv2::universal_robots::UrRtdeServoJCmd s = uwrosv2::universal_robots::UrRtdeServoJCmd::sample();
    uwrosv2::universal_robots::UrRtdeServoJCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::universal_robots::UrRtdeServoJCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::universal_robots::UrRtdeServoJCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRUrToolIoClientCpp
+ (uint32_t)setToolVoltageAndPayloadDefault:(uint64_t)capability {
    uwrosv2::universal_robots::RobotClient c(0u, capability);
    uwrosv2::universal_robots::UrToolIoClient sub(c);
    uwrosv2::universal_robots::UrToolIoPayloadCmd cmd = uwrosv2::universal_robots::UrToolIoPayloadCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.set_tool_voltage_and_payload(cmd, rb, sizeof rb, &rw);
}
+ (int)validateRoundTrip {
    uwrosv2::universal_robots::UrToolIoPayloadCmd s = uwrosv2::universal_robots::UrToolIoPayloadCmd::sample();
    uwrosv2::universal_robots::UrToolIoPayloadCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::universal_robots::UrToolIoPayloadCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::universal_robots::UrToolIoPayloadCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRUrRtdeReceiveClientCpp
+ (uint32_t)readRtdeAndSafetyStatusDefault:(uint64_t)capability {
    uwrosv2::universal_robots::RobotClient c(0u, capability);
    uwrosv2::universal_robots::UrRtdeReceiveClient sub(c);
    uwrosv2::universal_robots::UrRtdeReceiveTelemetry cmd = uwrosv2::universal_robots::UrRtdeReceiveTelemetry::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.read_rtde_and_safety_status(cmd, rb, sizeof rb, &rw);
}
+ (int)validateRoundTrip {
    uwrosv2::universal_robots::UrRtdeReceiveTelemetry s = uwrosv2::universal_robots::UrRtdeReceiveTelemetry::sample();
    uwrosv2::universal_robots::UrRtdeReceiveTelemetry d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::universal_robots::UrRtdeReceiveTelemetry::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::universal_robots::UrRtdeReceiveTelemetry::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRMujocoUniversalRobotsCpp
+ (int)hasNativeMethod:(const char *)name { return uwrosv2::universal_robots::has_native_method(name) ? 1 : 0; }
+ (int)hasNativeGroup:(const char *)name { return uwrosv2::universal_robots::has_native_group(name) ? 1 : 0; }
+ (size_t)submitBytes { return uwrosv2::universal_robots::MUJOCO_SUBMIT_BYTES; }
+ (int)admitTargetMrad:(int32_t)angleMrad { return uwrosv2::universal_robots::mujoco_admit_target_mrad(angleMrad) ? 1 : 0; }
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS {
    return uwrosv2::universal_robots::mujoco_compute_pd_milli(targetMrad, qposMrad, qvelMradS);
}
+ (int)verifyProtocol {
    if (![self hasNativeMethod:"RTDEControlInterface::moveJ"] || [self hasNativeMethod:"__wros_nonexistent__"]) return 0;
    if (![self admitTargetMrad:500] || [self admitTargetMrad:2000] || [self computePdMilli:500 qposMrad:100 qvelMradS:200] != 780) return 0;
    uint8_t buf[288]; uint64_t st = 1u, bl = 0u, sq = 0u;
    if (uwrosv2::universal_robots::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, buf, 288u) != 288u) return 0;
    if (buf[262] != 0xe0u || buf[263] != 0x3fu) return 0;
    uint8_t r40[40] = {0}; r40[8] = 16u; r40[16] = 7u;
    if (!uwrosv2::universal_robots::mujoco_decode_driver_result(r40, 40u, st, bl, sq)) return 0;
    return (st == 0u && bl == 16u && sq == 7u) ? 1 : 0;
}
@end
#endif
