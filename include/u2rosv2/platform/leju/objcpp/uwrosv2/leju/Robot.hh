#ifndef UWROSV2_OBJCPP_LEJU_ROBOT_HH
#define UWROSV2_OBJCPP_LEJU_ROBOT_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/leju/robot.hpp>
#include <uwrosv2/leju/Observation.hh>

@interface UWRRobotLejuCpp : UWRObject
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

@implementation UWRRobotLejuCpp
+ (uint32_t)defaultVersion { return uwrosv2::leju::DEFAULT_VERSION; }
+ (uint32_t)defaultProfileId { return uwrosv2::leju::DEFAULT_PROFILE_ID; }
+ (uint32_t)hostVersion { uwrosv2::leju::RobotClient c; return c.version(); }
+ (uint32_t)hostProfile { uwrosv2::leju::RobotClient c; return c.profile(); }
+ (size_t)wireTypeCount { return uwrosv2::leju::WIRE_TYPE_COUNT; }
+ (size_t)officialRecordCount { return uwrosv2::leju::OFFICIAL_RECORD_COUNT; }
+ (size_t)routeCount { return uwrosv2::leju::ROUTE_COUNT; }
+ (size_t)feedbackRouteCount { return uwrosv2::leju::FEEDBACK_ROUTE_COUNT; }
+ (size_t)commandRouteCount { return uwrosv2::leju::COMMAND_ROUTE_COUNT; }
+ (int)hasOfficialRecord:(const char *)name { return uwrosv2::leju::has_official_record(name) ? 1 : 0; }
+ (int)hasRoute:(const char *)endpoint { return uwrosv2::leju::has_route(endpoint) ? 1 : 0; }
+ (const char *)routeRole:(const char *)endpoint { return uwrosv2::leju::route_role(endpoint); }
+ (uint64_t)agpPageCount:(uint64_t)totalLen pageCap:(uint32_t)pageCap { return uwrosv2::leju::agp_page_count(totalLen, pageCap); }
+ (int)verifyAgpPaging {
    const uint8_t payload[4] = {0xaaU, 0xbbU, 0xccU, 0xddU}; uint8_t frame[28];
    if (uwrosv2::leju::AgpPage::encode(1u, UINT64_C(4), 0u, payload, 4u, frame, sizeof frame) != 28u) return 0;
    uwrosv2::leju::AgpPage dec;
    if (!uwrosv2::leju::AgpPage::decode(frame, sizeof frame, dec) || dec.flags != 1u || dec.total_len != UINT64_C(4) || memcmp(dec.payload, payload, 4u) != 0) return 0;
    frame[0] = 0x42u;
    if (uwrosv2::leju::AgpPage::decode(frame, sizeof frame, dec)) return 0;
    return 1;
}
+ (int)verifyAll {
    static const uint8_t sample[] = {
        0x00, 0x6e, 0xbe, 0x00, 0x00, 0xcc, 0xf7, 0xff, 0xff, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x41, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0xfd, 0xff, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    };
    uwrosv2::leju::RobotClient client;
    uwrosv2::leju::ObservationRecord obs;
    if (!client.decode_observation(sample, sizeof sample, obs)) return 0;
    uint8_t encoded[sizeof sample];
    if (client.encode_observation(obs, encoded, sizeof encoded) != sizeof sample) return 0;
    if (memcmp(encoded, sample, sizeof sample) != 0) return 0;
    const uint8_t payload[4] = {1u, 2u, 3u, 4u}; uint8_t env[12];
    size_t elen = uwrosv2::leju::DriverEnvelope::encode_command(UINT64_C(7), payload, 4u, env, sizeof env);
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2::leju::DriverEnvelope::decode_feedback(env, elen, seq, &back, &blen)) return 0;
    if (seq != UINT64_C(7) || blen != 4u || memcmp(back, payload, 4u) != 0) return 0;
    static const uint8_t guest[] = {
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    };
    static const uint8_t wire[] = {
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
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

@interface UWRKuavoPhaseLifecycleClientCpp : UWRObject
+ (uint32_t)changeGaitPhaseAndArmModeDefault:(uint64_t)capability;
+ (uint32_t)changeGaitPhaseAndArmMode:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRKuavoWholeBodyMotionClientCpp : UWRObject
+ (uint32_t)publishWholeBodyCmdDefault:(uint64_t)capability;
+ (uint32_t)publishWholeBodyCmd:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRKuavoDexHandHeadClientCpp : UWRObject
+ (uint32_t)controlDexHandAndHeadDefault:(uint64_t)capability;
+ (uint32_t)controlDexHandAndHead:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRKuavoHumanoidTelemetryClientCpp : UWRObject
+ (uint32_t)readBatteryAndSensorsDefault:(uint64_t)capability;
+ (uint32_t)readBatteryAndSensors:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRMujocoLejuCpp : UWRObject
+ (int)hasNativeMethod:(const char *)name;
+ (int)hasNativeGroup:(const char *)name;
+ (size_t)submitBytes;
+ (int)admitTargetMrad:(int32_t)angleMrad;
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS;
+ (int)verifyProtocol;
@end

@implementation UWRKuavoPhaseLifecycleClientCpp
+ (uint32_t)changeGaitPhaseAndArmModeDefault:(uint64_t)capability {
    uwrosv2::leju::RobotClient c(0u, capability);
    uwrosv2::leju::KuavoPhaseLifecycleClient sub(c);
    uwrosv2::leju::KuavoPhaseModeCmd cmd = uwrosv2::leju::KuavoPhaseModeCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.change_gait_phase_and_arm_mode(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)changeGaitPhaseAndArmMode:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::leju::RobotClient c(0u, capability);
    uwrosv2::leju::KuavoPhaseModeCmd cmd = uwrosv2::leju::KuavoPhaseModeCmd::sample();
    cmd.gait_phase_code = f5[0];
    cmd.arm_ctrl_mode = f5[1];
    cmd.chassis_enable_bit = f5[2];
    cmd.calib_zero_bit = f5[3];
    cmd.watchdog_ms = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::leju::KuavoPhaseModeCmd s = uwrosv2::leju::KuavoPhaseModeCmd::sample();
    uwrosv2::leju::KuavoPhaseModeCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::leju::KuavoPhaseModeCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::leju::KuavoPhaseModeCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRKuavoWholeBodyMotionClientCpp
+ (uint32_t)publishWholeBodyCmdDefault:(uint64_t)capability {
    uwrosv2::leju::RobotClient c(0u, capability);
    uwrosv2::leju::KuavoWholeBodyMotionClient sub(c);
    uwrosv2::leju::KuavoWholeBodyJointCmd cmd = uwrosv2::leju::KuavoWholeBodyJointCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.publish_whole_body_cmd(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)publishWholeBodyCmd:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::leju::RobotClient c(0u, capability);
    uwrosv2::leju::KuavoWholeBodyJointCmd cmd = uwrosv2::leju::KuavoWholeBodyJointCmd::sample();
    cmd.joint_slot_idx = f5[0];
    cmd.q_des_mrad = f5[1];
    cmd.dq_des_mrad_s = f5[2];
    cmd.cmd_vx_mm_s = f5[3];
    cmd.cmd_wz_mrad_s = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::leju::KuavoWholeBodyJointCmd s = uwrosv2::leju::KuavoWholeBodyJointCmd::sample();
    uwrosv2::leju::KuavoWholeBodyJointCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::leju::KuavoWholeBodyJointCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::leju::KuavoWholeBodyJointCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRKuavoDexHandHeadClientCpp
+ (uint32_t)controlDexHandAndHeadDefault:(uint64_t)capability {
    uwrosv2::leju::RobotClient c(0u, capability);
    uwrosv2::leju::KuavoDexHandHeadClient sub(c);
    uwrosv2::leju::KuavoDexHandHeadCmd cmd = uwrosv2::leju::KuavoDexHandHeadCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.control_dex_hand_and_head(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)controlDexHandAndHead:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::leju::RobotClient c(0u, capability);
    uwrosv2::leju::KuavoDexHandHeadCmd cmd = uwrosv2::leju::KuavoDexHandHeadCmd::sample();
    cmd.hand_side_code = f5[0];
    cmd.finger_mask = f5[1];
    cmd.grasp_permille = f5[2];
    cmd.head_yaw_mrad = f5[3];
    cmd.head_pitch_mrad = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::leju::KuavoDexHandHeadCmd s = uwrosv2::leju::KuavoDexHandHeadCmd::sample();
    uwrosv2::leju::KuavoDexHandHeadCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::leju::KuavoDexHandHeadCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::leju::KuavoDexHandHeadCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRKuavoHumanoidTelemetryClientCpp
+ (uint32_t)readBatteryAndSensorsDefault:(uint64_t)capability {
    uwrosv2::leju::RobotClient c(0u, capability);
    uwrosv2::leju::KuavoHumanoidTelemetryClient sub(c);
    uwrosv2::leju::KuavoHumanoidTelemetry cmd = uwrosv2::leju::KuavoHumanoidTelemetry::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.read_battery_and_sensors(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)readBatteryAndSensors:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::leju::RobotClient c(0u, capability);
    uwrosv2::leju::KuavoHumanoidTelemetry cmd = uwrosv2::leju::KuavoHumanoidTelemetry::sample();
    cmd.gait_phase_code = f5[0];
    cmd.pack_voltage_mv = f5[1];
    cmd.batt_soc_pct = f5[2];
    cmd.joint_q_mrad = f5[3];
    cmd.temp_max_mc = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_feedback_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::leju::KuavoHumanoidTelemetry s = uwrosv2::leju::KuavoHumanoidTelemetry::sample();
    uwrosv2::leju::KuavoHumanoidTelemetry d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::leju::KuavoHumanoidTelemetry::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::leju::KuavoHumanoidTelemetry::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRMujocoLejuCpp
+ (int)hasNativeMethod:(const char *)name { return uwrosv2::leju::has_native_method(name) ? 1 : 0; }
+ (int)hasNativeGroup:(const char *)name { return uwrosv2::leju::has_native_group(name) ? 1 : 0; }
+ (size_t)submitBytes { return uwrosv2::leju::MUJOCO_SUBMIT_BYTES; }
+ (int)admitTargetMrad:(int32_t)angleMrad { return uwrosv2::leju::mujoco_admit_target_mrad(angleMrad) ? 1 : 0; }
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS {
    return uwrosv2::leju::mujoco_compute_pd_milli(targetMrad, qposMrad, qvelMradS);
}
+ (int)verifyProtocol {
    if (![self hasNativeMethod:"KuavoRobot::init"] || [self hasNativeMethod:"__wros_nonexistent__"]) return 0;
    if (![self admitTargetMrad:500] || [self admitTargetMrad:2000] || [self computePdMilli:500 qposMrad:100 qvelMradS:200] != 780) return 0;
    uint8_t buf[288]; uint64_t st = 1u, bl = 0u, sq = 0u;
    if (uwrosv2::leju::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, buf, 288u) != 288u) return 0;
    if (buf[262] != 0xe0u || buf[263] != 0x3fu) return 0;
    uint8_t r40[40] = {0}; r40[8] = 16u; r40[16] = 7u;
    if (!uwrosv2::leju::mujoco_decode_driver_result(r40, 40u, st, bl, sq)) return 0;
    return (st == 0u && bl == 16u && sq == 7u) ? 1 : 0;
}
@end
#endif
