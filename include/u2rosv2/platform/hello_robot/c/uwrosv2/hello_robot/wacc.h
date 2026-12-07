/* Stretch Body WACC standard status suffix, in firmware byte order. */
#pragma once
#include <stdint.h>
#include <stddef.h>
#include <string.h>
typedef struct {
    float ax, ay, az;
    int16_t a0;
    uint8_t d0,d1,d2,d3;
    uint32_t single_tap_count,state,debug;
    uint64_t timestamp;
} u2ros_hello_robot_wacc_status;
static inline uint32_t u2ros_hello_robot_wacc_u32(const uint8_t *p) {
    return (uint32_t)p[0]|((uint32_t)p[1]<<8)|((uint32_t)p[2]<<16)|((uint32_t)p[3]<<24);
}
static inline float u2ros_hello_robot_wacc_f32(const uint8_t *p) {
    uint32_t bits=u2ros_hello_robot_wacc_u32(p);
    float result;memcpy(&result,&bits,sizeof(result));return result;
}
static inline int u2ros_hello_robot_wacc_unpack(unsigned protocol,const uint8_t *payload,size_t size,
        size_t extension_prefix,u2ros_hello_robot_wacc_status *out) {
    if(protocol>3 || !payload || !out || extension_prefix>size || size-extension_prefix!=(protocol==0?34u:38u))return 0;
    const uint8_t *p=payload+extension_prefix;
    u2ros_hello_robot_wacc_status result;
    result.ax=u2ros_hello_robot_wacc_f32(p);result.ay=u2ros_hello_robot_wacc_f32(p+4);result.az=u2ros_hello_robot_wacc_f32(p+8);
    uint16_t a0=(uint16_t)(p[12]|((uint16_t)p[13]<<8));memcpy(&result.a0,&a0,sizeof(a0));
    result.d0=p[14];result.d1=p[15];result.d2=p[16];result.d3=p[17];
    result.single_tap_count=u2ros_hello_robot_wacc_u32(p+18);result.state=u2ros_hello_robot_wacc_u32(p+22);
    result.timestamp=u2ros_hello_robot_wacc_u32(p+26);
    if(protocol)result.timestamp|=(uint64_t)u2ros_hello_robot_wacc_u32(p+30)<<32;
    result.debug=u2ros_hello_robot_wacc_u32(p+(protocol?34:30));*out=result;return 1;
}
