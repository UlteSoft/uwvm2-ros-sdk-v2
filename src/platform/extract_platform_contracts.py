#!/usr/bin/env python3
"""Extract the master 36-platform contract JSON from the VM C++ headers and SDK metadata."""

from __future__ import annotations

import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from model import Record  # noqa: E402
from all_languages_platform import UNITREE_BMS_SPEC  # noqa: E402
from official_domain_specs import PLATFORM_DOMAIN_SPECS  # noqa: E402

SDK_ROOT = HERE.parents[1]
UWVM_ROS_ROOT = SDK_ROOT.parent / "uwvm2-ros"
SCENE_DIR = UWVM_ROS_ROOT / "src/uwvm2/imported/ros/scene"
DEPLOYER_REMAINING = SDK_ROOT.parent / "wros-deployer/src/remaining_routes.rs"
IN_CGROUP = UWVM_ROS_ROOT / "tools/ros_scene/in_existing_cgroup.py"
SCRATCH_ROOT = SDK_ROOT / ".tmp/wros_verify/scratch_extract"

ALL_NON_GENERIC = (
    "abb",
    "agibot",
    "agilex",
    "booster",
    "boston_dynamics",
    "clearpath",
    "deep_robotics",
    "dobot",
    "doosan",
    "elephant",
    "fanuc",
    "flexiv",
    "fourier",
    "franka",
    "hello_robot",
    "kinova",
    "kuka",
    "leju",
    "limx",
    "nvidia",
    "nvidia-groot",
    "nvidia-isaac-ros",
    "nvidia-isaac-sim",
    "pal",
    "realman",
    "robotis",
    "ros",
    "ros1",
    "ros2",
    "trossen",
    "ubtech",
    "ufactory",
    "unitree",
    "universal_robots",
    "wasi",
    "yaskawa",
)

REMAINING_TYPE_TABLES = {
    "abb": [
        (1, 0xD47733CD, "abb_rapid_msgs/Pos"),
        (2, 0x4E4B5318, "abb_rapid_msgs/Orient"),
        (3, 0x1FA65178, "abb_rapid_msgs/Pose"),
    ],
    "leju": [(1, 0x9FC36C10, "kuavo_msgs/BatteryInfo")],
    "limx": [(1, 0x07D79B60, "limxsdk::msg::perception_msgs::HeightEstimateResult")],
    "nvidia": [(1, 0xA595D452, "isaac_ros_nova_interfaces/EncoderTicks")],
    "nvidia-groot": [(1, 0x238841F0, "DROID observation.state")],
    "nvidia-isaac-ros": [(1, 0xEE457942, "isaac_ros_tensor_list_interfaces/TensorShape")],
    "nvidia-isaac-sim": [(1, 0x2B2A8DFD, "rosgraph_msgs/Clock")],
    "pal": [(1, 0x01A38DFB, "pal_device_msgs/BatteryState")],
    "realman": [(1, 0x303E5D06, "rm_ros_interfaces/Jointerrorcode")],
    "robotis": [(1, 0x5F1AF85C, "turtlebot3_msgs/SensorState")],
    "ros": [(1, 0xBB8AE499, "geometry_msgs/Quaternion")],
    "ros1": [(1, 0x27F5EB73, "std_msgs/Time")],
    "ros2": [(1, 0xCAD90EF6, "builtin_interfaces/Duration")],
    "trossen": [(1, 0x4FABE316, "interbotix_xs_msgs/JointTemps")],
    "ubtech": [(1, 0x0C404923, "grab_demo_msgs/GraspCandidate")],
    "ufactory": [(1, 0xA46BDFA4, "xarm_msgs/IOState")],
    "unitree": [
        (1, 0x4EEA7E32, "unitree_go/BmsState"),
        (2, 0xFCEFDF1F, "unitree_go/IMUState"),
        (3, 0x2593FD18, "unitree_go/AuxFloat32"),
    ],
    "universal_robots": [
        (1, 0x9D104CC1, "ur_dashboard_msgs/SafetyStatus"),
        (2, 0x93ED4148, "ur_dashboard_msgs/RobotMode"),
        (3, 0xEC12BB7C, "ur_dashboard_msgs/ProgramState"),
    ],
    "wasi": [(1, 0xA70358F3, "__wasi_fdstat_t")],
    "yaskawa": [(1, 0xA334BEDE, "motoros2_interfaces/ErrorInfo")],
}

CPP_EXTRACTOR = r'''
#include "platform_agibot_driver.h"
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstring>
#include <span>
#include <string>
#include <vector>

namespace s = uwvm2::imported::ros::scene;
namespace pe = uwvm2::imported::ros::scene::platform_extensions;

static std::string hex_of(std::vector<std::uint8_t> const& v) {
    static char const hexd[] = "0123456789abcdef";
    std::string out;
    out.reserve(v.size() * 2);
    for (std::uint8_t b : v) {
        out.push_back(hexd[b >> 4]);
        out.push_back(hexd[b & 0xf]);
    }
    return out;
}

static std::string digest_hex(std::array<std::uint64_t, 4> const& d) {
    std::vector<std::uint8_t> bytes(32);
    for (std::size_t i = 0; i < 4; ++i) {
        for (std::size_t j = 0; j < 8; ++j) {
            bytes[i * 8 + j] = static_cast<std::uint8_t>((d[i] >> (j * 8)) & 0xffu);
        }
    }
    return hex_of(bytes);
}

static void append_u32(std::vector<std::uint8_t>& out, std::uint32_t v) {
    for (int i = 0; i < 4; ++i) out.push_back(static_cast<std::uint8_t>((v >> (i * 8)) & 0xffu));
}

static bool build_guest(s::agibot::plan const* schemas, s::agibot::field const* members,
                        unsigned kind, bool ros1, int depth, std::vector<std::uint8_t>& out) {
    if (depth > 20 || out.size() > 16384) return false;
    static constexpr std::uint8_t widths[] = {1,1,1,1,1,2,2,4,4,8,8,4,8};
    if (kind < std::size(widths)) {
        out.insert(out.end(), widths[kind], 0);
        return true;
    }
    if (kind == 13) {
        if (ros1) {
            append_u32(out, 2);
            out.push_back('o');
            out.push_back('k');
        } else {
            append_u32(out, 3);
            out.push_back('o');
            out.push_back('k');
            out.push_back(0);
        }
        return true;
    }
    auto row = schemas[kind - 14];
    if (row.start == 65535 && row.count == 1) return ros1;
    if (!row.count) return false;
    for (std::uint16_t j = 0; j < row.count; ++j) {
        auto f = members[row.start + j];
        std::uint32_t count = f.count > 0 ? static_cast<unsigned>(f.count) : 1u;
        if (f.count < 0) {
            count = 1;
            append_u32(out, count);
        }
        for (std::uint32_t k = 0; k < count; ++k) {
            if (!build_guest(schemas, members, f.kind, ros1, depth + 1, out)) return false;
        }
    }
    return true;
}

template <typename ConvertFn>
static bool pick_from_table(s::agibot::plan const* schemas, std::span<s::agibot::field const> members,
                            std::span<unsigned const> ids, bool ros1, ConvertFn&& conv,
                            unsigned& out_type_id, std::vector<std::uint8_t>& out_guest,
                            std::vector<std::uint8_t>& out_wire, unsigned skip_id = 0) {
    for (std::size_t i = 0; i < ids.size(); ++i) {
        if (!schemas[i].count || ids[i] == skip_id) continue;
        std::vector<std::uint8_t> g;
        if (!build_guest(schemas, members.data(), static_cast<unsigned>(14 + i), ros1, 0, g)) continue;
        std::vector<std::uint8_t> wbuf(65536), bbuf(65536);
        std::size_t wlen = 0, blen = 0;
        if (conv(ids[i], s::agibot::direction::encode, g, wbuf, wlen) != s::agibot::ok) continue;
        if (conv(ids[i], s::agibot::direction::decode, std::span<std::uint8_t const>{wbuf.data(), wlen}, bbuf, blen) != s::agibot::ok) continue;
        if (blen != g.size() || std::memcmp(bbuf.data(), g.data(), g.size()) != 0) continue;
        out_type_id = ids[i];
        out_guest = std::move(g);
        out_wire.assign(wbuf.begin(), wbuf.begin() + wlen);
        return true;
    }
    return false;
}

template <typename Fn>
static std::vector<std::uint8_t> make_bad(std::vector<std::uint8_t> const& wire, Fn&& decode_check) {
    std::vector<std::uint8_t> buf(65536);
    std::size_t req = 0;
    if (!wire.empty()) {
        std::vector<std::uint8_t> cand(wire.begin(), wire.end() - 1);
        if (decode_check(cand, buf, req) == s::agibot::invalid) return cand;
    }
    std::vector<std::uint8_t> cand2{0xff, 0xff, 0xff, 0xff, 0x80};
    if (decode_check(cand2, buf, req) == s::agibot::invalid) return cand2;
    return {0x80};
}

struct ProfileOut {
    std::string name;
    std::uint32_t id{};
    std::uint32_t version{};
    unsigned ros{};
};

struct EndpointSummary {
    std::uint64_t total{}, feedback{}, command{}, motion{};
    std::vector<s::agibot::endpoint const*> samples;
};

static EndpointSummary collect_endpoints(pe::platform_id pid) {
    EndpointSummary es{};
    auto add = [&](std::span<s::agibot::endpoint const> arr) {
        std::vector<s::agibot::endpoint const*> fb, cmd, mot;
        for (auto const& e : arr) {
            if (e.platform != pid) continue;
            ++es.total;
            if (e.role == 0) {
                ++es.feedback;
                if (fb.size() < 6) fb.push_back(&e);
            } else {
                ++es.command;
                if (e.motion) {
                    ++es.motion;
                    if (mot.size() < 5) mot.push_back(&e);
                } else {
                    // Keep the existing example indices stable when Orbit sorts before Spot.
                    if (pid == pe::platform_id::boston_dynamics &&
                        e.version == pe::find_boston_dynamics_profile("orbit-api@1.0.0")->id) continue;
                    if (cmd.size() < 5) cmd.push_back(&e);
                }
            }
        }
        for (auto* p : fb) es.samples.push_back(p);
        for (auto* p : cmd) es.samples.push_back(p);
        for (auto* p : mot) es.samples.push_back(p);
    };
    if (pid == pe::platform_id::agibot) add(s::agibot::endpoints);
    else if (pid == pe::platform_id::agilex) add(s::agibot::agilex_endpoints);
    else if (pid == pe::platform_id::booster) add(s::agibot::booster_endpoints);
    else if (pid == pe::platform_id::boston_dynamics) add(s::agibot::boston_dynamics_endpoints);
    else if (pid == pe::platform_id::clearpath) add(s::agibot::clearpath_endpoints);
    else if (pid == pe::platform_id::deep_robotics) add(s::agibot::deep_robotics_endpoints);
    else if (pid == pe::platform_id::dobot) add(s::agibot::dobot_endpoints);
    else if (pid == pe::platform_id::doosan) add(s::agibot::doosan_endpoints);
    else if (pid == pe::platform_id::elephant) add(s::agibot::elephant_endpoints);
    else if (pid == pe::platform_id::fanuc) add(s::agibot::fanuc_endpoints);
    else if (pid == pe::platform_id::flexiv) add(s::agibot::flexiv_endpoints);
    else if (pid == pe::platform_id::fourier) add(s::agibot::fourier_endpoints);
    else if (pid == pe::platform_id::franka) add(s::agibot::franka_endpoints);
    else if (pid == pe::platform_id::hello_robot) add(s::agibot::hello_robot_endpoints);
    else if (pid == pe::platform_id::kinova) add(s::agibot::kinova_endpoints);
    else if (pid == pe::platform_id::kuka) add(s::agibot::kuka_endpoints);
    else {
        add(s::agibot::remaining_endpoints);
        if (pid == pe::platform_id::ros2) add(s::agibot::industrial_endpoints);
    }
    return es;
}

int main() {
    std::puts("[");
    for (std::size_t idx = 0; idx < pe::all_platforms.size(); ++idx) {
        std::string p(pe::all_platforms[idx]);
        // The read-only state extension has no command ABI or default model.
        // Its model-specific SDK is emitted by platform/robot_state/registry.py.
        if (p == "robot_state") continue;
        std::string child = "uwvm_ros_v2.platform_extension." + p + ".v1";
        bool has_profile = (p != "agibot");
        bool has_rt = (p == "franka");
        std::uint32_t expected_profile = 0, expected_version = 0;
        std::vector<ProfileOut> profiles;
        unsigned type_id = 0, rt_type_id = 0, rt_op_kind = 0, rt_profile_id = 0;
        std::vector<std::uint8_t> guest, wire, bad_wire, rt_in, rt_out;
        std::vector<unsigned> type_ids;
        pe::platform_id pid = pe::platform_id::agibot;

        if (p == "agibot") {
            pid = pe::platform_id::agibot;
            expected_profile = 0;
            expected_version = pe::aimdk_version("1.0.0");
            for (auto const* ver : {"0.8.1", "0.8.2", "0.9.0", "1.0.0", "1.1.0"}) {
                profiles.push_back({ver, pe::aimdk_version(ver), pe::aimdk_version(ver), 2});
            }
            for (std::size_t i = 0; i < std::size(s::agibot::ids); ++i) {
                if (s::agibot::releases[3][i].count) type_ids.push_back(s::agibot::ids[i]);
            }
            assert(pick_from_table(s::agibot::releases[3], s::agibot::fields, s::agibot::ids, false,
                [&](unsigned t, auto dir, std::span<std::uint8_t const> in, std::span<std::uint8_t> out, std::size_t& req) {
                    return s::agibot::convert(expected_version, t, dir, false, in, out, req);
                }, type_id, guest, wire));
            bad_wire = make_bad(wire, [&](auto const& in, auto out, auto& req) {
                return s::agibot::convert(expected_version, type_id, s::agibot::direction::decode, false, in, out, req);
            });
        } else if (p == "boston_dynamics") {
            pid = pe::platform_id::boston_dynamics;
            expected_profile = pe::boston_dynamics_default;
            for (auto const& pr : pe::boston_dynamics_profiles) {
                profiles.push_back({std::string(pr.name), pr.id, pr.version, pr.ros});
                if (pr.id == expected_profile) expected_version = pr.version;
            }
            for (auto const& table : s::boston_dynamics::proto_tables)
                for (auto id : table.ids) type_ids.push_back(id);
            type_id = s::boston_dynamics::proto_ids[0];
            auto sc = s::boston_dynamics::proto_schemas[0];
            if (sc.count > 0) {
                auto pf = s::boston_dynamics::proto_fields[sc.start];
                unsigned wk = s::boston_dynamics::wire_kind(pf.type);
                std::uint32_t tag = (pf.number << 3) | wk;
                while (tag >= 128) { guest.push_back(static_cast<std::uint8_t>((tag & 127) | 128)); tag >>= 7; }
                guest.push_back(static_cast<std::uint8_t>(tag));
                if (wk == 0) guest.push_back(1);
                else if (wk == 1) guest.insert(guest.end(), 8, 0);
                else if (wk == 5) guest.insert(guest.end(), 4, 0);
                else if (wk == 2) guest.push_back(0);
            } else {
                guest = {0x08, 0x01};
            }
            std::uint8_t wbuf[256]{}; std::size_t wlen = 0;
            assert(s::boston_dynamics::convert(expected_profile, type_id, s::agibot::direction::encode, false, guest, wbuf, wlen) == s::agibot::ok);
            wire.assign(wbuf, wbuf + wlen);
            bad_wire = {0x80};
        } else if (p == "fourier") {
            pid = pe::platform_id::fourier;
            expected_profile = pe::fourier_default;
            std::size_t pidx = 0;
            for (std::size_t i = 0; i < std::size(pe::fourier_profiles); ++i) {
                auto const& pr = pe::fourier_profiles[i];
                profiles.push_back({std::string(pr.name), pr.id, pr.version, pr.ros});
                if (pr.id == expected_profile) { pidx = i; expected_version = pr.version; }
            }
            for (std::size_t i = 0; i < std::size(s::fourier::ids); ++i) {
                if (s::fourier::schemas[pidx][i].count) type_ids.push_back(s::fourier::ids[i]);
            }
            for (auto const& pkt : s::fourier::packets) {
                if (pkt.profile == expected_profile) type_ids.push_back(pkt.type);
            }
            bool done = false;
            for (auto const& pkt : s::fourier::packets) {
                if (pkt.profile == expected_profile) {
                    type_id = pkt.type;
                    if (pkt.family == 1) { guest.assign(12 + 20 * 8, 0); guest[8] = 1; }
                    else if (pkt.family == 2) { guest.assign(13 + 5 * 8, 0); guest[8] = 1; }
                    else {
                        auto width = [](char c) -> unsigned {
                            switch (c) { case 'b': case 'B': return 1; case 'H': case 'h': return 2; case 'f': case 'I': case 'i': return 4; case 'd': case 'q': case 'Q': return 8; default: return 0; }
                        };
                        std::size_t len = 0;
                        for (char c : pkt.format) len += width(c);
                        guest.assign(len, 0);
                    }
                    std::uint8_t wbuf[512]{}, bbuf[512]{}; std::size_t wlen = 0, blen = 0;
                    if (s::fourier::convert(expected_profile, type_id, s::agibot::direction::encode, false, guest, wbuf, wlen) == s::agibot::ok &&
                        s::fourier::convert(expected_profile, type_id, s::agibot::direction::decode, false, {wbuf, wlen}, bbuf, blen) == s::agibot::ok &&
                        blen == guest.size() && std::memcmp(bbuf, guest.data(), guest.size()) == 0) {
                        wire.assign(wbuf, wbuf + wlen);
                        bad_wire = make_bad(wire, [&](auto const& in, auto out, auto& req) {
                            return s::fourier::convert(expected_profile, type_id, s::agibot::direction::decode, false, in, out, req);
                        });
                        done = true;
                        break;
                    }
                    guest.clear();
                }
            }
            if (!done) {
                bool ros1 = pe::fourier_profiles[pidx].ros == 1;
                assert(pick_from_table(s::fourier::schemas[pidx], s::fourier::members, s::fourier::ids, ros1,
                    [&](unsigned t, auto dir, std::span<std::uint8_t const> in, std::span<std::uint8_t> out, std::size_t& req) {
                        return s::fourier::convert(expected_profile, t, dir, false, in, out, req);
                    }, type_id, guest, wire));
                bad_wire = make_bad(wire, [&](auto const& in, auto out, auto& req) {
                    return s::fourier::convert(expected_profile, type_id, s::agibot::direction::decode, false, in, out, req);
                });
            }
        } else {
            bool in_rem = false;
            for (auto const& desc : pe::remaining_descriptors) {
                if (desc.child == child) {
                    in_rem = true;
                    pid = desc.id;
                    expected_profile = desc.default_profile;
                    expected_version = desc.version_of(desc.default_profile);
                    #define ADD_REM_PROFILES(Ident) \
                        if (desc.id == pe::platform_id::Ident) { \
                            for (auto const& pr : pe::Ident##_profiles) \
                                profiles.push_back({std::string(pr.name), pr.id, pr.version, pr.ros}); \
                        }
                    ADD_REM_PROFILES(abb)
                    ADD_REM_PROFILES(leju)
                    ADD_REM_PROFILES(limx)
                    ADD_REM_PROFILES(nvidia)
                    ADD_REM_PROFILES(nvidia_groot)
                    ADD_REM_PROFILES(nvidia_isaac_ros)
                    ADD_REM_PROFILES(nvidia_isaac_sim)
                    ADD_REM_PROFILES(pal)
                    ADD_REM_PROFILES(realman)
                    ADD_REM_PROFILES(robotis)
                    ADD_REM_PROFILES(ros)
                    ADD_REM_PROFILES(ros1)
                    ADD_REM_PROFILES(ros2)
                    ADD_REM_PROFILES(trossen)
                    ADD_REM_PROFILES(ubtech)
                    ADD_REM_PROFILES(ufactory)
                    ADD_REM_PROFILES(unitree)
                    ADD_REM_PROFILES(universal_robots)
                    ADD_REM_PROFILES(wasi)
                    ADD_REM_PROFILES(yaskawa)
                    #undef ADD_REM_PROFILES
                    type_id = 1u;
                    auto& g = guest;
                    switch (desc.id) {
                    case pe::platform_id::abb: g.resize(12, 0); break;
                    case pe::platform_id::leju: g.resize(44, 0); break;
                    case pe::platform_id::limx: g.resize(12, 0); append_u32(g, 3); g.insert(g.end(), {'m','a','p'}); g.resize(g.size()+8, 0); append_u32(g, 2); g.insert(g.end(), {'o','k'}); break;
                    case pe::platform_id::nvidia: g.resize(8, 0); append_u32(g, 5); g.insert(g.end(), {'b','a','s','e',0}); g.resize(g.size()+16, 0); break;
                    case pe::platform_id::nvidia_groot: g.resize(68, 0); break;
                    case pe::platform_id::nvidia_isaac_ros: g.push_back(2); append_u32(g, 2); append_u32(g, 480); append_u32(g, 640); break;
                    case pe::platform_id::nvidia_isaac_sim: g.resize(8, 0); break;
                    case pe::platform_id::pal: g.resize(5, 0); break;
                    case pe::platform_id::realman: append_u32(g, 2); g.resize(g.size()+5, 0); break;
                    case pe::platform_id::robotis: g.resize(12, 0); append_u32(g, 4); g.insert(g.end(), {'b','a','s','e'}); g.resize(g.size()+28, 0); break;
                    case pe::platform_id::ros: g.resize(32, 0); break;
                    case pe::platform_id::ros1: g.resize(8, 0); break;
                    case pe::platform_id::ros2: g.resize(8, 0); break;
                    case pe::platform_id::trossen: append_u32(g, 1); append_u32(g, 5); g.insert(g.end(), {'w','a','i','s','t'}); append_u32(g, 1); append_u32(g, 41); break;
                    case pe::platform_id::ubtech:
                        g.resize(8, 0); append_u32(g, 4); g.insert(g.end(), {'c','a','m',0});
                        g.resize(g.size()+8, 0); append_u32(g, 4); g.insert(g.end(), {'o','b','j',0});
                        g.resize(g.size()+56, 0);
                        append_u32(g, 4); g.insert(g.end(), {'a','r','m',0});
                        g.resize(g.size()+4, 0);
                        append_u32(g, 4); g.insert(g.end(), {'c','u','p',0});
                        break;
                    case pe::platform_id::ufactory: g.resize(16, 0); break;
                    case pe::platform_id::unitree: g.resize(44, 0); break;
                    case pe::platform_id::universal_robots: g.push_back(3); break;
                    case pe::platform_id::wasi: g.resize(24, 0); break;
                    case pe::platform_id::yaskawa: append_u32(g, 1027); append_u32(g, 3); g.insert(g.end(), {'o','k',0}); g.resize(g.size()+12, 0); break;
                    default: break;
                    }
                    std::uint8_t wbuf[512]{}, bbuf[512]{}; std::size_t wlen = 0, blen = 0;
                    assert(s::remaining_platforms::convert(desc.id, expected_profile, 1u, s::agibot::direction::encode, false, g, wbuf, wlen) == s::agibot::ok);
                    assert(s::remaining_platforms::convert(desc.id, expected_profile, 1u, s::agibot::direction::decode, false, {wbuf, wlen}, bbuf, blen) == s::agibot::ok);
                    assert(blen == g.size() && std::memcmp(bbuf, g.data(), g.size()) == 0);
                    wire.assign(wbuf, wbuf + wlen);
                    bad_wire = make_bad(wire, [&](auto const& in, auto out, auto& req) {
                        return s::remaining_platforms::convert(desc.id, expected_profile, 1u, s::agibot::direction::decode, false, in, out, req);
                    });
                    break;
                }
            }
            if (!in_rem) {
                #define HANDLE_STD(Ident, SkipType) \
                    if (p == #Ident) { \
                        pid = pe::platform_id::Ident; \
                        expected_profile = pe::Ident##_default; \
                        std::size_t pidx = 0; \
                        for (std::size_t i = 0; i < std::size(pe::Ident##_profiles); ++i) { \
                            auto const& pr = pe::Ident##_profiles[i]; \
                            profiles.push_back({std::string(pr.name), pr.id, pr.version, pr.ros}); \
                            if (pr.id == expected_profile) { pidx = i; expected_version = pr.version; } \
                        } \
                        for (std::size_t i = 0; i < std::size(s::Ident::ids); ++i) { \
                            if (s::Ident::schemas[pidx][i].count) type_ids.push_back(s::Ident::ids[i]); \
                        } \
                        bool ros1 = pe::Ident##_profiles[pidx].ros == 1; \
                        assert(pick_from_table(s::Ident::schemas[pidx], s::Ident::members, s::Ident::ids, ros1, \
                            [&](unsigned t, auto dir, std::span<std::uint8_t const> in, std::span<std::uint8_t> out, std::size_t& req) { \
                                return s::Ident::convert(expected_profile, t, dir, false, in, out, req); \
                            }, type_id, guest, wire, SkipType)); \
                        bad_wire = make_bad(wire, [&](auto const& in, auto out, auto& req) { \
                            return s::Ident::convert(expected_profile, type_id, s::agibot::direction::decode, false, in, out, req); \
                        }); \
                    }
                HANDLE_STD(agilex, 0)
                HANDLE_STD(booster, 0)
                HANDLE_STD(clearpath, 0)
                HANDLE_STD(deep_robotics, 0)
                HANDLE_STD(dobot, 0)
                HANDLE_STD(doosan, 0)
                HANDLE_STD(elephant, 0)
                HANDLE_STD(fanuc, 0)
                HANDLE_STD(flexiv, 0)
                HANDLE_STD(franka, 0)
                HANDLE_STD(hello_robot, 0x23e6d98fu)
                HANDLE_STD(kinova, 0)
                HANDLE_STD(kuka, 0)
                #undef HANDLE_STD
                if (p == "franka") {
                    for (auto const& pr : pe::franka_profiles) {
                        for (std::size_t i = 0; i < std::size(s::franka::ids); ++i) {
                            auto op = s::franka::operation_for(pr.id, s::franka::ids[i]);
                            if (op.operation == 4 && op.input_size > 0) {
                                std::vector<std::uint8_t> cand_in(op.input_size, 0);
                                std::vector<std::uint8_t> outb(op.output_size + 32, 0);
                                std::size_t outn = 0;
                                if (s::franka::compute(pr.id, s::franka::ids[i], cand_in, outb, outn) == s::agibot::ok &&
                                    outn == op.output_size) {
                                    rt_profile_id = pr.id;
                                    rt_type_id = s::franka::ids[i];
                                    rt_op_kind = op.operation;
                                    rt_in = std::move(cand_in);
                                    rt_out.assign(outb.begin(), outb.begin() + outn);
                                    break;
                                }
                            }
                        }
                        if (rt_type_id != 0) break;
                    }
                    assert(rt_type_id != 0);
                }
            }
        }

        auto es = collect_endpoints(pid);
        std::printf("  {\n");
        std::printf("    \"platform\": \"%s\",\n", p.c_str());
        std::printf("    \"extension_module\": \"%s\",\n", child.c_str());
        std::printf("    \"has_profile\": %s,\n", has_profile ? "true" : "false");
        std::printf("    \"has_rt\": %s,\n", has_rt ? "true" : "false");
        std::printf("    \"encode_fn\": \"%s\",\n", p == "agibot" ? "cdr.encode" : "wire.encode");
        std::printf("    \"decode_fn\": \"%s\",\n", p == "agibot" ? "cdr.decode" : "wire.decode");
        std::printf("    \"expected_profile\": %u,\n", expected_profile);
        std::printf("    \"expected_version\": %u,\n", expected_version);
        std::printf("    \"profiles\": [");
        for (std::size_t i = 0; i < profiles.size(); ++i) {
            std::printf("%s{\"name\":\"%s\",\"id\":%u,\"version\":%u,\"ros\":%u}",
                        i ? "," : "", profiles[i].name.c_str(), profiles[i].id, profiles[i].version, profiles[i].ros);
        }
        std::printf("],\n");
        std::printf("    \"wire_sample\": {\"profile_id\":%u,\"type_id\":%u,\"guest_hex\":\"%s\",\"wire_hex\":\"%s\",\"bad_wire_hex\":\"%s\"},\n",
                    has_profile ? expected_profile : expected_version, type_id,
                    hex_of(guest).c_str(), hex_of(wire).c_str(), hex_of(bad_wire).c_str());
        if (has_rt) {
            std::printf("    \"rt_sample\": {\"profile_id\":%u,\"type_id\":%u,\"op_kind\":%u,\"validate_type_id\":%u,\"input_hex\":\"%s\",\"output_hex\":\"%s\"},\n",
                        rt_profile_id, rt_type_id, rt_op_kind, type_id, hex_of(rt_in).c_str(), hex_of(rt_out).c_str());
        } else {
            std::printf("    \"rt_sample\": null,\n");
        }
        std::printf("    \"type_ids\": [");
        for (std::size_t i = 0; i < type_ids.size(); ++i) {
            std::printf("%s%u", i ? "," : "", type_ids[i]);
        }
        std::printf("],\n");
        std::printf("    \"routes_summary\": {\"total\":%llu,\"feedback\":%llu,\"command\":%llu,\"motion\":%llu},\n",
                    (unsigned long long)es.total, (unsigned long long)es.feedback,
                    (unsigned long long)es.command, (unsigned long long)es.motion);
        std::printf("    \"route_samples\": [");
        for (std::size_t i = 0; i < es.samples.size(); ++i) {
            auto const* e = es.samples[i];
            std::printf("%s{\"digest_hex\":\"%s\",\"digest_u64\":[%llu,%llu,%llu,%llu],\"version\":%u,\"role\":%u,\"request\":%u,\"response\":%u,\"motion\":%s,\"method\":%d}",
                        i ? "," : "", digest_hex(e->digest).c_str(),
                        (unsigned long long)e->digest[0], (unsigned long long)e->digest[1],
                        (unsigned long long)e->digest[2], (unsigned long long)e->digest[3],
                        e->version, e->role, e->request, e->response,
                        e->motion ? "true" : "false", e->method);
        }
        std::printf("]\n");
        std::printf("  }%s\n", (idx + 1 < pe::all_platforms.size()) ? "," : "");
    }
    std::puts("]");
    return 0;
}
'''


def fnv1a_32(text: str) -> int:
    h = 2166136261
    for b in text.encode("utf-8"):
        h ^= b
        h = (h * 16777619) & 0xFFFFFFFF
    return h


def sha256_endpoint(endpoint_name: str, type_name: str, req_type: str, resp_type: str) -> str:
    payload = "\0".join([endpoint_name, type_name, req_type, resp_type]).encode("utf-8")
    return hashlib.sha256(payload).hexdigest()


def parse_remaining_routes():
    if not DEPLOYER_REMAINING.is_file():
        return {"by_plat": {}, "by_digest": {}}
    text = DEPLOYER_REMAINING.read_text(encoding="utf-8")
    by_plat = {}
    by_digest = {}
    pat = re.compile(
        r'Route\s*\{\s*key:\s*"([^"]+)",\s*operation:\s*"([^"]+)",\s*digest:\s*\[([^\]]+)\]\s*\}'
    )
    for m in pat.finditer(text):
        key, op, dig_csv = m.groups()
        parts = key.split(":", 2)
        ver_tag = parts[0] if len(parts) > 0 else ""
        verb = parts[1] if len(parts) > 1 else "call"
        ep = parts[2] if len(parts) > 2 else key
        plat = op.split(".", 1)[0]
        dig_bytes = bytes(int(x.strip()) for x in dig_csv.split(",") if x.strip())
        dig_hex = dig_bytes.hex()
        entry = {
            "key": key,
            "operation": op,
            "version_tag": ver_tag,
            "verb": verb,
            "endpoint": ep,
            "digest_hex": dig_hex,
        }
        by_plat.setdefault(plat, []).append(entry)
        by_digest[dig_hex] = entry
    return {"by_plat": by_plat, "by_digest": by_digest}


def resolve_catalog_names(plat: str) -> tuple[dict[int, str], dict[str, dict]]:
    pdir = SDK_ROOT / "platform" / plat
    type_names: dict[int, str] = {}
    route_meta: dict[str, dict] = {}
    # Seed resolved remaining names
    for tid, hval, tname in REMAINING_TYPE_TABLES.get(plat, []):
        type_names[tid] = tname
        type_names[hval] = tname

    cat_file = pdir / "catalog.json"
    if cat_file.is_file():
        cat = json.loads(cat_file.read_bytes())
        default_rel = cat.get("default")
        releases = cat.get("releases", {})
        ordered_rels = [default_rel] + [r for r in sorted(releases) if r != default_rel]
        for rel_name in ordered_rels:
            rel_data = releases.get(rel_name, {})
            for rec_name in rel_data.get("records", {}):
                for cand in (rec_name, rec_name.replace("/msg/", "/"), rec_name.replace("/srv/", "/")):
                    type_names.setdefault(fnv1a_32(cand), rec_name)

    routes_file = pdir / "routes.json"
    if routes_file.is_file():
        rdata = json.loads(routes_file.read_bytes())
        for _, item in rdata.items():
            if not isinstance(item, dict):
                continue
            ep = item.get("endpoint") or item.get("name") or ""
            dig = item.get("sha256") or ""
            if dig and dig not in route_meta:
                route_meta[dig] = {
                    "endpoint": ep,
                    "type": item.get("type", ""),
                    "role_name": item.get("role", ""),
                    "policy": item.get("policy", ""),
                    "transport": item.get("transport", ""),
                    "version": item.get("version", ""),
                }
            for key in ("type", "request", "response", "native_type"):
                t = item.get(key)
                if isinstance(t, str) and t:
                    for cand in (t, t.replace("/msg/", "/"), t.replace("/srv/", "/")):
                        type_names.setdefault(fnv1a_32(cand), t)
    return type_names, route_meta


def parse_franka_rt_operations() -> list[dict]:
    """Extract all VM-registered Franka RT compute/validate entries from platform_franka_rt.inc."""
    rt_inc = SCENE_DIR / "platform_franka_rt.inc"
    entries: list[dict] = []
    if not rt_inc.is_file():
        return entries
    op_names = {
        1: "lowpass_filter",
        2: "elbow_sign_validate",
        3: "homogeneous_pose_validate",
        4: "gripper_motion_latch",
        5: "rate_limit_7dof",
    }
    cur_tid = None
    prof_cnt = 0
    for line in rt_inc.read_text(encoding="utf-8").splitlines():
        m_tid = re.match(r"case\s+0x([0-9a-fA-F]+)u:\s*switch\(profile\)", line.strip())
        if m_tid:
            cur_tid = int(m_tid.group(1), 16)
            prof_cnt = 0
            continue
        if cur_tid is not None:
            prof_cnt += len(re.findall(r"case\s+0x[0-9a-fA-F]+u:", line))
            m_ret = re.search(r"return\s*\{(\d+)u,(\d+)u,(\d+)u\};", line)
            if m_ret:
                op_id, in_sz, out_sz = int(m_ret.group(1)), int(m_ret.group(2)), int(m_ret.group(3))
                entries.append({
                    "type_id": cur_tid,
                    "type_hex": f"0x{cur_tid:08x}",
                    "op_kind": op_id,
                    "op_name": op_names.get(op_id, f"rt_op_{op_id}"),
                    "input_size": in_sz,
                    "output_size": out_sz,
                    "profile_count": prof_cnt,
                })
                cur_tid = None
    return entries


def _estimate_catalog_min_bytes(records_map: dict, rec_name: str, ros_mode: int, seen=None) -> int:
    if seen is None:
        seen = set()
    if rec_name in seen or rec_name not in records_map:
        return 0
    seen = seen | {rec_name}
    spec = records_map[rec_name]
    if not isinstance(spec, dict):
        return 0
    fields = spec.get("fields", [])
    widths = {
        "bool": 1, "char": 1, "byte": 1, "octet": 1, "int8": 1, "uint8": 1,
        "i8": 1, "u8": 1, "int16": 2, "uint16": 2, "i16": 2, "u16": 2,
        "int32": 4, "uint32": 4, "i32": 4, "u32": 4, "float32": 4, "f32": 4,
        "int64": 8, "uint64": 8, "i64": 8, "u64": 8, "float64": 8, "f64": 8,
        "time": 8, "duration": 8,
    }
    total = 0
    for f in fields:
        if not isinstance(f, (list, tuple)) or len(f) < 2:
            continue
        if len(f) == 5 and isinstance(f[2], int):
            # Protobuf descriptor [name, number, wire_kind, label, type_name]
            continue
        ftype = str(f[1])
        repeat = int(f[2]) if len(f) >= 3 and isinstance(f[2], int) else 1
        if repeat < 0:
            total += 4
            continue
        count = max(1, repeat)
        if ftype in ("string", "wstring", "str"):
            total += (5 if ros_mode != 1 else 4) * count
        elif ftype in widths:
            total += widths[ftype] * count
        else:
            total += _estimate_catalog_min_bytes(records_map, ftype, ros_mode, seen) * count
    return total


def extract_official_api(
    plat: str, wire_types: list[dict], obs_entry: dict, routes_summary: dict, rt_ops: list[dict],
    *, inventory: list[dict] | None = None,
) -> dict:
    """Extract record and API metadata, optionally retaining the unabridged name inventory.

    The 64 embedded lookup names are a compact subset. Aggregated catalog
    counts can include messages or aliases. Neither is proof of callability.
    """
    pdir = SDK_ROOT / "platform" / plat
    records: list[dict] = []
    constants: list[dict] = []
    native_groups: list[str] = []
    extracted_native_methods: list[str] = []
    native_method_count = 0
    services_count = 0
    actions_count = 0
    source_kind = "vm_wire_and_observation"
    cdr_record_count = 0
    catalog_record_count = 0

    if plat == "abb":
        import importlib.util
        spec = importlib.util.spec_from_file_location("abb_ros1_schema", SDK_ROOT / "src/platform/abb/ros1_schema.py")
        abb_mod = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(abb_mod)
        gen_spec = importlib.util.spec_from_file_location("abb_generate_ros1", SDK_ROOT / "src/platform/abb/generate_ros1.py")
        abb_recs = abb_mod.load()
        hashes = abb_mod.fingerprints(abb_recs)
        prim_w = {"bool": 1, "uint8": 1, "uint16": 2, "uint32": 4, "float32": 4, "float64": 8, "time": 8, "string": 4}
        min_sizes: dict[str, int] = {}
        for r in abb_recs:
            sz = 0
            for f in r.fields:
                sz += 4 if f.array else prim_w.get(f.type, min_sizes.get(f.type, 0))
            min_sizes[r.qualified] = sz
            ident_key = f"{r.package}/{r.service or r.name}"
            kind = "msg" if not r.service else ("srv_req" if r.name.endswith("Request") else "srv_resp")
            records.append({
                "name": r.qualified,
                "id": fnv1a_32(r.qualified),
                "fields": len(r.fields),
                "min_bytes": sz,
                "kind": kind,
                "hash": hashes.get(ident_key, ""),
            })
            for c in r.constants:
                constants.append({"record": r.qualified, "name": c.name, "type": c.type, "value": str(c.value)})
        services_count = sum(1 for r in abb_recs if r.name.endswith("Request"))
        seen_abb_recs = {r["name"] for r in records}
        seen_abb_consts = {(c["record"], c["name"]) for c in constants}
        abb_up = SDK_ROOT / "src/platform/abb/upstream"
        for pr in sorted(abb_up.rglob("*.proto")):
            ptxt = re.sub(r"/\*.*?\*/", "", pr.read_text(encoding="utf-8", errors="ignore"), flags=re.S)
            ptxt = re.sub(r"//[^\n]*", "", ptxt)
            pkg_m = re.search(r"^\s*package\s+([\w.]+)\s*;", ptxt, re.M)
            pkg = pkg_m.group(1) if pkg_m else pr.stem
            stack = []
            for tm in re.finditer(r"(message|enum)\s+(\w+)\s*\{|\}", ptxt):
                if tm.group(0) == "}":
                    if stack:
                        kind_p, qn, start_pos = stack.pop()
                        body = ptxt[start_pos:tm.start()]
                        depth, top_chars = 0, []
                        for ch in body:
                            if ch == "{":
                                depth += 1
                            elif ch == "}":
                                depth -= 1
                            elif depth == 0:
                                top_chars.append(ch)
                        top_txt = "".join(top_chars)
                        rec_name = f"abb_proto/{pkg}.{qn}"
                        if kind_p == "message" and rec_name not in seen_abb_recs:
                            fields_p = [
                                ln.strip() for ln in top_txt.split(";")
                                if "=" in ln and not ln.strip().startswith(("option ", "reserved "))
                            ]
                            seen_abb_recs.add(rec_name)
                            records.append({
                                "name": rec_name,
                                "id": fnv1a_32(rec_name),
                                "fields": len(fields_p),
                                "min_bytes": 2,
                                "kind": "proto",
                                "hash": f"proto:{pkg}.{qn}",
                            })
                        elif kind_p == "enum":
                            for en, ev in re.findall(r"\b(\w+)\s*=\s*(-?\d+)\s*;", top_txt):
                                if (rec_name, en) not in seen_abb_consts:
                                    seen_abb_consts.add((rec_name, en))
                                    constants.append({"record": rec_name, "name": en, "type": "int32", "value": str(ev)})
                else:
                    kind_p, bname = tm.group(1), tm.group(2)
                    parent = stack[-1][1] if stack else ""
                    qn = f"{parent}.{bname}" if parent else bname
                    stack.append((kind_p, qn, tm.end()))

        cpp_methods = set()
        skip_kw = {
            "if", "for", "while", "switch", "return", "catch", "sizeof", "alignof",
            "static_assert", "decltype", "typedef", "using", "operator",
        }
        for hdr in sorted(abb_up.rglob("*.h")):
            htxt = re.sub(r"/\*.*?\*/", "", hdr.read_text(encoding="utf-8", errors="ignore"), flags=re.S)
            htxt = re.sub(r"//[^\n]*", "", htxt)
            for cls_m in re.finditer(r"\bclass\s+(?:[A-Z_]+\s+)?(\w+)\s*(?::[^{]*)?\{", htxt):
                cname = cls_m.group(1)
                if cname in ("provides", "can", "methods", "for", "assumes", "representing"):
                    continue
                depth, idx_h = 1, cls_m.end()
                while idx_h < len(htxt) and depth > 0:
                    if htxt[idx_h] == "{":
                        depth += 1
                    elif htxt[idx_h] == "}":
                        depth -= 1
                    idx_h += 1
                cbody = htxt[cls_m.end():idx_h - 1]
                sec_parts = re.split(r"\b(public|protected|private)\s*:", cbody)
                for si in range(1, len(sec_parts), 2):
                    if sec_parts[si] != "public":
                        continue
                    pub = sec_parts[si + 1]
                    for fm in re.finditer(
                        r"(?:^|[;\n}])\s*(?:virtual\s+|inline\s+|static\s+|const\s+|explicit\s+)*"
                        r"(?:[\w:<>&*\s]+\s+)?(\w+)\s*\([^;{)]*\)\s*(?:const\s*)?(?:noexcept\s*)?"
                        r"(?:override\s*)?(?:=\s*(?:0|default|delete)\s*)?(?:;|(?:\{))",
                        pub,
                    ):
                        fn = fm.group(1)
                        if fn not in skip_kw and fn != cname and not fn.startswith(("~", "k_")):
                            cpp_methods.add(f"{cname}::{fn}")
        extracted_native_methods.extend(sorted(cpp_methods))
        native_method_count = len(cpp_methods)
        native_groups = [
            "std_msgs", "abb_egm_msgs", "abb_rapid_msgs", "abb_rapid_sm_addin_msgs", "abb_robot_msgs",
            "abb_libegm", "abb_librws", "abb_egm_rws_managers", "abb_robot_driver",
        ]
        source_kind = "ros1_genmsg_70_proto_cpp"

    elif plat == "unitree":
        unitree_src = SDK_ROOT / "src/platform/unitree/upstream/ros2"
        prim_w = {"bool": 1, "int8": 1, "uint8": 1, "int16": 2, "uint16": 2, "int32": 4, "uint32": 4,
                  "float32": 4, "float64": 8, "int64": 8, "uint64": 8, "string": 5}
        raw_schemas: dict[str, tuple[str, list[tuple[str, int | None, str]]]] = {}
        for pkg_dir in sorted(unitree_src.glob("unitree_*")):
            native_groups.append(pkg_dir.name)
            for msg_path in sorted((pkg_dir / "msg").glob("*.msg")):
                rows = []
                for line in msg_path.read_text(encoding="utf-8").splitlines():
                    clean = line.partition("#")[0].strip()
                    if not clean:
                        continue
                    m = re.fullmatch(r"(\w+(?:\[\d*\])?)\s+(\w+)", clean)
                    if not m:
                        m2 = re.fullmatch(r"(\w+)(?:\[(\d*)\])?\s+(\w+)", clean)
                        if not m2:
                            continue
                        kind, cnt, fname = m2.groups()
                    else:
                        full_t, fname = m.groups()
                        m2 = re.fullmatch(r"(\w+)(?:\[(\d*)\])?", full_t)
                        kind, cnt = m2.groups()
                    rows.append((kind, int(cnt) if cnt else (0 if cnt == "" else None), fname))
                qname = f"{pkg_dir.name}/msg/{msg_path.stem}"
                raw_schemas[qname] = (pkg_dir.name, rows)

        def est_u_size(qn: str, seen=None) -> int:
            if seen is None:
                seen = set()
            if qn in seen or qn not in raw_schemas:
                return 0
            seen = seen | {qn}
            pkg_n, rows = raw_schemas[qn]
            tot = 0
            for kind, cnt, _ in rows:
                if cnt == 0:
                    tot += 4
                    continue
                rep = cnt if cnt is not None else 1
                if kind in prim_w:
                    tot += prim_w[kind] * rep
                else:
                    sub = est_u_size(f"{pkg_n}/msg/{kind}", seen)
                    tot += sub * rep
            return tot

        for qname in sorted(raw_schemas):
            pkg_n, rows = raw_schemas[qname]
            records.append({
                "name": qname,
                "id": fnv1a_32(qname),
                "fields": len(rows),
                "min_bytes": 4 + est_u_size(qname),
                "kind": "msg",
                "hash": f"xcdr1_le:{qname}",
            })
        constants = [
            {"record": "unitree_go/msg/LowState", "name": "LOW_STATE_CDR_BYTES", "type": "uint32", "value": str(est_u_size("unitree_go/msg/LowState") + 4 if "unitree_go/msg/LowState" in raw_schemas else 1180)},
            {"record": "unitree_go/msg/BmsState", "name": "BMS_STATE_BODY_BYTES", "type": "uint32", "value": "44"},
            {"record": "unitree_go/msg/MotorState", "name": "MOTOR_COUNT", "type": "uint32", "value": "20"},
            {"record": "unitree_hg/msg/LowState", "name": "HG_LOW_STATE_CDR_BYTES", "type": "uint32", "value": str(est_u_size("unitree_hg/msg/LowState") + 4 if "unitree_hg/msg/LowState" in raw_schemas else 2484)},
        ]
        source_kind = "ros2_xcdr1_43"

    elif plat == "universal_robots":
        import importlib.util
        spec = importlib.util.spec_from_file_location("ur_gen_cdr", SDK_ROOT / "src/platform/universal_robots/generate_cdr.py")
        ur_mod = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(ur_mod)
        msgs, _ = ur_mod.read_inputs()
        w_map = {"int8": 1, "uint8": 1, "uint32": 4, "uint64": 8, "string": 5}
        for m in msgs:
            sz = 4 + sum(w_map.get(f[0], 4) for f in m.fields)
            records.append({
                "name": m.datatype,
                "id": fnv1a_32(m.datatype),
                "fields": len(m.fields),
                "min_bytes": sz,
                "kind": "msg",
                "hash": f"xcdr1:{m.datatype}",
            })
            for ck, cf, cv in m.constants:
                constants.append({"record": m.datatype, "name": cf, "type": ck, "value": str(cv)})
        cdr_record_count = len(msgs)
        seen_ur_recs = {r["name"] for r in records}
        seen_ur_consts = {(c["record"], c["name"]) for c in constants}
        ur_up = SDK_ROOT / "src/platform/universal_robots/upstream"
        ur_prim_w = {
            "bool": 1, "int8": 1, "uint8": 1, "int16": 2, "uint16": 2, "int32": 4, "uint32": 4,
            "float32": 4, "float64": 8, "int64": 8, "uint64": 8, "string": 5,
        }
        ur_srv_files = 0
        ur_act_files = 0
        for pkg in ("ur_dashboard_msgs", "ur_msgs"):
            for sub, kind_u in (("msg", "msg"), ("srv", "srv"), ("action", "action")):
                subdir = ur_up / pkg / sub
                if not subdir.is_dir():
                    continue
                for ufile in sorted(subdir.glob(f"*.{sub}")):
                    if kind_u == "srv":
                        ur_srv_files += 1
                        sec_specs = [(f"{pkg}/srv/{ufile.stem}_Request", "srv_req"), (f"{pkg}/srv/{ufile.stem}_Response", "srv_resp")]
                    elif kind_u == "action":
                        ur_act_files += 1
                        sec_specs = [
                            (f"{pkg}/action/{ufile.stem}_Goal", "action_goal"),
                            (f"{pkg}/action/{ufile.stem}_Result", "action_result"),
                            (f"{pkg}/action/{ufile.stem}_Feedback", "action_feedback"),
                        ]
                    else:
                        sec_specs = [(f"{pkg}/msg/{ufile.stem}", "msg")]
                    sections: list[list[str]] = [[]]
                    for raw_ln in ufile.read_text(encoding="utf-8").splitlines():
                        clean_ln = raw_ln.partition("#")[0].strip()
                        if clean_ln == "---":
                            sections.append([])
                        elif clean_ln:
                            sections[-1].append(clean_ln)
                    for idx_s, (qname, rkind) in enumerate(sec_specs):
                        sec_lines = sections[idx_s] if idx_s < len(sections) else []
                        fcount = 0
                        body_sz = 0
                        for cl in sec_lines:
                            mc = re.match(r"^([\w/]+)\s+([A-Z0-9_]+)\s*=\s*(.+)$", cl)
                            if mc:
                                ct, cn, cv = mc.groups()
                                if (qname, cn) not in seen_ur_consts:
                                    seen_ur_consts.add((qname, cn))
                                    constants.append({"record": qname, "name": cn, "type": ct, "value": cv.strip().strip('"')})
                            else:
                                fcount += 1
                                base_t = cl.split()[0].split("[")[0]
                                body_sz += 4 if "[" in cl.split()[0] else ur_prim_w.get(base_t, 4)
                        if qname not in seen_ur_recs:
                            seen_ur_recs.add(qname)
                            records.append({
                                "name": qname,
                                "id": fnv1a_32(qname),
                                "fields": fcount,
                                "min_bytes": 4 + body_sz,
                                "kind": rkind,
                                "hash": f"xcdr1:{qname}",
                            })
        services_count = ur_srv_files
        actions_count = ur_act_files
        native_groups = ["ur_dashboard_msgs", "ur_msgs"]
        source_kind = "ros2_xcdrv1_ur_96"

    cat_file = pdir / "catalog.json"
    if cat_file.is_file():
        cat = json.loads(cat_file.read_bytes())
        dr = cat.get("default")
        rel = cat.get("releases", {}).get(dr, {})
        cat_recs = rel.get("records", {})
        catalog_record_count = len(cat_recs)
        services_count = len(rel.get("services", {}))
        actions_count = len(rel.get("actions", {}))
        ros_mode = int(rel.get("ros", 2))
        seen_names = {r["name"] for r in records}
        if plat == "franka":
            import importlib.util
            fspec = importlib.util.spec_from_file_location("fk_schema", SDK_ROOT / "src/platform/franka/schema.py")
            fk_mod = importlib.util.module_from_spec(fspec)
            fspec.loader.exec_module(fk_mod)
            fk_recs = fk_mod.read_records()
            fk_min, _ = fk_mod.traits(fk_recs)
            cdr_record_count = len(fk_recs)
            for k, r in fk_recs.items():
                seen_names.add(k)
                records.append({
                    "name": k,
                    "id": fnv1a_32(k),
                    "fields": len(r.fields),
                    "min_bytes": 4 + int(fk_min(k)),
                    "kind": "cdr_derived" if r.derived else ("cdr_action" if "/action/" in k else ("cdr_srv" if "/srv/" in k else "cdr_msg")),
                    "hash": f"xcdr1:{k}",
                })
                for cn, ct, cv, _ in r.constants:
                    constants.append({"record": k, "name": cn, "type": ct, "value": str(cv)})
            nt_file = pdir / "native_types.json"
            if nt_file.is_file():
                nt = json.loads(nt_file.read_bytes())
                latest_api = nt[list(nt.keys())[-1]]["api"]
                native_groups = sorted(latest_api.get("enums", {}).keys()) + ["libfranka::Robot", "libfranka::Gripper", "libfranka::VacuumGripper"]
                for en, evs in sorted(latest_api.get("enums", {}).items()):
                    if isinstance(evs, dict):
                        for ek, ev in evs.items():
                            constants.append({"record": en, "name": ek, "type": "int32", "value": str(ev)})
                native_method_count = len(latest_api.get("constants", {})) + len(latest_api.get("enums", {})) + len(latest_api.get("aliases", {}))
                seen_fk_m: set[str] = set()
                for _fk_ver in nt.values():
                    for fm in _fk_ver.get("api", {}).get("methods", []):
                        mname = str(fm.get("name", ""))
                        if not mname or mname.startswith("operator"):
                            continue
                        owner = str(fm.get("owner", ""))
                        full_m = f"{owner}::{mname}" if owner else mname
                        if full_m not in seen_fk_m:
                            seen_fk_m.add(full_m)
                            extracted_native_methods.append(full_m)

        for k in sorted(cat_recs):
            if k in seen_names:
                continue
            spec = cat_recs[k]
            flds = spec.get("fields", []) if isinstance(spec, dict) else []
            records.append({
                "name": k,
                "id": fnv1a_32(k),
                "fields": len(flds),
                "min_bytes": _estimate_catalog_min_bytes(cat_recs, k, ros_mode),
                "kind": "proto" if "." in k and "/" not in k else "catalog",
                "hash": spec.get("source_sha256", "")[:16] if isinstance(spec, dict) else "",
            })
            if isinstance(spec, dict):
                for cn, ctval in sorted(spec.get("constants", {}).items()):
                    if isinstance(ctval, (list, tuple)) and len(ctval) >= 2:
                        constants.append({"record": k, "name": cn, "type": str(ctval[0]), "value": str(ctval[1])})

        # Extract native vendor API inventories across deep platforms
        for nf, group_tag in (
            ("drfl_api.json", "drfl"),
            ("rdk_api.json", "flexiv_rdk"),
            ("classic_api.json", "kinova_classic"),
            ("cyclic.json", "kinova_cyclic"),
            ("native_api.json", "vendor_native"),
            ("stream_layouts.json", "fanuc_stream"),
        ):
            nf_path = pdir / nf
            if nf_path.is_file():
                ndata = json.loads(nf_path.read_bytes())
                native_groups.append(group_tag)
                if isinstance(ndata, dict) and ndata:
                    if nf == "native_api.json" and "modules" in ndata and isinstance(ndata["modules"], dict):
                        stretch_m: set[str] = set()
                        for _mobj in ndata["modules"].values():
                            if not isinstance(_mobj, dict):
                                continue
                            for _cname, _cval in _mobj.get("classes", {}).items():
                                if any(tok in _cname for tok in ("Robot", "Arm", "Lift", "Base", "Head", "Gripper", "Stepper", "Pimu", "Wacc")):
                                    for _fn, _fv in (_cval.get("methods", {}) or {}).items():
                                        if isinstance(_fv, dict) and _fv.get("kind") in ("method", "function"):
                                            stretch_m.add(f"{_cname}.{_fn}")
                        extracted_native_methods.extend(sorted(stretch_m))
                    last_v = ndata[list(ndata.keys())[-1]]
                    if isinstance(last_v, dict):
                        if "methods" in last_v and isinstance(last_v["methods"], dict):
                            native_method_count += len(last_v["methods"])
                            extracted_native_methods.extend(sorted(last_v["methods"].keys()))
                        elif ("comm" in last_v and isinstance(last_v["comm"], dict)) or any(
                            isinstance(s, dict) and "functions" in s for s in last_v.values()
                        ):
                            native_method_count += sum(len(s.get("functions", {})) for s in last_v.values() if isinstance(s, dict))
                            for _iface, _sval in sorted(last_v.items()):
                                if isinstance(_sval, dict) and isinstance(_sval.get("functions"), dict):
                                    for _fn in sorted(_sval["functions"].keys()):
                                        extracted_native_methods.append(f"{_iface}.{_fn}")
                        elif "messages" in last_v and isinstance(last_v["messages"], dict):
                            native_method_count += len(last_v["messages"]) + len(last_v.get("wire", {}))
                            extracted_native_methods.extend(sorted(last_v["messages"].keys()))
                            extracted_native_methods.extend(sorted(last_v.get("wire", {}).keys()))
                        else:
                            native_method_count += len(last_v)
                            if nf == "stream_layouts.json":
                                extracted_native_methods.extend(sorted(last_v.keys()))
                    elif isinstance(last_v, list):
                        native_method_count += len(last_v)
        if plat == "fanuc" and (pdir / "contracts.json").is_file():
            fc_data = json.loads((pdir / "contracts.json").read_bytes())
            if isinstance(fc_data, dict):
                fc_srvs: set[str] = set()
                for _fv in fc_data.values():
                    if isinstance(_fv, dict) and isinstance(_fv.get("services"), dict):
                        fc_srvs.update(str(k) for k in _fv["services"].keys())
                extracted_native_methods.extend(sorted(fc_srvs))
        source_kind = "catalog_and_native" if plat != "franka" else "franka_ros2_cdr_137_and_rt"

    if not records:
        # Remaining platforms: emit every registered wire_type + observation record + platform standard specs
        seen_names = set()
        for wt in wire_types:
            seen_names.add(wt["name"])
            records.append({
                "name": wt["name"],
                "id": wt["id"],
                "fields": len(obs_entry["fields"]) if wt["name"] == obs_entry["type"] else 1,
                "min_bytes": len(bytes.fromhex(obs_entry["example_hex"])) if wt["name"] == obs_entry["type"] else 4,
                "kind": "wire",
                "hash": wt["hash_hex"],
            })
        if obs_entry["type"] not in seen_names:
            records.append({
                "name": obs_entry["type"],
                "id": fnv1a_32(obs_entry["type"]),
                "fields": len(obs_entry["fields"]),
                "min_bytes": len(bytes.fromhex(obs_entry["example_hex"])),
                "kind": "observation",
                "hash": obs_entry["format"],
            })

    if plat == "wasi":
        for cn, cv in (
            ("FILETYPE_UNKNOWN", 0), ("FILETYPE_BLOCK_DEVICE", 1), ("FILETYPE_CHARACTER_DEVICE", 2),
            ("FILETYPE_DIRECTORY", 3), ("FILETYPE_REGULAR_FILE", 4), ("FILETYPE_SOCKET_DGRAM", 5),
            ("FILETYPE_SOCKET_STREAM", 6), ("FILETYPE_SYMBOLIC_LINK", 7),
            ("FDFLAG_APPEND", 1), ("FDFLAG_DSYNC", 2), ("FDFLAG_NONBLOCK", 4), ("FDFLAG_RSYNC", 8), ("FDFLAG_SYNC", 16),
        ):
            constants.append({"record": "__wasi_fdstat_t", "name": cn, "type": "uint16", "value": str(cv)})
        native_groups = ["wasi_snapshot_preview1"]

    raw_obs_consts = obs_entry.get("raw_constants") or {}
    if isinstance(raw_obs_consts, dict) and raw_obs_consts:
        obs_rec = obs_entry.get("type", "")
        obs_norm = obs_rec.replace("/msg/", "/")
        seen_const_norm = {
            (str(c.get("record", "")).replace("/msg/", "/"), str(c.get("name", "")))
            for c in constants
        }
        for cn, cv in raw_obs_consts.items():
            if (obs_norm, cn) not in seen_const_norm:
                seen_const_norm.add((obs_norm, cn))
                constants.append({
                    "record": obs_rec,
                    "name": str(cn),
                    "type": "int32",
                    "value": str(int(cv)),
                })

    domain_spec = PLATFORM_DOMAIN_SPECS.get(plat, {})
    if len(records) < 16 and domain_spec.get("extra_official_records"):
        seen_rec_names = {r["name"] for r in records}
        for er in domain_spec["extra_official_records"]:
            if er["name"] not in seen_rec_names:
                seen_rec_names.add(er["name"])
                records.append(dict(er))
        if source_kind == "vm_wire_and_observation":
            source_kind = "official_vendor_and_ros_specs"
    if len(constants) < 12 and domain_spec.get("extra_official_constants"):
        seen_const_norm = {
            (str(c.get("record", "")).replace("/msg/", "/"), str(c.get("name", "")))
            for c in constants
        }
        for ec_rec, ec_name, ec_type, ec_val in domain_spec["extra_official_constants"]:
            key = (ec_rec.replace("/msg/", "/"), ec_name)
            if key not in seen_const_norm:
                seen_const_norm.add(key)
                constants.append({
                    "record": ec_rec,
                    "name": ec_name,
                    "type": ec_type,
                    "value": str(ec_val),
                })
    merged_native_methods: list[str] = []
    seen_nm_norm: set[str] = set()
    for raw_nm in [*extracted_native_methods, *list(domain_spec.get("native_methods", []))]:
        clean_nm = str(raw_nm).strip()
        if not clean_nm or not re.fullmatch(r"[A-Za-z0-9_:./-]+", clean_nm):
            continue
        if clean_nm not in seen_nm_norm:
            seen_nm_norm.add(clean_nm)
            merged_native_methods.append(clean_nm)
            if len(merged_native_methods) >= 64 and inventory is None:
                break
    if inventory is not None:
        extracted = {str(n).strip() for n in extracted_native_methods}
        declared = {str(n).strip() for n in domain_spec.get("native_methods", [])}
        inventory.extend(
            dict(name=n, extracted=n in extracted, domain_spec=n in declared, embedded=i < 64)
            for i, n in enumerate(merged_native_methods)
        )
        merged_native_methods = merged_native_methods[:64]
    assert len(merged_native_methods) >= 16, (plat, len(merged_native_methods), merged_native_methods)
    native_method_count = max(native_method_count, len(merged_native_methods))
    if not native_groups and domain_spec.get("native_groups"):
        native_groups = list(domain_spec["native_groups"])
    if services_count == 0 and domain_spec.get("services_count"):
        services_count = int(domain_spec["services_count"])
    if actions_count == 0 and domain_spec.get("actions_count"):
        actions_count = int(domain_spec["actions_count"])

    return {
        "source_kind": source_kind,
        "total_records": len(records),
        "catalog_record_count": catalog_record_count or len(records),
        "cdr_record_count": cdr_record_count,
        "total_constants": len(constants),
        "total_routes": int(routes_summary.get("total", 0)),
        "services_count": services_count,
        "actions_count": actions_count,
        "native_method_count": native_method_count,
        "rt_op_count": len(rt_ops),
        "native_groups": native_groups[:24],
        "records": records,
        "constants": constants,
        "rt_operations": rt_ops,
        "native_methods": merged_native_methods,
    }


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--out", type=Path, default=HERE / "platform_contracts.json")
    ap.add_argument("--check", action="store_true")
    args = ap.parse_args()

    SCRATCH_ROOT.mkdir(parents=True, exist_ok=True)
    cpp_path = SCRATCH_ROOT / "extract_contracts.cpp"
    bin_path = SCRATCH_ROOT / "extract_contracts"
    cpp_path.write_text(CPP_EXTRACTOR, encoding="utf-8")

    # Compile with cgroup wrapper if not already inside wrosvendor.slice.
    cgroup_text = Path("/proc/self/cgroup").read_text(encoding="utf-8", errors="ignore")
    compile_cmd = [
        "g++", "-std=c++20", "-O2", f"-I{SCENE_DIR}", str(cpp_path), "-o", str(bin_path)
    ]
    run_bin_cmd = [str(bin_path)]
    if "wrosvendor.slice" not in cgroup_text and IN_CGROUP.is_file():
        compile_cmd = [sys.executable, str(IN_CGROUP), *compile_cmd]
        run_bin_cmd = [sys.executable, str(IN_CGROUP), *run_bin_cmd]

    try:
        subprocess.run(compile_cmd, check=True)
        res = subprocess.run(run_bin_cmd, text=True, capture_output=True)
        if res.returncode != 0:
            sys.stderr.write(f"Extractor failed rc={res.returncode}:\nSTDOUT:\n{res.stdout[-1000:]}\nSTDERR:\n{res.stderr}\n")
            res.check_returncode()
        extracted = json.loads(res.stdout)
    finally:
        for p in (cpp_path, bin_path):
            try:
                p.unlink()
            except FileNotFoundError:
                pass
        try:
            SCRATCH_ROOT.rmdir()
        except OSError:
            pass

    observations = json.loads((HERE / "observations.json").read_bytes())
    observations["unitree"] = UNITREE_BMS_SPEC
    industrial_dir = SDK_ROOT / "platform/ros2/industrial"
    industrial = json.loads((industrial_dir / "catalog.json").read_bytes())["releases"]
    industrial_routes = json.loads((industrial_dir / "routes.json").read_bytes())
    rem_routes = parse_remaining_routes()
    franka_rt_ops = parse_franka_rt_operations()

    platforms = {}
    for row in extracted:
        plat = row["platform"]
        ident = plat.replace("-", "_")
        type_names, route_meta = resolve_catalog_names(plat)
        if plat == "ros2":
            for item in industrial_routes.values():
                route_meta[item["sha256"]] = item

        wire_types = []
        if plat in REMAINING_TYPE_TABLES:
            for tid, hval, tname in REMAINING_TYPE_TABLES[plat]:
                wire_types.append({
                    "id": tid,
                    "id_hex": f"0x{tid:08x}",
                    "hash_id": hval,
                    "hash_hex": f"0x{hval:08x}",
                    "name": tname,
                })
        else:
            seen_t = set()
            for tid in [row["wire_sample"]["type_id"], *row["type_ids"]]:
                if tid in seen_t:
                    continue
                seen_t.add(tid)
                tname = type_names.get(tid, f"{ident}/Type_{tid:08x}")
                wire_types.append({
                    "id": tid,
                    "id_hex": f"0x{tid:08x}",
                    "hash_id": tid,
                    "hash_hex": f"0x{tid:08x}",
                    "name": tname,
                })

        if plat == "ros2":
            for name in sorted({e["type"] for e in industrial_routes.values()}):
                tid = fnv1a_32(name)
                wire_types.append({"id": tid, "id_hex": f"0x{tid:08x}", "hash_id": tid,
                                   "hash_hex": f"0x{tid:08x}", "name": name})
        sample_tid = row["wire_sample"]["type_id"]
        sample_tname = type_names.get(sample_tid)
        if not sample_tname and wire_types:
            sample_tname = wire_types[0]["name"]
        row["wire_sample"]["type_name"] = sample_tname or f"{ident}/PrimaryWire"

        routes = []
        rem_by_digest = rem_routes.get("by_digest", {})
        rem_eps = rem_routes.get("by_plat", {}).get(plat, [])
        for ridx, rsample in enumerate(row["route_samples"]):
            dig = rsample["digest_hex"]
            meta = route_meta.get(dig)
            rem = rem_by_digest.get(dig)
            ep_name = None
            ep_type = None
            route_extra = {}
            if meta:
                ep_name = meta["endpoint"]
                ep_type = meta["type"]
            elif rem:
                ep_name = rem["endpoint"]
                ep_type = sample_tname or rem["operation"]
                route_extra["route_key"] = rem["key"]
                route_extra["operation"] = rem["operation"]
            elif ridx < len(rem_eps):
                ep_name = rem_eps[ridx]["endpoint"]
                ep_type = sample_tname
            else:
                role_tag = "feedback" if rsample["role"] == 0 else ("motion" if rsample["motion"] else "command")
                ep_name = f"/{ident}/{role_tag}/{dig[:12]}"
                ep_type = sample_tname
            route_entry = {
                "index": ridx,
                "endpoint": ep_name,
                "type": ep_type or "",
                "role": rsample["role"],
                "role_name": "feedback" if rsample["role"] == 0 else ("motion" if rsample["motion"] else "command"),
                "motion": rsample["motion"],
                "version": rsample["version"],
                "request_type_id": rsample["request"],
                "response_type_id": rsample["response"],
                "method": rsample["method"],
                "digest_hex": dig,
                "digest_u64": rsample["digest_u64"],
            }
            route_entry.update(route_extra)
            routes.append(route_entry)

        obs = observations[plat]
        rec = Record(plat, obs)
        observation_entry = {
            "type": obs["type"],
            "format": obs["format"],
            "mode": rec.mode,
            "layout": obs["layout"],
            "fields": [
                {"type": f.type, "name": f.name, "repeat": f.repeat, "kind": f.kind, "width": f.width}
                for f in rec.fields
            ],
            "readings": [
                {
                    "name": r.name,
                    "field": r.field.name,
                    "field_type": r.field.type,
                    "number": r.number,
                    "step": r.step,
                    "base": r.base,
                    "indexed": r.indexed,
                    "example_index": r.example_index,
                    "sample": r.sample,
                }
                for r in rec.readings
            ],
            "read": obs["read"],
            "example_hex": rec.example().hex(),
            "example_be_hex": rec.example(big_cdr=True).hex() if rec.mode in (1, 3) else None,
            "description": obs.get("description", ""),
            "description_zh": obs.get("description_zh", ""),
            "raw_constants": obs.get("constants", {}),
        }

        host_imports = (
            ["version", "cdr.encode", "cdr.decode", "feedback.submit", "feedback.take", "command.submit", "command.result"]
            if plat == "agibot"
            else (
                ["version", "profile", "rt.compute", "rt.validate", "wire.encode", "wire.decode",
                 "feedback.submit", "feedback.take", "command.submit", "command.result"]
                if plat == "franka"
                else ["version", "profile", "wire.encode", "wire.decode",
                      "feedback.submit", "feedback.take", "command.submit", "command.result"]
            )
        )

        official_api = extract_official_api(
            plat, wire_types, observation_entry, row["routes_summary"],
            franka_rt_ops if plat == "franka" else [],
        )
        if plat == "ros2":
            for release in industrial.values():
                records = release["records"]
                for item in official_api["records"]:
                    if item["name"] in records and "source_sha256" in records[item["name"]]:
                        schema = records[item["name"]]
                        item["fields"] = len(schema["fields"])
                        item["min_bytes"] = _estimate_catalog_min_bytes(records, item["name"], 2)
                        item["hash"] = schema["source_sha256"]
        observation_entry.pop("raw_constants", None)

        platforms[plat] = {
            "platform": plat,
            "ident": ident,
            "extension_module": row["extension_module"],
            "has_profile": row["has_profile"],
            "has_rt": row["has_rt"],
            "encode_fn": row["encode_fn"],
            "decode_fn": row["decode_fn"],
            "host_imports": host_imports,
            "default_profile_id": row["expected_profile"],
            "default_version": row["expected_version"],
            "profiles": row["profiles"],
            "wire_sample": row["wire_sample"],
            "rt_sample": row["rt_sample"],
            "wire_types": wire_types,
            "routes_summary": row["routes_summary"],
            "routes": routes,
            "observation": observation_entry,
            "official_api": official_api,
            "domain_sdk": PLATFORM_DOMAIN_SPECS[plat]["domain_sdk"],
        }

    doc = {
        "schema": 1,
        "non_generic_count": len(platforms),
        "platforms": platforms,
    }
    encoded = json.dumps(doc, indent=2, ensure_ascii=False) + "\n"
    if args.check:
        current = args.out.read_text(encoding="utf-8") if args.out.is_file() else ""
        if current != encoded:
            sys.stderr.write(f"platform_contracts.json out of date at {args.out}\n")
            return 1
        return 0
    args.out.write_text(encoded, encoding="utf-8")
    print(f"Wrote {len(platforms)} non-generic platform contracts to {args.out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
