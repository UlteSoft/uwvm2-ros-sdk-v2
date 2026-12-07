// WrosDeployer site attachment for the pinned Aurora SDK.
#include <fourier_aurora_sdk/aurora_client.hpp>
#include <pybind11/pybind11.h>
#include <chrono>
#include <condition_variable>
#include <memory>
#include <mutex>
#include <optional>
#include <stdexcept>
#include <tuple>
#include <utility>

namespace py = pybind11;
namespace sdk = fourier::aurora_sdk;
using namespace std::chrono;

template<class T> struct Mailbox {
    std::mutex lock;
    std::condition_variable ready;
    std::optional<T> latest;
};
using Buffers = std::tuple<Mailbox<sdk::AuroraState>, Mailbox<sdk::MotionState>,
    Mailbox<sdk::ControlGroupState>, Mailbox<sdk::MotorConfigurationState>,
    Mailbox<sdk::EstimatorData>, Mailbox<sdk::ErrorCodes>, Mailbox<sdk::LeaseResult>>;

class Events {
    std::shared_ptr<Buffers> buffers = std::make_shared<Buffers>();

    template<class T> auto receiver() {
        return [weak = std::weak_ptr<Buffers>{buffers}](T value) {
            if (auto live = weak.lock()) {
                auto& box = std::get<Mailbox<T>>(*live);
                {
                    std::lock_guard guard(box.lock);
                    box.latest.emplace(std::move(value));
                }
                box.ready.notify_one();
            }
        };
    }
public:
    // The commissioning process installs one feed while the singleton is stopped.
    explicit Events(sdk::AuroraClient& c) {
        c.onAuroraState(receiver<sdk::AuroraState>());
        c.onMotionState(receiver<sdk::MotionState>());
        c.onControlGroupState(receiver<sdk::ControlGroupState>());
        c.onMotorConfigurationState(receiver<sdk::MotorConfigurationState>());
        c.onEstimatorData(receiver<sdk::EstimatorData>());
        c.onErrorCodes(receiver<sdk::ErrorCodes>());
        c.onLeaseChanged(receiver<sdk::LeaseResult>());
    }
    template<class T> T take(double seconds) {
        if (!(seconds > 0 && seconds <= 86400)) throw std::invalid_argument("invalid callback timeout");
        auto& box = std::get<Mailbox<T>>(*buffers);
        std::unique_lock guard(box.lock);
        if (!box.ready.wait_for(guard, duration<double>(seconds), [&]{return box.latest.has_value();}))
            throw std::runtime_error("Fourier callback deadline expired");
        return std::move(*std::exchange(box.latest, std::nullopt));
    }
};

PYBIND11_MODULE(_u2ros_fourier_aurora, module) {
    py::class_<Events>(module, "Events")
        .def(py::init<sdk::AuroraClient&>())
        .def("get_aurora_state", &Events::take<sdk::AuroraState>, py::call_guard<py::gil_scoped_release>())
        .def("get_motion_state", &Events::take<sdk::MotionState>, py::call_guard<py::gil_scoped_release>())
        .def("get_control_group_state", &Events::take<sdk::ControlGroupState>, py::call_guard<py::gil_scoped_release>())
        .def("get_motor_configuration_state", &Events::take<sdk::MotorConfigurationState>, py::call_guard<py::gil_scoped_release>())
        .def("get_estimator_data", &Events::take<sdk::EstimatorData>, py::call_guard<py::gil_scoped_release>())
        .def("get_error_codes", &Events::take<sdk::ErrorCodes>, py::call_guard<py::gil_scoped_release>())
        .def("get_lease", &Events::take<sdk::LeaseResult>, py::call_guard<py::gil_scoped_release>());
    module.def("time_ns", [](sdk::MessageHeader const& h, bool sent) {
        return duration_cast<nanoseconds>((sent ? h.send_time : h.received_time).time_since_epoch()).count();
    });
    module.def("set_time_ns", [](sdk::MessageHeader& h, bool sent, std::int64_t value) {
        (sent ? h.send_time : h.received_time) = system_clock::time_point(duration_cast<system_clock::duration>(nanoseconds(value)));
    });
    module.def("cartesian_command_compat", [](sdk::AuroraClient const& client, std::string const& link) {
        sdk::CartesianStateEntry entry{};
        auto result=client.getCartesianCommand(link,entry);
        return py::make_tuple(result,entry);
    });
}
