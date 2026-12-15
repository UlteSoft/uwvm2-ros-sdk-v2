/* Validate TSV vectors from robot_state_frames.py on any supported Linux host.
   Link platform/robot_state/projection.c and supply the TSV on standard input. */
#define _POSIX_C_SOURCE 200809L
#include "projection.h"
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int main(void) {
    char *line = NULL;
    size_t capacity = 0;
    unsigned rows = 0, checks = 0;
    while (getline(&line, &capacity, stdin) > 0) {
        ++rows;
        char *profile = strtok(line, "\t");
        char *hex = strtok(NULL, "\t");
        if (!profile || !hex) return 1;
        uint32_t id = (uint32_t)strtoul(profile, NULL, 10);
        size_t length = strlen(hex);
        uint8_t data[15400];
        if (length % 2 || length / 2 > sizeof(data)) return 2;
        for (size_t i = 0; i < length / 2; i++)
            if (sscanf(hex + 2 * i, "%2hhx", &data[i]) != 1) return 3;
        char *field = strtok(NULL, "\t");
        if (!field) return 4;
        for (; field; field = strtok(NULL, "\t")) {
            unsigned key, index, octet;
            double expected;
            if (sscanf(field, "%u,%u,%u,%lf", &key, &index, &octet, &expected) != 4) return 5;
            double actual = wros_state_read(data, (uint32_t)(length / 2), id, key, index, octet);
            if (actual != expected && !(isnan(expected) && isnan(actual))) {
                fprintf(stderr, "row %u field %u index %u byte %u expected %.17g got %.17g\n",
                        rows, key, index, octet, expected, actual);
                return 6;
            }
            ++checks;
        }
    }
    free(line);
    if (ferror(stdin) || !feof(stdin) || !rows || !checks) return 7;
    printf("%u rows %u checks PASS\n", rows, checks);
    return 0;
}
