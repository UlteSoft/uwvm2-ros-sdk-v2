#include <inttypes.h>
#include <limits.h>
#include <stdint.h>
#include <stdio.h>

#ifdef __wasm_atomics__
#include <pthread.h>
#endif

extern int64_t wros_swift_checksum(int32_t count);
extern int32_t wros_swift_address_width(void);

#ifdef __wasm_atomics__
struct worker {
    int32_t count;
    int64_t result;
};

static void *run_worker(void *argument) {
    struct worker *work = argument;
    work->result = wros_swift_checksum(work->count);
    return NULL;
}
#endif

int main(void) {
    int64_t total;
#ifdef __wasm_atomics__
    struct worker work = { .count = 32 };
    pthread_t thread;
    if (pthread_create(&thread, NULL, run_worker, &work) != 0 ||
        pthread_join(thread, NULL) != 0) {
        return 2;
    }
    total = work.result;
#else
    total = wros_swift_checksum(32);
#endif
    int32_t width = wros_swift_address_width();
    if (total != 11904 || width != sizeof(void *) * CHAR_BIT) {
        return 1;
    }
    printf("swift-core width=%" PRId32 " proof=%" PRId64 "\n", width, total);
    return 0;
}
