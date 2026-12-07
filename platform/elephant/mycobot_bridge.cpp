// Build on the robot against the reviewed Elephant Robotics myCobotCpp library.
#if __has_include(<mycobot/MyCobot.hpp>)
#include <mycobot/MyCobot.hpp>
#else
#include <MyCobot.hpp>
#endif
#include <algorithm>
#include <cmath>
#include <cstdint>
using namespace mycobot;

extern "C" int uw_elephant_GetAngles(double* output) noexcept
{
    if (!output) return 22;
    try {
        auto robot = MyCobot::I();
        auto result = robot.GetAngles();
        std::copy(result.begin(), result.end(), output);
        return 0;
    } catch (...) { return 5; }
}


extern "C" int uw_elephant_GetBasicIn(std::int32_t pin_number, std::int32_t* output) noexcept
{
    if (!output) return 22;
    try {
        auto robot = MyCobot::I();
        *output = robot.GetBasicIn(static_cast<int>(pin_number));
        return 0;
    } catch (...) { return 5; }
}


extern "C" int uw_elephant_GetCoords(double* output) noexcept
{
    if (!output) return 22;
    try {
        auto robot = MyCobot::I();
        auto result = robot.GetCoords();
        std::copy(result.begin(), result.end(), output);
        return 0;
    } catch (...) { return 5; }
}


extern "C" int uw_elephant_GetDigitalIn(std::int32_t pin_number, std::int32_t* output) noexcept
{
    if (!output) return 22;
    try {
        auto robot = MyCobot::I();
        *output = robot.GetDigitalIn(static_cast<int>(pin_number));
        return 0;
    } catch (...) { return 5; }
}


extern "C" int uw_elephant_GetJointMax(std::int32_t joint, double* output) noexcept
{
    if (joint < 1 || joint > 6 || !output) return 22;
    try {
        auto robot = MyCobot::I();
        *output = robot.GetJointMax(static_cast<Joint>(joint));
        return 0;
    } catch (...) { return 5; }
}


extern "C" int uw_elephant_GetJointMin(std::int32_t joint, double* output) noexcept
{
    if (joint < 1 || joint > 6 || !output) return 22;
    try {
        auto robot = MyCobot::I();
        *output = robot.GetJointMin(static_cast<Joint>(joint));
        return 0;
    } catch (...) { return 5; }
}


extern "C" int uw_elephant_GetSpeed(std::int32_t* output) noexcept
{
    if (!output) return 22;
    try {
        auto robot = MyCobot::I();
        *output = robot.GetSpeed();
        return 0;
    } catch (...) { return 5; }
}


extern "C" int uw_elephant_I(std::uint8_t* output) noexcept
{
    if (!output) return 22;
    try {
        auto robot = MyCobot::I();
        *output = 1;
        return 0;
    } catch (...) { return 5; }
}


extern "C" int uw_elephant_IsControllerConnected(std::uint8_t* output) noexcept
{
    if (!output) return 22;
    try {
        auto robot = MyCobot::I();
        *output = robot.IsControllerConnected();
        return 0;
    } catch (...) { return 5; }
}


extern "C" int uw_elephant_IsFreeMoveMode(std::uint8_t* output) noexcept
{
    if (!output) return 22;
    try {
        auto robot = MyCobot::I();
        *output = robot.IsFreeMoveMode();
        return 0;
    } catch (...) { return 5; }
}


extern "C" int uw_elephant_IsInPosition(double const* coords, std::uint8_t is_linear, std::uint8_t* output) noexcept
{
    if (!coords || !std::all_of(coords, coords + 6, [](double v){ return std::isfinite(v); }) || is_linear > 1 || !output) return 22;
    try {
        Coords local_coords{}; std::copy_n(coords, 6, local_coords.begin());
        auto robot = MyCobot::I();
        *output = robot.IsInPosition(local_coords, static_cast<bool>(is_linear));
        return 0;
    } catch (...) { return 5; }
}


extern "C" int uw_elephant_IsMoving(std::uint8_t* output) noexcept
{
    if (!output) return 22;
    try {
        auto robot = MyCobot::I();
        *output = robot.IsMoving();
        return 0;
    } catch (...) { return 5; }
}


extern "C" int uw_elephant_JogAngle(std::int32_t joint, std::int32_t direction, std::int32_t speed) noexcept
{
    if (joint < 1 || joint > 6) return 22;
    try {
        auto robot = MyCobot::I();
        robot.JogAngle(static_cast<Joint>(joint), static_cast<int>(direction), static_cast<int>(speed));
        return 0;
    } catch (...) { return 5; }
}


extern "C" int uw_elephant_JogAngleAbsolute(std::int32_t joint, double value, std::int32_t speed) noexcept
{
    if (joint < 1 || joint > 6 || !std::isfinite(value)) return 22;
    try {
        auto robot = MyCobot::I();
        robot.JogAngleAbsolute(static_cast<Joint>(joint), static_cast<double>(value), static_cast<int>(speed));
        return 0;
    } catch (...) { return 5; }
}


extern "C" int uw_elephant_JogAngleIncrement(std::int32_t joint, double increment, std::int32_t speed) noexcept
{
    if (joint < 1 || joint > 6 || !std::isfinite(increment)) return 22;
    try {
        auto robot = MyCobot::I();
        robot.JogAngleIncrement(static_cast<Joint>(joint), static_cast<double>(increment), static_cast<int>(speed));
        return 0;
    } catch (...) { return 5; }
}


extern "C" int uw_elephant_JogCoord(std::int32_t axis, std::int32_t direction, std::int32_t speed) noexcept
{
    if (axis < 1 || axis > 6) return 22;
    try {
        auto robot = MyCobot::I();
        robot.JogCoord(static_cast<Axis>(axis), static_cast<int>(direction), static_cast<int>(speed));
        return 0;
    } catch (...) { return 5; }
}


extern "C" int uw_elephant_JogCoordAbsolute(std::int32_t axis, double value, std::int32_t speed) noexcept
{
    if (axis < 1 || axis > 6 || !std::isfinite(value)) return 22;
    try {
        auto robot = MyCobot::I();
        robot.JogCoordAbsolute(static_cast<Axis>(axis), static_cast<double>(value), static_cast<int>(speed));
        return 0;
    } catch (...) { return 5; }
}


extern "C" int uw_elephant_JogCoordIncrement(std::int32_t axis, double increment, std::int32_t speed) noexcept
{
    if (axis < 1 || axis > 6 || !std::isfinite(increment)) return 22;
    try {
        auto robot = MyCobot::I();
        robot.JogCoordIncrement(static_cast<Axis>(axis), static_cast<double>(increment), static_cast<int>(speed));
        return 0;
    } catch (...) { return 5; }
}


extern "C" int uw_elephant_PowerOff() noexcept
{
    try {
        auto robot = MyCobot::I();
        robot.PowerOff();
        return 0;
    } catch (...) { return 5; }
}


extern "C" int uw_elephant_PowerOn() noexcept
{
    try {
        auto robot = MyCobot::I();
        robot.PowerOn();
        return 0;
    } catch (...) { return 5; }
}


extern "C" int uw_elephant_SetBasicOut(std::int32_t pin_number, std::int32_t pin_signal) noexcept
{
    try {
        auto robot = MyCobot::I();
        robot.SetBasicOut(static_cast<int>(pin_number), static_cast<int>(pin_signal));
        return 0;
    } catch (...) { return 5; }
}


extern "C" int uw_elephant_SetDigitalOut(std::int32_t pin_number, std::int32_t pin_signal) noexcept
{
    try {
        auto robot = MyCobot::I();
        robot.SetDigitalOut(static_cast<int>(pin_number), static_cast<int>(pin_signal));
        return 0;
    } catch (...) { return 5; }
}


extern "C" int uw_elephant_SetElectricGriper(std::int32_t open) noexcept
{
    try {
        auto robot = MyCobot::I();
        robot.SetElectricGriper(static_cast<int>(open));
        return 0;
    } catch (...) { return 5; }
}


extern "C" int uw_elephant_SetFreeMoveMode(std::uint8_t free_move) noexcept
{
    if (free_move > 1) return 22;
    try {
        auto robot = MyCobot::I();
        robot.SetFreeMoveMode(static_cast<bool>(free_move));
        return 0;
    } catch (...) { return 5; }
}


extern "C" int uw_elephant_SetGriper(std::int32_t open) noexcept
{
    try {
        auto robot = MyCobot::I();
        robot.SetGriper(static_cast<int>(open));
        return 0;
    } catch (...) { return 5; }
}


extern "C" int uw_elephant_SetSpeed(std::int32_t percentage) noexcept
{
    try {
        auto robot = MyCobot::I();
        robot.SetSpeed(static_cast<int>(percentage));
        return 0;
    } catch (...) { return 5; }
}


extern "C" int uw_elephant_SleepSecond(std::uint32_t time) noexcept
{
    try {
        auto robot = MyCobot::I();
        robot.SleepSecond(static_cast<unsigned>(time));
        return 0;
    } catch (...) { return 5; }
}


extern "C" int uw_elephant_StopRobot() noexcept
{
    try {
        auto robot = MyCobot::I();
        robot.StopRobot();
        return 0;
    } catch (...) { return 5; }
}


extern "C" int uw_elephant_WriteAngle(std::int32_t joint, double value, std::int32_t speed) noexcept
{
    if (joint < 1 || joint > 6 || !std::isfinite(value)) return 22;
    try {
        auto robot = MyCobot::I();
        robot.WriteAngle(static_cast<Joint>(joint), static_cast<double>(value), static_cast<int>(speed));
        return 0;
    } catch (...) { return 5; }
}


extern "C" int uw_elephant_WriteAngles(double const* angles, std::int32_t speed) noexcept
{
    if (!angles || !std::all_of(angles, angles + 6, [](double v){ return std::isfinite(v); })) return 22;
    try {
        Angles local_angles{}; std::copy_n(angles, 6, local_angles.begin());
        auto robot = MyCobot::I();
        robot.WriteAngles(local_angles, static_cast<int>(speed));
        return 0;
    } catch (...) { return 5; }
}


extern "C" int uw_elephant_WriteCoord(std::int32_t axis, double value, std::int32_t speed) noexcept
{
    if (axis < 1 || axis > 6 || !std::isfinite(value)) return 22;
    try {
        auto robot = MyCobot::I();
        robot.WriteCoord(static_cast<Axis>(axis), static_cast<double>(value), static_cast<int>(speed));
        return 0;
    } catch (...) { return 5; }
}


extern "C" int uw_elephant_WriteCoords(double const* coords, std::int32_t speed) noexcept
{
    if (!coords || !std::all_of(coords, coords + 6, [](double v){ return std::isfinite(v); })) return 22;
    try {
        Coords local_coords{}; std::copy_n(coords, 6, local_coords.begin());
        auto robot = MyCobot::I();
        robot.WriteCoords(local_coords, static_cast<int>(speed));
        return 0;
    } catch (...) { return 5; }
}

