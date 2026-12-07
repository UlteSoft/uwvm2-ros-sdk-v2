#include "profile.h"

template<class T>
struct Sensor {
    T value;
    T next() const { return value + 1; }
};

#ifdef EXPECT_WASM_EH
__attribute__((noinline)) static void raise(unsigned value) { throw value; }
#endif

int main() {
    Sensor<unsigned> sensor{input};
#ifdef EXPECT_WASM_EH
    try { raise(sensor.next()); } catch (unsigned result) { return report(result); }
    return 2;
#else
    return report(sensor.next());
#endif
}
