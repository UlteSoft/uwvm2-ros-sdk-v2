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

SDK_ROOT = HERE.parents[1]
UWVM_ROS_ROOT = Path("/home/macromodel/Documents/src/uwvm2-ros")
SCENE_DIR = UWVM_ROS_ROOT / "src/uwvm2/imported/ros/scene"
DEPLOYER_REMAINING = Path("/home/macromodel/Documents/src/wros-deployer/src/remaining_routes.rs")
IN_CGROUP = UWVM_ROS_ROOT / "tools/ros_scene/in_existing_cgroup.py"
SCRATCH_ROOT = UWVM_ROS_ROOT / ".tmp/u2rosv2-wros-audit/scratch_extract"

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
    else add(s::agibot::remaining_endpoints);
    return es;
}

int main() {
    std::puts("[");
    for (std::size_t idx = 0; idx < pe::all_platforms.size(); ++idx) {
        std::string p(pe::all_platforms[idx]);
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
            for (auto pid_u : s::boston_dynamics::proto_ids) type_ids.push_back(pid_u);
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
        return {}
    text = DEPLOYER_REMAINING.read_text(encoding="utf-8")
    by_plat = {}
    pat = re.compile(
        r'RemainingRoute\s*\{\s*platform:\s*"([^"]+)",\s*endpoint:\s*"([^"]+)",\s*role:\s*(\d+),\s*'
        r'request_id:\s*([^,]+),\s*response_id:\s*([^,]+),\s*motion:\s*(true|false),\s*method:\s*(-?\d+)'
    )
    for m in pat.finditer(text):
        plat, ep, role, _, _, motion, method = m.groups()
        # Match digest computed by route digest in remaining_routes.rs: check exact formula below.
        by_plat.setdefault(plat, []).append({
            "endpoint": ep,
            "role": int(role),
            "motion": motion == "true",
            "method": int(method),
        })
    return by_plat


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
        rel_data = cat.get("releases", {}).get(default_rel, {})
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
    rem_routes = parse_remaining_routes()

    platforms = {}
    for row in extracted:
        plat = row["platform"]
        ident = plat.replace("-", "_")
        type_names, route_meta = resolve_catalog_names(plat)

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
                if len(wire_types) >= 24:
                    break

        sample_tid = row["wire_sample"]["type_id"]
        sample_tname = type_names.get(sample_tid)
        if not sample_tname and wire_types:
            sample_tname = wire_types[0]["name"]
        row["wire_sample"]["type_name"] = sample_tname or f"{ident}/PrimaryWire"

        routes = []
        rem_eps = rem_routes.get(plat, [])
        for ridx, rsample in enumerate(row["route_samples"]):
            dig = rsample["digest_hex"]
            meta = route_meta.get(dig)
            ep_name = None
            ep_type = None
            if meta:
                ep_name = meta["endpoint"]
                ep_type = meta["type"]
            elif ridx < len(rem_eps):
                ep_name = rem_eps[ridx]["endpoint"]
                ep_type = sample_tname
            else:
                role_tag = "feedback" if rsample["role"] == 0 else ("motion" if rsample["motion"] else "command")
                ep_name = f"/{ident}/{role_tag}/{dig[:12]}"
                ep_type = sample_tname
            routes.append({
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
            })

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
