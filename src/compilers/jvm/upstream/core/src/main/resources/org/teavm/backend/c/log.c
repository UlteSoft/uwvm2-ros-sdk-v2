#include "log.h"
#include <inttypes.h>
#include <stdio.h>

static void teavm_writeCodePoint(FILE* stream, uint32_t value) {
    if (value > 0x10FFFF || (value >= 0xD800 && value <= 0xDFFF)) {
        value = 0xFFFD;
    }
    if (value < 0x80) {
        fputc((int)value, stream);
    } else if (value < 0x800) {
        fputc(0xC0 | (value >> 6), stream);
        fputc(0x80 | (value & 0x3F), stream);
    } else if (value < 0x10000) {
        fputc(0xE0 | (value >> 12), stream);
        fputc(0x80 | ((value >> 6) & 0x3F), stream);
        fputc(0x80 | (value & 0x3F), stream);
    } else {
        fputc(0xF0 | (value >> 18), stream);
        fputc(0x80 | ((value >> 12) & 0x3F), stream);
        fputc(0x80 | ((value >> 6) & 0x3F), stream);
        fputc(0x80 | (value & 0x3F), stream);
    }
}

void teavm_printString(char16_t* string) {
    while (*string) {
        uint32_t code = *string++;
        if (code >= 0xD800 && code <= 0xDBFF && *string >= 0xDC00 && *string <= 0xDFFF) {
            code = 0x10000 + ((code - 0xD800) << 10) + (*string++ - 0xDC00);
        }
        teavm_writeCodePoint(stderr, code);
    }
}

void teavm_printWString(wchar_t* string) {
    while (*string) teavm_writeCodePoint(stderr, (uint32_t)*string++);
}

void teavm_printInt(int32_t value) {
    fprintf(stderr, "%" PRId32, value);
}

void teavm_logchar(int32_t value) {
    fputc((unsigned char)value, stdout);
}

void teavm_log_stderr_byte(int32_t value) {
    fputc((unsigned char)value, stderr);
}

void teavm_logCodePoint(int32_t value) {
    teavm_writeCodePoint(stdout, (uint32_t)value);
}
