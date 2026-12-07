#pragma once
#include "kuka/external-control-sdk/kss/rsi/robot_interface.h"

// The commissioned site retains the factory and callback state for the lifetime of the Robot.
// The vendor takes ownership of each returned handler. A Wasm guest never supplies a pointer.
namespace u2ros::kuka {
namespace sdk = ::kuka::external::control;
struct HandlerFactory {
    virtual ~HandlerFactory() = default;
    virtual std::function<void(sdk::BaseMotionState&)> monitoring() = 0;
    virtual std::unique_ptr<sdk::EventHandler> event() = 0;
    virtual std::unique_ptr<sdk::kss::IEventHandlerExtension> connection() = 0;
    virtual std::unique_ptr<sdk::kss::IStatusUpdateHandler> status() = 0;
};
}
