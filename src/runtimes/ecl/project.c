/** @file Load a bundled Common Lisp application into its private WASIp1 directory. */
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <limits.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/stat.h>
#include <unistd.h>

extern int __real_cl_boot(int argc, char **argv);
extern void wros_ecl_project_read(void *destination, uint32_t offset, uint32_t length);

static int read_field(uint32_t *position, uint32_t end, void *out, uint32_t length)
{
    if (*position > end || length > end - *position) {
        errno = EINVAL;
        return -1;
    }
    wros_ecl_project_read(out, *position, length);
    *position += length;
    return 0;
}

static int create_parents(char *name, size_t length)
{
    if (!length || memchr(name, '\0', length) || memchr(name, '\\', length))
        return -1;
    name[length] = '\0';
    for (char *part = name; ; ) {
        char *slash = strchr(part, '/');
        size_t n = slash ? (size_t)(slash - part) : strlen(part);
        if (!n || n > 255 || (n == 1 && part[0] == '.') ||
            (n == 2 && part[0] == '.' && part[1] == '.'))
            return -1;
        if (!slash)
            return 0;
        *slash = '\0';
        if (mkdir(name, 0700) && errno != EEXIST)
            return -1;
        *slash = '/';
        part = slash + 1;
    }
}

static int materialize(char *name, uint32_t *position, uint32_t length)
{
    int fd = open(name, O_WRONLY | O_CREAT | O_EXCL, 0600);
    if (fd < 0)
        return -1;
    unsigned char buffer[4096];
    while (length) {
        uint32_t count = length < sizeof buffer ? length : (uint32_t)sizeof buffer;
        wros_ecl_project_read(buffer, *position, count);
        for (size_t written = 0; written < count; ) {
            ssize_t n = write(fd, buffer + written, count - written);
            if (n < 0 && errno == EINTR)
                continue;
            if (n <= 0) {
                close(fd);
                return -1;
            }
            written += (size_t)n;
        }
        *position += count;
        length -= count;
    }
    return close(fd);
}

/** Return -1 on invalid input, zero for an empty interpreter, or one for a project. */
static int project_entry(char **entry)
{
    struct { char magic[8]; uint32_t size, count; } header;
    wros_ecl_project_read(&header, 0, sizeof header);
    if (memcmp(header.magic, "WROSECL1", 8) || header.size < sizeof header ||
        header.size > 128U * 1024 * 1024 || header.count > (header.size - sizeof header) / 9)
        return -1;
    if (!header.count)
        return header.size == sizeof header ? 0 : -1;
    const char *scratch = getenv("TMPDIR");
    char directory[4096];
    if (!scratch || scratch[0] != '/')
        return -1;
    /* WASIp1 has mkdir but no mkdtemp. Exclusive creation also permits several
       ECL commands to share a caller-provided scratch directory. */
    for (unsigned n = 0; ; ++n) {
        int count = snprintf(directory, sizeof directory, "%s/ecl-%u", scratch, n);
        if (count < 0 || (size_t)count >= sizeof directory)
            return -1;
        if (mkdir(directory, 0700) == 0)
            break;
        if (errno != EEXIST || n == UINT_MAX)
            return -1;
    }
    if (chdir(directory))
        return -1;
    uint32_t pos = sizeof header;
    for (uint32_t i = 0; i < header.count; ++i) {
        uint32_t record[2];
        char name[4096];
        if (read_field(&pos, header.size, record, sizeof record) ||
            record[0] >= sizeof name || read_field(&pos, header.size, name, record[0]) ||
            record[1] > header.size - pos || create_parents(name, record[0]) ||
            materialize(name, &pos, record[1]))
            return -1;
        if (!i) {
            *entry = malloc(record[0] + 3);
            if (!*entry)
                return -1;
            memcpy(*entry, "./", 2);
            memcpy(*entry + 2, name, record[0] + 1);
        }
    }
    return pos == header.size ? 1 : -1;
}

/** Preserve ECL's native command-line semantics for an unfilled interpreter. */
int __wrap_cl_boot(int argc, char **argv)
{
    char *entry = NULL;
    int status = project_entry(&entry);
    if (!status)
        return __real_cl_boot(argc, argv);
    if (status < 0 || argc < 1 || argc > INT_MAX - 3) {
        fputs("ecl: could not open the embedded project in its WASIp1 working directory\n", stderr);
        exit(1);
    }
    char **args = calloc((size_t)argc + 4, sizeof(*args));
    if (!args)
        exit(1);
    args[0] = argv[0];
    args[1] = "-norc";
    args[2] = "-shell";
    args[3] = entry;
    memcpy(args + 4, argv + 1, (size_t)(argc - 1) * sizeof(*args));
    int result = __real_cl_boot(argc + 3, args);
#ifdef WROS_ROBOT_STATE
    extern void wros_ecl_register_session(void);
    if (result) wros_ecl_register_session();
#endif
    return result;
}
