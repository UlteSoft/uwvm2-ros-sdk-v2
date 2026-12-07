#pragma once
#include <pybind11/pybind11.h>
#include <pybind11/stl.h>
#include <algorithm>
#include <array>
#include <chrono>
#include <cmath>
#include <functional>
#include <memory>
#include <optional>
#include <sstream>
#include <stdexcept>
#include <type_traits>
#include <vector>

// This header lives in the commissioned native peer. The VM only sees values and tokens.
namespace franka_bridge {
namespace py = pybind11;
using Object = py::object;
using Context = py::object;
template<class T> using Bare = std::remove_cv_t<std::remove_reference_t<T>>;
template<class T> using Owner = std::shared_ptr<T>;
template<class T> struct Identity { static const char* name(){ return typeid(T).name(); } };

template<class T> Object capsule(Owner<T> value) {
    // Prefixing the type plus release prevents mixed-version C++ object lifetimes.
    static const std::string key=std::string("u2ros.franka.")+FRANKA_BRIDGE_REVISION+"."+Identity<T>::name();
    return py::capsule(new Owner<T>(std::move(value)),key.c_str(),
        [](void* holder) { delete static_cast<Owner<T>*>(holder); });
}
template<class T> Owner<T> checked(Object value) {
    const std::string key=std::string("u2ros.franka.")+FRANKA_BRIDGE_REVISION+"."+Identity<T>::name();
    auto* raw=PyCapsule_GetPointer(value.ptr(),key.c_str());
    if (!raw) throw py::error_already_set();
    return *static_cast<Owner<T>*>(raw);
}
template<class T, class Enable=void> struct Codec {
    static Owner<T> read(Context& ctx,Object value) {
        auto token=py::cast<std::uint64_t>(value["token"]);
        return checked<T>(ctx.attr("resolve")(Identity<T>::name(),token));
    }
    static Object write(Context& ctx,Owner<T> value) {
        py::dict out;
        out["token"]=ctx.attr("retain")(Identity<T>::name(),capsule(std::move(value)));
        return out;
    }
};
template<class T> struct Codec<T,std::enable_if_t<std::is_arithmetic_v<T> || std::is_same_v<T,std::string>>> {
    static Owner<T> read(Context&,Object v){ return std::make_shared<T>(py::cast<T>(v)); }
    static Object write(Context&,Owner<T> v){ return py::cast(*v); }
};
template<class T> Owner<T> read(Context& c,Object o){return Codec<T>::read(c,std::move(o));}
template<class T> Object write(Context& c,const T& v){return Codec<T>::write(c,std::make_shared<T>(v));}
template<class T> Owner<T> receiver(Context& c,const char* owner){
    auto v=c.attr("receiver")(owner);
    return PyCapsule_CheckExact(v.ptr())?checked<T>(v):read<T>(c,v);
}
template<class T> struct EnumCodec {
    static Owner<T> read(Context&,Object v) {
        auto n=py::cast<std::int32_t>(v);
        if(!EnumCodec<T>::valid(n)) throw std::invalid_argument("unknown Franka enum value");
        return std::make_shared<T>(static_cast<T>(n));
    }
    static bool valid(std::int32_t);
    static Object write(Context&,Owner<T> v){return py::int_(static_cast<std::int32_t>(*v));}
};
template<class T> struct Codec<T,std::enable_if_t<std::is_enum_v<T>>>:EnumCodec<T>{};
template<class T,std::size_t N> struct Codec<std::array<T,N>> {
    using A=std::array<T,N>;
    static Owner<A> read(Context& c,Object seq) {
        if(py::len(seq)!=N) throw std::invalid_argument("incorrect fixed Franka array length");
        auto a=std::make_shared<A>();
        for(std::size_t i=0;i<N;++i) {
            Object item=seq[py::int_(i)];
            if constexpr(!std::is_arithmetic_v<T> && std::is_same_v<T,std::array<float,3>>) item=item["values"];
            (*a)[i]=*franka_bridge::read<T>(c,item);
        }
        return a;
    }
    static Object write(Context& c,Owner<A> a) {
        py::list seq;
        for(const auto& elem:*a) {
            auto v=franka_bridge::write(c,elem);
            if constexpr(std::is_same_v<T,std::array<float,3>>) {py::dict d;d["values"]=v;seq.append(d);}
            else seq.append(v);
        }
        return seq;
    }
};
template<class T> struct Codec<std::vector<T>> {
    using V=std::vector<T>;
    static Owner<V> read(Context& c,Object seq) {
        auto v=std::make_shared<V>();v->reserve(py::len(seq));
        for(auto x:seq)v->push_back(*franka_bridge::read<T>(c,py::reinterpret_borrow<Object>(x)));
        return v;
    }
    static Object write(Context& c,Owner<V> v){py::list out;for(auto const& x:*v)out.append(franka_bridge::write(c,x));return out;}
};
template<class T> struct Codec<std::optional<T>> {
    using V=std::optional<T>;
    static Owner<V> read(Context& c,Object v) {
        Object seq=v["value"];auto n=py::len(seq);
        if(n>1)throw std::invalid_argument("invalid Franka optional");
        if(!n)return std::make_shared<V>();
        auto item=seq[py::int_(0)];
        if constexpr(std::is_same_v<T,std::vector<double>>) return std::make_shared<V>(*franka_bridge::read<Bare<T>>(c,item["values"]));
        else return std::make_shared<V>(*franka_bridge::read<Bare<T>>(c,item));
    }
    static Object write(Context& c,Owner<V> v){
        py::list seq;
        if(v->has_value()) {
            auto item=franka_bridge::write(c,**v);
            if constexpr(std::is_same_v<T,std::vector<double>>) {py::dict row;row["values"]=item;seq.append(row);}
            else seq.append(item);
        }
        py::dict out;out["value"]=seq;return out;
    }
};
template<class A,class B> struct Codec<std::pair<A,B>> {
    using V=std::pair<A,B>;
    static Owner<V> read(Context& c,Object o){return std::make_shared<V>(*franka_bridge::read<A>(c,o["first"]),*franka_bridge::read<B>(c,o["second"]));}
    static Object write(Context& c,Owner<V> v){py::dict o;o["first"]=franka_bridge::write(c,v->first);o["second"]=franka_bridge::write(c,v->second);return o;}
};
template<class R,class P> struct Codec<std::chrono::duration<R,P>> {
    using T=std::chrono::duration<R,P>;
    static Owner<T> read(Context&,Object v){return std::make_shared<T>(py::cast<R>(v));}
    static Object write(Context&,Owner<T> v){return py::int_(v->count());}
};
template<class T> struct Codec<std::shared_ptr<T>> {
    using V=std::shared_ptr<T>;
    static Owner<V> read(Context& c,Object v){return std::make_shared<V>(Codec<T>::read(c,v));}
    static Object write(Context& c,Owner<V> v){return Codec<T>::write(c,*v);}
};
template<class T> Object store_handle(Context& c,Owner<T> value){
    py::dict d;d["token"]=c.attr("retain")(Identity<T>::name(),capsule(std::move(value)));return d;
}
template<class T> Object unique_result(Context& c,std::unique_ptr<T> v){return store_handle(c,Owner<T>(std::move(v)));}
template<class T> Object with_list(Context& c,Object input) {
    std::vector<double> x=py::cast<std::vector<double>>(input);
    auto make=[&](std::initializer_list<double> list){return Codec<T>::write(c,std::make_shared<T>(list));};
    switch(x.size()) {
        case 2:return make({x[0],x[1]});
        case 6:return make({x[0],x[1],x[2],x[3],x[4],x[5]});
        case 7:return make({x[0],x[1],x[2],x[3],x[4],x[5],x[6]});
        case 16:return make({x[0],x[1],x[2],x[3],x[4],x[5],x[6],x[7],x[8],x[9],x[10],x[11],x[12],x[13],x[14],x[15]});
        default:throw std::invalid_argument("unsupported libfranka initializer length");
    }
}
} // namespace franka_bridge
