#include <inttypes.h>
#include <stdint.h>
#include <stdio.h>

extern uint32_t parcel_label_hash(const char (*label)[16]);
extern uint32_t parcel_address_bits(void);

int main(void) {
    static const char labels[][16] = {
        "BAY-00008137-LHR", "SEA-00001234-AMS", "AMS-00007021-CDG",
        {'D', 'O', 'C', '\0', 'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L'}
    };
    const uint32_t width = parcel_address_bits();
    if (width != sizeof(void *) * 8u)
        return 1;
    for (size_t i = 0; i < sizeof(labels) / sizeof(labels[0]); ++i) {
        uint32_t hash = parcel_label_hash(&labels[i]);
        printf("label=%zu width=%" PRIu32 " hash=%" PRIu32 "\n", i, width, hash);
    }
    return 0;
}
