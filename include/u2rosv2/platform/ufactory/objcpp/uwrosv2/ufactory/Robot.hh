#ifndef UWROSV2_OBJCPP_UFACTORY_ROBOT_HH
#define UWROSV2_OBJCPP_UFACTORY_ROBOT_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/ufactory/robot.hpp>
#include <uwrosv2/ufactory/Observation.hh>

@interface UWRRobotUfactoryCpp : UWRObject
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

@implementation UWRRobotUfactoryCpp
+ (uint32_t)defaultVersion { return uwrosv2::ufactory::DEFAULT_VERSION; }
+ (uint32_t)defaultProfileId { return uwrosv2::ufactory::DEFAULT_PROFILE_ID; }
+ (uint32_t)hostVersion { uwrosv2::ufactory::RobotClient c; return c.version(); }
+ (uint32_t)hostProfile { uwrosv2::ufactory::RobotClient c; return c.profile(); }
+ (size_t)wireTypeCount { return uwrosv2::ufactory::WIRE_TYPE_COUNT; }
+ (size_t)officialRecordCount { return uwrosv2::ufactory::OFFICIAL_RECORD_COUNT; }
+ (size_t)routeCount { return uwrosv2::ufactory::ROUTE_COUNT; }
+ (size_t)feedbackRouteCount { return uwrosv2::ufactory::FEEDBACK_ROUTE_COUNT; }
+ (size_t)commandRouteCount { return uwrosv2::ufactory::COMMAND_ROUTE_COUNT; }
+ (int)hasOfficialRecord:(const char *)name { return uwrosv2::ufactory::has_official_record(name) ? 1 : 0; }
+ (int)hasRoute:(const char *)endpoint { return uwrosv2::ufactory::has_route(endpoint) ? 1 : 0; }
+ (const char *)routeRole:(const char *)endpoint { return uwrosv2::ufactory::route_role(endpoint); }
+ (uint64_t)agpPageCount:(uint64_t)totalLen pageCap:(uint32_t)pageCap { return uwrosv2::ufactory::agp_page_count(totalLen, pageCap); }
+ (int)verifyAgpPaging {
    const uint8_t payload[4] = {0xaaU, 0xbbU, 0xccU, 0xddU}; uint8_t frame[28];
    if (uwrosv2::ufactory::AgpPage::encode(1u, UINT64_C(4), 0u, payload, 4u, frame, sizeof frame) != 28u) return 0;
    uwrosv2::ufactory::AgpPage dec;
    if (!uwrosv2::ufactory::AgpPage::decode(frame, sizeof frame, dec) || dec.flags != 1u || dec.total_len != UINT64_C(4) || memcmp(dec.payload, payload, 4u) != 0) return 0;
    frame[0] = 0x42u;
    if (uwrosv2::ufactory::AgpPage::decode(frame, sizeof frame, dec)) return 0;
    return 1;
}
+ (int)verifyAll {
    static const uint8_t sample[] = {
        0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xa0, 0x3f,
        0x00, 0x00, 0x60, 0x40
    };
    uwrosv2::ufactory::RobotClient client;
    uwrosv2::ufactory::ObservationRecord obs;
    if (!client.decode_observation(sample, sizeof sample, obs)) return 0;
    uint8_t encoded[sizeof sample];
    if (client.encode_observation(obs, encoded, sizeof encoded) != sizeof sample) return 0;
    if (memcmp(encoded, sample, sizeof sample) != 0) return 0;
    const uint8_t payload[4] = {1u, 2u, 3u, 4u}; uint8_t env[12];
    size_t elen = uwrosv2::ufactory::DriverEnvelope::encode_command(UINT64_C(7), payload, 4u, env, sizeof env);
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2::ufactory::DriverEnvelope::decode_feedback(env, elen, seq, &back, &blen)) return 0;
    if (seq != UINT64_C(7) || blen != 4u || memcmp(back, payload, 4u) != 0) return 0;
    static const uint8_t guest[] = {
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00
    };
    static const uint8_t wire[] = {
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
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

@interface UWRXArmMotionStateClientCpp : UWRObject
+ (uint32_t)enableAndConfigureModeDefault:(uint64_t)capability;
+ (uint32_t)enableAndConfigureMode:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRXArmServoMotionClientCpp : UWRObject
+ (uint32_t)sendServoJointSetpointDefault:(uint64_t)capability;
+ (uint32_t)sendServoJointSetpoint:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRXArmGripperCioClientCpp : UWRObject
+ (uint32_t)controlGripperAndGpioDefault:(uint64_t)capability;
+ (uint32_t)controlGripperAndGpio:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRXArmRealtimeTelemetryClientCpp : UWRObject
+ (uint32_t)decodeIoAndErrorStateDefault:(uint64_t)capability;
+ (uint32_t)decodeIoAndErrorState:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRMujocoUfactoryCpp : UWRObject
+ (int)hasNativeMethod:(const char *)name;
+ (int)hasNativeGroup:(const char *)name;
+ (size_t)submitBytes;
+ (int)admitTargetMrad:(int32_t)angleMrad;
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS;
+ (int)verifyProtocol;
@end

@implementation UWRXArmMotionStateClientCpp
+ (uint32_t)enableAndConfigureModeDefault:(uint64_t)capability {
    uwrosv2::ufactory::RobotClient c(0u, capability);
    uwrosv2::ufactory::XArmMotionStateClient sub(c);
    uwrosv2::ufactory::XArmAxisStateModeCmd cmd = uwrosv2::ufactory::XArmAxisStateModeCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.enable_and_configure_mode(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)enableAndConfigureMode:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::ufactory::RobotClient c(0u, capability);
    uwrosv2::ufactory::XArmAxisStateModeCmd cmd = uwrosv2::ufactory::XArmAxisStateModeCmd::sample();
    cmd.motion_enable_bit = f5[0];
    cmd.ctrl_mode_code = f5[1];
    cmd.robot_state_req = f5[2];
    cmd.clean_error_bit = f5[3];
    cmd.axis_dof_cnt = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::ufactory::XArmAxisStateModeCmd s = uwrosv2::ufactory::XArmAxisStateModeCmd::sample();
    uwrosv2::ufactory::XArmAxisStateModeCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::ufactory::XArmAxisStateModeCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::ufactory::XArmAxisStateModeCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRXArmServoMotionClientCpp
+ (uint32_t)sendServoJointSetpointDefault:(uint64_t)capability {
    uwrosv2::ufactory::RobotClient c(0u, capability);
    uwrosv2::ufactory::XArmServoMotionClient sub(c);
    uwrosv2::ufactory::XArmServoJointCmd cmd = uwrosv2::ufactory::XArmServoJointCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.send_servo_joint_setpoint(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)sendServoJointSetpoint:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::ufactory::RobotClient c(0u, capability);
    uwrosv2::ufactory::XArmServoJointCmd cmd = uwrosv2::ufactory::XArmServoJointCmd::sample();
    cmd.servo_stream_bit = f5[0];
    cmd.axis_index = f5[1];
    cmd.angle_mdeg = f5[2];
    cmd.speed_mdeg_s = f5[3];
    cmd.acc_mdeg_s2 = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::ufactory::XArmServoJointCmd s = uwrosv2::ufactory::XArmServoJointCmd::sample();
    uwrosv2::ufactory::XArmServoJointCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::ufactory::XArmServoJointCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::ufactory::XArmServoJointCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRXArmGripperCioClientCpp
+ (uint32_t)controlGripperAndGpioDefault:(uint64_t)capability {
    uwrosv2::ufactory::RobotClient c(0u, capability);
    uwrosv2::ufactory::XArmGripperCioClient sub(c);
    uwrosv2::ufactory::XArmGripperIoCmd cmd = uwrosv2::ufactory::XArmGripperIoCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.control_gripper_and_gpio(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)controlGripperAndGpio:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::ufactory::RobotClient c(0u, capability);
    uwrosv2::ufactory::XArmGripperIoCmd cmd = uwrosv2::ufactory::XArmGripperIoCmd::sample();
    cmd.gripper_enable_bit = f5[0];
    cmd.gripper_pos_ticks = f5[1];
    cmd.gripper_speed_ticks = f5[2];
    cmd.tgpio_do_mask = f5[3];
    cmd.cgpio_do_mask = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::ufactory::XArmGripperIoCmd s = uwrosv2::ufactory::XArmGripperIoCmd::sample();
    uwrosv2::ufactory::XArmGripperIoCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::ufactory::XArmGripperIoCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::ufactory::XArmGripperIoCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRXArmRealtimeTelemetryClientCpp
+ (uint32_t)decodeIoAndErrorStateDefault:(uint64_t)capability {
    uwrosv2::ufactory::RobotClient c(0u, capability);
    uwrosv2::ufactory::XArmRealtimeTelemetryClient sub(c);
    uwrosv2::ufactory::XArmRealtimeTelemetry cmd = uwrosv2::ufactory::XArmRealtimeTelemetry::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.decode_io_and_error_state(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)decodeIoAndErrorState:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::ufactory::RobotClient c(0u, capability);
    uwrosv2::ufactory::XArmRealtimeTelemetry cmd = uwrosv2::ufactory::XArmRealtimeTelemetry::sample();
    cmd.err_code = f5[0];
    cmd.warn_code = f5[1];
    cmd.digital_io_word = f5[2];
    cmd.meas_q_mdeg = f5[3];
    cmd.collision_sens = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_feedback_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::ufactory::XArmRealtimeTelemetry s = uwrosv2::ufactory::XArmRealtimeTelemetry::sample();
    uwrosv2::ufactory::XArmRealtimeTelemetry d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::ufactory::XArmRealtimeTelemetry::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::ufactory::XArmRealtimeTelemetry::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRMujocoUfactoryCpp
+ (int)hasNativeMethod:(const char *)name { return uwrosv2::ufactory::has_native_method(name) ? 1 : 0; }
+ (int)hasNativeGroup:(const char *)name { return uwrosv2::ufactory::has_native_group(name) ? 1 : 0; }
+ (size_t)submitBytes { return uwrosv2::ufactory::MUJOCO_SUBMIT_BYTES; }
+ (int)admitTargetMrad:(int32_t)angleMrad { return uwrosv2::ufactory::mujoco_admit_target_mrad(angleMrad) ? 1 : 0; }
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS {
    return uwrosv2::ufactory::mujoco_compute_pd_milli(targetMrad, qposMrad, qvelMradS);
}
+ (int)verifyProtocol {
    if (![self hasNativeMethod:"XArmAPI::motion_enable"] || [self hasNativeMethod:"__wros_nonexistent__"]) return 0;
    if (![self admitTargetMrad:500] || [self admitTargetMrad:2000] || [self computePdMilli:500 qposMrad:100 qvelMradS:200] != 780) return 0;
    uint8_t buf[288]; uint64_t st = 1u, bl = 0u, sq = 0u;
    if (uwrosv2::ufactory::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, buf, 288u) != 288u) return 0;
    if (buf[262] != 0xe0u || buf[263] != 0x3fu) return 0;
    uint8_t r40[40] = {0}; r40[8] = 16u; r40[16] = 7u;
    if (!uwrosv2::ufactory::mujoco_decode_driver_result(r40, 40u, st, bl, sq)) return 0;
    return (st == 0u && bl == 16u && sq == 7u) ? 1 : 0;
}
@end
#endif
