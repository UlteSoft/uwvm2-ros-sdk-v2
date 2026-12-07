/** @file posix.h
 *  @brief Declare the Unix runtime adapters used by GNU R on WASI Preview 1.
 */
#ifndef WROS_R_POSIX_H
#define WROS_R_POSIX_H
#include <stdio.h>
#ifdef __cplusplus
extern "C" {
#endif
FILE *popen(const char *, const char *);
int pclose(FILE *);
int system(const char *);
int dup(int);
char *getlogin(void);
int mkstemp(char *);
#ifdef __cplusplus
}
#endif
#endif
