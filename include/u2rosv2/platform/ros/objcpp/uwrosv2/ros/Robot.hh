#ifndef UWROSV2_OBJCPP_ROS_ROBOT_HH
#define UWROSV2_OBJCPP_ROS_ROBOT_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/ros/robot.hpp>
#include <uwrosv2/ros/Observation.hh>

@interface UWRRobotRosCpp : UWRObject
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

@implementation UWRRobotRosCpp
+ (uint32_t)defaultVersion { return uwrosv2::ros::DEFAULT_VERSION; }
+ (uint32_t)defaultProfileId { return uwrosv2::ros::DEFAULT_PROFILE_ID; }
+ (uint32_t)hostVersion { uwrosv2::ros::RobotClient c; return c.version(); }
+ (uint32_t)hostProfile { uwrosv2::ros::RobotClient c; return c.profile(); }
+ (size_t)wireTypeCount { return uwrosv2::ros::WIRE_TYPE_COUNT; }
+ (size_t)officialRecordCount { return uwrosv2::ros::OFFICIAL_RECORD_COUNT; }
+ (size_t)routeCount { return uwrosv2::ros::ROUTE_COUNT; }
+ (size_t)feedbackRouteCount { return uwrosv2::ros::FEEDBACK_ROUTE_COUNT; }
+ (size_t)commandRouteCount { return uwrosv2::ros::COMMAND_ROUTE_COUNT; }
+ (int)hasOfficialRecord:(const char *)name { return uwrosv2::ros::has_official_record(name) ? 1 : 0; }
+ (int)hasRoute:(const char *)endpoint { return uwrosv2::ros::has_route(endpoint) ? 1 : 0; }
+ (const char *)routeRole:(const char *)endpoint { return uwrosv2::ros::route_role(endpoint); }
+ (uint64_t)agpPageCount:(uint64_t)totalLen pageCap:(uint32_t)pageCap { return uwrosv2::ros::agp_page_count(totalLen, pageCap); }
+ (int)verifyAgpPaging {
    const uint8_t payload[4] = {0xaaU, 0xbbU, 0xccU, 0xddU}; uint8_t frame[28];
    if (uwrosv2::ros::AgpPage::encode(1u, UINT64_C(4), 0u, payload, 4u, frame, sizeof frame) != 28u) return 0;
    uwrosv2::ros::AgpPage dec;
    if (!uwrosv2::ros::AgpPage::decode(frame, sizeof frame, dec) || dec.flags != 1u || dec.total_len != UINT64_C(4) || memcmp(dec.payload, payload, 4u) != 0) return 0;
    frame[0] = 0x42u;
    if (uwrosv2::ros::AgpPage::decode(frame, sizeof frame, dec)) return 0;
    return 1;
}
+ (int)verifyAll {
    static const uint8_t sample[] = {
        0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe0, 0x3f,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe0, 0xbf, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0xe0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe0, 0x3f
    };
    uwrosv2::ros::RobotClient client;
    uwrosv2::ros::ObservationRecord obs;
    if (!client.decode_observation(sample, sizeof sample, obs)) return 0;
    uint8_t encoded[sizeof sample];
    if (client.encode_observation(obs, encoded, sizeof encoded) != sizeof sample) return 0;
    if (memcmp(encoded, sample, sizeof sample) != 0) return 0;
    const uint8_t payload[4] = {1u, 2u, 3u, 4u}; uint8_t env[12];
    size_t elen = uwrosv2::ros::DriverEnvelope::encode_command(UINT64_C(7), payload, 4u, env, sizeof env);
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2::ros::DriverEnvelope::decode_feedback(env, elen, seq, &back, &blen)) return 0;
    if (seq != UINT64_C(7) || blen != 4u || memcmp(back, payload, 4u) != 0) return 0;
    static const uint8_t guest[] = {
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    };
    static const uint8_t wire[] = {
        0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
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

@interface UWRRosBridgeLifecycleClientCpp : UWRObject
+ (uint32_t)configureBridgeDirectionDefault:(uint64_t)capability;
+ (uint32_t)configureBridgeDirection:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRRosTf2TransformClientCpp : UWRObject
+ (uint32_t)broadcastTransformQuaternionDefault:(uint64_t)capability;
+ (uint32_t)broadcastTransformQuaternion:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRRosRelayChannelClientCpp : UWRObject
+ (uint32_t)transcodeAndRelayTopicDefault:(uint64_t)capability;
+ (uint32_t)transcodeAndRelayTopic:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRRosBridgeTelemetryClientCpp : UWRObject
+ (uint32_t)decodeBridgeHealthDefault:(uint64_t)capability;
+ (uint32_t)decodeBridgeHealth:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRMujocoRosCpp : UWRObject
+ (int)hasNativeMethod:(const char *)name;
+ (int)hasNativeGroup:(const char *)name;
+ (size_t)submitBytes;
+ (int)admitTargetMrad:(int32_t)angleMrad;
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS;
+ (int)verifyProtocol;
@end

@implementation UWRRosBridgeLifecycleClientCpp
+ (uint32_t)configureBridgeDirectionDefault:(uint64_t)capability {
    uwrosv2::ros::RobotClient c(0u, capability);
    uwrosv2::ros::RosBridgeLifecycleClient sub(c);
    uwrosv2::ros::RosBridgeRouteModeCmd cmd = uwrosv2::ros::RosBridgeRouteModeCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.configure_bridge_direction(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)configureBridgeDirection:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::ros::RobotClient c(0u, capability);
    uwrosv2::ros::RosBridgeRouteModeCmd cmd = uwrosv2::ros::RosBridgeRouteModeCmd::sample();
    cmd.bridge_dir_code = f5[0];
    cmd.qos_reliability = f5[1];
    cmd.latch_durability = f5[2];
    cmd.queue_depth = f5[3];
    cmd.bridge_channel_id = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::ros::RosBridgeRouteModeCmd s = uwrosv2::ros::RosBridgeRouteModeCmd::sample();
    uwrosv2::ros::RosBridgeRouteModeCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::ros::RosBridgeRouteModeCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::ros::RosBridgeRouteModeCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRRosTf2TransformClientCpp
+ (uint32_t)broadcastTransformQuaternionDefault:(uint64_t)capability {
    uwrosv2::ros::RobotClient c(0u, capability);
    uwrosv2::ros::RosTf2TransformClient sub(c);
    uwrosv2::ros::RosTf2TransformFrameCmd cmd = uwrosv2::ros::RosTf2TransformFrameCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.broadcast_transform_quaternion(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)broadcastTransformQuaternion:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::ros::RobotClient c(0u, capability);
    uwrosv2::ros::RosTf2TransformFrameCmd cmd = uwrosv2::ros::RosTf2TransformFrameCmd::sample();
    cmd.tf_static_bit = f5[0];
    cmd.quat_x_milli = f5[1];
    cmd.quat_y_milli = f5[2];
    cmd.quat_z_milli = f5[3];
    cmd.quat_w_milli = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::ros::RosTf2TransformFrameCmd s = uwrosv2::ros::RosTf2TransformFrameCmd::sample();
    uwrosv2::ros::RosTf2TransformFrameCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::ros::RosTf2TransformFrameCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::ros::RosTf2TransformFrameCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRRosRelayChannelClientCpp
+ (uint32_t)transcodeAndRelayTopicDefault:(uint64_t)capability {
    uwrosv2::ros::RobotClient c(0u, capability);
    uwrosv2::ros::RosRelayChannelClient sub(c);
    uwrosv2::ros::RosRelayTopicCmd cmd = uwrosv2::ros::RosRelayTopicCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.transcode_and_relay_topic(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)transcodeAndRelayTopic:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::ros::RobotClient c(0u, capability);
    uwrosv2::ros::RosRelayTopicCmd cmd = uwrosv2::ros::RosRelayTopicCmd::sample();
    cmd.topic_hash_mod = f5[0];
    cmd.payload_cap_bytes = f5[1];
    cmd.big_endian_bit = f5[2];
    cmd.rmw_wrap_bit = f5[3];
    cmd.throttle_hz = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::ros::RosRelayTopicCmd s = uwrosv2::ros::RosRelayTopicCmd::sample();
    uwrosv2::ros::RosRelayTopicCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::ros::RosRelayTopicCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::ros::RosRelayTopicCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRRosBridgeTelemetryClientCpp
+ (uint32_t)decodeBridgeHealthDefault:(uint64_t)capability {
    uwrosv2::ros::RobotClient c(0u, capability);
    uwrosv2::ros::RosBridgeTelemetryClient sub(c);
    uwrosv2::ros::RosBridgeTelemetry cmd = uwrosv2::ros::RosBridgeTelemetry::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.decode_bridge_health(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)decodeBridgeHealth:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::ros::RobotClient c(0u, capability);
    uwrosv2::ros::RosBridgeTelemetry cmd = uwrosv2::ros::RosBridgeTelemetry::sample();
    cmd.bridge_dir_code = f5[0];
    cmd.tx_msg_count = f5[1];
    cmd.drop_count = f5[2];
    cmd.transcode_lat_us = f5[3];
    cmd.clock_skew_us = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_feedback_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::ros::RosBridgeTelemetry s = uwrosv2::ros::RosBridgeTelemetry::sample();
    uwrosv2::ros::RosBridgeTelemetry d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::ros::RosBridgeTelemetry::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::ros::RosBridgeTelemetry::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRMujocoRosCpp
+ (int)hasNativeMethod:(const char *)name { return uwrosv2::ros::has_native_method(name) ? 1 : 0; }
+ (int)hasNativeGroup:(const char *)name { return uwrosv2::ros::has_native_group(name) ? 1 : 0; }
+ (size_t)submitBytes { return uwrosv2::ros::MUJOCO_SUBMIT_BYTES; }
+ (int)admitTargetMrad:(int32_t)angleMrad { return uwrosv2::ros::mujoco_admit_target_mrad(angleMrad) ? 1 : 0; }
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS {
    return uwrosv2::ros::mujoco_compute_pd_milli(targetMrad, qposMrad, qvelMradS);
}
+ (int)verifyProtocol {
    if (![self hasNativeMethod:"BridgeFactory::create_bridge"] || [self hasNativeMethod:"__wros_nonexistent__"]) return 0;
    if (![self admitTargetMrad:500] || [self admitTargetMrad:2000] || [self computePdMilli:500 qposMrad:100 qvelMradS:200] != 780) return 0;
    uint8_t buf[288]; uint64_t st = 1u, bl = 0u, sq = 0u;
    if (uwrosv2::ros::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, buf, 288u) != 288u) return 0;
    if (buf[262] != 0xe0u || buf[263] != 0x3fu) return 0;
    uint8_t r40[40] = {0}; r40[8] = 16u; r40[16] = 7u;
    if (!uwrosv2::ros::mujoco_decode_driver_result(r40, 40u, st, bl, sq)) return 0;
    return (st == 0u && bl == 16u && sq == 7u) ? 1 : 0;
}
@end
#endif
