#include <assert.h>
#include <math.h>
#include <stdio.h>
#include <string.h>
#include "../digit_llapi.h"

int main(void) {
    llapi_observation_t obs = {0};
    obs.time = 12.25;
    for (unsigned i = 0; i < NUM_MOTORS; ++i) {
        obs.motor.position[i] = i + .125;
        obs.motor.velocity[i] = i * -.5;
        obs.motor.torque[i] = i + .75;
    }
    uint8_t bytes[1024];
    size_t size = wros_digit_observation(&obs, bytes, sizeof bytes);
    assert(size > 24 && wros_state_load(bytes, 4) == size - 4);
    wros_state_reader r;
    wros_state_joint j;
    assert(!wros_state_open(&r, WROS_STATE_AGILITY_DIGIT_SITE, bytes + 4, size - 4));
    assert(!wros_state_open(&r, WROS_STATE_AGILITY_DIGIT_LLAPI, bytes + 4, size - 5));
    assert(wros_state_open(&r, WROS_STATE_AGILITY_DIGIT_LLAPI, bytes + 4, size - 4));
    assert(r.stamp_ns == UINT64_C(12250000000) && r.remaining == 20 && r.flags == 3);
    assert(wros_state_next(&r, &j) && j.name_size == 10 && !memcmp(j.name, "left_elbow", 10));
    assert(j.position == LeftElbow + .125 && j.velocity == LeftElbow * -.5 && j.effort == LeftElbow + .75);
    while (wros_state_next(&r, &j)) {}
    assert(j.position == RightToeB + .125);
    if (fwrite(bytes, 1, size, stdout) != size) return 1;
    assert(!wros_digit_observation(&obs, bytes, size - 1));
    obs.error = true;
    assert(!wros_digit_observation(&obs, bytes, sizeof bytes));
    obs.error = false;
    obs.motor.torque[RightShoulderPitch] = INFINITY;
    assert(!wros_digit_observation(&obs, bytes, sizeof bytes));
    return 0;
}
