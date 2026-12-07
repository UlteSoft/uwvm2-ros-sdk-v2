/* Materialize the embedded R project in a private WASI directory before startup. */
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

extern void wros_r_project_read(void *, uint32_t, uint32_t);
extern char *mkdtemp(char *);

/* Keep the literal filename through R's Unix shell-front-end argument decoder. */
char *wros_r_project_entry;

static int malformed(void)
{
    errno = EINVAL;
    return -1;
}

static int take(uint32_t *at, uint32_t total, void *buf, uint32_t size)
{
    if (*at > total || size > total - *at)
        return malformed();
    wros_r_project_read(buf, *at, size);
    *at += size;
    return 0;
}

static int prepare_path(char *name, size_t size)
{
    if (!size || memchr(name, '\0', size) || memchr(name, '\\', size))
        return malformed();
    name[size] = '\0';
    for (char *part = name; ; ) {
        char *slash = strchr(part, '/');
        size_t length = slash ? (size_t)(slash - part) : strlen(part);
        if (!length || length > 255 || (length == 1 && *part == '.') ||
            (length == 2 && part[0] == '.' && part[1] == '.'))
            return malformed();
        if (!slash)
            return 0;
        *slash = '\0';
        if (mkdir(name, 0700) && errno != EEXIST)
            return -1;
        *slash = '/';
        part = slash + 1;
    }
}

static int write_file(const char *name, uint32_t *at, uint32_t length)
{
    int fd = open(name, O_WRONLY | O_CREAT | O_EXCL, 0600);
    if (fd < 0)
        return -1;
    unsigned char buf[8192];
    while (length) {
        uint32_t n = length < sizeof buf ? length : sizeof buf;
        wros_r_project_read(buf, *at, n);
        for (size_t written = 0; written < n; ) {
            ssize_t amount = write(fd, buf + written, n - written);
            if (amount <= 0) {
                int err = amount < 0 ? errno : EIO;
                if (err == EINTR) continue;
                close(fd);
                errno = err;
                return -1;
            }
            written += (size_t)amount;
        }
        *at += n;
        length -= n;
    }
    return close(fd);
}

int wros_r_prepare_project(int *argc, char ***argv)
{
    struct { unsigned char magic[8]; uint32_t size, count; } header;
    wros_r_project_read(&header, 0, sizeof header);
    if (memcmp(header.magic, "WROSR1\0", 8) || header.size < sizeof header ||
        header.size > (128u << 20) || header.count > (header.size - sizeof header) / 9)
        return malformed();
    /* The unpopulated release image is also a normal R command, including stdin. */
    if (!header.count)
        return header.size == sizeof header ? 0 : malformed();

    const char *tmp = getenv("TMPDIR");
    char directory[4096];
    if (!tmp || tmp[0] != '/')
        return malformed();
    int len = snprintf(directory, sizeof directory, "%s/project-XXXXXX", tmp);
    if (len < 0 || (size_t)len >= sizeof directory) {
        errno = ENAMETOOLONG;
        return -1;
    }
    if (!mkdtemp(directory) || chdir(directory))
        return -1;

    uint32_t at = sizeof header;
    for (uint32_t i = 0; i < header.count; ++i) {
        uint32_t record[2];
        char name[4096];
        if (take(&at, header.size, record, sizeof record) || record[0] >= sizeof name ||
            take(&at, header.size, name, record[0]) || header.size - at < record[1])
            return malformed();
        if (prepare_path(name, record[0]) || write_file(name, &at, record[1]))
            return -1;
        if (i == 0) {
            /* A leading ./ also keeps a filename beginning with '-' out of R's options. */
            wros_r_project_entry = malloc(record[0] + 3);
            if (!wros_r_project_entry)
                return -1;
            strcpy(wros_r_project_entry, "./");
            memcpy(wros_r_project_entry + 2, name, record[0] + 1);
        }
    }
    if (at != header.size || *argc < 0 || *argc > INT_MAX - 6)
        return malformed();
    const int nargs = *argc > 0 ? *argc - 1 : 0;
    char **av = calloc((size_t)nargs + 7, sizeof *av);
    if (!av)
        return -1;
    av[0] = "R";
    av[1] = "--vanilla";
    av[2] = "--no-echo";
    av[3] = "-f";
    av[4] = wros_r_project_entry;
    av[5] = "--args";
    if (nargs)
        memcpy(av + 6, *argv + 1, (size_t)nargs * sizeof *av);
    *argc = nargs + 6;
    *argv = av;
    return 0;
}
