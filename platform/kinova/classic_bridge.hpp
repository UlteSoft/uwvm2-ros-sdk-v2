#pragma once
#include <pybind11/pybind11.h>
#include <dlfcn.h>
#include <fcntl.h>
#include <climits>
#include <cstdio>
#include <cstdint>
#if defined(__linux__) && !defined(__ANDROID__)
#include <link.h>
#include <sys/stat.h>
#include <sys/sysmacros.h>
#endif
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
    // dlopen may remember a /proc/self/fd/N alias after the descriptor is
    // closed if another component keeps the DSO loaded. Check the actual
    // ELF mapping, never the path of the recycled descriptor.
#if defined(__linux__) && !defined(__ANDROID__)
    static int same_file(void* so, const struct stat& expected) {
        link_map* mapping = nullptr;
        if (dlinfo(so, RTLD_DI_LINKMAP, &mapping) || !mapping || !mapping->l_ld) return -1;
        const auto address = reinterpret_cast<std::uintptr_t>(mapping->l_ld);
        std::unique_ptr<FILE, decltype(&std::fclose)> maps(std::fopen("/proc/self/maps","re"), &std::fclose);
        if (!maps) return -1;
        char row[1024];
        while (std::fgets(row, sizeof row, maps.get())) {
            unsigned long long start, end, ino;
            unsigned dev_major, dev_minor;
            if (std::sscanf(row, "%llx-%llx %*s %*s %x:%x %llu",
                            &start, &end, &dev_major, &dev_minor, &ino) != 5) continue;
            if (address < start || address >= end) continue;
            if (!ino) return -1;
            return ino == expected.st_ino && dev_major == major(expected.st_dev)
                && dev_minor == minor(expected.st_dev);
        }
        return -1;
    }
#endif

    explicit library(int fd) {
#if defined(__linux__) && !defined(__ANDROID__)
        struct stat expected{};
        if (fstat(fd, &expected) != 0 || !S_ISREG(expected.st_mode))
            throw std::runtime_error("expected a regular commissioned library");
#endif
        int lower = 3;
        for (;;) {
            const int candidate = fcntl(fd, F_DUPFD_CLOEXEC, lower);
            if (candidate < 0) throw std::runtime_error("invalid commissioned library descriptor");
            char path[64];
            std::snprintf(path,sizeof path,"/proc/self/fd/%d",candidate);
            void* so = dlopen(path, RTLD_NOW | RTLD_LOCAL);
            if (!so) {
                close(candidate);
                const char* reason = dlerror();
                throw std::runtime_error(reason ? reason : "cannot load commissioned library");
            }
#if defined(__linux__) && !defined(__ANDROID__)
            const int matched = same_file(so,expected);
            if (matched != 1) {
                dlclose(so);
                close(candidate);
                if (matched < 0 || candidate == INT_MAX)
                    throw std::runtime_error("cannot verify loaded Kinova library");
                lower = candidate + 1;
                continue;
            }
#endif
            handle = so;
            owned_fd = candidate;
            break;
        }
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
