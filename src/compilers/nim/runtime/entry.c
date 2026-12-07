/* Enter Nim through the selected WASIp1 C runtime. */
#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>
#include <wasi/api.h>

void NimMain(void);
int cmdCount;
char **cmdLine;

int main(void)
{
    size_t argc = 0;
    size_t buf_size = 0;
    if (__wasi_args_sizes_get(&argc, &buf_size) == __WASI_ERRNO_SUCCESS && argc > 0) {
        char *buf = (char *)malloc(buf_size ? buf_size : 1);
        char **argv = (char **)calloc(argc + 1, sizeof(char *));
        if (buf && argv && __wasi_args_get((uint8_t **)argv, (uint8_t *)buf) == __WASI_ERRNO_SUCCESS) {
            cmdCount = (int)argc;
            cmdLine = argv;
        }
    }
    NimMain();
    return 0;
}
