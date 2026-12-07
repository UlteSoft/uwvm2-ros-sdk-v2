/** Public Franka Wasm ABI, usable from C and C++ with Wasm32 or Memory64. */
#pragma once
#include <stdint.h>
#include "types.h"
#ifdef __cplusplus
extern "C" {
#endif
#if defined(__wasm__)
#define U2ROS_FRANKA_IMPORT(name) __attribute__((import_module("uwvm_ros_v2.platform_extension.franka.v1"),import_name(name)))
#else
#define U2ROS_FRANKA_IMPORT(name)
#endif
/* Returns (major << 16 | minor << 8 | patch), or UINT32_MAX when self ABI visibility is denied. */
U2ROS_FRANKA_IMPORT("version") uint32_t u2ros_franka_version(void);
U2ROS_FRANKA_IMPORT("profile") uint32_t u2ros_franka_profile(void);
/* Packed fields follow the selected record declaration. Scalars are unaligned LE, sequences start
 * with u32 counts, strings start with u32 byte counts including NUL for ROS 2, excluding NUL for ROS 1, fixed arrays
 * have no count. The output size is a separate LE u64. See platform/franka/catalog.json. */
U2ROS_FRANKA_IMPORT("wire.decode") uint32_t u2ros_franka_decode(uint64_t type, uint32_t memory,
    uint64_t source,uint64_t size,uint64_t output,uint64_t capacity,uint64_t result_size);
U2ROS_FRANKA_IMPORT("rt.compute") uint32_t u2ros_franka_rt_compute(uint64_t type, uint32_t memory,
    uint64_t source,uint64_t size,uint64_t output,uint64_t capacity,uint64_t result_size);
U2ROS_FRANKA_IMPORT("rt.validate") uint32_t u2ros_franka_rt_validate(uint64_t type, uint32_t memory,
    uint64_t source,uint64_t size,uint64_t output,uint64_t capacity,uint64_t result_size);
/* Set bit 32 of the type selector for big-endian CDR1 output. */
U2ROS_FRANKA_IMPORT("wire.encode") uint32_t u2ros_franka_encode(uint64_t type_and_order,uint32_t memory,
    uint64_t source,uint64_t size,uint64_t output,uint64_t capacity,uint64_t result_size);
/* For native rmw_serialize buffers with a generated size estimate, set bit 33
 * of the decode selector. Canonical DDS/rosbag CDR uses the ordinary type ID. */
#define U2ROS_FRANKA_RMW_BUFFER (UINT64_C(1) << 33)
/* A single preauthorized WrosDeployer endpoint. The submit and result records
 * use the universal driver wire ABI. Reads and commands require distinct roles. */
#define U2ROS_FRANKA_IO(name, symbol) U2ROS_FRANKA_IMPORT(name) uint32_t symbol( \
    uint64_t capability,uint32_t memory,uint64_t request,uint64_t size,uint64_t output,uint64_t capacity,uint64_t result_size)
U2ROS_FRANKA_IO("feedback.submit",u2ros_franka_feedback_submit);
U2ROS_FRANKA_IO("feedback.take",u2ros_franka_feedback_take);
U2ROS_FRANKA_IO("command.submit",u2ros_franka_command_submit);
U2ROS_FRANKA_IO("command.result",u2ros_franka_command_result);
#undef U2ROS_FRANKA_IO
#undef U2ROS_FRANKA_IMPORT
#ifdef __cplusplus
}
#endif
