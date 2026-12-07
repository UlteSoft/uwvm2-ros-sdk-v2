#define _POSIX_C_SOURCE 200809L
#define BUILD_LEFT
#include "exchange.h"
#include <stdlib.h>
#include <string.h>

__attribute__((objc_root_class))
@interface LeftBuffers
+ (char *)copyText;
+ (void)consume:(char *)text;
@end

@implementation LeftBuffers
+ (char *)copyText {
    return strdup("from left");
}
+ (void)consume:(char *)text {
    CHECK(text && strcmp(text, "from right") == 0);
    free(text);
}
@end

char *left_text(void) {
    return [LeftBuffers copyText];
}
void left_consume(char *text) {
    [LeftBuffers consume:text];
}
size_t left_pages(void) {
    return __builtin_wasm_memory_size(0);
}
void left_frame(unsigned char *outer, unsigned char *block) {
    unsigned char middle[64];
    memset(middle, 0x42, sizeof(middle));
    right_callback(outer, middle, block);
    for (size_t i = 0; i < sizeof(middle); ++i)
        CHECK(middle[i] == 0x42);
}
void left_leaf(unsigned char *frame, unsigned char *block) {
    CHECK(frame[0] == 0x53 && block[0] == 23);
    frame[1] = 0x64;
    block[0] += 19;
}

#ifdef __cplusplus
unsigned char *left_new(void) {
    return new unsigned char[37]();
}
void left_delete(unsigned char *bytes) {
    CHECK(bytes && bytes[36] == 42);
    delete[] bytes;
}
#endif
