/** @file project.c
 *  @brief Provide read-only PHP streams for files embedded in the Wasm command.
 */
#include "project.h"
#include "main/php_memory_streams.h"
#include <stdint.h>
#include <string.h>
#include <sys/stat.h>

#define PROJECT_ROOT "wros://project/"
#define ROOT_LEN (sizeof(PROJECT_ROOT) - 1)

/* The source offset and size of memory.init are i32 for both guest ABIs. */
extern void wrphp_project_read(void *destination, uint32_t source, uint32_t size);

typedef struct {
    uint32_t offset;
    uint32_t size;
} project_file;

static HashTable files;
static project_file *locations;
static bool registered;

/* Return a normalized wrapper path. Traversal above the project has no entry. */
static zend_string *canonical_name(const char *name)
{
    if (strncmp(name, PROJECT_ROOT, ROOT_LEN) != 0) {
        return NULL;
    }
    zend_string *key = zend_string_alloc(strlen(name), 0);
    char *out = ZSTR_VAL(key);
    size_t length = ROOT_LEN;
    memcpy(out, PROJECT_ROOT, length);
    const char *p = name + ROOT_LEN;
    while (*p) {
        while (*p == '/') {
            ++p;
        }
        const char *begin = p;
        while (*p && *p != '/') {
            ++p;
        }
        size_t n = (size_t)(p - begin);
        if (n == 0 || (n == 1 && begin[0] == '.')) {
            continue;
        }
        if (n == 2 && begin[0] == '.' && begin[1] == '.') {
            if (length == ROOT_LEN) {
                zend_string_release(key);
                return NULL;
            }
            while (length > ROOT_LEN && out[length - 1] != '/') {
                --length;
            }
            if (length > ROOT_LEN) {
                --length;
            }
            continue;
        }
        if (length > ROOT_LEN) {
            out[length++] = '/';
        }
        memcpy(out + length, begin, n);
        length += n;
    }
    ZSTR_LEN(key) = length;
    out[length] = '\0';
    return key;
}

static php_stream *open_file(php_stream_wrapper *wrapper, const char *path, const char *mode,
                             int options, zend_string **opened_path, php_stream_context *context STREAMS_DC)
{
    if (strcmp(mode, "r") && strcmp(mode, "rb")) {
        return NULL;
    }
    zend_string *key = canonical_name(path);
    if (!key) {
        return NULL;
    }
    project_file *file = zend_hash_find_ptr(&files, key);
    php_stream *stream = NULL;
    if (file) {
        zend_string *content = zend_string_alloc(file->size, 0);
        wrphp_project_read(ZSTR_VAL(content), file->offset, file->size);
        ZSTR_VAL(content)[file->size] = '\0';
        stream = php_stream_memory_open(TEMP_STREAM_READONLY, content);
        zend_string_release(content);
        if (stream && opened_path) {
            *opened_path = zend_string_copy(key);
        }
    }
    zend_string_release(key);
    return stream;
}

static int stat_file(php_stream_wrapper *wrapper, const char *path, int flags,
                     php_stream_statbuf *statbuf, php_stream_context *context)
{
    zend_string *key = canonical_name(path);
    if (!key) {
        return FAILURE;
    }
    project_file *file = zend_hash_find_ptr(&files, key);
    zend_string_release(key);
    if (!file) {
        return FAILURE;
    }
    memset(statbuf, 0, sizeof(*statbuf));
    statbuf->sb.st_mode = S_IFREG | 0444;
    statbuf->sb.st_size = file->size;
    return SUCCESS;
}

static const php_stream_wrapper_ops project_ops = {
    .stream_opener = open_file, .url_stat = stat_file, .label = "Embedded WROS project"
};
static php_stream_wrapper project_wrapper = {.wops = &project_ops, .is_url = 0};

void wrphp_project_close(void)
{
    if (registered) {
        zend_string *scheme = zend_string_init("wros", 4, 0);
        php_unregister_url_stream_wrapper_volatile(scheme);
        zend_string_release(scheme);
        registered = false;
    }
    if (locations) {
        zend_hash_destroy(&files);
        efree(locations);
        locations = NULL;
    }
}

zend_result wrphp_project_open(zend_string **entry)
{
    struct {
        char magic[8];
        uint32_t size;
        uint32_t count;
    } header;
    *entry = NULL;
    wrphp_project_read(&header, 0, sizeof(header));
    uint32_t cursor = sizeof(header);
    if (memcmp(header.magic, "WRPHP1\0", sizeof(header.magic)) || header.size < cursor ||
        header.count > (header.size - cursor) / 9) {
        return FAILURE;
    }
    if (!header.count) {
        return header.size == cursor ? SUCCESS : FAILURE;
    }
    locations = safe_emalloc(header.count, sizeof(*locations), 0);
    zend_hash_init(&files, header.count, NULL, NULL, 0);
    for (uint32_t i = 0; i < header.count; ++i) {
        uint32_t lengths[2];
        if (header.size - cursor < sizeof(lengths)) {
            goto invalid;
        }
        wrphp_project_read(lengths, cursor, sizeof(lengths));
        cursor += sizeof(lengths);
        uint32_t n = lengths[0], size = lengths[1];
        if (!n || n >= MAXPATHLEN - ROOT_LEN || n > header.size - cursor ||
            size > header.size - cursor - n) {
            goto invalid;
        }
        zend_string *key = zend_string_alloc(ROOT_LEN + n, 0);
        memcpy(ZSTR_VAL(key), PROJECT_ROOT, ROOT_LEN);
        wrphp_project_read(ZSTR_VAL(key) + ROOT_LEN, cursor, n);
        ZSTR_VAL(key)[ROOT_LEN + n] = '\0';
        cursor += n;
        locations[i] = (project_file){cursor, size};
        cursor += size;
        zend_string *canonical = canonical_name(ZSTR_VAL(key));
        bool valid = canonical && zend_string_equals(key, canonical) &&
                     zend_hash_add_ptr(&files, key, &locations[i]);
        if (canonical) {
            zend_string_release(canonical);
        }
        if (valid && !i) {
            *entry = zend_string_copy(key);
        }
        zend_string_release(key);
        if (!valid) {
            goto invalid;
        }
    }
    if (cursor == header.size) {
        zend_string *scheme = zend_string_init("wros", 4, 0);
        registered = php_register_url_stream_wrapper_volatile(scheme, &project_wrapper) == SUCCESS;
        zend_string_release(scheme);
        if (registered) {
            return SUCCESS;
        }
    }
invalid:
    if (*entry) {
        zend_string_release(*entry);
        *entry = NULL;
    }
    wrphp_project_close();
    return FAILURE;
}
