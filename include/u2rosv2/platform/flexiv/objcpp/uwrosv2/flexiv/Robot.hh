#ifndef UWROSV2_OBJCPP_FLEXIV_ROBOT_HH
#define UWROSV2_OBJCPP_FLEXIV_ROBOT_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/flexiv/robot.hpp>
#include <uwrosv2/flexiv/Observation.hh>

@interface UWRRobotFlexivCpp : UWRObject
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

@implementation UWRRobotFlexivCpp
+ (uint32_t)defaultVersion { return uwrosv2::flexiv::DEFAULT_VERSION; }
+ (uint32_t)defaultProfileId { return uwrosv2::flexiv::DEFAULT_PROFILE_ID; }
+ (uint32_t)hostVersion { uwrosv2::flexiv::RobotClient c; return c.version(); }
+ (uint32_t)hostProfile { uwrosv2::flexiv::RobotClient c; return c.profile(); }
+ (size_t)wireTypeCount { return uwrosv2::flexiv::WIRE_TYPE_COUNT; }
+ (size_t)officialRecordCount { return uwrosv2::flexiv::OFFICIAL_RECORD_COUNT; }
+ (size_t)routeCount { return uwrosv2::flexiv::ROUTE_COUNT; }
+ (size_t)feedbackRouteCount { return uwrosv2::flexiv::FEEDBACK_ROUTE_COUNT; }
+ (size_t)commandRouteCount { return uwrosv2::flexiv::COMMAND_ROUTE_COUNT; }
+ (int)hasOfficialRecord:(const char *)name { return uwrosv2::flexiv::has_official_record(name) ? 1 : 0; }
+ (int)hasRoute:(const char *)endpoint { return uwrosv2::flexiv::has_route(endpoint) ? 1 : 0; }
+ (const char *)routeRole:(const char *)endpoint { return uwrosv2::flexiv::route_role(endpoint); }
+ (uint64_t)agpPageCount:(uint64_t)totalLen pageCap:(uint32_t)pageCap { return uwrosv2::flexiv::agp_page_count(totalLen, pageCap); }
+ (int)verifyAgpPaging {
    const uint8_t payload[4] = {0xaaU, 0xbbU, 0xccU, 0xddU}; uint8_t frame[28];
    if (uwrosv2::flexiv::AgpPage::encode(1u, UINT64_C(4), 0u, payload, 4u, frame, sizeof frame) != 28u) return 0;
    uwrosv2::flexiv::AgpPage dec;
    if (!uwrosv2::flexiv::AgpPage::decode(frame, sizeof frame, dec) || dec.flags != 1u || dec.total_len != UINT64_C(4) || memcmp(dec.payload, payload, 4u) != 0) return 0;
    frame[0] = 0x42u;
    if (uwrosv2::flexiv::AgpPage::decode(frame, sizeof frame, dec)) return 0;
    return 1;
}
+ (int)verifyAll {
    static const uint8_t sample[] = {
        0x00, 0x01, 0x00, 0x00, 0x06, 0x01
    };
    uwrosv2::flexiv::RobotClient client;
    uwrosv2::flexiv::ObservationRecord obs;
    if (!client.decode_observation(sample, sizeof sample, obs)) return 0;
    uint8_t encoded[sizeof sample];
    if (client.encode_observation(obs, encoded, sizeof encoded) != sizeof sample) return 0;
    if (memcmp(encoded, sample, sizeof sample) != 0) return 0;
    const uint8_t payload[4] = {1u, 2u, 3u, 4u}; uint8_t env[12];
    size_t elen = uwrosv2::flexiv::DriverEnvelope::encode_command(UINT64_C(7), payload, 4u, env, sizeof env);
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2::flexiv::DriverEnvelope::decode_feedback(env, elen, seq, &back, &blen)) return 0;
    if (seq != UINT64_C(7) || blen != 4u || memcmp(back, payload, 4u) != 0) return 0;
    static const uint8_t guest[] = {
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00
    };
    static const uint8_t wire[] = {
        0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00
    };
    uint8_t gbuf[sizeof guest + 64u]; uint8_t wbuf[sizeof wire + 64u];
    uint64_t gw = 0u; uint64_t ww = 0u;
    if (client.decode_wire(UINT32_C(120001644), false, wire, sizeof wire, gbuf, sizeof gbuf, &gw) != 0u) return 0;
    if (gw != sizeof guest || memcmp(gbuf, guest, sizeof guest) != 0) return 0;
    if (client.encode_wire(UINT32_C(120001644), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) return 0;
    if (ww != sizeof wire || memcmp(wbuf, wire, sizeof wire) != 0) return 0;
    uint64_t rw = 0u; uint8_t rb[8] = {0};
    if (client.feedback_submit(guest, sizeof guest, rb, sizeof rb, &rw) == 0u) return 0;
    return 1;
}
@end

@interface UWRFlexivModeLifecycleClientCpp : UWRObject
+ (uint32_t)enableAndSetRdkModeDefault:(uint64_t)capability;
+ (uint32_t)enableAndSetRdkMode:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRFlexivRtTorqueMotionClientCpp : UWRObject
+ (uint32_t)streamJointTorqueCommandDefault:(uint64_t)capability;
+ (uint32_t)streamJointTorqueCommand:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRFlexivCartesianGripperClientCpp : UWRObject
+ (uint32_t)setCartesianStiffnessAndGripperDefault:(uint64_t)capability;
+ (uint32_t)setCartesianStiffnessAndGripper:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRFlexivRobotStatesClientCpp : UWRObject
+ (uint32_t)decodeRobotStatesAndDigitalIoDefault:(uint64_t)capability;
+ (uint32_t)decodeRobotStatesAndDigitalIo:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRMujocoFlexivCpp : UWRObject
+ (int)hasNativeMethod:(const char *)name;
+ (int)hasNativeGroup:(const char *)name;
+ (size_t)submitBytes;
+ (int)admitTargetMrad:(int32_t)angleMrad;
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS;
+ (int)verifyProtocol;
@end

@implementation UWRFlexivModeLifecycleClientCpp
+ (uint32_t)enableAndSetRdkModeDefault:(uint64_t)capability {
    uwrosv2::flexiv::RobotClient c(0u, capability);
    uwrosv2::flexiv::FlexivModeLifecycleClient sub(c);
    uwrosv2::flexiv::FlexivOperationalModeCmd cmd = uwrosv2::flexiv::FlexivOperationalModeCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.enable_and_set_rdk_mode(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)enableAndSetRdkMode:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::flexiv::RobotClient c(0u, capability);
    uwrosv2::flexiv::FlexivOperationalModeCmd cmd = uwrosv2::flexiv::FlexivOperationalModeCmd::sample();
    cmd.rdk_mode_code = f5[0];
    cmd.enable_drive_bit = f5[1];
    cmd.clear_fault_bit = f5[2];
    cmd.plan_index_id = f5[3];
    cmd.watchdog_ms = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::flexiv::FlexivOperationalModeCmd s = uwrosv2::flexiv::FlexivOperationalModeCmd::sample();
    uwrosv2::flexiv::FlexivOperationalModeCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::flexiv::FlexivOperationalModeCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::flexiv::FlexivOperationalModeCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRFlexivRtTorqueMotionClientCpp
+ (uint32_t)streamJointTorqueCommandDefault:(uint64_t)capability {
    uwrosv2::flexiv::RobotClient c(0u, capability);
    uwrosv2::flexiv::FlexivRtTorqueMotionClient sub(c);
    uwrosv2::flexiv::FlexivRtJointTorqueCmd cmd = uwrosv2::flexiv::FlexivRtJointTorqueCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.stream_joint_torque_command(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)streamJointTorqueCommand:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::flexiv::RobotClient c(0u, capability);
    uwrosv2::flexiv::FlexivRtJointTorqueCmd cmd = uwrosv2::flexiv::FlexivRtJointTorqueCmd::sample();
    cmd.control_mode_code = f5[0];
    cmd.axis_index = f5[1];
    cmd.pos_q_mrad = f5[2];
    cmd.torque_mnm = f5[3];
    cmd.max_vel_mrad_s = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::flexiv::FlexivRtJointTorqueCmd s = uwrosv2::flexiv::FlexivRtJointTorqueCmd::sample();
    uwrosv2::flexiv::FlexivRtJointTorqueCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::flexiv::FlexivRtJointTorqueCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::flexiv::FlexivRtJointTorqueCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRFlexivCartesianGripperClientCpp
+ (uint32_t)setCartesianStiffnessAndGripperDefault:(uint64_t)capability {
    uwrosv2::flexiv::RobotClient c(0u, capability);
    uwrosv2::flexiv::FlexivCartesianGripperClient sub(c);
    uwrosv2::flexiv::FlexivCartesianImpedanceCmd cmd = uwrosv2::flexiv::FlexivCartesianImpedanceCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.set_cartesian_stiffness_and_gripper(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)setCartesianStiffnessAndGripper:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::flexiv::RobotClient c(0u, capability);
    uwrosv2::flexiv::FlexivCartesianImpedanceCmd cmd = uwrosv2::flexiv::FlexivCartesianImpedanceCmd::sample();
    cmd.gripper_op_code = f5[0];
    cmd.width_um = f5[1];
    cmd.force_limit_mn = f5[2];
    cmd.trans_stiff_n_m = f5[3];
    cmd.do_port_mask = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::flexiv::FlexivCartesianImpedanceCmd s = uwrosv2::flexiv::FlexivCartesianImpedanceCmd::sample();
    uwrosv2::flexiv::FlexivCartesianImpedanceCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::flexiv::FlexivCartesianImpedanceCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::flexiv::FlexivCartesianImpedanceCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRFlexivRobotStatesClientCpp
+ (uint32_t)decodeRobotStatesAndDigitalIoDefault:(uint64_t)capability {
    uwrosv2::flexiv::RobotClient c(0u, capability);
    uwrosv2::flexiv::FlexivRobotStatesClient sub(c);
    uwrosv2::flexiv::FlexivRobotStatesTelemetry cmd = uwrosv2::flexiv::FlexivRobotStatesTelemetry::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.decode_robot_states_and_digital_io(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)decodeRobotStatesAndDigitalIo:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::flexiv::RobotClient c(0u, capability);
    uwrosv2::flexiv::FlexivRobotStatesTelemetry cmd = uwrosv2::flexiv::FlexivRobotStatesTelemetry::sample();
    cmd.rdk_mode_code = f5[0];
    cmd.fault_state_bit = f5[1];
    cmd.joint_q_mrad = f5[2];
    cmd.ext_force_mn = f5[3];
    cmd.digital_in_mask = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_feedback_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::flexiv::FlexivRobotStatesTelemetry s = uwrosv2::flexiv::FlexivRobotStatesTelemetry::sample();
    uwrosv2::flexiv::FlexivRobotStatesTelemetry d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::flexiv::FlexivRobotStatesTelemetry::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::flexiv::FlexivRobotStatesTelemetry::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRMujocoFlexivCpp
+ (int)hasNativeMethod:(const char *)name { return uwrosv2::flexiv::has_native_method(name) ? 1 : 0; }
+ (int)hasNativeGroup:(const char *)name { return uwrosv2::flexiv::has_native_group(name) ? 1 : 0; }
+ (size_t)submitBytes { return uwrosv2::flexiv::MUJOCO_SUBMIT_BYTES; }
+ (int)admitTargetMrad:(int32_t)angleMrad { return uwrosv2::flexiv::mujoco_admit_target_mrad(angleMrad) ? 1 : 0; }
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS {
    return uwrosv2::flexiv::mujoco_compute_pd_milli(targetMrad, qposMrad, qvelMradS);
}
+ (int)verifyProtocol {
    if (![self hasNativeMethod:"Gripper.getGripperStates"] || [self hasNativeMethod:"__wros_nonexistent__"]) return 0;
    if (![self admitTargetMrad:500] || [self admitTargetMrad:2000] || [self computePdMilli:500 qposMrad:100 qvelMradS:200] != 780) return 0;
    uint8_t buf[288]; uint64_t st = 1u, bl = 0u, sq = 0u;
    if (uwrosv2::flexiv::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, buf, 288u) != 288u) return 0;
    if (buf[262] != 0xe0u || buf[263] != 0x3fu) return 0;
    uint8_t r40[40] = {0}; r40[8] = 16u; r40[16] = 7u;
    if (!uwrosv2::flexiv::mujoco_decode_driver_result(r40, 40u, st, bl, sq)) return 0;
    return (st == 0u && bl == 16u && sq == 7u) ? 1 : 0;
}
@end
#endif
