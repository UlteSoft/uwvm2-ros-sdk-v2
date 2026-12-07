/**
 * @file volume.c
 * @brief Mount the interpreter library and the user's original files as a read-only Tcl filesystem.
 * Paths outside the volume retain their WASIp1 semantics.
 */
#include "tcl.h"
#include <errno.h>
#include <fcntl.h>
#include <limits.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/stat.h>
#include <unistd.h>

#define VOLUME "wrtcl:/"
#define DIRECTORY UINT32_MAX

extern void wrtcl_bundle_read(void *dst, uint32_t offset, uint32_t bytes);

struct table {
    const unsigned char *base;
    uint32_t count;
    uint32_t entry;
};
struct item {
    const char *path;
    const unsigned char *bytes;
    uint32_t size;
};
struct stream {
    struct item file;
    Tcl_WideInt position;
    Tcl_Channel channel;
    Tcl_TimerToken timer;
};
static struct table library, project;

static uint32_t word(const unsigned char *p)
{
    uint32_t value;
    memcpy(&value, p, sizeof(value));
    return value; /* Wasm linear memory is little endian. */
}

static struct item record(const struct table *table, uint32_t index)
{
    const unsigned char *row = table->base + 8 + 12 * index;
    struct item file = {(const char *)table->base + word(row),
                        table->base + word(row + 4), word(row + 8)};
    return file;
}

static int read_table(struct table *table, const unsigned char *bytes, uint32_t length)
{
    if (length < 8) return 0;
    uint32_t count = word(bytes), entry = word(bytes + 4);
    if (!count || count > (length - 8) / 12 || (entry != DIRECTORY && entry >= count)) return 0;
    table->base = bytes;
    table->count = count;
    table->entry = entry;
    uint32_t end = 8 + 12 * count;
    const char *previous = NULL;
    for (uint32_t i = 0; i < count; ++i) {
        const unsigned char *row = bytes + 8 + 12 * i;
        uint32_t name = word(row), data = word(row + 4), size = word(row + 8);
        if (name != end || data <= name || data > length || bytes[data - 1] ||
            memchr(bytes + name, 0, data - name - 1) || (size != DIRECTORY && size > length - data))
            return 0;
        const char *path = (const char *)bytes + name;
        if (previous ? strcmp(previous, path) >= 0 : (*path || size != DIRECTORY)) return 0;
        if (i == entry && size == DIRECTORY) return 0;
        previous = path;
        end = data + (size == DIRECTORY ? 0 : size);
    }
    return end == length;
}

static int lookup(const struct table *table, const char *name, struct item *found)
{
    uint32_t first = 0, last = table->count;
    while (first < last) {
        uint32_t mid = first + (last - first) / 2;
        struct item file = record(table, mid);
        int order = strcmp(file.path, name);
        if (!order) {
            *found = file;
            return 1;
        }
        if (order < 0) first = mid + 1;
        else last = mid;
    }
    return 0;
}

static int path_in_volume(Tcl_Obj *path, ClientData *internal)
{
    return strncmp(Tcl_GetString(path), VOLUME, sizeof(VOLUME) - 1) ? -1 : TCL_OK;
}

static Tcl_Obj *volumes(void) { return Tcl_NewStringObj(VOLUME, -1); }
static Tcl_Obj *separator(Tcl_Obj *path) { return Tcl_NewStringObj("/", 1); }

static int find_file(Tcl_Obj *path, struct item *file, const struct table **table)
{
    Tcl_Obj *normal = Tcl_FSGetNormalizedPath(NULL, path);
    if (normal) {
        const char *name = Tcl_GetString(normal);
        if (!strncmp(name, VOLUME, sizeof(VOLUME) - 1)) {
            name += sizeof(VOLUME) - 1;
            if (!*name) {
                *file = (struct item){"", NULL, DIRECTORY};
                *table = NULL;
                return 1;
            }
            if ((!strncmp(name, "lib", 3) || !strncmp(name, "app", 3)) &&
                    (name[3] == '/' || !name[3])) {
                *table = name[0] == 'l' ? &library : &project;
                if (lookup(*table, name + (name[3] ? 4 : 3), file)) return 1;
            }
        }
    }
    Tcl_SetErrno(ENOENT);
    return 0;
}

static int file_stat(Tcl_Obj *path, Tcl_StatBuf *out)
{
    struct item file;
    const struct table *table;
    if (!find_file(path, &file, &table)) return -1;
    memset(out, 0, sizeof(*out));
    out->st_mode = file.size == DIRECTORY ? S_IFDIR | 0555 : S_IFREG | 0444;
    out->st_nlink = 1;
    out->st_size = file.size == DIRECTORY ? 0 : file.size;
    return 0;
}

static int file_access(Tcl_Obj *path, int mode)
{
    struct item file;
    const struct table *table;
    if (!find_file(path, &file, &table)) return -1;
    if ((mode & W_OK) || ((mode & X_OK) && file.size != DIRECTORY)) {
        Tcl_SetErrno(EACCES);
        return -1;
    }
    return 0;
}

static int channel_read(ClientData state, char *buffer, int requested, int *error)
{
    struct stream *s = state;
    if (s->position >= s->file.size || requested == 0) return 0;
    uint32_t left = s->file.size - (uint32_t)s->position;
    uint32_t count = (uint32_t)requested < left ? (uint32_t)requested : left;
    memcpy(buffer, s->file.bytes + s->position, count);
    s->position += count;
    return (int)count;
}

static Tcl_WideInt seek_position(struct stream *s, Tcl_WideInt offset, int origin, int *error)
{
    Tcl_WideInt base;
    if (origin == SEEK_SET) base = 0;
    else if (origin == SEEK_CUR) base = s->position;
    else if (origin == SEEK_END) base = s->file.size;
    else { *error = EINVAL; return -1; }
    if (offset < -base) { *error = EINVAL; return -1; }
    if (offset > INT64_MAX - base) { *error = EOVERFLOW; return -1; }
    return base + offset;
}

static Tcl_WideInt channel_wide_seek(ClientData state, Tcl_WideInt delta, int whence, int *error)
{
    struct stream *s = state;
    Tcl_WideInt position = seek_position(s, delta, whence, error);
    if (position >= 0) s->position = position;
    return position;
}

static int channel_seek(ClientData state, long delta, int whence, int *error)
{
    struct stream *s = state;
    Tcl_WideInt position = seek_position(s, delta, whence, error);
    if (position > INT_MAX) { *error = EOVERFLOW; return -1; }
    if (position >= 0) s->position = position;
    return (int)position;
}

static void readable(ClientData state)
{
    struct stream *s = state;
    /* Notification may close the channel. Its close callback cancels this timer. */
    s->timer = Tcl_CreateTimerHandler(0, readable, s);
    Tcl_NotifyChannel(s->channel, TCL_READABLE);
}

static void channel_watch(ClientData state, int mask)
{
    struct stream *s = state;
    if (s->timer) Tcl_DeleteTimerHandler(s->timer);
    s->timer = (mask & TCL_READABLE) ? Tcl_CreateTimerHandler(0, readable, s) : NULL;
}

static int channel_close(ClientData state, Tcl_Interp *interp)
{
    struct stream *s = state;
    if (s->timer) Tcl_DeleteTimerHandler(s->timer);
    free(s);
    return 0;
}

static int channel_handle(ClientData state, int direction, ClientData *handle) { return TCL_ERROR; }

static const Tcl_ChannelType reader = {
    .typeName = "wrtcl", .version = TCL_CHANNEL_VERSION_5,
    .closeProc = channel_close, .inputProc = channel_read,
    .seekProc = channel_seek, .wideSeekProc = channel_wide_seek,
    .watchProc = channel_watch, .getHandleProc = channel_handle
};

static Tcl_Channel open_file(Tcl_Interp *interp, Tcl_Obj *path, int mode, int permissions)
{
    struct item file;
    const struct table *table;
    if (!find_file(path, &file, &table)) goto error;
    if ((mode & O_ACCMODE) != O_RDONLY || (mode & (O_CREAT | O_TRUNC | O_APPEND))) Tcl_SetErrno(EROFS);
    else if (file.size == DIRECTORY) Tcl_SetErrno(EISDIR);
    else {
        struct stream *s = calloc(1, sizeof(*s));
        if (s) {
            char name[32];
            snprintf(name, sizeof(name), "wrtcl%p", (void *)s);
            s->file = file;
            s->channel = Tcl_CreateChannel(&reader, name, s, TCL_READABLE);
            return s->channel;
        }
        Tcl_SetErrno(ENOMEM);
    }
error:
    if (interp)
        Tcl_SetObjResult(interp, Tcl_ObjPrintf("cannot open %s: %s", Tcl_GetString(path), Tcl_PosixError(interp)));
    return NULL;
}

static int matches(const char *leaf, uint32_t size, const char *pattern, const Tcl_GlobTypeData *types)
{
    int directory = size == DIRECTORY;
    if (types && (types->macType || types->macCreator || (types->perm & TCL_GLOB_PERM_W) ||
            ((types->perm & TCL_GLOB_PERM_X) && !directory) ||
            (types->type && !(types->type & (directory ? TCL_GLOB_TYPE_DIR : TCL_GLOB_TYPE_FILE))))) return 0;
    if (pattern) {
        int hidden = types && (types->perm & TCL_GLOB_PERM_HIDDEN);
        if (hidden && *leaf != '.') return 0;
        if (!hidden && *leaf == '.' && pattern[0] != '.' &&
                !(pattern[0] == '\\' && pattern[1] == '.')) return 0;
        return Tcl_StringMatch(leaf, pattern);
    }
    return !types || !(types->perm & TCL_GLOB_PERM_HIDDEN) || *leaf == '.';
}

static int append_name(Tcl_Interp *interp, Tcl_Obj *list, Tcl_Obj *directory, const char *name)
{
    Tcl_Obj *tail = Tcl_NewStringObj(name, -1);
    Tcl_IncrRefCount(tail);
    Tcl_Obj *joined = Tcl_FSJoinToPath(directory, 1, &tail);
    int result = Tcl_ListObjAppendElement(interp, list, joined);
    Tcl_DecrRefCount(tail);
    return result;
}

static int match_in(Tcl_Interp *interp, Tcl_Obj *list, Tcl_Obj *path, const char *pattern, Tcl_GlobTypeData *types)
{
    struct item parent;
    const struct table *table;
    if (!find_file(path, &parent, &table)) return TCL_OK;
    if (!pattern) {
        const char *tail = strrchr(parent.path, '/');
        return matches(tail ? tail + 1 : parent.path, parent.size, NULL, types)
            ? Tcl_ListObjAppendElement(interp, list, path) : TCL_OK;
    }
    if (parent.size != DIRECTORY) return TCL_OK;
    if (!table) {
        const char *roots[] = {"app", "lib"};
        for (unsigned i = 0; i < 2; ++i)
            if (matches(roots[i], DIRECTORY, pattern, types) && append_name(interp, list, path, roots[i]) != TCL_OK)
                return TCL_ERROR;
        return TCL_OK;
    }
    size_t prefix = strlen(parent.path);
    for (uint32_t i = 1; i < table->count; ++i) {
        struct item child = record(table, i);
        const char *leaf = child.path;
        if (prefix) {
            if (strncmp(leaf, parent.path, prefix) || leaf[prefix] != '/') continue;
            leaf += prefix + 1;
        }
        if (!strchr(leaf, '/') && matches(leaf, child.size, pattern, types) &&
                append_name(interp, list, path, leaf) != TCL_OK) return TCL_ERROR;
    }
    return TCL_OK;
}

static const Tcl_Filesystem volume = {
    .typeName = "wrtcl", .structureLength = sizeof(Tcl_Filesystem), .version = TCL_FILESYSTEM_VERSION_1,
    .pathInFilesystemProc = path_in_volume, .filesystemSeparatorProc = separator,
    .statProc = file_stat, .lstatProc = file_stat, .accessProc = file_access,
    .openFileChannelProc = open_file, .matchInDirectoryProc = match_in, .listVolumesProc = volumes
};

/**
 * @brief Mount the library and project before Tcl executes user code.
 * @param entry Receives the borrowed project-relative entry path, or NULL for a shell.
 * @return TCL_OK if the image has valid tables and the mount succeeded.
 */
int wrtcl_mount(const char **entry)
{
    unsigned char header[20];
    wrtcl_bundle_read(header, 0, sizeof(header));
    uint32_t total = word(header + 8), lib = word(header + 12), app = word(header + 16);
    if (memcmp(header, "WRTCL1\0\0", 8) || total < sizeof(header) || total > INT_MAX ||
            lib > total - sizeof(header) || app != total - sizeof(header) - lib) return TCL_ERROR;
    /* All interpreters and channels borrow this immutable allocation for the life of the command. */
    unsigned char *data = malloc(total - sizeof(header));
    if (!data) return TCL_ERROR;
    wrtcl_bundle_read(data, sizeof(header), total - sizeof(header));
    if (!read_table(&library, data, lib) || !read_table(&project, data + lib, app) ||
            Tcl_FSRegister(NULL, &volume) != TCL_OK) {
        free(data);
        return TCL_ERROR;
    }
    *entry = project.entry == DIRECTORY ? NULL : record(&project, project.entry).path;
    return TCL_OK;
}
