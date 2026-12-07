// Build this site-side adapter with the exact vendor DRFL headers, library, and DRCF_VERSION.
#include "DRFLEx.h"
#include <algorithm>
#include <cstdint>
#include <cstring>
#include <string>
#include <type_traits>
using namespace DRAFramework;
using dsr_rotm = float (*)[3];
using result_size = std::int64_t;
constexpr result_size missing = -1, failed = -2;
template<class T> static T get_value(void const* p) noexcept {
    static_assert(std::is_trivially_copyable_v<T>);
    T v;
    std::memcpy(&v,p,sizeof v);
    return v;
}
static result_size put_bytes(void* dst, std::size_t capacity, void const* src, std::size_t n) noexcept {
    if(!src) return missing;
    if(n>capacity) return failed;
    if(n) std::memcpy(dst,src,n);
    return static_cast<result_size>(n);
}
template<class T> static result_size put_value(void* dst,std::size_t cap,T const& value) noexcept {
    return put_bytes(dst,cap,&value,sizeof value);
}
static result_size put_text(void* dst,std::size_t cap,char const* v) noexcept {
    if(!v) return missing;
    return put_bytes(dst,cap,v,strnlen(v,cap+1));
}
static result_size put_text(void* dst,std::size_t cap,std::string const& v) noexcept {
    return put_bytes(dst,cap,v.data(),v.size());
}
#ifdef U2ROS_DRFL_LEGACY
extern "C" void* u2ros_drfl_base(void* derived) noexcept {
    return static_cast<CDRFL*>(static_cast<CDRFLEx*>(derived));
}
#endif
#include "drfl_records.inc"
#include "drfl_methods.inc"
