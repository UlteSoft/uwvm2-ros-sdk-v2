#include "profile.h"
#include "reading.h"

template<class T>
struct Sensor {
    T value;
    unsigned next() const { return objc_read(value); }
};

int main() {
    Sensor<unsigned> sensor{input};
    return report(sensor.next());
}
