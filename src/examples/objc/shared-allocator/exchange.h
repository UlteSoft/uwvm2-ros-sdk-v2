#ifndef SHARED_ALLOCATOR_EXCHANGE_H
#define SHARED_ALLOCATOR_EXCHANGE_H

#include <stddef.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

#define GUEST(module, name) __attribute__((import_module(module), import_name(#name)))
#ifdef BUILD_LEFT
#define LEFT(name)
#define RIGHT(name) GUEST("app.right", name)
#else
#define LEFT(name) GUEST("app.left", name)
#define RIGHT(name)
#endif

#define CHECK(expr) do { if (!(expr)) __builtin_trap(); } while (0)
LEFT(left_text) char *left_text(void);
LEFT(left_consume) void left_consume(char *text);
LEFT(left_frame) void left_frame(unsigned char *outer, unsigned char *block);
LEFT(left_leaf) void left_leaf(unsigned char *frame, unsigned char *block);
LEFT(left_pages) size_t left_pages(void);
RIGHT(right_callback) void right_callback(unsigned char *outer, unsigned char *middle, unsigned char *block);
RIGHT(right_run) void right_run(void);

#ifdef __cplusplus
LEFT(left_new) unsigned char *left_new(void);
LEFT(left_delete) void left_delete(unsigned char *bytes);
}
#endif
#endif
