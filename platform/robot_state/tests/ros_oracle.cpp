/* Link against rclcpp and sensor_msgs in the selected ROS 2 distribution. */
#include <rclcpp/serialization.hpp>
#include <rclcpp/serialized_message.hpp>
#include <algorithm>
#include <array>
#include <chrono>
#include <cstdio>
#include <cstdlib>
#include <limits>
#include "../ros_joint_state.hpp"

using namespace wros::robot_state;
static void check(bool valid) { if (!valid) std::abort(); }

template<class F> static void measure(unsigned count, const char *name, F invoke) {
    std::array<double, 21> ns;
    for (int i = -1; i < 21; ++i) {
        auto begin = std::chrono::steady_clock::now();
        for (unsigned j = 0; j < 4000; ++j) invoke();
        auto end = std::chrono::steady_clock::now();
        if (i >= 0) ns[i] = std::chrono::duration<double, std::nano>(end - begin).count() / 4000;
    }
    std::sort(ns.begin(), ns.end());
    std::printf("%u %s %.2f %.2f\n", count, name, ns[10], ns[19]);
}

int main() {
    rclcpp::Serialization<Message> ros;
    rclcpp::SerializedMessage cdr;
    std::array<uint8_t, WROS_STATE_MAX_BYTES> packet;
    Message reference, restored;
    unsigned cases = 0;
    for (auto id : {WROS_STATE_AGILITY_DIGIT_SITE_FULL, WROS_STATE_TESLA_OPTIMUS_SITE_FULL,
                    WROS_STATE_BOSTON_DYNAMICS_STRETCH_SITE_FULL, WROS_STATE_BOSTON_DYNAMICS_ATLAS_SITE_FULL}) {
        for (auto n : {0u, 1u, 10u, 20u, 28u, 128u}) {
            for (unsigned mask = 0; mask < (n ? 8u : 1u); ++mask) {
                Message sample;
                sample.header.stamp.sec = mask & 1 ? INT32_MIN : INT32_MAX;
                sample.header.stamp.nanosec = 999999999;
                sample.header.frame_id = n ? "基座/🌏" : "";
                for (unsigned j = n; j; --j) {
                    sample.name.push_back("轴/" + std::to_string(j));
                    if (mask & 1) sample.position.push_back(j + .125);
                    if (mask & 2) sample.velocity.push_back(-double(j));
                    if (mask & 4) sample.effort.push_back(j * .5);
                }
                ros.serialize_message(&sample, &cdr);
                ros.deserialize_message(&cdr, &reference);
                check(reference == sample);
                size_t size = encode(id, reference, packet.data(), packet.size());
                check(size && decode(id, packet.data(), size, restored) && restored == sample);
                check(!decode(id, packet.data(), size - 1, restored));
                check(!decode(id ^ 1, packet.data(), size, restored));
                ros.serialize_message(&restored, &cdr);
                ros.deserialize_message(&cdr, &reference);
                check(reference == sample);
                ++cases;
                if (mask == 7 && n >= 10 && id == WROS_STATE_BOSTON_DYNAMICS_ATLAS_SITE_FULL) {
                    measure(n, "cdr_encode", [&]{ ros.serialize_message(&sample, &cdr); });
                    measure(n, "sdk_encode", [&]{ check(encode(id, sample, packet.data(), packet.size()) == size); });
                    measure(n, "cdr_decode", [&]{ ros.deserialize_message(&cdr, &reference); });
                    measure(n, "sdk_decode", [&]{ check(decode(id, packet.data(), size, restored)); });
                    check(reference == restored && reference == sample);
                }
                check(!encode(id, sample, packet.data(), size - 1));
                sample.position.push_back(std::numeric_limits<double>::quiet_NaN());
                check(!encode(id, sample, packet.data(), packet.size()));
            }
        }
    }
    std::printf("PASS %u\n", cases);
}
