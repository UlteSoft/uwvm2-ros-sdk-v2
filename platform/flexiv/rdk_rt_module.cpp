#define PY_SSIZE_T_CLEAN
#include <Python.h>
#include "rdk_rt.hpp"
namespace {
using namespace u2ros_flexiv;
PyObject* item(PyObject* row,Py_ssize_t index) {
    if(PyList_Check(row) && index<PyList_GET_SIZE(row)) return PyList_GET_ITEM(row,index);
    if(PyTuple_Check(row) && index<PyTuple_GET_SIZE(row)) return PyTuple_GET_ITEM(row,index);
    throw std::invalid_argument("incomplete RDK command row");
}
Py_ssize_t size(PyObject* row) {
    if(PyList_Check(row)) return PyList_GET_SIZE(row);
    if(PyTuple_Check(row)) return PyTuple_GET_SIZE(row);
    throw std::invalid_argument("expected an RDK sequence");
}
double number(PyObject* obj) {
    double result=PyFloat_AsDouble(obj);
    if(PyErr_Occurred() || !std::isfinite(result)) throw std::invalid_argument("invalid RDK scalar");
    return result;
}
template<class Values> void copy(PyObject* source,Values& target) {
    auto count=size(source);
    if(count<1 || count>64) throw std::invalid_argument("invalid RDK sequence length");
    if constexpr(requires{target.resize(count);}) target.resize(count);
    if(target.size()!=static_cast<std::size_t>(count)) throw std::invalid_argument("incorrect Cartesian extent");
    for(Py_ssize_t i=0;i<count;++i) target[i]=number(item(source,i));
}
PyObject* revision(PyObject*,PyObject*) { return PyUnicode_FromString(FLEXIV_RDK_REVISION); }
PyObject* stream(PyObject*,PyObject* args) {
    PyObject *capsule,*input;
    int code;
    unsigned long long deadline;
    if(!PyArg_ParseTuple(args,"OiOK",&capsule,&code,&input,&deadline)) return nullptr;
    auto* robot=static_cast<FlexivRdkRobot*>(PyCapsule_GetPointer(capsule,"u2ros.flexiv.rdk.Robot." FLEXIV_RDK_REVISION));
    if(!robot) return nullptr;
    try {
        auto count=size(input);
        if(count<1 || count>3) throw std::invalid_argument("invalid number of commands");
        std::vector<RtCommand> rows(count);
        for(Py_ssize_t i=0;i<count;++i) {
            auto pair=item(input,i), values=item(pair,1);
            auto& r=rows[i];auto g=PyLong_AsLong(item(pair,0));
            if(PyErr_Occurred() || g<0 || g>5) throw std::invalid_argument("invalid group");
            r.group=static_cast<int>(g);
            if(code==1) {
                if(size(values)!=3) throw std::invalid_argument("invalid joint command arity");
                copy(item(values,0),r.positions);copy(item(values,1),r.velocities);copy(item(values,2),r.accelerations);
            } else if(code==2) {
                if(size(values)!=3+FLEXIV_RDK_FRICTION || !PyBool_Check(item(values,1)) || !PyBool_Check(item(values,2))) throw std::invalid_argument("invalid torque command");
                copy(item(values,0),r.torques);r.gravity=item(values,1)==Py_True;r.soft_limits=item(values,2)==Py_True;
                if(FLEXIV_RDK_FRICTION) r.friction=number(item(values,3));
            } else if(code==3) {
                if(size(values)!=2+FLEXIV_RDK_VELOCITY+FLEXIV_RDK_ACCELERATION) throw std::invalid_argument("invalid Cartesian command arity");
                copy(item(values,0),r.pose);copy(item(values,1),r.wrench);
                if(FLEXIV_RDK_VELOCITY) copy(item(values,2),r.velocity);
                if(FLEXIV_RDK_ACCELERATION) copy(item(values,2+FLEXIV_RDK_VELOCITY),r.acceleration);
            } else throw std::invalid_argument("invalid RDK command mode");
        }
        auto thread=PyEval_SaveThread();
        try {dispatch(*robot,static_cast<RtMode>(code),rows,deadline);}
        catch(...) {PyEval_RestoreThread(thread);throw;}
        PyEval_RestoreThread(thread);Py_RETURN_NONE;
    } catch(std::exception const& e) {
        if(!PyErr_Occurred()) PyErr_SetString(PyExc_RuntimeError,e.what());
        return nullptr;
    } catch(...) {PyErr_SetString(PyExc_RuntimeError,"RDK dispatch failed");return nullptr;}
}
PyMethodDef calls[]={{"revision",revision,METH_NOARGS,nullptr},{"stream",stream,METH_VARARGS,nullptr},{nullptr,nullptr,0,nullptr}};
PyModuleDef module={PyModuleDef_HEAD_INIT,"_flexiv_rdk_rt",nullptr,-1,calls};
}
PyMODINIT_FUNC PyInit__flexiv_rdk_rt(){return PyModule_Create(&module);}
