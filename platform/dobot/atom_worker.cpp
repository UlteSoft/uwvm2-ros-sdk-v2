// Build with the vendor SDK headers and libclient_rpc.a. The site broker owns the only IPC stream.
#include "rpc/algs_rpc_client.h"
#include "rpc/gcontrol_rpc_client.h"
#include <algorithm>
#include <array>
#include <cstdio>
#include <map>
#include <string>
#include <unistd.h>
using Json=nlohmann::json;
struct Controller {
    std::string address;
    unsigned udp_port;
    Atom::AlgsRpcClient algs;
    Atom::GcontrolRpcClient gcontrol;
    Json call(std::string const& method,Json const& input) {
        Json reply_fields=Json::object();
        if(method=="algs/GetFsmId") {
            int32_t fsm_id{};
            reply_fields["status"]=static_cast<int>(algs.GetFsmId(fsm_id));
            reply_fields["fsm_id"]=fsm_id;
            return reply_fields;
        }
        if(method=="algs/ReloadArmSkillsData") {
            reply_fields["status"]=static_cast<int>(algs.ReloadArmSkillsData());
            return reply_fields;
        }
        if(method=="algs/SendActionMapping") {
            auto keys=input.at("keys").get<std::vector<std::string>>();
            auto values=input.at("values").get<std::vector<std::string>>();
            if(keys.size()!=values.size())throw std::invalid_argument("mapping lengths");
            std::map<std::string,std::string> mapped;
            for(std::size_t i=0;i<keys.size();++i)if(!mapped.emplace(keys[i],values[i]).second)throw std::invalid_argument("duplicate mapping");
            reply_fields["status"]=static_cast<int>(algs.SendActionMapping(mapped));
            return reply_fields;
        }
        if(method=="algs/SetControlMode") {
            auto control_mode=input.at("control_mode").get<int32_t>();
            reply_fields["status"]=static_cast<int>(algs.SetControlMode(control_mode));
            return reply_fields;
        }
        if(method=="algs/SetFsmId") {
            auto fsm_id=input.at("fsm_id").get<int32_t>();
            reply_fields["status"]=static_cast<int>(algs.SetFsmId(fsm_id));
            return reply_fields;
        }
        if(method=="algs/SetPolicyControl") {
            auto mode=input.at("mode").get<bool>();
            reply_fields["status"]=static_cast<int>(algs.SetPolicyControl(mode));
            return reply_fields;
        }
        if(method=="algs/SetVel") {
            auto vx=input.at("vx").get<float>();
            auto vy=input.at("vy").get<float>();
            auto vyaw=input.at("vyaw").get<float>();
            auto duration=input.at("duration").get<float>();
            reply_fields["status"]=static_cast<int>(algs.SetVel(vx,vy,vyaw,duration));
            return reply_fields;
        }
        if(method=="algs/SwitchUpperLimbControl") {
            auto is_on=input.at("is_on").get<bool>();
            reply_fields["status"]=static_cast<int>(algs.SwitchUpperLimbControl(is_on));
            return reply_fields;
        }
        if(method=="algs/TriggerTrajectoryRecording") {
            auto is_on=input.at("is_on").get<bool>();
            std::string file_path{};
            reply_fields["status"]=static_cast<int>(algs.TriggerTrajectoryRecording(is_on,&file_path));
            reply_fields["file_path"]=file_path;
            return reply_fields;
        }
        if(method=="algs/executeAction") {
            auto file_path=input.at("file_path").get<std::string>();
            reply_fields["status"]=static_cast<int>(algs.executeAction(file_path));
            return reply_fields;
        }
        if(method=="gcontrol/AMRNavigateToTag") {
            auto target_id=input.at("target_id").get<uint32_t>();
            auto theta=input.at("theta").get<float>();
            bool result{};
            reply_fields["status"]=static_cast<int>(gcontrol.AMRNavigateToTag(target_id,theta,result));
            reply_fields["result"]=result;
            return reply_fields;
        }
        if(method=="gcontrol/AMRTaskFinished") {
            bool result{};
            reply_fields["status"]=static_cast<int>(gcontrol.AMRTaskFinished(result));
            reply_fields["result"]=result;
            return reply_fields;
        }
        if(method=="gcontrol/CloseUdpSender") {
            gcontrol.CloseUdpSender();
            return reply_fields;
        }
        if(method=="gcontrol/ContinueAudio") {
            bool result{};
            reply_fields["status"]=static_cast<int>(gcontrol.ContinueAudio(result));
            reply_fields["result"]=result;
            return reply_fields;
        }
        if(method=="gcontrol/GetDevState") {
            int32_t devstate{};
            reply_fields["status"]=static_cast<int>(gcontrol.GetDevState(devstate));
            reply_fields["devstate"]=devstate;
            return reply_fields;
        }
        if(method=="gcontrol/GetGpioDi") {
            std::vector<uint8_t> values{};
            reply_fields["status"]=static_cast<int>(gcontrol.GetGpioDi(values));
            reply_fields["values"]=values;
            return reply_fields;
        }
        if(method=="gcontrol/GetGpioDo") {
            std::vector<uint8_t> values{};
            reply_fields["status"]=static_cast<int>(gcontrol.GetGpioDo(values));
            reply_fields["values"]=values;
            return reply_fields;
        }
        if(method=="gcontrol/GetVolume") {
            int32_t volume{};
            reply_fields["status"]=static_cast<int>(gcontrol.GetVolume(volume));
            reply_fields["volume"]=volume;
            return reply_fields;
        }
        if(method=="gcontrol/InitUdpSender") {
            auto ip=input.at("ip").get<std::string>();
            auto port=input.at("port").get<uint16_t>();
            if((!ip.empty() && ip!=address) || port!=udp_port)throw std::invalid_argument("UDP destination differs from deployment");
            reply_fields["success"]=gcontrol.InitUdpSender(address,port);
            return reply_fields;
        }
        if(method=="gcontrol/PauseAudio") {
            bool result{};
            reply_fields["status"]=static_cast<int>(gcontrol.PauseAudio(result));
            reply_fields["result"]=result;
            return reply_fields;
        }
        if(method=="gcontrol/Pc1MicESR") {
            auto timeout=input.at("timeout").get<uint32_t>();
            std::string result{};
            reply_fields["status"]=static_cast<int>(gcontrol.Pc1MicESR(timeout,result));
            reply_fields["result"]=result;
            return reply_fields;
        }
        if(method=="gcontrol/Pc1MicIVW") {
            auto timeout=input.at("timeout").get<uint32_t>();
            std::string result{};
            reply_fields["status"]=static_cast<int>(gcontrol.Pc1MicIVW(timeout,result));
            reply_fields["result"]=result;
            return reply_fields;
        }
        if(method=="gcontrol/Pc1MicServer") {
            auto flag=input.at("flag").get<bool>();
            bool result{};
            reply_fields["status"]=static_cast<int>(gcontrol.Pc1MicServer(flag,result));
            reply_fields["result"]=result;
            return reply_fields;
        }
        if(method=="gcontrol/Pc1MicTTS") {
            auto wavPath=input.at("wavPath").get<std::string>();
            auto text=input.at("text").get<std::string>();
            bool result{};
            reply_fields["status"]=static_cast<int>(gcontrol.Pc1MicTTS(wavPath,text,result));
            reply_fields["result"]=result;
            return reply_fields;
        }
        if(method=="gcontrol/Pc2PlayASR") {
            auto language=input.at("language").get<std::string>();
            auto timeout=input.at("timeout").get<uint32_t>();
            std::string result{};
            reply_fields["status"]=static_cast<int>(gcontrol.Pc2PlayASR(language,timeout,result));
            reply_fields["result"]=result;
            return reply_fields;
        }
        if(method=="gcontrol/Pc2PlayDify") {
            auto text=input.at("text").get<std::string>();
            std::string result{};
            reply_fields["status"]=static_cast<int>(gcontrol.Pc2PlayDify(text,result));
            reply_fields["result"]=result;
            return reply_fields;
        }
        if(method=="gcontrol/Pc2PlayTTS") {
            auto text=input.at("text").get<std::string>();
            bool result{};
            reply_fields["status"]=static_cast<int>(gcontrol.Pc2PlayTTS(text,result));
            reply_fields["result"]=result;
            return reply_fields;
        }
        if(method=="gcontrol/Pc2SwitchASR") {
            auto flag=input.at("flag").get<bool>();
            bool result{};
            reply_fields["status"]=static_cast<int>(gcontrol.Pc2SwitchASR(flag,result));
            reply_fields["result"]=result;
            return reply_fields;
        }
        if(method=="gcontrol/Pc2SwitchTTS") {
            auto flag=input.at("flag").get<bool>();
            bool result{};
            reply_fields["status"]=static_cast<int>(gcontrol.Pc2SwitchTTS(flag,result));
            reply_fields["result"]=result;
            return reply_fields;
        }
        if(method=="gcontrol/PlayAudio") {
            bool result{};
            reply_fields["status"]=static_cast<int>(gcontrol.PlayAudio(result));
            reply_fields["result"]=result;
            return reply_fields;
        }
        if(method=="gcontrol/ReceiveUdpAck") {
            reply_fields["success"]=gcontrol.ReceiveUdpAck();
            return reply_fields;
        }
        if(method=="gcontrol/SendAudioData") {
            auto data=input.at("data").get<std::vector<uint8_t>>();
            reply_fields["success"]=gcontrol.SendAudioData(data.data(),data.size());
            return reply_fields;
        }
        if(method=="gcontrol/SendStartLoad") {
            reply_fields["success"]=gcontrol.SendStartLoad();
            return reply_fields;
        }
        if(method=="gcontrol/SendStopLoad") {
            reply_fields["success"]=gcontrol.SendStopLoad();
            return reply_fields;
        }
        if(method=="gcontrol/SetGpioDo") {
            auto index=input.at("index").get<uint32_t>();
            auto value=input.at("value").get<uint8_t>();
            bool result{};
            reply_fields["status"]=static_cast<int>(gcontrol.SetGpioDo(index,value,result));
            reply_fields["result"]=result;
            return reply_fields;
        }
        if(method=="gcontrol/SetVolume") {
            auto volume=input.at("volume").get<int32_t>();
            bool result{};
            reply_fields["status"]=static_cast<int>(gcontrol.SetVolume(volume,result));
            reply_fields["result"]=result;
            return reply_fields;
        }
        if(method=="gcontrol/StopAudio") {
            bool result{};
            reply_fields["status"]=static_cast<int>(gcontrol.StopAudio(result));
            reply_fields["result"]=result;
            return reply_fields;
        }
        throw std::invalid_argument("unknown controller method");
    }
};
static bool read_exact(FILE* f,void* p,size_t n){return !n || std::fread(p,1,n,f)==n;}
int main(int argc,char** argv) {
    if(argc!=5)return 2;
    FILE* replies=fdopen(dup(STDOUT_FILENO),"wb");
    if(!replies || dup2(STDERR_FILENO,STDOUT_FILENO)<0)return 2;
    Controller robot{argv[1],static_cast<unsigned>(std::stoul(argv[4])),Atom::AlgsRpcClient(argv[1],std::stoi(argv[2])),Atom::GcontrolRpcClient(argv[1],std::stoi(argv[3]))};
    while(true) {
        std::array<unsigned char,4> head{};
        if(!read_exact(stdin,head.data(),4))return feof(stdin)?0:2;
        std::uint32_t n=0;
        for(unsigned i=0;i<4;++i)n|=static_cast<std::uint32_t>(head[i])<<(8*i);
        if(n>1048576)return 2;
        std::string input(n,'\0');
        if(!read_exact(stdin,input.data(),n))return 2;
        Json reply;
        try{auto req=Json::parse(input);reply={{"ok",true},{"result",robot.call(req.at("method"),req.at("request"))}};}
        catch(std::exception const& e){reply={{"ok",false},{"error",e.what()}};}
        auto data=reply.dump();if(data.size()>1048576)return 2;
        for(unsigned i=0;i<4;++i)head[i]=static_cast<unsigned char>(data.size()>>(8*i));
        if(std::fwrite(head.data(),1,4,replies)!=4 || std::fwrite(data.data(),1,data.size(),replies)!=data.size() || std::fflush(replies))return 2;
    }
}
