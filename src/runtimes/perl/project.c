/* Start the upstream interpreter on the embedded script and open its declared
 * modules through Perl's scalar layer. The unfilled image is a normal perl CLI. */
#include "EXTERN.h"
#include "perl.h"
#include "project.h"
#include <stdint.h>

struct source_file {
    const char *name;
    size_t name_length;
    const char *source;
    size_t length;
};

#include "wros_perl_core.h"

extern int wros_perl_main(int argc, char **argv);
#ifdef WROS_PERL_ASYNCIFY
extern int uwvm_asyncify_start(int (*entry)(int, char **), int argc, char **argv);
static int run_perl(int argc, char **argv)
{
    return uwvm_asyncify_start(wros_perl_main, argc, argv);
}
#else
#define run_perl wros_perl_main
#endif
extern void wros_perl_project_read(void *destination, uint32_t offset, uint32_t length);
static struct source_file *project;
static uint32_t file_count;

static uint32_t read_u32(const unsigned char *p)
{
    uint32_t value;
    memcpy(&value, p, sizeof(value));
    return value;
}

static int load_project(void)
{
    unsigned char header[16];
    wros_perl_project_read(header, 0, sizeof(header));
    uint32_t total = read_u32(header + 8);
    file_count = read_u32(header + 12);
    if (memcmp(header, "WROSPRL1", 8) || total < sizeof(header) || total > 128U * 1024 * 1024)
        return 0;
    uint32_t remaining = total - sizeof(header);
    if (!file_count)
        return remaining == 0;
    if (file_count > remaining / 10)
        return 0;
    project = calloc(file_count, sizeof(*project));
    unsigned char *cursor = malloc(remaining);
    if (!project || !cursor)
        return 0;
    wros_perl_project_read(cursor, sizeof(header), remaining);
    for (uint32_t i = 0; i < file_count; ++i) {
        if (remaining < 10)
            return 0;
        uint32_t name_length = read_u32(cursor);
        uint32_t length = read_u32(cursor + 4);
        cursor += 8;
        remaining -= 8;
        if (!name_length || name_length >= remaining || cursor[name_length] != 0 ||
            memchr(cursor, 0, name_length))
            return 0;
        project[i].name = (const char *)cursor;
        project[i].name_length = name_length;
        cursor += name_length + 1;
        remaining -= name_length + 1;
        if (length > remaining)
            return 0;
        project[i].source = (const char *)cursor;
        project[i].length = length;
        cursor += length;
        remaining -= length;
    }
    return remaining == 0;
}

PerlIO *wros_perl_open_source(pTHX_ const char *path, size_t length)
{
    const struct source_file *files;
    size_t prefix, count;
    if (length >= sizeof(WROS_PERL_CORE) - 1 && memcmp(path, WROS_PERL_CORE, sizeof(WROS_PERL_CORE) - 1) == 0) {
        prefix = sizeof(WROS_PERL_CORE) - 1;
        files = core_sources;
        count = sizeof(core_sources) / sizeof(*core_sources);
    } else if (length >= sizeof(WROS_PERL_APP) - 1 && memcmp(path, WROS_PERL_APP, sizeof(WROS_PERL_APP) - 1) == 0) {
        prefix = sizeof(WROS_PERL_APP) - 1;
        files = project;
        count = file_count;
    } else {
        errno = ENOENT;
        return NULL;
    }
    for (size_t i = 0; i < count; ++i) {
        const struct source_file *file = &files[i];
        if (length - prefix == file->name_length && memcmp(path + prefix, file->name, file->name_length) == 0) {
            SV *value = newRV_noinc(newSVpvn(file->source, file->length));
            PerlIO *stream = PerlIO_openn(aTHX_ NULL, "r", -1, 0, 0, NULL, 1, &value);
            SvREFCNT_dec(value);
            return stream;
        }
    }
    errno = ENOENT;
    return NULL;
}

int main(int argc, char **argv)
{
    if (!load_project()) {
        static const char message[] = "perl: invalid or oversized embedded project\n";
        (void)PerlLIO_write(2, message, sizeof(message) - 1);
        return 1;
    }
    if (!file_count)
        return run_perl(argc, argv);
    if (argc < 1 || argc > INT_MAX - 2)
        return 1;
    char **command = calloc((size_t)argc + 3, sizeof(*command));
    char *entry = malloc(sizeof(WROS_PERL_APP) + project[0].name_length);
    if (!command || !entry)
        return 1;
    memcpy(entry, WROS_PERL_APP, sizeof(WROS_PERL_APP) - 1);
    memcpy(entry + sizeof(WROS_PERL_APP) - 1, project[0].name, project[0].name_length + 1);
    command[0] = argv[0];
    command[1] = "--";
    command[2] = entry;
    memcpy(command + 3, argv + 1, (size_t)(argc - 1) * sizeof(*command));
    return run_perl(argc + 2, command);
}
