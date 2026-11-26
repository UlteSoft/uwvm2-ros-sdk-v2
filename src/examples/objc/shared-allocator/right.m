#define _POSIX_C_SOURCE 200809L
#include "exchange.h"
#include <errno.h>
#include <malloc.h>
#include <stdlib.h>
#include <string.h>

__attribute__((objc_root_class))
@interface RightBuffers
+ (void)exchange;
@end

@implementation RightBuffers
+ (void)exchange {
    char *text = left_text();
    CHECK(text && strcmp(text, "from left") == 0);
    size_t before = left_pages();
    /* The plan leaves at most two MiB for allocations in initial memory. */
    char *grown = (char *)realloc(text, 3u * 1024 * 1024);
    CHECK(grown && strcmp(grown, "from left") == 0);
    CHECK(left_pages() > before && left_pages() == __builtin_wasm_memory_size(0));
    grown[3u * 1024 * 1024 - 1] = 19;
    free(grown);
    left_consume(strdup("from right"));

    unsigned char *block = (unsigned char *)calloc(32, 1);
    CHECK(block && malloc_usable_size(block) >= 32);
    for (size_t i = 0; i < 32; ++i)
        CHECK(block[i] == 0);
    /* The owner is bounded at 16 MiB. A failed realloc retains the old block. */
    volatile size_t too_large = 24u * 1024 * 1024;
    errno = 0;
    CHECK(realloc(block, too_large) == NULL && errno == ENOMEM && block[0] == 0);
    errno = 0;
    void *volatile refused = calloc(too_large, 1);
    CHECK(refused == NULL && errno == ENOMEM);
    block[0] = 23;
    unsigned char outer[96];
    memset(outer, 0x31, sizeof(outer));
    left_frame(outer, block);
    for (size_t i = 0; i < sizeof(outer); ++i)
        CHECK(outer[i] == 0x31);
    CHECK(block[0] == 42);
    free(block);

    void *aligned = aligned_alloc(256, 512);
    CHECK(aligned && ((uintptr_t)aligned & 255) == 0);
    free(aligned);
    CHECK(posix_memalign(&aligned, 128, 17) == 0 && ((uintptr_t)aligned & 127) == 0);
    free(aligned);
    block = (unsigned char *)malloc(32);
    CHECK(block);
    aligned = block;
    errno = ERANGE;
    CHECK(posix_memalign(&aligned, 3, 17) == EINVAL && aligned == block && errno == ERANGE);
    free(block);
    free(malloc(0));
    free(calloc(0, 16));
    free(realloc(NULL, 32));
    free(NULL);

#ifdef __cplusplus
    unsigned char *array = left_new();
    CHECK(array && array[36] == 0);
    delete[] array;
    array = new unsigned char[37];
    array[36] = 42;
    left_delete(array);
#endif
}
@end

void right_run(void) {
    [RightBuffers exchange];
}
void right_callback(unsigned char *outer, unsigned char *middle, unsigned char *block) {
    unsigned char inner[48];
    memset(inner, 0x53, sizeof(inner));
    CHECK(outer[0] == 0x31 && middle[0] == 0x42);
    left_leaf(inner, block);
    CHECK(inner[1] == 0x64 && inner[47] == 0x53 && middle[63] == 0x42 && outer[95] == 0x31);
}
