/** Robot-side Fast DDS adapter for the pinned Booster SDK. The managed driver owns the site connection. */
#include <booster/robot/channel/channel_publisher.hpp>
#include <booster/robot/channel/channel_subscriber.hpp>
#include <booster/robot/rpc/rpc_client.hpp>
#ifdef BOOSTER_FIXTURE
#include <booster/robot/rpc/rpc_server.hpp>
#include <atomic>
#endif
#include <chrono>
#include <condition_variable>
#include <cstring>
#include <memory>
#include <mutex>
#include <string>
#include <thread>
#include <vector>
#define BOOSTER_INCLUDES
#include "vendor_topics.inc"
#undef BOOSTER_INCLUDES

namespace {
namespace robot = booster::robot;
using Payload = booster_eprosima::fastrtps::rtps::SerializedPayload_t;
constexpr auto representation = booster_eprosima::fastdds::dds::XCDR_DATA_REPRESENTATION;
constexpr std::size_t max_frame = 32u << 20;
using Clock = std::chrono::steady_clock;
auto now_ns() { return std::chrono::duration_cast<std::chrono::nanoseconds>(Clock::now().time_since_epoch()).count(); }

struct Channel {
    virtual ~Channel() = default;
    virtual int exchange(const unsigned char*, std::size_t, std::int64_t, const unsigned char**, std::size_t*) = 0;
};
template<class Message>
class Topic final : public Channel {
    std::mutex mutex;
    std::condition_variable ready;
    std::vector<unsigned char> latest, output;
    std::unique_ptr<robot::ChannelSubscriber<Message>> reader;
    std::unique_ptr<robot::ChannelPublisher<Message>> writer;
public:
    Topic(std::string const& name, bool publish) {
        if(publish) {
            writer=std::make_unique<robot::ChannelPublisher<Message>>(name);
            writer->InitChannel();
        } else {
            reader=std::make_unique<robot::ChannelSubscriber<Message>>(name,[this](const void* data) {
                try {
                    Message type;
                    auto* value=const_cast<void*>(data);
                    auto bytes=type.getSerializedSizeProvider(value,representation)();
                    if(!bytes || bytes>max_frame)return;
                    Payload wire(bytes);
                    if(!type.serialize(value,&wire,representation) || wire.length>bytes)return;
                    std::lock_guard<std::mutex> lock(mutex);
                    latest.assign(wire.data,wire.data+wire.length);
                    ready.notify_one();
                } catch(...) {}
            });
            reader->InitChannel();
        }
    }
    ~Topic() override {
        if(reader)reader->CloseChannel();
        if(writer)writer->CloseChannel();
    }
    int exchange(const unsigned char* input,std::size_t size,std::int64_t deadline,const unsigned char** data,std::size_t* bytes) override {
        if(now_ns()>=deadline)return 110;
        if(reader) {
            if(size)return 22;
            std::unique_lock<std::mutex> lock(mutex);
            while(latest.empty()){
                auto left=deadline-now_ns();
                if(left<=0)return 110;
                ready.wait_for(lock,std::chrono::nanoseconds(left));
            }
            output.swap(latest);latest.clear();
            *data=output.data();*bytes=output.size();return 0;
        }
        if(!size || size>max_frame)return 22;
        Message type,value;
        Payload wire(static_cast<std::uint32_t>(size));
        std::memcpy(wire.data,input,size);wire.length=static_cast<std::uint32_t>(size);
        if(!type.deserialize(&wire,&value))return 22;
        while(!writer->GetMatchedSubscriptionsCount()){
            if(now_ns()>=deadline)return 110;
            std::this_thread::sleep_for(std::chrono::milliseconds(2));
        }
        if(now_ns()>=deadline)return 110;
        return writer->Write(&value)?0:5;
    }
};
}
namespace {
const char* registered_rpc(const char* endpoint, std::int64_t method) {
    if (!endpoint) return nullptr;
#define BOOSTER_RPC(key, id, channel) if (method == id && std::strcmp(endpoint, key) == 0) return channel;
#include "vendor_topics.inc"
#undef BOOSTER_RPC
    return nullptr;
}
std::string rpc_topic(const char* endpoint, const char* scope, std::int64_t method) {
    auto channel = registered_rpc(endpoint, method);
    if (!channel || !scope) return {};
    std::string suffix(scope);
    if (suffix.size() > 63 || suffix.find_first_not_of("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789_") != std::string::npos)
        return {};
    // AudioManager uses a fixed domain-wide service. Its session metadata selects the client.
    if (std::strncmp(channel,"/booster/audio/",15)==0 && !suffix.empty()) return {};
    return "rt" + std::string(channel) + (suffix.empty() ? "" : "/" + suffix);
}
struct Rpc {
    robot::RpcClient client;
    std::int64_t method;
    std::string reply;
    Rpc(std::string const& topic, std::int64_t id) : method(id) { client.Init(topic); }
    ~Rpc() { client.Stop(); }
};
}
extern "C" void* booster_rpc_open(const char* endpoint, const char* scope, std::int64_t method,
                                    unsigned domain, const char* iface) noexcept {
    try {
        auto channel = rpc_topic(endpoint,scope,method);
        if (channel.empty() || domain > 232) return nullptr;
        robot::ChannelFactory::Instance()->Init(static_cast<int>(domain),iface ? iface : "");
        // AudioManager selects a per-method DDS channel and puts zero in its RequestHeader.
        auto sdk_method = std::strncmp(endpoint,"/booster/audio/",15)==0 ? 0 : method;
        return new Rpc(channel,sdk_method);
    } catch (...) { return nullptr; }
}
extern "C" int booster_rpc_send(void* ptr, const char* body, std::size_t size, std::int64_t deadline,
                                  std::int64_t* status, const char** data, std::size_t* bytes) noexcept {
    if (!ptr || !status || !bytes || !data || (!body && size) || size > max_frame) return 22;
    *data=nullptr; *bytes=0;
    auto& rpc = *static_cast<Rpc*>(ptr);
    auto remaining = [&] { return (deadline - now_ns()) / 1000000; };
    try {
        auto left=remaining();
        if (left<=0 || !rpc.client.WaitForService(left,true)) return 110;
        const robot::Request req(robot::RequestHeader(rpc.method),std::string(body ? body : "",size));
        left=remaining();
        if (left<=0) return 110;
        auto result=rpc.client.SendApiRequest(req,left);
        if (now_ns()>=deadline) return 110;
        rpc.reply=result.GetBody();
        if (rpc.reply.size()>max_frame) return 90;
        *status=result.GetHeader().GetStatus();
        *data=rpc.reply.data(); *bytes=rpc.reply.size(); return 0;
    } catch(std::bad_alloc const&) { return 12; } catch(...) { return 5; }
}
extern "C" void booster_rpc_close(void* handle) noexcept { delete static_cast<Rpc*>(handle); }
#ifdef BOOSTER_FIXTURE
namespace {
class FixtureRpc final : public robot::RpcServer {
    std::int64_t method, status;
    std::string request, response;
public:
    std::atomic_bool delivered{false};
    FixtureRpc(std::int64_t method_id, const char* in, std::int64_t code, const char* out)
        : method(method_id), status(code), request(in), response(out) {}
    robot::Response HandleRequest(const robot::Request& req) override {
        if (req.GetHeader().GetApiId()!=method || req.GetBody()!=request)
            return robot::Response(robot::ResponseHeader(-22),"unexpected native request");
        delivered.store(true);
        return robot::Response(robot::ResponseHeader(status),response);
    }
};
}
extern "C" void* booster_fixture_server(const char* channel, std::int64_t method, const char* in,
                                          std::int64_t code, const char* out, unsigned domain) noexcept {
    try {
        if (!channel || !in || !out || domain>232) return nullptr;
        robot::ChannelFactory::Instance()->Init(static_cast<int>(domain),"lo");
        auto srv=std::make_unique<FixtureRpc>(method,in,code,out);
        srv->Init(channel); return srv.release();
    } catch (...) { return nullptr; }
}
extern "C" int booster_fixture_received(void* ptr) { return static_cast<FixtureRpc*>(ptr)->delivered.load(); }
extern "C" void booster_fixture_stop(void* ptr) {
    auto srv=std::unique_ptr<FixtureRpc>(static_cast<FixtureRpc*>(ptr)); srv->Stop();
}
#endif
extern "C" void* booster_open(const char* endpoint,const char* robot_name,unsigned domain,const char* iface,int test_reverse) noexcept {
    try {
        if(!endpoint || !robot_name || domain>232)return nullptr;
#ifndef BOOSTER_FIXTURE
        if(test_reverse)return nullptr;
#endif
        std::string scope(robot_name);
        if(scope.size()>63 || scope.find_first_not_of("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789_")!=std::string::npos)return nullptr;
        bool audio_event=std::strncmp(endpoint,"/booster/audio/",15)==0;
        if (audio_event && !scope.empty()) return nullptr;
        std::string name=audio_event ? std::string(endpoint) : "rt"+(scope.empty()?std::string{}:"/"+scope)+endpoint;
        robot::ChannelFactory::Instance()->Init(static_cast<int>(domain),iface?iface:"");
#define BOOSTER_TOPIC(path,type,write) if(!std::strcmp(endpoint,path))return new Topic<type>(name,(write)!=static_cast<bool>(test_reverse));
#include "vendor_topics.inc"
#undef BOOSTER_TOPIC
    } catch(...) {}
    return nullptr;
}
extern "C" int booster_exchange(void* ptr,const unsigned char* input,std::size_t size,std::int64_t deadline,const unsigned char** data,std::size_t* bytes) noexcept {
    if(!ptr || !data || !bytes || (size&&!input))return 22;
    *data=nullptr;*bytes=0;
    try{return static_cast<Channel*>(ptr)->exchange(input,size,deadline,data,bytes);}
    catch(std::bad_alloc const&){return 12;}catch(...){return 5;}
}
extern "C" void booster_close(void* ptr) noexcept {delete static_cast<Channel*>(ptr);}
