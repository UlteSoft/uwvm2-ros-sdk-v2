#pragma once
#include "flexiv_rdk_config.hpp"
#include <array>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <map>
#include <stdexcept>
#include <vector>

namespace u2ros_flexiv {
struct RtCommand {
    int group{};
    std::vector<double> positions, velocities, accelerations, torques;
    bool gravity{}, soft_limits{};
    double friction{};
    std::array<double,7> pose{};
    std::array<double,6> wrench{}, velocity{}, acceleration{};
};
enum class RtMode { position=1, torque=2, cartesian=3 };
template<class Values> inline bool finite(Values const& values) {
    for(double x:values) if(!std::isfinite(x)) return false;
    return true;
}
inline void validate(RtMode mode,std::vector<RtCommand> const& rows) {
    if(rows.empty() || rows.size()>(FLEXIV_RDK_GROUPED ? 3u : 1u)) throw std::invalid_argument("invalid RDK group count");
    unsigned seen=0;
    for(auto const& r:rows) {
        if(FLEXIV_RDK_EXT_AXIS ? (r.group<3 || r.group>(mode==RtMode::cartesian ? 4 : 5)) : FLEXIV_RDK_GROUPED ? (r.group<2 || r.group>4 || (r.group==2 && rows.size()!=1)) : r.group!=0)
            throw std::invalid_argument("invalid target group");
        auto mask=1u<<r.group;
        if(seen&mask) throw std::invalid_argument("duplicate group");
        seen|=mask;
        if(mode==RtMode::position) {
            auto size=r.positions.size();
            if(!size || size>64 || r.velocities.size()!=size || r.accelerations.size()!=size || !finite(r.positions) || !finite(r.velocities) || !finite(r.accelerations))
                throw std::invalid_argument("invalid joint position command");
        } else if(mode==RtMode::torque) {
            if(r.torques.empty() || r.torques.size()>64 || !finite(r.torques) || !std::isfinite(r.friction) || r.friction<0 || r.friction>100)
                throw std::invalid_argument("invalid joint torque command");
        } else if(mode==RtMode::cartesian) {
            double norm=0;
            for(unsigned i=3;i<7;++i) norm+=r.pose[i]*r.pose[i];
            if(!finite(r.pose) || !finite(r.wrench) || !finite(r.velocity) || !finite(r.acceleration) || norm<0.999 || norm>1.001)
                throw std::invalid_argument("invalid Cartesian command");
        } else throw std::invalid_argument("unknown RDK command");
    }
}
/** The caller owns the WrosDeployer site session and the device watchdog. */
template<class Robot>
void dispatch(Robot& robot,RtMode mode,std::vector<RtCommand> const& rows,std::uint64_t deadline_ns) {
    validate(mode,rows);
    if(static_cast<std::uint64_t>(std::chrono::duration_cast<std::chrono::nanoseconds>(std::chrono::steady_clock::now().time_since_epoch()).count())>=deadline_ns)
        throw std::runtime_error("expired RDK command");
#if FLEXIV_RDK_GROUPED
    using namespace flexiv::rdk;
    if(mode==RtMode::position) {
        std::map<JointGroup,RtJointPositionCmd> commands;
        for(auto const& r:rows) commands.emplace(static_cast<JointGroup>(r.group),RtJointPositionCmd(r.positions,r.velocities,r.accelerations));
        robot.FLEXIV_RDK_POSITION(commands);
    } else if(mode==RtMode::torque) {
        std::map<JointGroup,RtJointTorqueCmd> commands;
        for(auto const& r:rows) commands.emplace(static_cast<JointGroup>(r.group),RtJointTorqueCmd(r.torques,r.gravity,r.soft_limits
#if FLEXIV_RDK_FRICTION
            ,r.friction
#endif
        ));
        robot.FLEXIV_RDK_TORQUE(commands);
    } else {
        std::map<JointGroup,RtCartesianCmd> commands;
        for(auto const& r:rows) commands.emplace(static_cast<JointGroup>(r.group),RtCartesianCmd(r.pose,r.wrench,r.velocity,r.acceleration));
        robot.FLEXIV_RDK_CARTESIAN(commands);
    }
#else
    auto const& r=rows.front();
    if(mode==RtMode::position) robot.FLEXIV_RDK_POSITION(r.positions,r.velocities,r.accelerations);
    else if(mode==RtMode::torque) robot.FLEXIV_RDK_TORQUE(r.torques,r.gravity,r.soft_limits
#if FLEXIV_RDK_FRICTION
        ,r.friction
#endif
    );
    else {
#if FLEXIV_RDK_LEGACY_VECTOR
        std::vector<double> pose(r.pose.begin(),r.pose.end()), wrench(r.wrench.begin(),r.wrench.end());
        robot.FLEXIV_RDK_CARTESIAN(pose,wrench);
#else
        robot.FLEXIV_RDK_CARTESIAN(r.pose,r.wrench
#if FLEXIV_RDK_VELOCITY
        ,r.velocity
#endif
#if FLEXIV_RDK_ACCELERATION
        ,r.acceleration
#endif
        );
#endif
    }
#endif
}
}
