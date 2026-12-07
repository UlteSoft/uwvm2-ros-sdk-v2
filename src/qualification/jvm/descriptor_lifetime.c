/* Exercise the TeaVM collector with its normal object allocator. Interpose only
 * within memory.c so descriptor pressure and cleanup can be observed directly. */
#include <malloc.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

enum { object_size = 32 };
static void *metadata[16];
static unsigned slabs, objects;
static size_t metadata_limit = SIZE_MAX;
static int refuse_object;

static void *metadata_malloc(size_t size) {
    if (size > metadata_limit) return NULL;
    if (slabs == sizeof(metadata) / sizeof(metadata[0])) abort();
    void *p = malloc(size);
    if (p) metadata[slabs++] = p;
    return p;
}

static void *object_calloc(size_t count, size_t size) {
    if (refuse_object) return NULL;
    if (count != 1 || size != object_size) abort();
    void *p = calloc(count, size);
    if (p) ++objects;
    return p;
}

static void observed_free(void *p) {
    for (unsigned i = 0; i < slabs; ++i) {
        if (metadata[i] == p) {
            metadata[i] = metadata[--slabs];
            free(p);
            return;
        }
    }
    if (!objects) abort();
    for (unsigned i = 0; i < object_size; ++i) {
        if (((unsigned char *)p)[i] != 0) abort();
    }
    --objects;
    free(p);
}

#define malloc metadata_malloc
#define calloc object_calloc
#define free observed_free
#include "memory.c"
#undef free
#undef calloc
#undef malloc

static unsigned char *object(void) {
    unsigned char *p = wros_jvm_alloc(object_size);
    if (!p) abort();
    for (unsigned i = 0; i < object_size; ++i) {
        if (p[i] != 0) abort();
        p[i] = (unsigned char)(i + 1);
    }
    return p;
}

static void keep(void *p) {
    if (!wros_jvm_enqueue(p) || wros_jvm_pop() != p || wros_jvm_enqueue(p)) abort();
}

int main(void) {
    teavm_initHeap(4096, 1048576);
    int32_t budget = wros_jvm_freebytes();
    enum { count = 3 * java_descriptors_per_slab + 1 };
    unsigned char *items[count];
    for (unsigned round = 0; round < 3; ++round) {
        for (unsigned i = 0; i < count; ++i) items[i] = object();
        if (slabs != 4 || objects != count) return 1;
        unsigned char *first = items[0], *other = items[2 * java_descriptors_per_slab];
        keep(first);
        keep(other);
        wros_jvm_sweep();
        if (slabs != 2 || objects != 2 || first[0] != 1 || other[31] != 32) return 2;
        for (unsigned i = 1; i < java_descriptors_per_slab; ++i) object();
        if (slabs != 2) return 3;
        wros_jvm_sweep();
        if (slabs || objects || wros_jvm_freebytes() != budget) return 4;
    }

    metadata_limit = 0;
    if (wros_jvm_alloc(object_size) || slabs || objects) return 5;
    metadata_limit = sizeof(struct java_descriptor_slab) + sizeof(struct java_descriptor_slot);
    object();
    unsigned char *two = object();
    if (slabs != 2 || objects != 2) return 6;
    keep(two);
    wros_jvm_sweep();
    if (slabs != 1 || objects != 1 || two[15] != 16) return 7;
    wros_jvm_sweep();
    if (slabs || objects) return 8;

    refuse_object = 1;
    if (wros_jvm_alloc(object_size) || slabs || objects || wros_jvm_freebytes() != budget) return 9;
    puts("teavm collector lifetimes ok");
    return 0;
}
