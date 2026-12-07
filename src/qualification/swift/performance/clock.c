#include <inttypes.h>
#include <stdint.h>
#include <stdio.h>
#include <time.h>

extern uint64_t wros_swift_indexed_batch(int32_t count, uint64_t seed);

static uint64_t ticks(void)
{
    struct timespec now;
    if (clock_gettime(CLOCK_MONOTONIC, &now) != 0) {
        __builtin_trap();
    }
    return (uint64_t)now.tv_sec * UINT64_C(1000000000) + (uint64_t)now.tv_nsec;
}

/** Time six identical batches in the guest, including one warm-up batch. */
int main(void)
{
    for (int batch = 0; batch < 6; ++batch) {
        uint64_t proof = 0;
        const uint64_t start = ticks();
        for (int32_t i = 0; i < 24; ++i) {
            proof ^= wros_swift_indexed_batch(4096 + i, UINT64_C(14695981039346656037) + (uint64_t)i * 65537);
        }
        const uint64_t elapsed = ticks() - start;
        printf("swift-indexed value=%" PRIu64 " ns=%" PRIu64 "\n", proof, elapsed);
    }
    return 0;
}
