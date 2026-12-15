#ifndef UWROSV2_OBJCPP_KUKA_ROBOT_HH
#define UWROSV2_OBJCPP_KUKA_ROBOT_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/kuka/robot.hpp>
#include <uwrosv2/kuka/Observation.hh>

@interface UWRRobotKukaCpp : UWRObject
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

@implementation UWRRobotKukaCpp
+ (uint32_t)defaultVersion { return uwrosv2::kuka::DEFAULT_VERSION; }
+ (uint32_t)defaultProfileId { return uwrosv2::kuka::DEFAULT_PROFILE_ID; }
+ (uint32_t)hostVersion { uwrosv2::kuka::RobotClient c; return c.version(); }
+ (uint32_t)hostProfile { uwrosv2::kuka::RobotClient c; return c.profile(); }
+ (size_t)wireTypeCount { return uwrosv2::kuka::WIRE_TYPE_COUNT; }
+ (size_t)officialRecordCount { return uwrosv2::kuka::OFFICIAL_RECORD_COUNT; }
+ (size_t)routeCount { return uwrosv2::kuka::ROUTE_COUNT; }
+ (size_t)feedbackRouteCount { return uwrosv2::kuka::FEEDBACK_ROUTE_COUNT; }
+ (size_t)commandRouteCount { return uwrosv2::kuka::COMMAND_ROUTE_COUNT; }
+ (int)hasOfficialRecord:(const char *)name { return uwrosv2::kuka::has_official_record(name) ? 1 : 0; }
+ (int)hasRoute:(const char *)endpoint { return uwrosv2::kuka::has_route(endpoint) ? 1 : 0; }
+ (const char *)routeRole:(const char *)endpoint { return uwrosv2::kuka::route_role(endpoint); }
+ (uint64_t)agpPageCount:(uint64_t)totalLen pageCap:(uint32_t)pageCap { return uwrosv2::kuka::agp_page_count(totalLen, pageCap); }
+ (int)verifyAgpPaging {
    const uint8_t payload[4] = {0xaaU, 0xbbU, 0xccU, 0xddU}; uint8_t frame[28];
    if (uwrosv2::kuka::AgpPage::encode(1u, UINT64_C(4), 0u, payload, 4u, frame, sizeof frame) != 28u) return 0;
    uwrosv2::kuka::AgpPage dec;
    if (!uwrosv2::kuka::AgpPage::decode(frame, sizeof frame, dec) || dec.flags != 1u || dec.total_len != UINT64_C(4) || memcmp(dec.payload, payload, 4u) != 0) return 0;
    frame[0] = 0x42u;
    if (uwrosv2::kuka::AgpPage::decode(frame, sizeof frame, dec)) return 0;
    return 1;
}
+ (int)verifyAll {
    static const uint8_t sample[] = {
        0x00, 0x01, 0x00, 0x00, 0x00, 0x02, 0x01, 0x00, 0x00, 0x00, 0x00, 0x03,
        0x00
    };
    uwrosv2::kuka::RobotClient client;
    uwrosv2::kuka::ObservationRecord obs;
    if (!client.decode_observation(sample, sizeof sample, obs)) return 0;
    uint8_t encoded[sizeof sample];
    if (client.encode_observation(obs, encoded, sizeof encoded) != sizeof sample) return 0;
    if (memcmp(encoded, sample, sizeof sample) != 0) return 0;
    const uint8_t payload[4] = {1u, 2u, 3u, 4u}; uint8_t env[12];
    size_t elen = uwrosv2::kuka::DriverEnvelope::encode_command(UINT64_C(7), payload, 4u, env, sizeof env);
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2::kuka::DriverEnvelope::decode_feedback(env, elen, seq, &back, &blen)) return 0;
    if (seq != UINT64_C(7) || blen != 4u || memcmp(back, payload, 4u) != 0) return 0;
    static const uint8_t guest[] = {
        0x03, 0x00, 0x00, 0x00, 0x6f, 0x6b, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00,
        0x6f, 0x6b, 0x00
    };
    static const uint8_t wire[] = {
        0x00, 0x01, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0x6f, 0x6b, 0x00, 0x00,
        0x03, 0x00, 0x00, 0x00, 0x6f, 0x6b, 0x00
    };
    uint8_t gbuf[sizeof guest + 64u]; uint8_t wbuf[sizeof wire + 64u];
    uint64_t gw = 0u; uint64_t ww = 0u;
    if (client.decode_wire(UINT32_C(10692987), false, wire, sizeof wire, gbuf, sizeof gbuf, &gw) != 0u) return 0;
    if (gw != sizeof guest || memcmp(gbuf, guest, sizeof guest) != 0) return 0;
    if (client.encode_wire(UINT32_C(10692987), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) return 0;
    if (ww != sizeof wire || memcmp(wbuf, wire, sizeof wire) != 0) return 0;
    uint64_t rw = 0u; uint8_t rb[8] = {0};
    if (client.feedback_submit(guest, sizeof guest, rb, sizeof rb, &rw) == 0u) return 0;
    return 1;
}
@end

@interface UWRKukaFriSessionClientCpp : UWRObject
+ (uint32_t)configureFriSessionModeDefault:(uint64_t)capability;
+ (uint32_t)configureFriSessionMode:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRKukaFriJointOverlayClientCpp : UWRObject
+ (uint32_t)sendFriJointImpedanceCmdDefault:(uint64_t)capability;
+ (uint32_t)sendFriJointImpedanceCmd:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRKukaRsiCartesianIoClientCpp : UWRObject
+ (uint32_t)sendRsiCartesianCorrDefault:(uint64_t)capability;
+ (uint32_t)sendRsiCartesianCorr:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRKukaFriMonitorClientCpp : UWRObject
+ (uint32_t)readKssAndFriTelemetryDefault:(uint64_t)capability;
+ (uint32_t)readKssAndFriTelemetry:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRMujocoKukaCpp : UWRObject
+ (int)hasNativeMethod:(const char *)name;
+ (int)hasNativeGroup:(const char *)name;
+ (size_t)submitBytes;
+ (int)admitTargetMrad:(int32_t)angleMrad;
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS;
+ (int)verifyProtocol;
@end

@implementation UWRKukaFriSessionClientCpp
+ (uint32_t)configureFriSessionModeDefault:(uint64_t)capability {
    uwrosv2::kuka::RobotClient c(0u, capability);
    uwrosv2::kuka::KukaFriSessionClient sub(c);
    uwrosv2::kuka::KukaFriSessionModeCmd cmd = uwrosv2::kuka::KukaFriSessionModeCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.configure_fri_session_mode(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)configureFriSessionMode:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::kuka::RobotClient c(0u, capability);
    uwrosv2::kuka::KukaFriSessionModeCmd cmd = uwrosv2::kuka::KukaFriSessionModeCmd::sample();
    cmd.session_state_req = f5[0];
    cmd.ctrl_mode_code = f5[1];
    cmd.drives_enable_bit = f5[2];
    cmd.safety_ack_bit = f5[3];
    cmd.sample_rate_ms = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::kuka::KukaFriSessionModeCmd s = uwrosv2::kuka::KukaFriSessionModeCmd::sample();
    uwrosv2::kuka::KukaFriSessionModeCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::kuka::KukaFriSessionModeCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::kuka::KukaFriSessionModeCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRKukaFriJointOverlayClientCpp
+ (uint32_t)sendFriJointImpedanceCmdDefault:(uint64_t)capability {
    uwrosv2::kuka::RobotClient c(0u, capability);
    uwrosv2::kuka::KukaFriJointOverlayClient sub(c);
    uwrosv2::kuka::KukaFriJointTorqueCmd cmd = uwrosv2::kuka::KukaFriJointTorqueCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.send_fri_joint_impedance_cmd(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)sendFriJointImpedanceCmd:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::kuka::RobotClient c(0u, capability);
    uwrosv2::kuka::KukaFriJointTorqueCmd cmd = uwrosv2::kuka::KukaFriJointTorqueCmd::sample();
    cmd.axis_index = f5[0];
    cmd.pos_q_mrad = f5[1];
    cmd.stiffness_nm_rad = f5[2];
    cmd.damping_permille = f5[3];
    cmd.torque_overlay_mnm = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::kuka::KukaFriJointTorqueCmd s = uwrosv2::kuka::KukaFriJointTorqueCmd::sample();
    uwrosv2::kuka::KukaFriJointTorqueCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::kuka::KukaFriJointTorqueCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::kuka::KukaFriJointTorqueCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRKukaRsiCartesianIoClientCpp
+ (uint32_t)sendRsiCartesianCorrDefault:(uint64_t)capability {
    uwrosv2::kuka::RobotClient c(0u, capability);
    uwrosv2::kuka::KukaRsiCartesianIoClient sub(c);
    uwrosv2::kuka::KukaRsiCartesianCmd cmd = uwrosv2::kuka::KukaRsiCartesianCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.send_rsi_cartesian_corr(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)sendRsiCartesianCorr:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::kuka::RobotClient c(0u, capability);
    uwrosv2::kuka::KukaRsiCartesianCmd cmd = uwrosv2::kuka::KukaRsiCartesianCmd::sample();
    cmd.rsi_frame_id = f5[0];
    cmd.dx_um = f5[1];
    cmd.dy_um = f5[2];
    cmd.dz_um = f5[3];
    cmd.krc_dout_mask = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::kuka::KukaRsiCartesianCmd s = uwrosv2::kuka::KukaRsiCartesianCmd::sample();
    uwrosv2::kuka::KukaRsiCartesianCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::kuka::KukaRsiCartesianCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::kuka::KukaRsiCartesianCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRKukaFriMonitorClientCpp
+ (uint32_t)readKssAndFriTelemetryDefault:(uint64_t)capability {
    uwrosv2::kuka::RobotClient c(0u, capability);
    uwrosv2::kuka::KukaFriMonitorClient sub(c);
    uwrosv2::kuka::KukaFriMonitorTelemetry cmd = uwrosv2::kuka::KukaFriMonitorTelemetry::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.read_kss_and_fri_telemetry(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)readKssAndFriTelemetry:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::kuka::RobotClient c(0u, capability);
    uwrosv2::kuka::KukaFriMonitorTelemetry cmd = uwrosv2::kuka::KukaFriMonitorTelemetry::sample();
    cmd.session_state_code = f5[0];
    cmd.tracking_perf_pct = f5[1];
    cmd.meas_q_mrad = f5[2];
    cmd.ext_tau_mnm = f5[3];
    cmd.kss_drives_on_bit = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_feedback_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::kuka::KukaFriMonitorTelemetry s = uwrosv2::kuka::KukaFriMonitorTelemetry::sample();
    uwrosv2::kuka::KukaFriMonitorTelemetry d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::kuka::KukaFriMonitorTelemetry::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::kuka::KukaFriMonitorTelemetry::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRMujocoKukaCpp
+ (int)hasNativeMethod:(const char *)name { return uwrosv2::kuka::has_native_method(name) ? 1 : 0; }
+ (int)hasNativeGroup:(const char *)name { return uwrosv2::kuka::has_native_group(name) ? 1 : 0; }
+ (size_t)submitBytes { return uwrosv2::kuka::MUJOCO_SUBMIT_BYTES; }
+ (int)admitTargetMrad:(int32_t)angleMrad { return uwrosv2::kuka::mujoco_admit_target_mrad(angleMrad) ? 1 : 0; }
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS {
    return uwrosv2::kuka::mujoco_compute_pd_milli(targetMrad, qposMrad, qvelMradS);
}
+ (int)verifyProtocol {
    if (![self hasNativeMethod:"kuka.fri.CartesianVector"] || [self hasNativeMethod:"__wros_nonexistent__"]) return 0;
    if (![self admitTargetMrad:500] || [self admitTargetMrad:2000] || [self computePdMilli:500 qposMrad:100 qvelMradS:200] != 780) return 0;
    uint8_t buf[288]; uint64_t st = 1u, bl = 0u, sq = 0u;
    if (uwrosv2::kuka::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, buf, 288u) != 288u) return 0;
    if (buf[262] != 0xe0u || buf[263] != 0x3fu) return 0;
    uint8_t r40[40] = {0}; r40[8] = 16u; r40[16] = 7u;
    if (!uwrosv2::kuka::mujoco_decode_driver_result(r40, 40u, st, bl, sq)) return 0;
    return (st == 0u && bl == 16u && sq == 7u) ? 1 : 0;
}
@end
#endif
