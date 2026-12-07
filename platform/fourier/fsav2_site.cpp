// Derived from the exact vendor header. Build only in the WrosDeployer site.
#include <pybind11/pybind11.h>
#include <pybind11/stl.h>
#include "fsav2.h"
namespace py=pybind11;
using namespace pybind11::literals;
using Motor=AC2::FSA;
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
static py::dict dump(Motor::setpvc_timeout_protect_config_t const& v) { py::dict d;
    d["enable"]=v.enable;
    d["timeout_ms"]=v.timeout_ms;
    d["protect_control_mode"]=static_cast<int>(v.protect_control_mode);
    d["is_close_back_last_control_mode"]=v.is_close_back_last_control_mode;
    d["is_ignore_set_control_mode"]=v.is_ignore_set_control_mode;
    return d; }
static py::dict dump(Motor::subs_config_t const& v) { py::dict d;
    d["enable"]=v.enable;
    d["pos"]=v.pos;
    d["vel"]=v.vel;
    d["cur"]=v.cur;
    d["tor"]=v.tor;
    d["error"]=v.error;
    d["error_ext2"]=v.error_ext2;
    d["error_ext3"]=v.error_ext3;
    d["error_ext4"]=v.error_ext4;
    d["error_ext5"]=v.error_ext5;
    d["error_ext6"]=v.error_ext6;
    d["error_ext7"]=v.error_ext7;
    d["error_ext8"]=v.error_ext8;
    return d; }
static py::dict dump(Motor::subs_data_t const& v) { py::dict d;
    d["pvct"]=py::dict("pos"_a=v.pvct.pos,"vel"_a=v.pvct.vel,"cur"_a=v.pvct.cur,"tor"_a=v.pvct.tor);
    d["cnt"]=v.cnt;
    d["error"]=v.error;
    return d; }
static Motor::setpvc_timeout_protect_config_t load_setpvc_timeout_protect_config_t(py::dict const& d) { Motor::setpvc_timeout_protect_config_t v{}; for(auto pair:d){auto k=py::cast<std::string>(pair.first);
    if(k=="enable"){v.enable=py::cast<uint32_t>(pair.second);continue;}
    if(k=="timeout_ms"){v.timeout_ms=py::cast<uint32_t>(pair.second);continue;}
    if(k=="protect_control_mode"){v.protect_control_mode=static_cast<Motor::ctrl_mode_e>(py::cast<int>(pair.second));continue;}
    if(k=="is_close_back_last_control_mode"){v.is_close_back_last_control_mode=py::cast<uint32_t>(pair.second);continue;}
    if(k=="is_ignore_set_control_mode"){v.is_ignore_set_control_mode=py::cast<uint32_t>(pair.second);continue;}
    throw py::value_error("unknown actuator field "+k); } return v; }
static Motor::subs_config_t load_subs_config_t(py::dict const& d) { Motor::subs_config_t v{}; for(auto pair:d){auto k=py::cast<std::string>(pair.first);
    if(k=="enable"){v.enable=py::cast<uint32_t>(pair.second);continue;}
    if(k=="pos"){v.pos=py::cast<uint32_t>(pair.second);continue;}
    if(k=="vel"){v.vel=py::cast<uint32_t>(pair.second);continue;}
    if(k=="cur"){v.cur=py::cast<uint32_t>(pair.second);continue;}
    if(k=="tor"){v.tor=py::cast<uint32_t>(pair.second);continue;}
    if(k=="error"){v.error=py::cast<uint32_t>(pair.second);continue;}
    if(k=="error_ext2"){v.error_ext2=py::cast<uint32_t>(pair.second);continue;}
    if(k=="error_ext3"){v.error_ext3=py::cast<uint32_t>(pair.second);continue;}
    if(k=="error_ext4"){v.error_ext4=py::cast<uint32_t>(pair.second);continue;}
    if(k=="error_ext5"){v.error_ext5=py::cast<uint32_t>(pair.second);continue;}
    if(k=="error_ext6"){v.error_ext6=py::cast<uint32_t>(pair.second);continue;}
    if(k=="error_ext7"){v.error_ext7=py::cast<uint32_t>(pair.second);continue;}
    if(k=="error_ext8"){v.error_ext8=py::cast<uint32_t>(pair.second);continue;}
    throw py::value_error("unknown actuator field "+k); } return v; }
struct SiteMotor {std::string ip,path; Motor motor;};
extern const uint32_t SDK_BUILD_VER;
PYBIND11_MODULE(_u2ros_fourier_fsav2,m){
    if (SDK_BUILD_VER!=SDK_RUNTIME_VER) throw py::import_error("FSA header/library mismatch");
    auto cls=py::class_<SiteMotor>(m,"FSA",py::module_local()).def(py::init<>());
    cls.def("OpenRelay",[](SiteMotor& site,int timeout_ms,uint32_t max_retry){auto rc=site.motor.OpenRelay(timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("timeout_ms")=AC2::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC2::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("CloseRelay",[](SiteMotor& site,int timeout_ms,uint32_t max_retry){auto rc=site.motor.CloseRelay(timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("timeout_ms")=AC2::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC2::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("Reboot",[](SiteMotor& site,int timeout_ms,uint32_t max_retry){auto rc=site.motor.Reboot(timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("timeout_ms")=AC2::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC2::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("EnableControl",[](SiteMotor& site,int ctrl_mode,int timeout_ms,uint32_t max_retry){auto rc=site.motor.EnableControl(static_cast<Motor::ctrl_mode_e>(ctrl_mode),timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("ctrl_mode"),py::arg("timeout_ms")=AC2::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC2::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("DisableControl",[](SiteMotor& site,int timeout_ms,uint32_t max_retry){auto rc=site.motor.DisableControl(timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("timeout_ms")=AC2::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC2::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("SetPositionNoAck",[](SiteMotor& site,double tx_pos,double tx_vel_ff,double tx_tor_ff,uint32_t max_retry){auto rc=site.motor.SetPositionNoAck(tx_pos,tx_vel_ff,tx_tor_ff,max_retry);py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("tx_pos"),py::arg("tx_vel_ff"),py::arg("tx_tor_ff"),py::arg("max_retry")=AC2::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("SetPosition",[](SiteMotor& site,double tx_pos,double tx_vel_ff,double tx_tor_ff,int timeout_ms,uint32_t max_retry){auto rc=site.motor.SetPosition(tx_pos,tx_vel_ff,tx_tor_ff,timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("tx_pos"),py::arg("tx_vel_ff"),py::arg("tx_tor_ff"),py::arg("timeout_ms")=AC2::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC2::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("SetVelocityNoAck",[](SiteMotor& site,double tx_vel,double tx_tor_ff,uint32_t max_retry){auto rc=site.motor.SetVelocityNoAck(tx_vel,tx_tor_ff,max_retry);py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("tx_vel"),py::arg("tx_tor_ff"),py::arg("max_retry")=AC2::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("SetVelocity",[](SiteMotor& site,double tx_vel,double tx_tor_ff,int timeout_ms,uint32_t max_retry){auto rc=site.motor.SetVelocity(tx_vel,tx_tor_ff,timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("tx_vel"),py::arg("tx_tor_ff"),py::arg("timeout_ms")=AC2::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC2::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("SetTorqueNoAck",[](SiteMotor& site,double tx_tor,uint32_t max_retry){auto rc=site.motor.SetTorqueNoAck(tx_tor,max_retry);py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("tx_tor"),py::arg("max_retry")=AC2::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("SetTorque",[](SiteMotor& site,double tx_tor,int timeout_ms,uint32_t max_retry){auto rc=site.motor.SetTorque(tx_tor,timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("tx_tor"),py::arg("timeout_ms")=AC2::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC2::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("SetPDPositionVelocityNoAck",[](SiteMotor& site,double tx_pos,double tx_vel,double tx_tor_ff,uint32_t max_retry){auto rc=site.motor.SetPDPositionVelocityNoAck(tx_pos,tx_vel,tx_tor_ff,max_retry);py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("tx_pos"),py::arg("tx_vel"),py::arg("tx_tor_ff"),py::arg("max_retry")=AC2::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("SetPDPositionVelocity",[](SiteMotor& site,double tx_pos,double tx_vel,double tx_tor_ff,int timeout_ms,uint32_t max_retry){auto rc=site.motor.SetPDPositionVelocity(tx_pos,tx_vel,tx_tor_ff,timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("tx_pos"),py::arg("tx_vel"),py::arg("tx_tor_ff"),py::arg("timeout_ms")=AC2::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC2::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("GetPVCTTe",[](SiteMotor& site,int timeout_ms,uint32_t max_retry){Motor::pvctte_t rx_pvctte{};auto rc=site.motor.GetPVCTTe(rx_pvctte,timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);result["rx_pvctte"]=dump(rx_pvctte);return result;} ,py::arg("timeout_ms")=AC2::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC2::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("EnableSubscribe",[](SiteMotor& site,py::dict tx_subs_config,int timeout_ms,uint32_t max_retry){auto value_tx_subs_config=load_subs_config_t(tx_subs_config);auto rc=site.motor.EnableSubscribe(value_tx_subs_config,timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("tx_subs_config"),py::arg("timeout_ms")=AC2::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC2::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("GetTempVbus",[](SiteMotor& site,int timeout_ms,uint32_t max_retry){Motor::temp_vbus_t rx_temp_vbus{};auto rc=site.motor.GetTempVbus(rx_temp_vbus,timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);result["rx_temp_vbus"]=dump(rx_temp_vbus);return result;} ,py::arg("timeout_ms")=AC2::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC2::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("GetErrCode",[](SiteMotor& site,int timeout_ms,uint32_t max_retry){Motor::err_code_t rx_error{};auto rc=site.motor.GetErrCode(rx_error,timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);result["rx_error"]=dump(rx_error);return result;} ,py::arg("timeout_ms")=AC2::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC2::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("GetSubsData",[](SiteMotor& site){Motor::subs_data_t subs_data{};auto rc=site.motor.GetSubsData(subs_data);py::dict result; result["status"]=static_cast<int>(rc);result["subs_data"]=dump(subs_data);return result;});
    cls.def("SetPIDParams",[](SiteMotor& site,double tx_pos_kp,double tx_vel_kp,double tx_vel_ki,int timeout_ms,uint32_t max_retry){auto rc=site.motor.SetPIDParams(tx_pos_kp,tx_vel_kp,tx_vel_ki,timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("tx_pos_kp"),py::arg("tx_vel_kp"),py::arg("tx_vel_ki"),py::arg("timeout_ms")=AC2::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC2::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("GetPIDParams",[](SiteMotor& site,int timeout_ms,uint32_t max_retry){Motor::pid_param_t rx_pid_param{};auto rc=site.motor.GetPIDParams(rx_pid_param,timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);result["rx_pid_param"]=dump(rx_pid_param);return result;} ,py::arg("timeout_ms")=AC2::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC2::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("SetPDParams",[](SiteMotor& site,double tx_pd_kp,double tx_pd_kd,int timeout_ms,uint32_t max_retry){auto rc=site.motor.SetPDParams(tx_pd_kp,tx_pd_kd,timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("tx_pd_kp"),py::arg("tx_pd_kd"),py::arg("timeout_ms")=AC2::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC2::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("GetPDParams",[](SiteMotor& site,int timeout_ms,uint32_t max_retry){Motor::pd_param_t rx_pd_param{};auto rc=site.motor.GetPDParams(rx_pd_param,timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);result["rx_pd_param"]=dump(rx_pd_param);return result;} ,py::arg("timeout_ms")=AC2::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC2::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("EnableSetPVCTimeOutProtect",[](SiteMotor& site,py::dict tx_setpvc_timeout_protect_config,int timeout_ms,uint32_t max_retry){auto value_tx_setpvc_timeout_protect_config=load_setpvc_timeout_protect_config_t(tx_setpvc_timeout_protect_config);auto rc=site.motor.EnableSetPVCTimeOutProtect(value_tx_setpvc_timeout_protect_config,timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("tx_setpvc_timeout_protect_config"),py::arg("timeout_ms")=AC2::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC2::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("ClearSetPVCTimeOutProtect",[](SiteMotor& site,uint32_t tx_clear_back_last_mode_of_operation,int timeout_ms,uint32_t max_retry){auto rc=site.motor.ClearSetPVCTimeOutProtect(tx_clear_back_last_mode_of_operation,timeout_ms,max_retry);py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("tx_clear_back_last_mode_of_operation"),py::arg("timeout_ms")=AC2::SDK_CONFIG.DEFAULT_TIMEOUT_MS,py::arg("max_retry")=AC2::SDK_CONFIG.DEFAULT_MAX_RETRY);
    cls.def("Init",[](SiteMotor& site,std::string ip,int net_recv_mode){site.ip=ip;auto rc=site.motor.Init(site.ip.c_str(),static_cast<Motor::net_recv_mode_e>(net_recv_mode));py::dict result; result["status"]=static_cast<int>(rc);return result;} ,py::arg("ip"),py::arg("net_recv_mode"));
}
