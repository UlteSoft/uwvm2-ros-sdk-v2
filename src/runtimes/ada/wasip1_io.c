/** @file WASIp1 streams used by GNAT's small Ada runtime. */
#include <stdint.h>
#include <stdio.h>

static FILE *output_stream(int channel) {
    return channel ? stderr : stdout;
}

/** Write the integer representation used by System.IO.Put. */
void __wros_gnat_put_int(int channel, int value) {
    fprintf(output_stream(channel), "%d", value);
}

/** Write one Ada Character to the selected standard stream. */
void __wros_gnat_put_char(int channel, int character) {
    fputc(character, output_stream(channel));
}

/** Write a length-delimited Ada string, including embedded NUL characters. */
void __wros_gnat_put_string(int channel, const char *text, uint32_t bytes) {
    fwrite(text, 1, bytes, output_stream(channel));
}

/** Report an unhandled Ada exception before the GNAT last-chance handler traps. */
void __gnat_put_exception(const char *message, uint32_t bytes, uint32_t line) {
    if (bytes)
        fwrite(message, 1, bytes, stderr);
    if (line)
        fprintf(stderr, ":%u", (unsigned)line);
    fputc('\n', stderr);
    fflush(stderr);
}

/** Terminate the non-propagating GNAT runtime with an Ada string of known length. */
_Noreturn void __wros_gnat_raise(const char *message, int length) {
    __gnat_put_exception(message, (uint32_t)length, 0);
    __builtin_trap();
}
