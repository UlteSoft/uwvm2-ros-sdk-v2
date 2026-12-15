#include <assert.h>
#include <math.h>
#include <stdio.h>
#include <string.h>
#include "../digit_llapi.h"

int main(void) {
    llapi_observation_t obs;
    memset(&obs, 0, sizeof obs);
    obs.error = true;
    obs.battery_charge = 76;
    obs.time = .125;
    unsigned index = 1;
#define FILL(field) do { for (size_t j = 0; j < sizeof(obs.field) / sizeof(double); ++j) \
    obs.field[j] = (index++) + .125; } while (0)
    FILL(base.translation);
    obs.base.orientation.w = 4.125;
    obs.base.orientation.x = 5.125;
    obs.base.orientation.y = 6.125;
    obs.base.orientation.z = 7.125;
    index = 8;
    FILL(base.linear_velocity);
    FILL(base.angular_velocity);
    obs.imu.orientation.w = 14.125;
    obs.imu.orientation.x = 15.125;
    obs.imu.orientation.y = 16.125;
    obs.imu.orientation.z = 17.125;
    index = 18;
    FILL(imu.angular_velocity);
    FILL(imu.linear_acceleration);
    FILL(imu.magnetic_field);
    FILL(motor.position);
    FILL(motor.velocity);
    FILL(motor.torque);
    FILL(joint.position);
    FILL(joint.velocity);
#undef FILL
    uint8_t packet[876];
    wros_digit_state d;
    assert(index == 107);
    assert(!wros_digit_observation_full(&obs, packet, sizeof packet - 1));
    assert(wros_digit_observation_full(&obs, packet, sizeof packet) == sizeof packet);
    assert(wros_digit_open(&d, packet + 4, sizeof packet - 4));
    assert(d.error && d.time == obs.time && d.battery_charge == 76);
    assert(d.base_orientation[3] == 7.125 && d.imu_orientation[0] == 14.125);
    assert(d.motor_torque[19] == 86.125 && d.joint_velocity[9] == 106.125);
    for (unsigned i = 0; i < 107; ++i) assert(wros_state_f64(packet + 20 + 8 * i) == i + .125);
    llapi_observation_t restored;
    memset(&restored, 0, sizeof restored);
    assert(!wros_digit_to_llapi(packet + 4, sizeof packet - 5, &restored));
    assert(wros_digit_to_llapi(packet + 4, sizeof packet - 4, &restored));
    uint8_t reencoded[sizeof packet];
    assert(wros_digit_observation_full(&restored, reencoded, sizeof reencoded) == sizeof packet);
    assert(!memcmp(packet, reencoded, sizeof packet));
    assert(fwrite(packet, 1, sizeof packet, stdout) == sizeof packet);
    obs.motor.velocity[19] = NAN;
    assert(!wros_digit_observation_full(&obs, packet, sizeof packet));
    return 0;
}
