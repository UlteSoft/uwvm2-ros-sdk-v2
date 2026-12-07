/**
 * @file
 * Resolve Debian Node's external JavaScript builtins inside a relocated SDK.
 *
 * Debian's libnode opens these six distribution files synchronously through
 * libuv during interpreter startup. The SDK passes this library to the private
 * GNU loader for that compiler invocation. The original libuv entry point
 * handles the request and all other paths unchanged.
 */
#define _GNU_SOURCE
#include <dlfcn.h>
#include <errno.h>
#include <fcntl.h>
#include <limits.h>
#include <stdio.h>
#include <string.h>
#include <uv.h>

/** Return a package-relative name for one of the six compiled-in resources. */
static const char *builtin_name(const char *path) {
    static const char prefix[] = "/usr/share/nodejs/";
    static const char *const names[] = {
        "cjs-module-lexer/lexer.js", "cjs-module-lexer/dist/lexer.js",
        "undici/undici-fetch.js", "acorn/dist/acorn.js",
        "acorn-walk/dist/walk.js", "minimatch/dist/cjs/index.bundle.js"
    };
    if (strncmp(path, prefix, sizeof(prefix) - 1) != 0)
        return NULL;
    const char *name = path + sizeof(prefix) - 1;
    for (size_t i = 0; i < sizeof(names) / sizeof(names[0]); ++i)
        if (strcmp(name, names[i]) == 0)
            return names[i];
    return NULL;
}

/** Open pinned Node resources with the same asynchronous ABI as the host libuv. */
__attribute__((visibility("default")))
int uv_fs_open(uv_loop_t *loop, uv_fs_t *request, const char *path,
               int flags, int mode, uv_fs_cb callback) {
    typedef int (*open_function)(uv_loop_t *, uv_fs_t *, const char *, int, int, uv_fs_cb);
    open_function original = (open_function)dlsym(RTLD_NEXT, "uv_fs_open");
    if (original == NULL)
        return -ENOSYS;
    const char *name = NULL;
    if (path && !callback && (flags & (O_ACCMODE | O_CREAT | O_TRUNC)) == O_RDONLY)
        name = builtin_name(path);
    if (!name)
        return original(loop, request, path, flags, mode, callback);

    Dl_info location;
    char private_path[PATH_MAX];
    if (dladdr((const void *)&builtin_name, &location) && location.dli_fname) {
        const char *end = strrchr(location.dli_fname, '/');
        if (end && end - location.dli_fname < PATH_MAX) {
            int size = snprintf(private_path, sizeof(private_path), "%.*s/../js/%s",
                                (int)(end - location.dli_fname), location.dli_fname, name);
            if (size > 0 && (size_t)size < sizeof(private_path))
                return original(loop, request, private_path, flags, mode, callback);
        }
    }
    /* libuv initializes the request on failure so the caller can clean it up. */
    return original(loop, request, "", flags, mode, callback);
}
