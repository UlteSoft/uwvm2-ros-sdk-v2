/** @file posix.c
 *  @brief Implement R's temporary-file and process hooks for WASI Preview 1.
 */
#include "posix.h"
#include <errno.h>
#include <fcntl.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <wasi/api.h>

FILE *popen(const char *command, const char *mode)
{
    (void)command;
    (void)mode;
    errno = ENOSYS;
    return NULL;
}

int pclose(FILE *stream)
{
    (void)stream;
    errno = ENOSYS;
    return -1;
}

int system(const char *command)
{
    if (!command) return 0;
    errno = ENOSYS;
    return -1;
}

int dup(int fd)
{
    (void)fd;
    errno = ENOSYS;
    return -1;
}

char *getlogin(void)
{
    errno = ENOSYS;
    return NULL;
}

/** @brief Create a unique file using the caller's preopened directory and WASI entropy. */
int mkstemp(char *pattern)
{
    static const char alphabet[] = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    size_t length = strlen(pattern);
    if (length < 6 || strcmp(pattern + length - 6, "XXXXXX")) {
        errno = EINVAL;
        return -1;
    }
    char *suffix = pattern + length - 6;
    for (unsigned attempt = 0; attempt < 128; ++attempt) {
        unsigned char random[6];
        __wasi_errno_t error = __wasi_random_get(random, sizeof random);
        if (error) {
            errno = (int)error;
            return -1;
        }
        for (unsigned i = 0; i < sizeof random; ++i)
            suffix[i] = alphabet[random[i] % (sizeof alphabet - 1)];
        int fd = open(pattern, O_CREAT | O_EXCL | O_RDWR, 0600);
        if (fd >= 0 || errno != EEXIST) return fd;
    }
    errno = EEXIST;
    return -1;
}
