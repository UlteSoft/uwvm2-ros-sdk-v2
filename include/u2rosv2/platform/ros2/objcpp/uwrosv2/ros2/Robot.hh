#ifndef UWROSV2_OBJCPP_ROS2_ROBOT_HH
#define UWROSV2_OBJCPP_ROS2_ROBOT_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/ros2/robot.hpp>
#include <uwrosv2/ros2/Observation.hh>

@interface UWRRobotRos2Cpp : UWRObject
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

@implementation UWRRobotRos2Cpp
+ (uint32_t)defaultVersion { return uwrosv2::ros2::DEFAULT_VERSION; }
+ (uint32_t)defaultProfileId { return uwrosv2::ros2::DEFAULT_PROFILE_ID; }
+ (uint32_t)hostVersion { uwrosv2::ros2::RobotClient c; return c.version(); }
+ (uint32_t)hostProfile { uwrosv2::ros2::RobotClient c; return c.profile(); }
+ (size_t)wireTypeCount { return uwrosv2::ros2::WIRE_TYPE_COUNT; }
+ (size_t)officialRecordCount { return uwrosv2::ros2::OFFICIAL_RECORD_COUNT; }
+ (size_t)routeCount { return uwrosv2::ros2::ROUTE_COUNT; }
+ (size_t)feedbackRouteCount { return uwrosv2::ros2::FEEDBACK_ROUTE_COUNT; }
+ (size_t)commandRouteCount { return uwrosv2::ros2::COMMAND_ROUTE_COUNT; }
+ (int)hasOfficialRecord:(const char *)name { return uwrosv2::ros2::has_official_record(name) ? 1 : 0; }
+ (int)hasRoute:(const char *)endpoint { return uwrosv2::ros2::has_route(endpoint) ? 1 : 0; }
+ (const char *)routeRole:(const char *)endpoint { return uwrosv2::ros2::route_role(endpoint); }
+ (uint64_t)agpPageCount:(uint64_t)totalLen pageCap:(uint32_t)pageCap { return uwrosv2::ros2::agp_page_count(totalLen, pageCap); }
+ (int)verifyAgpPaging {
    const uint8_t payload[4] = {0xaaU, 0xbbU, 0xccU, 0xddU}; uint8_t frame[28];
    if (uwrosv2::ros2::AgpPage::encode(1u, UINT64_C(4), 0u, payload, 4u, frame, sizeof frame) != 28u) return 0;
    uwrosv2::ros2::AgpPage dec;
    if (!uwrosv2::ros2::AgpPage::decode(frame, sizeof frame, dec) || dec.flags != 1u || dec.total_len != UINT64_C(4) || memcmp(dec.payload, payload, 4u) != 0) return 0;
    frame[0] = 0x42u;
    if (uwrosv2::ros2::AgpPage::decode(frame, sizeof frame, dec)) return 0;
    return 1;
}
+ (int)verifyAll {
    static const uint8_t sample[] = {
        0x00, 0x01, 0x00, 0x00, 0xfe, 0xff, 0xff, 0xff, 0x00, 0xa3, 0xe1, 0x11
    };
    uwrosv2::ros2::RobotClient client;
    uwrosv2::ros2::ObservationRecord obs;
    if (!client.decode_observation(sample, sizeof sample, obs)) return 0;
    uint8_t encoded[sizeof sample];
    if (client.encode_observation(obs, encoded, sizeof encoded) != sizeof sample) return 0;
    if (memcmp(encoded, sample, sizeof sample) != 0) return 0;
    const uint8_t payload[4] = {1u, 2u, 3u, 4u}; uint8_t env[12];
    size_t elen = uwrosv2::ros2::DriverEnvelope::encode_command(UINT64_C(7), payload, 4u, env, sizeof env);
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2::ros2::DriverEnvelope::decode_feedback(env, elen, seq, &back, &blen)) return 0;
    if (seq != UINT64_C(7) || blen != 4u || memcmp(back, payload, 4u) != 0) return 0;
    static const uint8_t guest[] = {
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    };
    static const uint8_t wire[] = {
        0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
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

@interface UWRRos2LifecycleNodeClientCpp : UWRObject
+ (uint32_t)triggerLifecycleTransitionDefault:(uint64_t)capability;
+ (uint32_t)triggerLifecycleTransition:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRRos2QosPublisherClientCpp : UWRObject
+ (uint32_t)publishWithQosProfileDefault:(uint64_t)capability;
+ (uint32_t)publishWithQosProfile:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRRos2ActionServiceClientCpp : UWRObject
+ (uint32_t)sendGoalOrCancelActionDefault:(uint64_t)capability;
+ (uint32_t)sendGoalOrCancelAction:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRRos2ExecutorTelemetryClientCpp : UWRObject
+ (uint32_t)readDurationAndQosMetricsDefault:(uint64_t)capability;
+ (uint32_t)readDurationAndQosMetrics:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRMujocoRos2Cpp : UWRObject
+ (int)hasNativeMethod:(const char *)name;
+ (int)hasNativeGroup:(const char *)name;
+ (size_t)submitBytes;
+ (int)admitTargetMrad:(int32_t)angleMrad;
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS;
+ (int)verifyProtocol;
@end

@implementation UWRRos2LifecycleNodeClientCpp
+ (uint32_t)triggerLifecycleTransitionDefault:(uint64_t)capability {
    uwrosv2::ros2::RobotClient c(0u, capability);
    uwrosv2::ros2::Ros2LifecycleNodeClient sub(c);
    uwrosv2::ros2::Ros2LifecycleTransitionCmd cmd = uwrosv2::ros2::Ros2LifecycleTransitionCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.trigger_lifecycle_transition(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)triggerLifecycleTransition:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::ros2::RobotClient c(0u, capability);
    uwrosv2::ros2::Ros2LifecycleTransitionCmd cmd = uwrosv2::ros2::Ros2LifecycleTransitionCmd::sample();
    cmd.transition_id = f5[0];
    cmd.target_state_id = f5[1];
    cmd.intra_process_bit = f5[2];
    cmd.executor_threads = f5[3];
    cmd.liveliness_ms = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::ros2::Ros2LifecycleTransitionCmd s = uwrosv2::ros2::Ros2LifecycleTransitionCmd::sample();
    uwrosv2::ros2::Ros2LifecycleTransitionCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::ros2::Ros2LifecycleTransitionCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::ros2::Ros2LifecycleTransitionCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRRos2QosPublisherClientCpp
+ (uint32_t)publishWithQosProfileDefault:(uint64_t)capability {
    uwrosv2::ros2::RobotClient c(0u, capability);
    uwrosv2::ros2::Ros2QosPublisherClient sub(c);
    uwrosv2::ros2::Ros2QosPublishCmd cmd = uwrosv2::ros2::Ros2QosPublishCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.publish_with_qos_profile(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)publishWithQosProfile:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::ros2::RobotClient c(0u, capability);
    uwrosv2::ros2::Ros2QosPublishCmd cmd = uwrosv2::ros2::Ros2QosPublishCmd::sample();
    cmd.reliability_code = f5[0];
    cmd.durability_code = f5[1];
    cmd.history_depth = f5[2];
    cmd.deadline_ms = f5[3];
    cmd.duration_sec = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::ros2::Ros2QosPublishCmd s = uwrosv2::ros2::Ros2QosPublishCmd::sample();
    uwrosv2::ros2::Ros2QosPublishCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::ros2::Ros2QosPublishCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::ros2::Ros2QosPublishCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRRos2ActionServiceClientCpp
+ (uint32_t)sendGoalOrCancelActionDefault:(uint64_t)capability {
    uwrosv2::ros2::RobotClient c(0u, capability);
    uwrosv2::ros2::Ros2ActionServiceClient sub(c);
    uwrosv2::ros2::Ros2ActionGoalCmd cmd = uwrosv2::ros2::Ros2ActionGoalCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.send_goal_or_cancel_action(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)sendGoalOrCancelAction:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::ros2::RobotClient c(0u, capability);
    uwrosv2::ros2::Ros2ActionGoalCmd cmd = uwrosv2::ros2::Ros2ActionGoalCmd::sample();
    cmd.goal_op_code = f5[0];
    cmd.uuid_tag_hi = f5[1];
    cmd.feedback_rate_hz = f5[2];
    cmd.timeout_ms = f5[3];
    cmd.cancel_all_bit = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::ros2::Ros2ActionGoalCmd s = uwrosv2::ros2::Ros2ActionGoalCmd::sample();
    uwrosv2::ros2::Ros2ActionGoalCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::ros2::Ros2ActionGoalCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::ros2::Ros2ActionGoalCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRRos2ExecutorTelemetryClientCpp
+ (uint32_t)readDurationAndQosMetricsDefault:(uint64_t)capability {
    uwrosv2::ros2::RobotClient c(0u, capability);
    uwrosv2::ros2::Ros2ExecutorTelemetryClient sub(c);
    uwrosv2::ros2::Ros2ExecutorTelemetry cmd = uwrosv2::ros2::Ros2ExecutorTelemetry::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.read_duration_and_qos_metrics(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)readDurationAndQosMetrics:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::ros2::RobotClient c(0u, capability);
    uwrosv2::ros2::Ros2ExecutorTelemetry cmd = uwrosv2::ros2::Ros2ExecutorTelemetry::sample();
    cmd.lifecycle_state_id = f5[0];
    cmd.dur_sec = f5[1];
    cmd.dur_subsec_us = f5[2];
    cmd.qos_deadline_missed = f5[3];
    cmd.executor_jitter_us = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_feedback_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::ros2::Ros2ExecutorTelemetry s = uwrosv2::ros2::Ros2ExecutorTelemetry::sample();
    uwrosv2::ros2::Ros2ExecutorTelemetry d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::ros2::Ros2ExecutorTelemetry::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::ros2::Ros2ExecutorTelemetry::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRMujocoRos2Cpp
+ (int)hasNativeMethod:(const char *)name { return uwrosv2::ros2::has_native_method(name) ? 1 : 0; }
+ (int)hasNativeGroup:(const char *)name { return uwrosv2::ros2::has_native_group(name) ? 1 : 0; }
+ (size_t)submitBytes { return uwrosv2::ros2::MUJOCO_SUBMIT_BYTES; }
+ (int)admitTargetMrad:(int32_t)angleMrad { return uwrosv2::ros2::mujoco_admit_target_mrad(angleMrad) ? 1 : 0; }
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS {
    return uwrosv2::ros2::mujoco_compute_pd_milli(targetMrad, qposMrad, qvelMradS);
}
+ (int)verifyProtocol {
    if (![self hasNativeMethod:"rclcpp::Node::create_publisher"] || [self hasNativeMethod:"__wros_nonexistent__"]) return 0;
    if (![self admitTargetMrad:500] || [self admitTargetMrad:2000] || [self computePdMilli:500 qposMrad:100 qvelMradS:200] != 780) return 0;
    uint8_t buf[288]; uint64_t st = 1u, bl = 0u, sq = 0u;
    if (uwrosv2::ros2::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, buf, 288u) != 288u) return 0;
    if (buf[262] != 0xe0u || buf[263] != 0x3fu) return 0;
    uint8_t r40[40] = {0}; r40[8] = 16u; r40[16] = 7u;
    if (!uwrosv2::ros2::mujoco_decode_driver_result(r40, 40u, st, bl, sq)) return 0;
    return (st == 0u && bl == 16u && sq == 7u) ? 1 : 0;
}
@end
#endif
