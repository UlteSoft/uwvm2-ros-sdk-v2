/* Site-side ROS 2 adapter. The Wasm client needs only observations.h. */
#pragma once
#include <sensor_msgs/msg/joint_state.hpp>
#include <cstring>
#include <string>
#include <vector>
#include "observations.h"

namespace wros::robot_state {
using Message = sensor_msgs::msg::JointState;

inline bool ros_profile(uint32_t id) noexcept {
    return id == WROS_STATE_AGILITY_DIGIT_SITE_FULL || id == WROS_STATE_TESLA_OPTIMUS_SITE_FULL ||
           id == WROS_STATE_BOSTON_DYNAMICS_ATLAS_SITE_FULL || id == WROS_STATE_BOSTON_DYNAMICS_STRETCH_SITE_FULL;
}

namespace detail {
inline void store(uint8_t *p, uint64_t value, unsigned n) noexcept {
    for (unsigned i = 0; i < n; ++i) p[i] = static_cast<uint8_t>(value >> (8 * i));
}

inline bool valid_text(const std::string& str, unsigned max) noexcept {
    return str.size() <= max && wros_state_utf8(reinterpret_cast<const uint8_t *>(str.data()), str.size());
}

inline void copy_channel(std::vector<double>& out, const uint8_t *p, unsigned count) {
    if (!p) {
        out.clear();
        return;
    }
    out.resize(count);
#if defined(__BYTE_ORDER__) && __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__
    std::memcpy(out.data(), p, count * sizeof(double));
#else
    for (unsigned i = 0; i < count; ++i) out[i] = wros_state_f64(p + 8 * i);
#endif
}
} // namespace detail

/* Returns the WRJ1 byte count or zero. Discard the buffer on error. */
inline size_t encode(uint32_t id, const Message& msg, uint8_t *out, size_t capacity) noexcept {
    static_assert(sizeof(double) == 8);
    const auto n = msg.name.size();
    const auto& frame = msg.header.frame_id;
    if (!out || !ros_profile(id) || n > 128 || msg.header.stamp.nanosec >= 1000000000 ||
        !detail::valid_text(frame, 255)) return 0;
    if (capacity > WROS_STATE_MAX_BYTES) capacity = WROS_STATE_MAX_BYTES;
    size_t at = 24 + frame.size();
    if (capacity < at) return 0;
    std::memcpy(out + 24, frame.data(), frame.size());
    for (const auto& name : msg.name) {
        if (name.empty() || !detail::valid_text(name, 95) || name.size() + 1 > capacity - at) return 0;
        out[at++] = static_cast<uint8_t>(name.size());
        std::memcpy(out + at, name.data(), name.size());
        at += name.size();
    }
    unsigned flags = 0, bit = 1;
    for (const auto *values : {&msg.position, &msg.velocity, &msg.effort}) {
        if (!values->empty()) {
            if (values->size() != n || n * 8 > capacity - at) return 0;
            flags |= bit;
            unsigned invalid = 0;
            for (double value : *values) {
                uint64_t bits;
                std::memcpy(&bits, &value, 8);
                invalid |= ((bits >> 52) & 2047) == 2047;
            }
            if (invalid) return 0;
#if defined(__BYTE_ORDER__) && __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__
            std::memcpy(out + at, values->data(), n * 8);
            at += n * 8;
#else
            for (double value : *values) {
                uint64_t bits;
                std::memcpy(&bits, &value, 8);
                detail::store(out + at, bits, 8);
                at += 8;
            }
#endif
        }
        bit <<= 1;
    }
    std::memcpy(out, "WRJ1", 4);
    detail::store(out + 4, id, 4);
    detail::store(out + 8, static_cast<uint32_t>(msg.header.stamp.sec), 4);
    detail::store(out + 12, msg.header.stamp.nanosec, 4);
    detail::store(out + 16, n, 2);
    detail::store(out + 18, flags, 2);
    detail::store(out + 20, frame.size(), 4);
    return at;
}

/* Validate before touching the destination. Its vectors retain capacity across reads. */
inline bool decode(uint32_t id, const uint8_t *data, size_t size, Message& msg) {
    wros_ros_joint_state view;
    if (!ros_profile(id) || !wros_ros_open(&view, id, data, size)) return false;
    msg.header.stamp.sec = view.sec;
    msg.header.stamp.nanosec = view.nanosec;
    msg.header.frame_id.assign(reinterpret_cast<const char *>(view.frame_id.data), view.frame_id.size);
    msg.name.resize(view.count);
    for (unsigned i = 0; i < view.count; ++i)
        msg.name[i].assign(reinterpret_cast<const char *>(view.name[i].data), view.name[i].size);
    detail::copy_channel(msg.position, view.position, view.count);
    detail::copy_channel(msg.velocity, view.velocity, view.count);
    detail::copy_channel(msg.effort, view.effort, view.count);
    return true;
}
} // namespace wros::robot_state
