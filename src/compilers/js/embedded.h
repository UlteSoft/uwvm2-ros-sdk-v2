/** @file embedded.h
 *  @brief Read JavaScript ES modules from the program's passive data segment.
 */
#ifndef WROS_QUICKJS_EMBEDDED_H
#define WROS_QUICKJS_EMBEDDED_H
#include <stddef.h>

/** Source and virtual name remain valid until wrjs_project_close(). */
struct wrjs_source {
    const char *name;
    const char *text;
    size_t size;
};

/** Validate the bundled project and return its first source as the entry point. */
int wrjs_project_open(struct wrjs_source *entry);
/** Look up an ES module by the normalized name supplied by QuickJS. */
int wrjs_project_find(const char *name, struct wrjs_source *source);
/** Release storage for source files after destroying the JavaScript runtime. */
void wrjs_project_close(void);
#endif
