#ifndef UWROSV2_OBJCPP_WASI_ROBOT_HH
#define UWROSV2_OBJCPP_WASI_ROBOT_HH
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/wasi/robot.hpp>
#include <uwrosv2/wasi/Observation.hh>

@interface UWRRobotWasiCpp : UWRObject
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

@implementation UWRRobotWasiCpp
+ (uint32_t)defaultVersion { return uwrosv2::wasi::DEFAULT_VERSION; }
+ (uint32_t)defaultProfileId { return uwrosv2::wasi::DEFAULT_PROFILE_ID; }
+ (uint32_t)hostVersion { uwrosv2::wasi::RobotClient c; return c.version(); }
+ (uint32_t)hostProfile { uwrosv2::wasi::RobotClient c; return c.profile(); }
+ (size_t)wireTypeCount { return uwrosv2::wasi::WIRE_TYPE_COUNT; }
+ (size_t)officialRecordCount { return uwrosv2::wasi::OFFICIAL_RECORD_COUNT; }
+ (size_t)routeCount { return uwrosv2::wasi::ROUTE_COUNT; }
+ (size_t)feedbackRouteCount { return uwrosv2::wasi::FEEDBACK_ROUTE_COUNT; }
+ (size_t)commandRouteCount { return uwrosv2::wasi::COMMAND_ROUTE_COUNT; }
+ (int)hasOfficialRecord:(const char *)name { return uwrosv2::wasi::has_official_record(name) ? 1 : 0; }
+ (int)hasRoute:(const char *)endpoint { return uwrosv2::wasi::has_route(endpoint) ? 1 : 0; }
+ (const char *)routeRole:(const char *)endpoint { return uwrosv2::wasi::route_role(endpoint); }
+ (uint64_t)agpPageCount:(uint64_t)totalLen pageCap:(uint32_t)pageCap { return uwrosv2::wasi::agp_page_count(totalLen, pageCap); }
+ (int)verifyAgpPaging {
    const uint8_t payload[4] = {0xaaU, 0xbbU, 0xccU, 0xddU}; uint8_t frame[28];
    if (uwrosv2::wasi::AgpPage::encode(1u, UINT64_C(4), 0u, payload, 4u, frame, sizeof frame) != 28u) return 0;
    uwrosv2::wasi::AgpPage dec;
    if (!uwrosv2::wasi::AgpPage::decode(frame, sizeof frame, dec) || dec.flags != 1u || dec.total_len != UINT64_C(4) || memcmp(dec.payload, payload, 4u) != 0) return 0;
    frame[0] = 0x42u;
    if (uwrosv2::wasi::AgpPage::decode(frame, sizeof frame, dec)) return 0;
    return 1;
}
+ (int)verifyAll {
    static const uint8_t sample[] = {
        0x04, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x42, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00
    };
    uwrosv2::wasi::RobotClient client;
    uwrosv2::wasi::ObservationRecord obs;
    if (!client.decode_observation(sample, sizeof sample, obs)) return 0;
    uint8_t encoded[sizeof sample];
    if (client.encode_observation(obs, encoded, sizeof encoded) != sizeof sample) return 0;
    if (memcmp(encoded, sample, sizeof sample) != 0) return 0;
    const uint8_t payload[4] = {1u, 2u, 3u, 4u}; uint8_t env[12];
    size_t elen = uwrosv2::wasi::DriverEnvelope::encode_command(UINT64_C(7), payload, 4u, env, sizeof env);
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2::wasi::DriverEnvelope::decode_feedback(env, elen, seq, &back, &blen)) return 0;
    if (seq != UINT64_C(7) || blen != 4u || memcmp(back, payload, 4u) != 0) return 0;
    static const uint8_t guest[] = {
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    };
    static const uint8_t wire[] = {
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

@interface UWRWasiCapabilityGrantClientCpp : UWRObject
+ (uint32_t)verifyPreopenFdStatDefault:(uint64_t)capability;
+ (uint32_t)verifyPreopenFdStat:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRWasiDescriptorIoClientCpp : UWRObject
+ (uint32_t)executeBoundedFdIoDefault:(uint64_t)capability;
+ (uint32_t)executeBoundedFdIo:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRWasiClockPollClientCpp : UWRObject
+ (uint32_t)sampleClockAndPollDefault:(uint64_t)capability;
+ (uint32_t)sampleClockAndPoll:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRWasiFdStatTelemetryClientCpp : UWRObject
+ (uint32_t)decodeFdStatStructDefault:(uint64_t)capability;
+ (uint32_t)decodeFdStatStruct:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateRoundTrip;
@end

@interface UWRMujocoWasiCpp : UWRObject
+ (int)hasNativeMethod:(const char *)name;
+ (int)hasNativeGroup:(const char *)name;
+ (size_t)submitBytes;
+ (int)admitTargetMrad:(int32_t)angleMrad;
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS;
+ (int)verifyProtocol;
@end

@implementation UWRWasiCapabilityGrantClientCpp
+ (uint32_t)verifyPreopenFdStatDefault:(uint64_t)capability {
    uwrosv2::wasi::RobotClient c(0u, capability);
    uwrosv2::wasi::WasiCapabilityGrantClient sub(c);
    uwrosv2::wasi::WasiRightsModeCmd cmd = uwrosv2::wasi::WasiRightsModeCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.verify_preopen_fd_stat(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)verifyPreopenFdStat:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::wasi::RobotClient c(0u, capability);
    uwrosv2::wasi::WasiRightsModeCmd cmd = uwrosv2::wasi::WasiRightsModeCmd::sample();
    cmd.fd_num = f5[0];
    cmd.filetype_code = f5[1];
    cmd.fdflags_mask = f5[2];
    cmd.rights_base_mask = f5[3];
    cmd.noinherit_env_bit = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::wasi::WasiRightsModeCmd s = uwrosv2::wasi::WasiRightsModeCmd::sample();
    uwrosv2::wasi::WasiRightsModeCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::wasi::WasiRightsModeCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::wasi::WasiRightsModeCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRWasiDescriptorIoClientCpp
+ (uint32_t)executeBoundedFdIoDefault:(uint64_t)capability {
    uwrosv2::wasi::RobotClient c(0u, capability);
    uwrosv2::wasi::WasiDescriptorIoClient sub(c);
    uwrosv2::wasi::WasiFdReadWriteCmd cmd = uwrosv2::wasi::WasiFdReadWriteCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.execute_bounded_fd_io(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)executeBoundedFdIo:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::wasi::RobotClient c(0u, capability);
    uwrosv2::wasi::WasiFdReadWriteCmd cmd = uwrosv2::wasi::WasiFdReadWriteCmd::sample();
    cmd.fd_num = f5[0];
    cmd.io_op_code = f5[1];
    cmd.iov_len_bytes = f5[2];
    cmd.seek_whence_code = f5[3];
    cmd.seek_offset = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::wasi::WasiFdReadWriteCmd s = uwrosv2::wasi::WasiFdReadWriteCmd::sample();
    uwrosv2::wasi::WasiFdReadWriteCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::wasi::WasiFdReadWriteCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::wasi::WasiFdReadWriteCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRWasiClockPollClientCpp
+ (uint32_t)sampleClockAndPollDefault:(uint64_t)capability {
    uwrosv2::wasi::RobotClient c(0u, capability);
    uwrosv2::wasi::WasiClockPollClient sub(c);
    uwrosv2::wasi::WasiClockPollSubCmd cmd = uwrosv2::wasi::WasiClockPollSubCmd::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.sample_clock_and_poll(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)sampleClockAndPoll:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::wasi::RobotClient c(0u, capability);
    uwrosv2::wasi::WasiClockPollSubCmd cmd = uwrosv2::wasi::WasiClockPollSubCmd::sample();
    cmd.clock_id = f5[0];
    cmd.timeout_us = f5[1];
    cmd.precision_us = f5[2];
    cmd.abs_time_bit = f5[3];
    cmd.sub_tag_id = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_command_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::wasi::WasiClockPollSubCmd s = uwrosv2::wasi::WasiClockPollSubCmd::sample();
    uwrosv2::wasi::WasiClockPollSubCmd d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::wasi::WasiClockPollSubCmd::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::wasi::WasiClockPollSubCmd::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRWasiFdStatTelemetryClientCpp
+ (uint32_t)decodeFdStatStructDefault:(uint64_t)capability {
    uwrosv2::wasi::RobotClient c(0u, capability);
    uwrosv2::wasi::WasiFdStatTelemetryClient sub(c);
    uwrosv2::wasi::WasiFdStatTelemetry cmd = uwrosv2::wasi::WasiFdStatTelemetry::sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return sub.decode_fd_stat_struct(cmd, rb, sizeof rb, &rw);
}
+ (uint32_t)decodeFdStatStruct:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2::wasi::RobotClient c(0u, capability);
    uwrosv2::wasi::WasiFdStatTelemetry cmd = uwrosv2::wasi::WasiFdStatTelemetry::sample();
    cmd.fs_filetype_code = f5[0];
    cmd.fs_flags_mask = f5[1];
    cmd.bytes_xferred = f5[2];
    cmd.errno_code = f5[3];
    cmd.monotonic_ticks_us = f5[4];
    uint8_t wire24[24];
    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
    return c.submit_feedback_seq(seq, wire24, 24u, dst, cap, writtenOut);
}
+ (int)validateRoundTrip {
    uwrosv2::wasi::WasiFdStatTelemetry s = uwrosv2::wasi::WasiFdStatTelemetry::sample();
    uwrosv2::wasi::WasiFdStatTelemetry d;
    uint8_t w[24];
    if (s.encode(w, sizeof w) != 24u) return 0;
    if (!uwrosv2::wasi::WasiFdStatTelemetry::decode(w, sizeof w, d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2::wasi::WasiFdStatTelemetry::decode(w, sizeof w, d)) return 0;
    return 1;
}
@end

@implementation UWRMujocoWasiCpp
+ (int)hasNativeMethod:(const char *)name { return uwrosv2::wasi::has_native_method(name) ? 1 : 0; }
+ (int)hasNativeGroup:(const char *)name { return uwrosv2::wasi::has_native_group(name) ? 1 : 0; }
+ (size_t)submitBytes { return uwrosv2::wasi::MUJOCO_SUBMIT_BYTES; }
+ (int)admitTargetMrad:(int32_t)angleMrad { return uwrosv2::wasi::mujoco_admit_target_mrad(angleMrad) ? 1 : 0; }
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS {
    return uwrosv2::wasi::mujoco_compute_pd_milli(targetMrad, qposMrad, qvelMradS);
}
+ (int)verifyProtocol {
    if (![self hasNativeMethod:"wasi::args_get"] || [self hasNativeMethod:"__wros_nonexistent__"]) return 0;
    if (![self admitTargetMrad:500] || [self admitTargetMrad:2000] || [self computePdMilli:500 qposMrad:100 qvelMradS:200] != 780) return 0;
    uint8_t buf[288]; uint64_t st = 1u, bl = 0u, sq = 0u;
    if (uwrosv2::wasi::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, buf, 288u) != 288u) return 0;
    if (buf[262] != 0xe0u || buf[263] != 0x3fu) return 0;
    uint8_t r40[40] = {0}; r40[8] = 16u; r40[16] = 7u;
    if (!uwrosv2::wasi::mujoco_decode_driver_result(r40, 40u, st, bl, sq)) return 0;
    return (st == 0u && bl == 16u && sq == 7u) ? 1 : 0;
}
@end
#endif
