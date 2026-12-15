#ifndef UWROSV2_OBJCPP_PAL_ROBOT_HH
#define UWROSV2_OBJCPP_PAL_ROBOT_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/pal/robot.hpp>
#include <uwrosv2/pal/Observation.hh>

@interface UWRRobotPalCpp : UWRObject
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

@implementation UWRRobotPalCpp
+ (uint32_t)defaultVersion { return uwrosv2::pal::DEFAULT_VERSION; }
+ (uint32_t)defaultProfileId { return uwrosv2::pal::DEFAULT_PROFILE_ID; }
+ (uint32_t)hostVersion { uwrosv2::pal::RobotClient c; return c.version(); }
+ (uint32_t)hostProfile { uwrosv2::pal::RobotClient c; return c.profile(); }
+ (size_t)wireTypeCount { return uwrosv2::pal::WIRE_TYPE_COUNT; }
+ (size_t)officialRecordCount { return uwrosv2::pal::OFFICIAL_RECORD_COUNT; }
+ (size_t)routeCount { return uwrosv2::pal::ROUTE_COUNT; }
+ (size_t)feedbackRouteCount { return uwrosv2::pal::FEEDBACK_ROUTE_COUNT; }
+ (size_t)commandRouteCount { return uwrosv2::pal::COMMAND_ROUTE_COUNT; }
+ (int)hasOfficialRecord:(const char *)name { return uwrosv2::pal::has_official_record(name) ? 1 : 0; }
+ (int)hasRoute:(const char *)endpoint { return uwrosv2::pal::has_route(endpoint) ? 1 : 0; }
+ (const char *)routeRole:(const char *)endpoint { return uwrosv2::pal::route_role(endpoint); }
+ (uint64_t)agpPageCount:(uint64_t)totalLen pageCap:(uint32_t)pageCap { return uwrosv2::pal::agp_page_count(totalLen, pageCap); }
+ (int)verifyAgpPaging {
    const uint8_t payload[4] = {0xaaU, 0xbbU, 0xccU, 0xddU}; uint8_t frame[28];
    if (uwrosv2::pal::AgpPage::encode(1u, UINT64_C(4), 0u, payload, 4u, frame, sizeof frame) != 28u) return 0;
    uwrosv2::pal::AgpPage dec;
    if (!uwrosv2::pal::AgpPage::decode(frame, sizeof frame, dec) || dec.flags != 1u || dec.total_len != UINT64_C(4) || memcmp(dec.payload, payload, 4u) != 0) return 0;
    frame[0] = 0x42u;
    if (uwrosv2::pal::AgpPage::decode(frame, sizeof frame, dec)) return 0;
    return 1;
}
+ (int)verifyAll {
    static const uint8_t sample[] = {
        0x03, 0x00, 0x00, 0x87, 0x42
    };
    uwrosv2::pal::RobotClient client;
    uwrosv2::pal::ObservationRecord obs;
    if (!client.decode_observation(sample, sizeof sample, obs)) return 0;
    uint8_t encoded[sizeof sample];
    if (client.encode_observation(obs, encoded, sizeof encoded) != sizeof sample) return 0;
    if (memcmp(encoded, sample, sizeof sample) != 0) return 0;
    const uint8_t payload[4] = {1u, 2u, 3u, 4u}; uint8_t env[12];
    size_t elen = uwrosv2::pal::DriverEnvelope::encode_command(UINT64_C(7), payload, 4u, env, sizeof env);
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2::pal::DriverEnvelope::decode_feedback(env, elen, seq, &back, &blen)) return 0;
    if (seq != UINT64_C(7) || blen != 4u || memcmp(back, payload, 4u) != 0) return 0;
    static const uint8_t guest[] = {
        0x00, 0x00, 0x00, 0x00, 0x00
    };
    static const uint8_t wire[] = {
        0x00, 0x00, 0x00, 0x00, 0x00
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

@interface UWRPalMotionManagerClientCpp : UWRObject
+ (uint32_t)executePlayMotionPresetDefault:(uint64_t)capability;
+ (uint32_t)executePlayMotionPreset:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRPalWholeBodyTrajClientCpp : UWRObject
+ (uint32_t)sendTorsoAndArmGoalDefault:(uint64_t)capability;
+ (uint32_t)sendTorsoAndArmGoal:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRPalGripperTtsClientCpp : UWRObject
+ (uint32_t)commandGripperAndTtsDefault:(uint64_t)capability;
+ (uint32_t)commandGripperAndTts:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRPalDiagnosticsClientCpp : UWRObject
+ (uint32_t)readBatteryAndDiagnosticsDefault:(uint64_t)capability;
+ (uint32_t)readBatteryAndDiagnostics:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRMujocoPalCpp : UWRObject
+ (int)hasNativeMethod:(const char *)name;
+ (int)hasNativeGroup:(const char *)name;
+ (size_t)submitBytes;
+ (int)admitTargetMrad:(int32_t)angleMrad;
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS;
+ (int)verifyProtocol;
@end

@implementation UWRPalMotionManagerClientCpp
+ (uint32_t)executePlayMotionPresetDefault:(uint64_t)capability {
    uwrosv2::pal::RobotClient c(0u, capability);
    uwrosv2::pal::PalMotionManagerClient sub(c);
    uwrosv2::pal::PalPlayMotionModeCmd cmd = uwrosv2::pal::PalPlayMotionModeCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.execute_play_motion_preset(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)executePlayMotionPreset:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::pal::RobotClient c(0u, capability);
    uwrosv2::pal::PalPlayMotionModeCmd cmd = uwrosv2::pal::PalPlayMotionModeCmd::sample();
    cmd.motion_preset_code = f5[0];
    cmd.skip_planning_bit = f5[1];
    cmd.controller_slot_idx = f5[2];
    cmd.activate_ctrl_bit = f5[3];
    cmd.watchdog_ms = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::pal::PalPlayMotionModeCmd s = uwrosv2::pal::PalPlayMotionModeCmd::sample();
    uwrosv2::pal::PalPlayMotionModeCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::pal::PalPlayMotionModeCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::pal::PalPlayMotionModeCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRPalWholeBodyTrajClientCpp
+ (uint32_t)sendTorsoAndArmGoalDefault:(uint64_t)capability {
    uwrosv2::pal::RobotClient c(0u, capability);
    uwrosv2::pal::PalWholeBodyTrajClient sub(c);
    uwrosv2::pal::PalWholeBodyJointCmd cmd = uwrosv2::pal::PalWholeBodyJointCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.send_torso_and_arm_goal(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)sendTorsoAndArmGoal:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::pal::RobotClient c(0u, capability);
    uwrosv2::pal::PalWholeBodyJointCmd cmd = uwrosv2::pal::PalWholeBodyJointCmd::sample();
    cmd.group_idx = f5[0];
    cmd.joint_idx = f5[1];
    cmd.torso_lift_mm = f5[2];
    cmd.arm_q_mrad = f5[3];
    cmd.base_vx_mm_s = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::pal::PalWholeBodyJointCmd s = uwrosv2::pal::PalWholeBodyJointCmd::sample();
    uwrosv2::pal::PalWholeBodyJointCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::pal::PalWholeBodyJointCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::pal::PalWholeBodyJointCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRPalGripperTtsClientCpp
+ (uint32_t)commandGripperAndTtsDefault:(uint64_t)capability {
    uwrosv2::pal::RobotClient c(0u, capability);
    uwrosv2::pal::PalGripperTtsClient sub(c);
    uwrosv2::pal::PalGripperSpeechCmd cmd = uwrosv2::pal::PalGripperSpeechCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.command_gripper_and_tts(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)commandGripperAndTts:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::pal::RobotClient c(0u, capability);
    uwrosv2::pal::PalGripperSpeechCmd cmd = uwrosv2::pal::PalGripperSpeechCmd::sample();
    cmd.gripper_op_code = f5[0];
    cmd.finger_gap_um = f5[1];
    cmd.effort_mn = f5[2];
    cmd.tts_phrase_id = f5[3];
    cmd.head_tilt_mrad = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::pal::PalGripperSpeechCmd s = uwrosv2::pal::PalGripperSpeechCmd::sample();
    uwrosv2::pal::PalGripperSpeechCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::pal::PalGripperSpeechCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::pal::PalGripperSpeechCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRPalDiagnosticsClientCpp
+ (uint32_t)readBatteryAndDiagnosticsDefault:(uint64_t)capability {
    uwrosv2::pal::RobotClient c(0u, capability);
    uwrosv2::pal::PalDiagnosticsClient sub(c);
    uwrosv2::pal::PalControllerTelemetry cmd = uwrosv2::pal::PalControllerTelemetry::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.read_battery_and_diagnostics(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)readBatteryAndDiagnostics:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::pal::RobotClient c(0u, capability);
    uwrosv2::pal::PalControllerTelemetry cmd = uwrosv2::pal::PalControllerTelemetry::sample();
    cmd.charge_level_code = f5[0];
    cmd.batt_voltage_mv = f5[1];
    cmd.torso_meas_mm = f5[2];
    cmd.arm_meas_mrad = f5[3];
    cmd.estop_active_bit = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_feedback_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::pal::PalControllerTelemetry s = uwrosv2::pal::PalControllerTelemetry::sample();
    uwrosv2::pal::PalControllerTelemetry d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::pal::PalControllerTelemetry::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::pal::PalControllerTelemetry::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRMujocoPalCpp
+ (int)hasNativeMethod:(const char *)name { return uwrosv2::pal::has_native_method(name) ? 1 : 0; }
+ (int)hasNativeGroup:(const char *)name { return uwrosv2::pal::has_native_group(name) ? 1 : 0; }
+ (size_t)submitBytes { return uwrosv2::pal::MUJOCO_SUBMIT_BYTES; }
+ (int)admitTargetMrad:(int32_t)angleMrad { return uwrosv2::pal::mujoco_admit_target_mrad(angleMrad) ? 1 : 0; }
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS {
    return uwrosv2::pal::mujoco_compute_pd_milli(targetMrad, qposMrad, qvelMradS);
}
+ (int)verifyProtocol {
    if (![self hasNativeMethod:"PlayMotionClient::sendGoal"] || [self hasNativeMethod:"__wros_nonexistent__"]) return 0;
    if (![self admitTargetMrad:500] || [self admitTargetMrad:2000] || [self computePdMilli:500 qposMrad:100 qvelMradS:200] != 780) return 0;
    uint8_t buf[288]; uint64_t st = 1u, bl = 0u, sq = 0u;
    if (uwrosv2::pal::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, buf, 288u) != 288u) return 0;
    if (buf[262] != 0xe0u || buf[263] != 0x3fu) return 0;
    uint8_t r40[40] = {0}; r40[8] = 16u; r40[16] = 7u;
    if (!uwrosv2::pal::mujoco_decode_driver_result(r40, 40u, st, bl, sq)) return 0;
    return (st == 0u && bl == 16u && sq == 7u) ? 1 : 0;
}
@end
#endif
