/** @file embedded.c
 *  @brief Map a bounded, immutable project archive into one QuickJS invocation.
 */
#include "embedded.h"
#include <stdint.h>
#include <stdlib.h>
#include <string.h>

extern void wrjs_project_read(void *destination, uint32_t source, uint32_t size);

static char *storage;
static struct wrjs_source *modules;
static uint32_t module_count;

static uint32_t read_u32(const char *p)
{
    uint32_t value;
    memcpy(&value, p, sizeof(value));
    return value;
}

void wrjs_project_close(void)
{
    free(modules);
    free(storage);
    modules = NULL;
    storage = NULL;
    module_count = 0;
}

int wrjs_project_open(struct wrjs_source *entry)
{
    char header[16];
    wrjs_project_read(header, 0, sizeof(header));
    uint32_t size = read_u32(header + 8);
    uint32_t count = read_u32(header + 12);
    if (memcmp(header, "WRJS1\0\0", 8) || size < sizeof(header) ||
        size > 5u * 1024 * 1024 || count == 0 || count > 512)
        return 0;
    uint32_t bytes = size - sizeof(header);
    storage = malloc(bytes);
    modules = calloc(count, sizeof(*modules));
    if (!storage || !modules)
        goto failed;
    wrjs_project_read(storage, sizeof(header), bytes);
    uint32_t pos = 0;
    for (uint32_t i = 0; i < count; ++i) {
        if (bytes - pos < 8)
            goto failed;
        uint32_t name = read_u32(storage + pos);
        uint32_t text = read_u32(storage + pos + 4);
        pos += 8;
        if (!name || name >= bytes - pos || storage[pos + name] ||
            memchr(storage + pos, 0, name))
            goto failed;
        modules[i].name = storage + pos;
        pos += name + 1;
        if (text >= bytes - pos || storage[pos + text])
            goto failed;
        modules[i].text = storage + pos;
        modules[i].size = text;
        pos += text + 1;
    }
    if (pos != bytes)
        goto failed;
    module_count = count;
    *entry = modules[0];
    return 1;
failed:
    wrjs_project_close();
    return 0;
}

int wrjs_project_find(const char *name, struct wrjs_source *source)
{
    for (uint32_t i = 0; i < module_count; ++i) {
        if (!strcmp(name, modules[i].name)) {
            *source = modules[i];
            return 1;
        }
    }
    return 0;
}
