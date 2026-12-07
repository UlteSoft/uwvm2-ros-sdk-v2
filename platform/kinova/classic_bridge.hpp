#pragma once
#include <pybind11/pybind11.h>
#include <dlfcn.h>
#include <fcntl.h>
#include <unistd.h>
#include <cmath>
#include <cstring>
#include <memory>
#include <stdexcept>
#include <string>
#include <type_traits>
#include <vector>
namespace py=pybind11;
namespace kinova_site {
struct library {
    void* handle{};
    int owned_fd{-1};
    explicit library(int fd) {
        owned_fd=fcntl(fd,F_DUPFD_CLOEXEC,3);
        if(owned_fd<0)throw std::runtime_error("invalid commissioned library descriptor");
        std::string path="/proc/self/fd/"+std::to_string(owned_fd);
        handle=dlopen(path.c_str(),RTLD_NOW|RTLD_LOCAL);
        if(!handle){std::string error=dlerror();close(owned_fd);throw std::runtime_error(error);}
    }
    ~library(){if(handle)dlclose(handle);if(owned_fd>=0)close(owned_fd);}
    library(library const&)=delete;
    bool has_symbol(char const* name) const { dlerror();auto* value=dlsym(handle,name);return value && !dlerror(); }
    template<class T>T function(char const* name) const {
        dlerror();void* p=dlsym(handle,name);auto err=dlerror();
        if(err || !p)throw std::runtime_error(err?err:"missing Kinova SDK symbol");
        T result{};static_assert(sizeof(result)==sizeof(p));std::memcpy(&result,&p,sizeof(result));return result;
    }
};
template<class T> struct record;
template<class T> struct sequence:std::false_type {};
template<class T,class A> struct sequence<std::vector<T,A>>:std::true_type {};
template<class T> void read(py::handle obj,T& v) {
    if constexpr(std::is_array_v<T> || sequence<T>::value) {
        auto a=py::reinterpret_borrow<py::sequence>(obj);auto n=py::len(a);
        if constexpr(std::is_array_v<T>){if(n!=std::extent_v<T>)throw std::invalid_argument("fixed Kinova array length");}
        else{if(n>1024u*1024u)throw std::length_error("Kinova vector length");v.resize(n);}
        for(std::size_t j=0;j<n;++j)read(a[j],v[j]);
    } else if constexpr(std::is_enum_v<T>){
        auto i=py::cast<int>(obj);if(!record<T>::valid(i))throw std::invalid_argument("unknown Kinova enum value");v=static_cast<T>(i);
    } else if constexpr(std::is_same_v<T,char>){v=static_cast<char>(py::cast<unsigned char>(obj));}
    else if constexpr(std::is_arithmetic_v<T>){v=py::cast<T>(obj);}
    else{record<T>::read(py::cast<py::dict>(obj),v);}
}
template<class T> py::object write(T const& v) {
    if constexpr(std::is_array_v<T> || sequence<T>::value) {
        if constexpr(sequence<T>::value){if(v.size()>1024u*1024u)throw std::length_error("Kinova result vector length");}
        py::list a;for(auto const& item:v)a.append(write(item));return a;
    } else if constexpr(std::is_enum_v<T>)return py::int_(static_cast<int>(v));
    else if constexpr(std::is_same_v<T,char>)return py::int_(static_cast<unsigned char>(v));
    else if constexpr(std::is_arithmetic_v<T>)return py::cast(v);
    else return record<T>::write(v);
}
}
