/** Site-side ABI for the pinned KUKA RSI, EKI and mxAutomation Robot implementations. */
#include "kss_handlers.hpp"
#include <algorithm>
#include <cerrno>
#include <cmath>
#include <cstdint>
#include <cstring>
#include <string_view>

namespace ec = kuka::external::control;
using Robot = ec::kss::rsi::Robot;
using Handlers = u2ros::kuka::HandlerFactory;

struct Status { std::uint32_t code; char message[256]; };
struct Values {
    std::uint64_t counter;
    std::int64_t integral;
    double scalar;
    double values[255];
    std::uint32_t parameter, size;
    std::uint16_t index;
    std::uint8_t channel, gpio_kind, digital;
};

static void copy_status(const ec::Status& status, Status& out) {
    out.code = static_cast<std::uint32_t>(status.return_code);
    std::memcpy(out.message, status.message, sizeof(out.message));
    out.message[sizeof(out.message)-1] = 0;
}

static int gpio_value(const ec::BaseGPIOValue& gpio, Values& out) {
    const auto& config = gpio.GetGPIOConfig();
    if (!config) return ENODEV;
    out.gpio_kind = static_cast<std::uint8_t>(config->GetValueType());
    switch (config->GetValueType()) {
        case ec::GPIOValueType::BOOL: out.digital = *gpio.GetBoolValue(); break;
        case ec::GPIOValueType::DOUBLE: out.scalar = *gpio.GetDoubleValue(); break;
        case ec::GPIOValueType::LONG: out.integral = *gpio.GetLongValue(); break;
        default: return ENOTSUP;
    }
    return 0;
}

static int motion_state(Robot& robot, const Values& input, Values& output) {
    const auto& state = robot.GetLastMotionState();
    const std::vector<double>* values;
    switch (input.channel) {
        case 0: values = &state.GetMeasuredPositions(); break;
        case 1: values = &state.GetMeasuredTorques(); break;
        case 2: values = &state.GetMeasuredVelocities(); break;
        case 3: values = &state.GetMeasuredCartesianPositions(); break;
        case 4: {
            const auto& pins = state.GetGPIOValues();
            if (input.index >= pins.size() || !pins[input.index]) return ERANGE;
            return gpio_value(*pins[input.index], output);
        }
        default: return EINVAL;
    }
    if (input.index != 0 || values->size() > std::size(output.values)) return ERANGE;
    std::copy(values->begin(), values->end(), output.values);
    output.size = static_cast<std::uint32_t>(values->size());
    return 0;
}

static int control_signal(Robot& robot, const Values& input, Values& output, ec::Status& status) {
    auto& signal = robot.GetControlSignal();
    if (input.size > std::size(input.values)) return E2BIG;
    status = {ec::ReturnCode::OK};
    if (input.channel <= 3) {
        const auto expected = input.channel == 3 ? std::size_t{6} : robot.GetLastMotionState().GetMeasuredPositions().size();
        if (input.index != 0 || !input.size || input.size != expected) return ERANGE;
        const auto* end = input.values + input.size;
        if (!std::all_of(input.values, end, [](double v){ return std::isfinite(v); })) return EDOM;
        switch (input.channel) {
            case 0: signal.AddJointPositionValues(input.values, end); break;
            case 1: signal.AddTorqueValues(input.values, end); break;
            case 2: signal.AddVelocityValues(input.values, end); break;
            case 3: signal.AddCartesianPositionValues(input.values, end); break;
        }
        return 0;
    }
    if (input.size || input.channel > 7) return EINVAL;
    const auto& pins = signal.GetGPIOValues();
    if (input.index >= pins.size() || !pins[input.index] || !pins[input.index]->GetGPIOConfig()) return ERANGE;
    auto& gpio = *pins[input.index];
    bool ok = true;
    switch (input.channel) {
        case 4: break;
        case 5: ok = input.digital <= 1 && gpio.SetBoolValue(input.digital != 0); break;
        case 6: ok = std::isfinite(input.scalar) && gpio.SetDoubleValue(input.scalar); break;
        case 7: ok = gpio.SetLongValue(input.integral); break;
    }
    if (!ok) return ERANGE;
    return gpio_value(gpio, output);
}

extern "C" int u2ros_kuka_call(Robot* robot, Handlers* handlers, const char* method,
                                const Values* in, std::uint32_t budget_ms, Status* out, Values* data) noexcept {
    if (!robot || !method || !in || !out || !data || !budget_ms) return EINVAL;
    *out = {}; *data = {};
    try {
        const std::string_view op{method};
        ec::Status status;
        if (op == "HasMonitoringSubscription") { out->code = robot->HasMonitoringSubscription(); return 0; }
        if (op == "getIpoc" || op == "getDelay") {
            data->counter = op == "getIpoc" ? robot->getIpoc() : robot->getDelay(); return 0;
        }
        if (op == "GetLastMotionState") return motion_state(*robot, *in, *data);
        if (op == "GetControlSignal") {
            if (int error = control_signal(*robot, *in, *data, status)) return error;
        } else if (op == "Setup") status = robot->Setup();
        else if (op == "StartControlling" || op == "SwitchControlMode") {
            if (in->parameter > static_cast<unsigned>(ec::ControlMode::WRENCH_CONTROL)) return EINVAL;
            auto mode = static_cast<ec::ControlMode>(in->parameter);
            status = op == "StartControlling" ? robot->StartControlling(mode) : robot->SwitchControlMode(mode);
        } else if (op == "SetCycleTime") {
            if (in->parameter > static_cast<unsigned>(ec::kss::CycleTime::RSI_12MS)) return EINVAL;
            status = robot->SetCycleTime(static_cast<ec::kss::CycleTime>(in->parameter));
        } else if (op == "ReceiveMotionState") {
            status = robot->ReceiveMotionState(std::chrono::milliseconds(std::min(in->parameter, budget_ms)));
        } else if (op == "SendControlSignal") status = robot->SendControlSignal();
        else if (op == "ResetControlSignal") status = robot->ResetControlSignal();
        else if (op == "StopControlling") status = robot->StopControlling();
        else if (op == "StartMonitoring") status = robot->StartMonitoring();
        else if (op == "StopMonitoring") status = robot->StopMonitoring();
        else if (op == "CreateMonitoringSubscription") status = robot->CreateMonitoringSubscription(handlers ? handlers->monitoring() : std::function<void(ec::BaseMotionState&)>{});
        else if (op == "CancelMonitoringSubscription") status = robot->CancelMonitoringSubscription();
        else if (op == "CancelRsiProgram") status = robot->CancelRsiProgram();
        else if (op == "TurnOnDrives") status = robot->TurnOnDrives();
        else if (op == "TurnOffDrives") status = robot->TurnOffDrives();
        else if (op == "RegisterEventHandler") status = robot->RegisterEventHandler(handlers ? handlers->event() : nullptr);
        else if (op == "RegisterEventHandlerExtension") status = robot->RegisterEventHandlerExtension(handlers ? handlers->connection() : nullptr);
        else if (op == "RegisterStatusResponseHandler") status = robot->RegisterStatusResponseHandler(handlers ? handlers->status() : nullptr);
        else return ENOTSUP;
        copy_status(status, *out);
        return 0;
    } catch (...) { return EIO; }
}

// Retain the status-only commissioning ABI for existing native callers.
extern "C" int u2ros_kuka_invoke(Robot* robot, const char* method, std::uint32_t parameter,
                                 std::uint32_t budget_ms, Status* out) noexcept {
    Values in{}, data{};
    in.parameter = parameter;
    return u2ros_kuka_call(robot, nullptr, method, &in, budget_ms, out, &data);
}
