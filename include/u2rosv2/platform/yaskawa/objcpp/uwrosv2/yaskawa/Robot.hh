#ifndef UWROSV2_OBJCPP_YASKAWA_ROBOT_HH
#define UWROSV2_OBJCPP_YASKAWA_ROBOT_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/yaskawa/robot.hpp>
#include <uwrosv2/yaskawa/Observation.hh>

@interface UWRRobotYaskawaCpp : UWRObject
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

@implementation UWRRobotYaskawaCpp
+ (uint32_t)defaultVersion { return uwrosv2::yaskawa::DEFAULT_VERSION; }
+ (uint32_t)defaultProfileId { return uwrosv2::yaskawa::DEFAULT_PROFILE_ID; }
+ (uint32_t)hostVersion { uwrosv2::yaskawa::RobotClient c; return c.version(); }
+ (uint32_t)hostProfile { uwrosv2::yaskawa::RobotClient c; return c.profile(); }
+ (size_t)wireTypeCount { return uwrosv2::yaskawa::WIRE_TYPE_COUNT; }
+ (size_t)officialRecordCount { return uwrosv2::yaskawa::OFFICIAL_RECORD_COUNT; }
+ (size_t)routeCount { return uwrosv2::yaskawa::ROUTE_COUNT; }
+ (size_t)feedbackRouteCount { return uwrosv2::yaskawa::FEEDBACK_ROUTE_COUNT; }
+ (size_t)commandRouteCount { return uwrosv2::yaskawa::COMMAND_ROUTE_COUNT; }
+ (int)hasOfficialRecord:(const char *)name { return uwrosv2::yaskawa::has_official_record(name) ? 1 : 0; }
+ (int)hasRoute:(const char *)endpoint { return uwrosv2::yaskawa::has_route(endpoint) ? 1 : 0; }
+ (const char *)routeRole:(const char *)endpoint { return uwrosv2::yaskawa::route_role(endpoint); }
+ (uint64_t)agpPageCount:(uint64_t)totalLen pageCap:(uint32_t)pageCap { return uwrosv2::yaskawa::agp_page_count(totalLen, pageCap); }
+ (int)verifyAgpPaging {
    const uint8_t payload[4] = {0xaaU, 0xbbU, 0xccU, 0xddU}; uint8_t frame[28];
    if (uwrosv2::yaskawa::AgpPage::encode(1u, UINT64_C(4), 0u, payload, 4u, frame, sizeof frame) != 28u) return 0;
    uwrosv2::yaskawa::AgpPage dec;
    if (!uwrosv2::yaskawa::AgpPage::decode(frame, sizeof frame, dec) || dec.flags != 1u || dec.total_len != UINT64_C(4) || memcmp(dec.payload, payload, 4u) != 0) return 0;
    frame[0] = 0x42u;
    if (uwrosv2::yaskawa::AgpPage::decode(frame, sizeof frame, dec)) return 0;
    return 1;
}
+ (int)verifyAll {
    static const uint8_t sample[] = {
        0x00, 0x01, 0x00, 0x00, 0x03, 0x04, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00,
        0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00, 0xfe, 0xff, 0xff, 0xff,
        0xff, 0xff, 0xff, 0xff, 0xe8, 0x03, 0x00, 0x00
    };
    uwrosv2::yaskawa::RobotClient client;
    uwrosv2::yaskawa::ObservationRecord obs;
    if (!client.decode_observation(sample, sizeof sample, obs)) return 0;
    uint8_t encoded[sizeof sample];
    if (client.encode_observation(obs, encoded, sizeof encoded) != sizeof sample) return 0;
    if (memcmp(encoded, sample, sizeof sample) != 0) return 0;
    const uint8_t payload[4] = {1u, 2u, 3u, 4u}; uint8_t env[12];
    size_t elen = uwrosv2::yaskawa::DriverEnvelope::encode_command(UINT64_C(7), payload, 4u, env, sizeof env);
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2::yaskawa::DriverEnvelope::decode_feedback(env, elen, seq, &back, &blen)) return 0;
    if (seq != UINT64_C(7) || blen != 4u || memcmp(back, payload, 4u) != 0) return 0;
    static const uint8_t guest[] = {
        0x03, 0x04, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0x6f, 0x6b, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    };
    static const uint8_t wire[] = {
        0x00, 0x01, 0x00, 0x00, 0x03, 0x04, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00,
        0x6f, 0x6b, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00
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

@interface UWRMotoRos2ServoModeClientCpp : UWRObject
+ (uint32_t)startTrajectoryModeDefault:(uint64_t)capability;
+ (int)validateRoundTrip;
@end

@interface UWRMotoRos2TrajQueueClientCpp : UWRObject
+ (uint32_t)sendJointTrajectoryPointDefault:(uint64_t)capability;
+ (int)validateRoundTrip;
@end

@interface UWRMotoRos2IoRegisterClientCpp : UWRObject
+ (uint32_t)writeSingleIoAddressDefault:(uint64_t)capability;
+ (int)validateRoundTrip;
@end

@interface UWRMotoRos2StatusTelemetryClientCpp : UWRObject
+ (uint32_t)decodeErrorInfoAndStatusDefault:(uint64_t)capability;
+ (int)validateRoundTrip;
@end

@interface UWRMujocoYaskawaCpp : UWRObject
+ (int)hasNativeMethod:(const char *)name;
+ (int)hasNativeGroup:(const char *)name;
+ (size_t)submitBytes;
+ (int)admitTargetMrad:(int32_t)angleMrad;
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS;
+ (int)verifyProtocol;
@end

@implementation UWRMotoRos2ServoModeClientCpp
+ (uint32_t)startTrajectoryModeDefault:(uint64_t)capability {
    uwrosv2::yaskawa::RobotClient c(0u, capability);
    uwrosv2::yaskawa::MotoRos2ServoModeClient sub(c);
    uwrosv2::yaskawa::MotoRos2TrajModeCmd cmd = uwrosv2::yaskawa::MotoRos2TrajModeCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.start_trajectory_mode(cmd, rb, sizeof rb, &rw);
}
+ (int)validateRoundTrip {
    uwrosv2::yaskawa::MotoRos2TrajModeCmd s = uwrosv2::yaskawa::MotoRos2TrajModeCmd::sample();
    uwrosv2::yaskawa::MotoRos2TrajModeCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::yaskawa::MotoRos2TrajModeCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::yaskawa::MotoRos2TrajModeCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRMotoRos2TrajQueueClientCpp
+ (uint32_t)sendJointTrajectoryPointDefault:(uint64_t)capability {
    uwrosv2::yaskawa::RobotClient c(0u, capability);
    uwrosv2::yaskawa::MotoRos2TrajQueueClient sub(c);
    uwrosv2::yaskawa::MotoRos2JointTrajPtCmd cmd = uwrosv2::yaskawa::MotoRos2JointTrajPtCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.send_joint_trajectory_point(cmd, rb, sizeof rb, &rw);
}
+ (int)validateRoundTrip {
    uwrosv2::yaskawa::MotoRos2JointTrajPtCmd s = uwrosv2::yaskawa::MotoRos2JointTrajPtCmd::sample();
    uwrosv2::yaskawa::MotoRos2JointTrajPtCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::yaskawa::MotoRos2JointTrajPtCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::yaskawa::MotoRos2JointTrajPtCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRMotoRos2IoRegisterClientCpp
+ (uint32_t)writeSingleIoAddressDefault:(uint64_t)capability {
    uwrosv2::yaskawa::RobotClient c(0u, capability);
    uwrosv2::yaskawa::MotoRos2IoRegisterClient sub(c);
    uwrosv2::yaskawa::MotoRos2SingleIoCmd cmd = uwrosv2::yaskawa::MotoRos2SingleIoCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.write_single_io_address(cmd, rb, sizeof rb, &rw);
}
+ (int)validateRoundTrip {
    uwrosv2::yaskawa::MotoRos2SingleIoCmd s = uwrosv2::yaskawa::MotoRos2SingleIoCmd::sample();
    uwrosv2::yaskawa::MotoRos2SingleIoCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::yaskawa::MotoRos2SingleIoCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::yaskawa::MotoRos2SingleIoCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRMotoRos2StatusTelemetryClientCpp
+ (uint32_t)decodeErrorInfoAndStatusDefault:(uint64_t)capability {
    uwrosv2::yaskawa::RobotClient c(0u, capability);
    uwrosv2::yaskawa::MotoRos2StatusTelemetryClient sub(c);
    uwrosv2::yaskawa::MotoRos2ControllerTelemetry cmd = uwrosv2::yaskawa::MotoRos2ControllerTelemetry::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.decode_error_info_and_status(cmd, rb, sizeof rb, &rw);
}
+ (int)validateRoundTrip {
    uwrosv2::yaskawa::MotoRos2ControllerTelemetry s = uwrosv2::yaskawa::MotoRos2ControllerTelemetry::sample();
    uwrosv2::yaskawa::MotoRos2ControllerTelemetry d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::yaskawa::MotoRos2ControllerTelemetry::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::yaskawa::MotoRos2ControllerTelemetry::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRMujocoYaskawaCpp
+ (int)hasNativeMethod:(const char *)name { return uwrosv2::yaskawa::has_native_method(name) ? 1 : 0; }
+ (int)hasNativeGroup:(const char *)name { return uwrosv2::yaskawa::has_native_group(name) ? 1 : 0; }
+ (size_t)submitBytes { return uwrosv2::yaskawa::MUJOCO_SUBMIT_BYTES; }
+ (int)admitTargetMrad:(int32_t)angleMrad { return uwrosv2::yaskawa::mujoco_admit_target_mrad(angleMrad) ? 1 : 0; }
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS {
    return uwrosv2::yaskawa::mujoco_compute_pd_milli(targetMrad, qposMrad, qvelMradS);
}
+ (int)verifyProtocol {
    if (![self hasNativeMethod:"MotoRos2::Init"] || [self hasNativeMethod:"__wros_nonexistent__"]) return 0;
    if (![self admitTargetMrad:500] || [self admitTargetMrad:2000] || [self computePdMilli:500 qposMrad:100 qvelMradS:200] != 780) return 0;
    uint8_t buf[288]; uint64_t st = 1u, bl = 0u, sq = 0u;
    if (uwrosv2::yaskawa::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, buf, 288u) != 288u) return 0;
    if (buf[262] != 0xe0u || buf[263] != 0x3fu) return 0;
    uint8_t r40[40] = {0}; r40[8] = 16u; r40[16] = 7u;
    if (!uwrosv2::yaskawa::mujoco_decode_driver_result(r40, 40u, st, bl, sq)) return 0;
    return (st == 0u && bl == 16u && sq == 7u) ? 1 : 0;
}
@end
#endif
