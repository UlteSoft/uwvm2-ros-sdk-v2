// Derived from the exact vendor header. Build only in the WrosDeployer site.
#include <pybind11/pybind11.h>
#include <pybind11/stl.h>
#include "fsav3.h"
namespace py=pybind11;
using namespace pybind11::literals;
using Motor=AC3::FSA;
static py::dict dump(Motor::pvctte_t const& v) { py::dict d;
    d["pos"]=v.pos;
    d["vel"]=v.vel;
    d["cur"]=v.cur;
    d["tor"]=v.tor;
    d["tor_e"]=v.tor_e;
    return d; }
static py::dict dump(Motor::temp_vbus_t const& v) { py::dict d;
    d["mos"]=v.mos;
    d["coil"]=v.coil;
    d["vbus"]=v.vbus;
    return d; }
static py::dict dump(Motor::pid_param_t const& v) { py::dict d;
    d["pos_kp"]=v.pos_kp;
    d["vel_kp"]=v.vel_kp;
    d["vel_ki"]=v.vel_ki;
    return d; }
static py::dict dump(Motor::pd_param_t const& v) { py::dict d;
    d["pd_kp"]=v.pd_kp;
    d["pd_kd"]=v.pd_kd;
    return d; }
static py::dict dump(Motor::err_code_t const& v) { py::dict d;
    d["arr"]=v.arr;
    return d; }
static py::dict dump(Motor::parsed_err_code_item_t const& v) { py::dict d;
    d["err_level"]=v.err_level;
    d["err_u32_index"]=v.err_u32_index;
    d["err_bit_index"]=v.err_bit_index;
    d["parsed_code"]=v.parsed_code;
    d["str_for_log"]=(v.str_for_log ? v.str_for_log : "");
    return d; }
static py::dict dump(Motor::parsed_err_code_t const& v) { py::dict d;
    py::list items; for(auto const& item:v.vec)items.append(dump(item));
    d["vec"]=items;
    return d; }
static py::dict dump(Motor::comm_timeout_protect_config_t const& v) { py::dict d;
    d["config_timeout_ms"]=v.config_timeout_ms;
    d["set_timeout_ms"]=v.set_timeout_ms;
    d["config_protect_pos_kp"]=v.config_protect_pos_kp;
    d["config_protect_vel_kp"]=v.config_protect_vel_kp;
    d["config_protect_vel_ki"]=v.config_protect_vel_ki;
    d["set_protect_pid"]=dump(v.set_protect_pid);
    d["get_timeout_ms"]=v.get_timeout_ms;
    d["get_protect_pid"]=dump(v.get_protect_pid);
    return d; }
static py::dict dump(Motor::subs_config_t const& v) { py::dict d;
    d["enable"]=v.enable;
    d["freq"]=v.freq;
    d["keepalive_time_ms"]=v.keepalive_time_ms;
    d["pos"]=v.pos;
    d["vel"]=v.vel;
    d["cur"]=v.cur;
    d["tor"]=v.tor;
    d["tor_em"]=v.tor_em;
    d["error"]=v.error;
    d["error_ext2"]=v.error_ext2;
    d["error_ext3"]=v.error_ext3;
    d["error_ext4"]=v.error_ext4;
    d["error_ext5"]=v.error_ext5;
    d["error_ext6"]=v.error_ext6;
    d["error_ext7"]=v.error_ext7;
    d["error_ext8"]=v.error_ext8;
    d["temp_mos"]=v.temp_mos;
    d["temp_coil"]=v.temp_coil;
    d["vbus"]=v.vbus;
    return d; }
static py::dict dump(Motor::subs_data_t const& v) { py::dict d;
    d["cnt"]=v.cnt;
    d["pvct"]=dump(v.pvct);
    d["temp_vbus"]=dump(v.temp_vbus);
    d["error"]=v.error;
    d["latency_from_recv_ns"]=v.latency_from_recv_ns;
    return d; }
static py::dict dump(Motor::type_subversion_t const& v) { py::dict d;
    d["type"]=py::bytes(v.type.data(),v.type.size());
    d["sub_version"]=py::bytes(v.sub_version.data(),v.sub_version.size());
    return d; }
static py::dict dump(Motor::comm_req_get_t const& v) { py::dict d;
    d["name"]=v.name;
    d["type"]=v.type;
    d["mcu_fw_version"]=v.mcu_fw_version;
    d["mac_address"]=v.mac_address;
    d["uid"]=v.uid;
    d["sn"]=v.sn;
    d["PCBA_sn"]=v.PCBA_sn;
    d["gearbox_sn"]=v.gearbox_sn;
    d["static_IP"]=v.static_IP;
    d["gateway"]=v.gateway;
    d["subnet_mask"]=v.subnet_mask;
    d["dns_1"]=v.dns_1;
    d["dns_2"]=v.dns_2;
    d["DHCP_enable"]=v.DHCP_enable;
    return d; }
static py::dict dump(Motor::comm_resp_get_t const& v) { py::dict d;
    d["name_valid"]=v.name_valid;
    d["name"]=v.name;
    d["type_valid"]=v.type_valid;
    d["type"]=v.type;
    d["mcu_fw_version_valid"]=v.mcu_fw_version_valid;
    d["mcu_fw_version"]=v.mcu_fw_version;
    d["mac_address_valid"]=v.mac_address_valid;
    d["mac_address"]=v.mac_address;
    d["uid_valid"]=v.uid_valid;
    d["uid"]=v.uid;
    d["sn_valid"]=v.sn_valid;
    d["sn"]=v.sn;
    d["PCBA_sn_valid"]=v.PCBA_sn_valid;
    d["PCBA_sn"]=v.PCBA_sn;
    d["gearbox_sn_valid"]=v.gearbox_sn_valid;
    d["gearbox_sn"]=v.gearbox_sn;
    d["static_IP_valid"]=v.static_IP_valid;
    d["static_IP"]=v.static_IP;
    d["gateway_valid"]=v.gateway_valid;
    d["gateway"]=v.gateway;
    d["subnet_mask_valid"]=v.subnet_mask_valid;
    d["subnet_mask"]=v.subnet_mask;
    d["dns_1_valid"]=v.dns_1_valid;
    d["dns_1"]=v.dns_1;
    d["dns_2_valid"]=v.dns_2_valid;
    d["dns_2"]=v.dns_2;
    d["DHCP_enable_valid"]=v.DHCP_enable_valid;
    d["DHCP_enable"]=v.DHCP_enable;
    return d; }
static Motor::pvctte_t load_pvctte_t(py::dict const& d) { Motor::pvctte_t v{}; for(auto pair:d){auto k=py::cast<std::string>(pair.first);
    if(k=="pos"){v.pos=py::cast<double>(pair.second);continue;}
    if(k=="vel"){v.vel=py::cast<double>(pair.second);continue;}
    if(k=="cur"){v.cur=py::cast<double>(pair.second);continue;}
    if(k=="tor"){v.tor=py::cast<double>(pair.second);continue;}
    if(k=="tor_e"){v.tor_e=py::cast<double>(pair.second);continue;}
    throw py::value_error("unknown actuator field "+k); } return v; }
static Motor::temp_vbus_t load_temp_vbus_t(py::dict const& d) { Motor::temp_vbus_t v{}; for(auto pair:d){auto k=py::cast<std::string>(pair.first);
    if(k=="mos"){v.mos=py::cast<double>(pair.second);continue;}
    if(k=="coil"){v.coil=py::cast<double>(pair.second);continue;}
    if(k=="vbus"){v.vbus=py::cast<double>(pair.second);continue;}
    throw py::value_error("unknown actuator field "+k); } return v; }
static Motor::pid_param_t load_pid_param_t(py::dict const& d) { Motor::pid_param_t v{}; for(auto pair:d){auto k=py::cast<std::string>(pair.first);
    if(k=="pos_kp"){v.pos_kp=py::cast<double>(pair.second);continue;}
    if(k=="vel_kp"){v.vel_kp=py::cast<double>(pair.second);continue;}
    if(k=="vel_ki"){v.vel_ki=py::cast<double>(pair.second);continue;}
    throw py::value_error("unknown actuator field "+k); } return v; }
static Motor::err_code_t load_err_code_t(py::dict const& d) { Motor::err_code_t v{}; for(auto pair:d){auto k=py::cast<std::string>(pair.first);
    if(k=="arr"){v.arr=py::cast<std::array< uint32_t, 8 >>(pair.second);continue;}
    throw py::value_error("unknown actuator field "+k); } return v; }
static Motor::comm_timeout_protect_config_t load_comm_timeout_protect_config_t(py::dict const& d) { Motor::comm_timeout_protect_config_t v{}; for(auto pair:d){auto k=py::cast<std::string>(pair.first);
    if(k=="config_timeout_ms"){v.config_timeout_ms=py::cast<bool>(pair.second);continue;}
    if(k=="set_timeout_ms"){v.set_timeout_ms=py::cast<uint32_t>(pair.second);continue;}
    if(k=="config_protect_pos_kp"){v.config_protect_pos_kp=py::cast<bool>(pair.second);continue;}
    if(k=="config_protect_vel_kp"){v.config_protect_vel_kp=py::cast<bool>(pair.second);continue;}
    if(k=="config_protect_vel_ki"){v.config_protect_vel_ki=py::cast<bool>(pair.second);continue;}
    if(k=="set_protect_pid"){v.set_protect_pid=load_pid_param_t(py::cast<py::dict>(pair.second));continue;}
    if(k=="get_timeout_ms"){v.get_timeout_ms=py::cast<uint32_t>(pair.second);continue;}
    if(k=="get_protect_pid"){v.get_protect_pid=load_pid_param_t(py::cast<py::dict>(pair.second));continue;}
    throw py::value_error("unknown actuator field "+k); } return v; }
static Motor::subs_config_t load_subs_config_t(py::dict const& d) { Motor::subs_config_t v{}; for(auto pair:d){auto k=py::cast<std::string>(pair.first);
    if(k=="enable"){v.enable=py::cast<uint32_t>(pair.second);continue;}
    if(k=="freq"){v.freq=py::cast<uint16_t>(pair.second);continue;}
    if(k=="keepalive_time_ms"){v.keepalive_time_ms=py::cast<uint32_t>(pair.second);continue;}
    if(k=="pos"){v.pos=py::cast<uint32_t>(pair.second);continue;}
    if(k=="vel"){v.vel=py::cast<uint32_t>(pair.second);continue;}
    if(k=="cur"){v.cur=py::cast<uint32_t>(pair.second);continue;}
    if(k=="tor"){v.tor=py::cast<uint32_t>(pair.second);continue;}
    if(k=="tor_em"){v.tor_em=py::cast<uint32_t>(pair.second);continue;}
    if(k=="error"){v.error=py::cast<uint32_t>(pair.second);continue;}
    if(k=="error_ext2"){v.error_ext2=py::cast<uint32_t>(pair.second);continue;}
    if(k=="error_ext3"){v.error_ext3=py::cast<uint32_t>(pair.second);continue;}
    if(k=="error_ext4"){v.error_ext4=py::cast<uint32_t>(pair.second);continue;}
    if(k=="error_ext5"){v.error_ext5=py::cast<uint32_t>(pair.second);continue;}
    if(k=="error_ext6"){v.error_ext6=py::cast<uint32_t>(pair.second);continue;}
    if(k=="error_ext7"){v.error_ext7=py::cast<uint32_t>(pair.second);continue;}
    if(k=="error_ext8"){v.error_ext8=py::cast<uint32_t>(pair.second);continue;}
    if(k=="temp_mos"){v.temp_mos=py::cast<uint32_t>(pair.second);continue;}
    if(k=="temp_coil"){v.temp_coil=py::cast<uint32_t>(pair.second);continue;}
    if(k=="vbus"){v.vbus=py::cast<uint32_t>(pair.second);continue;}
    throw py::value_error("unknown actuator field "+k); } return v; }
static Motor::comm_req_get_t load_comm_req_get_t(py::dict const& d) { Motor::comm_req_get_t v{}; for(auto pair:d){auto k=py::cast<std::string>(pair.first);
    if(k=="name"){v.name=py::cast<bool>(pair.second);continue;}
    if(k=="type"){v.type=py::cast<bool>(pair.second);continue;}
    if(k=="mcu_fw_version"){v.mcu_fw_version=py::cast<bool>(pair.second);continue;}
    if(k=="mac_address"){v.mac_address=py::cast<bool>(pair.second);continue;}
    if(k=="uid"){v.uid=py::cast<bool>(pair.second);continue;}
    if(k=="sn"){v.sn=py::cast<bool>(pair.second);continue;}
    if(k=="PCBA_sn"){v.PCBA_sn=py::cast<bool>(pair.second);continue;}
    if(k=="gearbox_sn"){v.gearbox_sn=py::cast<bool>(pair.second);continue;}
    if(k=="static_IP"){v.static_IP=py::cast<bool>(pair.second);continue;}
    if(k=="gateway"){v.gateway=py::cast<bool>(pair.second);continue;}
    if(k=="subnet_mask"){v.subnet_mask=py::cast<bool>(pair.second);continue;}
    if(k=="dns_1"){v.dns_1=py::cast<bool>(pair.second);continue;}
    if(k=="dns_2"){v.dns_2=py::cast<bool>(pair.second);continue;}
    if(k=="DHCP_enable"){v.DHCP_enable=py::cast<bool>(pair.second);continue;}
    throw py::value_error("unknown actuator field "+k); } return v; }
struct SiteMotor {std::string ip,path; Motor motor;};
PYBIND11_MODULE(_u2ros_fourier_fsav3,m){
    auto cls=py::class_<SiteMotor>(m,"FSA",py::module_local()).def(py::init<>());
    cls.def("Reboot",[](SiteMotor& site,double timeout_ms,int max_retry){auto rc=site.motor.Reboot(timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("timeout_ms")=AC3::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC3::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("OpenRelay",[](SiteMotor& site,double timeout_ms,int max_retry){auto rc=site.motor.OpenRelay(timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("timeout_ms")=AC3::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC3::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("CloseRelay",[](SiteMotor& site,double timeout_ms,int max_retry){auto rc=site.motor.CloseRelay(timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("timeout_ms")=AC3::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC3::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("EnableControl",[](SiteMotor& site,int ctrl_mode,double timeout_ms,int max_retry){auto rc=site.motor.EnableControl(static_cast<Motor::ctrl_mode_e>(ctrl_mode),timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("ctrl_mode"),py::arg("timeout_ms")=AC3::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC3::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("DisableControl",[](SiteMotor& site,double timeout_ms,int max_retry){auto rc=site.motor.DisableControl(timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("timeout_ms")=AC3::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC3::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("SetPositionNoAck",[](SiteMotor& site,double p_rad,double v_ff_radps,double t_ff_Nm){auto rc=site.motor.SetPositionNoAck(p_rad,v_ff_radps,t_ff_Nm);py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("p_rad"),py::arg("v_ff_radps")=0,py::arg("t_ff_Nm")=0);
    cls.def("SetPosition",[](SiteMotor& site,double p_rad,double v_ff_radps,double t_ff_Nm,double timeout_ms,int max_retry){auto rc=site.motor.SetPosition(p_rad,v_ff_radps,t_ff_Nm,timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("p_rad"),py::arg("v_ff_radps")=0,py::arg("t_ff_Nm")=0,py::arg("timeout_ms")=AC3::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC3::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("SetPDPositionVelocityNoAck",[](SiteMotor& site,double p_rad,double v_radps,double t_ff_Nm){auto rc=site.motor.SetPDPositionVelocityNoAck(p_rad,v_radps,t_ff_Nm);py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("p_rad"),py::arg("v_radps")=0,py::arg("t_ff_Nm")=0);
    cls.def("SetPDPositionVelocity",[](SiteMotor& site,double p_rad,double v_radps,double t_ff_Nm,double timeout_ms,int max_retry){auto rc=site.motor.SetPDPositionVelocity(p_rad,v_radps,t_ff_Nm,timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("p_rad"),py::arg("v_radps")=0,py::arg("t_ff_Nm")=0,py::arg("timeout_ms")=AC3::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC3::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("SetVelocityNoAck",[](SiteMotor& site,double v_radps,double t_ff_Nm){auto rc=site.motor.SetVelocityNoAck(v_radps,t_ff_Nm);py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("v_radps"),py::arg("t_ff_Nm")=0);
    cls.def("SetVelocity",[](SiteMotor& site,double v_radps,double t_ff_Nm,double timeout_ms,int max_retry){auto rc=site.motor.SetVelocity(v_radps,t_ff_Nm,timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("v_radps"),py::arg("t_ff_Nm")=0,py::arg("timeout_ms")=AC3::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC3::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("SetTorqueNoAck",[](SiteMotor& site,double t_Nm){auto rc=site.motor.SetTorqueNoAck(t_Nm);py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("t_Nm"));
    cls.def("SetTorque",[](SiteMotor& site,double t_Nm,double timeout_ms,int max_retry){auto rc=site.motor.SetTorque(t_Nm,timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("t_Nm"),py::arg("timeout_ms")=AC3::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC3::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("SetCurrentNoAck",[](SiteMotor& site,double c_A){auto rc=site.motor.SetCurrentNoAck(c_A);py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("c_A"));
    cls.def("SetCurrent",[](SiteMotor& site,double c_A,double timeout_ms,int max_retry){auto rc=site.motor.SetCurrent(c_A,timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("c_A"),py::arg("timeout_ms")=AC3::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC3::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("GetPVCTTe",[](SiteMotor& site,double timeout_ms,int max_retry){Motor::pvctte_t rx_PVCTTe{};auto rc=site.motor.GetPVCTTe(rx_PVCTTe,timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);result["rx_PVCTTe"]=dump(rx_PVCTTe);return result;} ,py::arg("timeout_ms")=AC3::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC3::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("EnableSubscribe",[](SiteMotor& site,py::dict subs_config,double timeout_ms,int max_retry){auto value_subs_config=load_subs_config_t(subs_config);auto rc=site.motor.EnableSubscribe(value_subs_config,timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("subs_config"),py::arg("timeout_ms")=AC3::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC3::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("GetSubsData",[](SiteMotor& site){Motor::subs_data_t subs_data{};auto rc=site.motor.GetSubsData(subs_data);py::dict result; result["status"]=static_cast<int>(rc);result["subs_data"]=dump(subs_data);return result;});
    cls.def("GetTempVbus",[](SiteMotor& site,double timeout_ms,int max_retry){Motor::temp_vbus_t rx_temp_vbus{};auto rc=site.motor.GetTempVbus(rx_temp_vbus,timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);result["rx_temp_vbus"]=dump(rx_temp_vbus);return result;} ,py::arg("timeout_ms")=AC3::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC3::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("GetErrCode",[](SiteMotor& site,double timeout_ms,int max_retry){Motor::err_code_t rx_errcode{};auto rc=site.motor.GetErrCode(rx_errcode,timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);result["rx_errcode"]=dump(rx_errcode);return result;} ,py::arg("timeout_ms")=AC3::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC3::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("ParseErrCode",[](SiteMotor& site,py::dict err_code){auto value_err_code=load_err_code_t(err_code);Motor::parsed_err_code_t parsed_err_code{};auto rc=site.motor.ParseErrCode(value_err_code,parsed_err_code);py::dict result; result["status"]=static_cast<int>(rc);result["parsed_err_code"]=dump(parsed_err_code);return result;} ,py::arg("err_code"));
    cls.def("SetPIDParams",[](SiteMotor& site,double p_kp,double v_kp,double v_ki,double timeout_ms,int max_retry){auto rc=site.motor.SetPIDParams(p_kp,v_kp,v_ki,timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("p_kp"),py::arg("v_kp"),py::arg("v_ki"),py::arg("timeout_ms")=AC3::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC3::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("GetPIDParams",[](SiteMotor& site,double timeout_ms,int max_retry){Motor::pid_param_t rx_pid{};auto rc=site.motor.GetPIDParams(rx_pid,timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);result["rx_pid"]=dump(rx_pid);return result;} ,py::arg("timeout_ms")=AC3::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC3::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("SetPDParams",[](SiteMotor& site,double pd_kp,double pd_kd,double timeout_ms,int max_retry){auto rc=site.motor.SetPDParams(pd_kp,pd_kd,timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("pd_kp"),py::arg("pd_kd"),py::arg("timeout_ms")=AC3::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC3::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("GetPDParams",[](SiteMotor& site,double timeout_ms,int max_retry){Motor::pd_param_t rx_pd{};auto rc=site.motor.GetPDParams(rx_pd,timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);result["rx_pd"]=dump(rx_pd);return result;} ,py::arg("timeout_ms")=AC3::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC3::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("CommTimeoutProtect",[](SiteMotor& site,py::dict comm_timeout_protect_config,double timeout_ms,int max_retry){auto value_comm_timeout_protect_config=load_comm_timeout_protect_config_t(comm_timeout_protect_config);auto rc=site.motor.CommTimeoutProtect(value_comm_timeout_protect_config,timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);result["comm_timeout_protect_config"]=dump(value_comm_timeout_protect_config);return result;} ,py::arg("comm_timeout_protect_config"),py::arg("timeout_ms")=AC3::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC3::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("SetAbsEncoderZero",[](SiteMotor& site,double timeout_ms,int max_retry){auto rc=site.motor.SetAbsEncoderZero(timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("timeout_ms")=AC3::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC3::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("GetTypeSubversion",[](SiteMotor& site,double timeout_ms,int max_retry){Motor::type_subversion_t type_subversion{};auto rc=site.motor.GetTypeSubversion(type_subversion,timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);result["type_subversion"]=dump(type_subversion);return result;} ,py::arg("timeout_ms")=AC3::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC3::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("GetCommConfig",[](SiteMotor& site,py::dict comm_req_get,double timeout_ms,int max_retry){auto value_comm_req_get=load_comm_req_get_t(comm_req_get);Motor::comm_resp_get_t comm_resp_get{};auto rc=site.motor.GetCommConfig(value_comm_req_get,comm_resp_get,timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);result["comm_resp_get"]=dump(comm_resp_get);return result;} ,py::arg("comm_req_get"),py::arg("timeout_ms")=AC3::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC3::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("Init",[](SiteMotor& site,std::string ip,int net_recv_mode,std::string rtcko_path){site.ip=ip;site.path=rtcko_path;auto rc=site.motor.Init(site.ip.c_str(),static_cast<Motor::net_recv_mode_e>(net_recv_mode),site.path.c_str());py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("ip"),py::arg("net_recv_mode")=static_cast<int>(Motor::net_recv_mode_e::YIELD_WAIT),py::arg("rtcko_path")="");
}
