#ifndef UWROSV2_OBJC_ROBOTIS_ROBOT_H
#define UWROSV2_OBJC_ROBOTIS_ROBOT_H
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/robotis/robot.h>
#include <uwrosv2/robotis/Observation.h>

@interface UWRRobotRobotis : UWRObject
+ (uint32_t)defaultVersion;
+ (uint32_t)defaultProfileId;
+ (uint32_t)hostVersion;
+ (uint32_t)hostProfile;
+ (size_t)wireTypeCount;
+ (size_t)profileCount;
+ (size_t)officialRecordCount;
+ (size_t)officialConstantCount;
+ (size_t)routeCount;
+ (size_t)feedbackRouteCount;
+ (size_t)commandRouteCount;
+ (int)hasOfficialRecord:(const char *)name;
+ (int)hasRoute:(const char *)endpoint;
+ (const char *)routeRole:(const char *)endpoint;
+ (uint64_t)agpPageCount:(uint64_t)totalLen pageCap:(uint32_t)pageCap;
+ (int)verifyAgpPaging;
+ (int)verifyObservationRoundTrip;
+ (int)verifyDriverEnvelope;
+ (int)verifyWireRoundTrip;
@end

@implementation UWRRobotRobotis
+ (uint32_t)defaultVersion { return UWROSV2_ROBOTIS_DEFAULT_VERSION; }
+ (uint32_t)defaultProfileId { return UWROSV2_ROBOTIS_DEFAULT_PROFILE_ID; }
+ (uint32_t)hostVersion { return uwrosv2_robotis_client_version(); }
+ (uint32_t)hostProfile { return uwrosv2_robotis_client_profile(); }
+ (size_t)wireTypeCount { return UWROSV2_ROBOTIS_WIRE_TYPE_COUNT; }
+ (size_t)profileCount { return UWROSV2_ROBOTIS_PROFILE_COUNT; }
+ (size_t)officialRecordCount { return UWROSV2_ROBOTIS_OFFICIAL_RECORD_COUNT; }
+ (size_t)officialConstantCount { return UWROSV2_ROBOTIS_OFFICIAL_CONSTANT_COUNT; }
+ (size_t)routeCount { return UWROSV2_ROBOTIS_ROUTE_COUNT; }
+ (size_t)feedbackRouteCount { return UWROSV2_ROBOTIS_FEEDBACK_ROUTE_COUNT; }
+ (size_t)commandRouteCount { return UWROSV2_ROBOTIS_COMMAND_ROUTE_COUNT; }
+ (int)hasOfficialRecord:(const char *)name { return uwrosv2_robotis_has_official_record(name); }
+ (int)hasRoute:(const char *)endpoint { return uwrosv2_robotis_has_route(endpoint); }
+ (const char *)routeRole:(const char *)endpoint { return uwrosv2_robotis_route_role(endpoint); }
+ (uint64_t)agpPageCount:(uint64_t)totalLen pageCap:(uint32_t)pageCap { return uwrosv2_robotis_agp_page_count(totalLen, pageCap); }
+ (int)verifyAgpPaging {
    const uint8_t payload[4] = {0xaaU, 0xbbU, 0xccU, 0xddU};
    uint8_t frame[28];
    size_t n = uwrosv2_robotis_agp_encode_page(1U, UINT64_C(4), 0U, payload, 4U, frame, sizeof frame);
    if (n != 28U) return 0;
    uwrosv2_robotis_agp_page_t dec;
    if (!uwrosv2_robotis_agp_decode_page(frame, n, &dec)) return 0;
    if (dec.flags != 1U || dec.total_len != UINT64_C(4) || dec.page_len != 4U || memcmp(dec.payload, payload, 4U) != 0) return 0;
    frame[0] = 0x42U;
    if (uwrosv2_robotis_agp_decode_page(frame, n, &dec)) return 0;
    return 1;
}
+ (int)verifyObservationRoundTrip {
    uwrosv2_robotis_observation_t dec;
    if (!uwrosv2_robotis_observation_decode(uwrosv2_robotis_sample_frame, sizeof uwrosv2_robotis_sample_frame, &dec)) return 0;
    uint8_t buf[sizeof uwrosv2_robotis_sample_frame];
    size_t n = uwrosv2_robotis_observation_encode(&dec, buf, sizeof buf);
    if (n != sizeof uwrosv2_robotis_sample_frame || memcmp(buf, uwrosv2_robotis_sample_frame, n) != 0) return 0;
    return 1;
}
+ (int)verifyDriverEnvelope {
    const uint8_t payload[4] = {1u, 2u, 3u, 4u};
    uint8_t env[12];
    size_t n = uwrosv2_robotis_driver_encode_command(UINT64_C(7), payload, sizeof payload, env, sizeof env);
    if (n != 12u) return 0;
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2_robotis_driver_decode_feedback(env, n, &seq, &back, &blen)) return 0;
    if (seq != UINT64_C(7) || blen != 4u || memcmp(back, payload, 4u) != 0) return 0;
    return 1;
}
+ (int)verifyWireRoundTrip {
    static const uint8_t guest[] = {
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x04, 0x00, 0x00, 0x00, 0x62, 0x61, 0x73, 0x65, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    };
    static const uint8_t wire[] = {
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x04, 0x00, 0x00, 0x00, 0x62, 0x61, 0x73, 0x65, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    };
    uwrosv2_robotis_client_t client = uwrosv2_robotis_client_init(0u, UINT64_C(0));
    uint8_t gbuf[sizeof guest + 64u]; uint8_t wbuf[sizeof wire + 64u];
    uint64_t gw = 0u; uint64_t ww = 0u;
    if (uwrosv2_robotis_client_decode_wire(&client, UINT32_C(1), 0, wire, sizeof wire, gbuf, sizeof gbuf, &gw) != 0u) return 0;
    if (gw != sizeof guest || memcmp(gbuf, guest, sizeof guest) != 0) return 0;
    if (uwrosv2_robotis_client_encode_wire(&client, UINT32_C(1), 0, gbuf, (size_t)gw, wbuf, sizeof wbuf, &ww) != 0u) return 0;
    if (ww != sizeof wire || memcmp(wbuf, wire, sizeof wire) != 0) return 0;
    uint64_t rw = 0u; uint8_t rb[8] = {0};
    if (uwrosv2_robotis_client_feedback_submit(&client, guest, sizeof guest, rb, sizeof rb, &rw) == 0u) return 0;
    return 1;
}
@end

@interface UWRDynamixelTorqueModeClient : UWRObject
+ (uint32_t)setOperatingModeAndTorqueDefault:(uint64_t)capability;
+ (uint32_t)setOperatingModeAndTorque:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateSample;
@end

@interface UWRDynamixelSyncWriteClient : UWRObject
+ (uint32_t)groupSyncWriteGoalPositionsDefault:(uint64_t)capability;
+ (uint32_t)groupSyncWriteGoalPositions:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateSample;
@end

@interface UWRDynamixelControlTableClient : UWRObject
+ (uint32_t)writeControlTableRegisterDefault:(uint64_t)capability;
+ (uint32_t)writeControlTableRegister:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateSample;
@end

@interface UWRDynamixelBusTelemetryClient : UWRObject
+ (uint32_t)decodeTurtleBot3SensorStateDefault:(uint64_t)capability;
+ (uint32_t)decodeTurtleBot3SensorState:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;
+ (int)validateSample;
@end

@interface UWRMujocoRobotis : UWRObject
+ (int)hasNativeMethod:(const char *)name;
+ (int)hasNativeGroup:(const char *)name;
+ (size_t)submitBytes;
+ (size_t)resultBytes;
+ (int)admitTargetMrad:(int32_t)angleMrad;
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS;
+ (size_t)encodeDriverSubmit:(uint64_t)seq deadlineNs:(uint64_t)deadlineNs angleMrad:(int32_t)angleMrad out:(uint8_t *)out cap:(size_t)cap;
+ (int)decodeDriverResult:(const uint8_t *)frame len:(size_t)len statusOut:(uint64_t *)statusOut bodyLenOut:(uint64_t *)bodyLenOut seqOut:(uint64_t *)seqOut;
+ (int)verifyProtocol;
@end

@implementation UWRDynamixelTorqueModeClient
+ (uint32_t)setOperatingModeAndTorqueDefault:(uint64_t)capability {
    uwrosv2_robotis_client_t c = uwrosv2_robotis_client_init(0u, capability);
    uwrosv2_robotis_dynamixel_torque_mode_client_t sub = uwrosv2_robotis_dynamixel_torque_mode_client_init(&c);
    uwrosv2_robotis_dynamixel_operating_mode_cmd_t rec = uwrosv2_robotis_dynamixel_operating_mode_cmd_sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return uwrosv2_robotis_dynamixel_torque_mode_client_set_operating_mode_and_torque(&sub, &rec, rb, sizeof rb, &rw);
}
+ (uint32_t)setOperatingModeAndTorque:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2_robotis_client_t c = uwrosv2_robotis_client_init(0u, capability);
    uwrosv2_robotis_dynamixel_torque_mode_client_t sub = uwrosv2_robotis_dynamixel_torque_mode_client_init(&c);
    sub.next_seq = seq;
    uwrosv2_robotis_dynamixel_operating_mode_cmd_t rec = { f5[0], f5[1], f5[2], f5[3], f5[4] };
    return uwrosv2_robotis_dynamixel_torque_mode_client_set_operating_mode_and_torque(&sub, &rec, dst, cap, writtenOut);
}
+ (int)validateSample {
    uwrosv2_robotis_dynamixel_operating_mode_cmd_t s = uwrosv2_robotis_dynamixel_operating_mode_cmd_sample(); uwrosv2_robotis_dynamixel_operating_mode_cmd_t d;
    uint8_t w[24];
    if (uwrosv2_robotis_dynamixel_operating_mode_cmd_encode(&s, w, sizeof w) != 24u) return 0;
    if (!uwrosv2_robotis_dynamixel_operating_mode_cmd_decode(w, sizeof w, &d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2_robotis_dynamixel_operating_mode_cmd_decode(w, sizeof w, &d)) return 0;
    return 1;
}
@end

@implementation UWRDynamixelSyncWriteClient
+ (uint32_t)groupSyncWriteGoalPositionsDefault:(uint64_t)capability {
    uwrosv2_robotis_client_t c = uwrosv2_robotis_client_init(0u, capability);
    uwrosv2_robotis_dynamixel_sync_write_client_t sub = uwrosv2_robotis_dynamixel_sync_write_client_init(&c);
    uwrosv2_robotis_dynamixel_sync_goal_cmd_t rec = uwrosv2_robotis_dynamixel_sync_goal_cmd_sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return uwrosv2_robotis_dynamixel_sync_write_client_group_sync_write_goal_positions(&sub, &rec, rb, sizeof rb, &rw);
}
+ (uint32_t)groupSyncWriteGoalPositions:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2_robotis_client_t c = uwrosv2_robotis_client_init(0u, capability);
    uwrosv2_robotis_dynamixel_sync_write_client_t sub = uwrosv2_robotis_dynamixel_sync_write_client_init(&c);
    sub.next_seq = seq;
    uwrosv2_robotis_dynamixel_sync_goal_cmd_t rec = { f5[0], f5[1], f5[2], f5[3], f5[4] };
    return uwrosv2_robotis_dynamixel_sync_write_client_group_sync_write_goal_positions(&sub, &rec, dst, cap, writtenOut);
}
+ (int)validateSample {
    uwrosv2_robotis_dynamixel_sync_goal_cmd_t s = uwrosv2_robotis_dynamixel_sync_goal_cmd_sample(); uwrosv2_robotis_dynamixel_sync_goal_cmd_t d;
    uint8_t w[24];
    if (uwrosv2_robotis_dynamixel_sync_goal_cmd_encode(&s, w, sizeof w) != 24u) return 0;
    if (!uwrosv2_robotis_dynamixel_sync_goal_cmd_decode(w, sizeof w, &d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2_robotis_dynamixel_sync_goal_cmd_decode(w, sizeof w, &d)) return 0;
    return 1;
}
@end

@implementation UWRDynamixelControlTableClient
+ (uint32_t)writeControlTableRegisterDefault:(uint64_t)capability {
    uwrosv2_robotis_client_t c = uwrosv2_robotis_client_init(0u, capability);
    uwrosv2_robotis_dynamixel_control_table_client_t sub = uwrosv2_robotis_dynamixel_control_table_client_init(&c);
    uwrosv2_robotis_dynamixel_register_io_cmd_t rec = uwrosv2_robotis_dynamixel_register_io_cmd_sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return uwrosv2_robotis_dynamixel_control_table_client_write_control_table_register(&sub, &rec, rb, sizeof rb, &rw);
}
+ (uint32_t)writeControlTableRegister:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2_robotis_client_t c = uwrosv2_robotis_client_init(0u, capability);
    uwrosv2_robotis_dynamixel_control_table_client_t sub = uwrosv2_robotis_dynamixel_control_table_client_init(&c);
    sub.next_seq = seq;
    uwrosv2_robotis_dynamixel_register_io_cmd_t rec = { f5[0], f5[1], f5[2], f5[3], f5[4] };
    return uwrosv2_robotis_dynamixel_control_table_client_write_control_table_register(&sub, &rec, dst, cap, writtenOut);
}
+ (int)validateSample {
    uwrosv2_robotis_dynamixel_register_io_cmd_t s = uwrosv2_robotis_dynamixel_register_io_cmd_sample(); uwrosv2_robotis_dynamixel_register_io_cmd_t d;
    uint8_t w[24];
    if (uwrosv2_robotis_dynamixel_register_io_cmd_encode(&s, w, sizeof w) != 24u) return 0;
    if (!uwrosv2_robotis_dynamixel_register_io_cmd_decode(w, sizeof w, &d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2_robotis_dynamixel_register_io_cmd_decode(w, sizeof w, &d)) return 0;
    return 1;
}
@end

@implementation UWRDynamixelBusTelemetryClient
+ (uint32_t)decodeTurtleBot3SensorStateDefault:(uint64_t)capability {
    uwrosv2_robotis_client_t c = uwrosv2_robotis_client_init(0u, capability);
    uwrosv2_robotis_dynamixel_bus_telemetry_client_t sub = uwrosv2_robotis_dynamixel_bus_telemetry_client_init(&c);
    uwrosv2_robotis_dynamixel_bus_telemetry_t rec = uwrosv2_robotis_dynamixel_bus_telemetry_sample();
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    return uwrosv2_robotis_dynamixel_bus_telemetry_client_decode_turtle_bot3_sensor_state(&sub, &rec, rb, sizeof rb, &rw);
}
+ (uint32_t)decodeTurtleBot3SensorState:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {
    if (writtenOut) *writtenOut = 0u;
    if (!f5) return 22u;
    uwrosv2_robotis_client_t c = uwrosv2_robotis_client_init(0u, capability);
    uwrosv2_robotis_dynamixel_bus_telemetry_client_t sub = uwrosv2_robotis_dynamixel_bus_telemetry_client_init(&c);
    sub.next_seq = seq;
    uwrosv2_robotis_dynamixel_bus_telemetry_t rec = { f5[0], f5[1], f5[2], f5[3], f5[4] };
    return uwrosv2_robotis_dynamixel_bus_telemetry_client_decode_turtle_bot3_sensor_state(&sub, &rec, dst, cap, writtenOut);
}
+ (int)validateSample {
    uwrosv2_robotis_dynamixel_bus_telemetry_t s = uwrosv2_robotis_dynamixel_bus_telemetry_sample(); uwrosv2_robotis_dynamixel_bus_telemetry_t d;
    uint8_t w[24];
    if (uwrosv2_robotis_dynamixel_bus_telemetry_encode(&s, w, sizeof w) != 24u) return 0;
    if (!uwrosv2_robotis_dynamixel_bus_telemetry_decode(w, sizeof w, &d)) return 0;
    w[0] ^= 0xffu;
    if (uwrosv2_robotis_dynamixel_bus_telemetry_decode(w, sizeof w, &d)) return 0;
    return 1;
}
@end

@implementation UWRMujocoRobotis
+ (int)hasNativeMethod:(const char *)name { return uwrosv2_robotis_has_native_method(name); }
+ (int)hasNativeGroup:(const char *)name { return uwrosv2_robotis_has_native_group(name); }
+ (size_t)submitBytes { return UWROSV2_ROBOTIS_MUJOCO_SUBMIT_BYTES; }
+ (size_t)resultBytes { return UWROSV2_ROBOTIS_MUJOCO_RESULT_BYTES; }
+ (int)admitTargetMrad:(int32_t)angleMrad { return uwrosv2_robotis_mujoco_admit_target_mrad(angleMrad); }
+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS {
    return uwrosv2_robotis_mujoco_compute_pd_milli(targetMrad, qposMrad, qvelMradS);
}
+ (size_t)encodeDriverSubmit:(uint64_t)seq deadlineNs:(uint64_t)deadlineNs angleMrad:(int32_t)angleMrad out:(uint8_t *)out cap:(size_t)cap {
    return uwrosv2_robotis_mujoco_encode_driver_submit(seq, deadlineNs, angleMrad, out, cap);
}
+ (int)decodeDriverResult:(const uint8_t *)frame len:(size_t)len statusOut:(uint64_t *)statusOut bodyLenOut:(uint64_t *)bodyLenOut seqOut:(uint64_t *)seqOut {
    return uwrosv2_robotis_mujoco_decode_driver_result(frame, len, statusOut, bodyLenOut, seqOut);
}
+ (int)verifyProtocol {
    if (![self hasNativeMethod:"PortHandler::openPort"] || [self hasNativeMethod:"__wros_nonexistent__"]) return 0;
    if (![self hasNativeGroup:"dynamixel_sdk"]) return 0;
    if (![self admitTargetMrad:500] || [self admitTargetMrad:2000]) return 0;
    if ([self computePdMilli:500 qposMrad:100 qvelMradS:200] != 780) return 0;
    uint8_t buf[288];
    if ([self encodeDriverSubmit:UINT64_C(7) deadlineNs:UINT64_C(1000000) angleMrad:2000 out:buf cap:288u] != 0u) return 0;
    if ([self encodeDriverSubmit:UINT64_C(7) deadlineNs:UINT64_C(1000000) angleMrad:500 out:buf cap:288u] != 288u) return 0;
    if (buf[262] != 0xe0u || buf[263] != 0x3fu) return 0;
    uint8_t r40[40] = {0}; r40[8] = 16u; r40[16] = 7u;
    uint64_t st = 1u, bl = 0u, sq = 0u;
    if (![self decodeDriverResult:r40 len:40u statusOut:&st bodyLenOut:&bl seqOut:&sq]) return 0;
    if (st != 0u || bl != 16u || sq != 7u) return 0;
    return 1;
}
@end
#endif
