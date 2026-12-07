#ifndef UWROSV2_OBJC_NVIDIA_ISAAC_SIM_OBSERVATION_H
#define UWROSV2_OBJC_NVIDIA_ISAAC_SIM_OBSERVATION_H
#include <uwrosv2/objc/Object.h>
#include <uwrosv2/nvidia_isaac_sim/observation.h>
static const uint8_t uwrosv2_nvidia_isaac_sim_sample_frame[] = {
    0x00, 0x01, 0x00, 0x00, 0x05, 0x00, 0x00, 0x00, 0xa0, 0xac, 0xb9, 0x03
};
static inline size_t uwrosv2_nvidia_isaac_sim_encode_sample(uint8_t *dst, size_t cap) {
    if (!dst || cap < sizeof uwrosv2_nvidia_isaac_sim_sample_frame) return 0;
    memcpy(dst, uwrosv2_nvidia_isaac_sim_sample_frame, sizeof uwrosv2_nvidia_isaac_sim_sample_frame);
    return sizeof uwrosv2_nvidia_isaac_sim_sample_frame;
}
@interface UWRObsNvidiaIsaacSim : UWRObject
+ (size_t)sampleSize;
@end
@implementation UWRObsNvidiaIsaacSim
+ (size_t)sampleSize { return sizeof uwrosv2_nvidia_isaac_sim_sample_frame; }
@end
#endif
