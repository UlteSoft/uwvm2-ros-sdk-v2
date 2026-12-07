/* Copyright (c) UlteSoft. Licensed under the APL-2.0 License. */
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <mono/jit/jit.h>
#include <mono/jit/mono-private-unstable.h>
#include <mono/metadata/assembly.h>
#include <mono/metadata/class.h>
#include <mono/metadata/loader.h>
#include <mono/metadata/object.h>
#include <mono/utils/mono-logger.h>
#include "runtime.h"

void wros_bundle_assemblies(void);

static void log_message(const char *domain, const char *level, const char *message,
                        mono_bool fatal, void *context)
{
    (void)context;
    fprintf(stderr, "[%s/%s] %s\n", domain ? domain : "mono", level ? level : "info", message);
    if (fatal)
        exit(1);
}

int main(int argc, char **argv)
{
    const char *keys[] = {"APP_CONTEXT_BASE_DIRECTORY", "RUNTIME_IDENTIFIER"};
    const char *values[] = {"/", "wasi-wasm"};
    setenv("DOTNET_SYSTEM_GLOBALIZATION_INVARIANT", "1", 0);
    setenv("DOTNET_SYSTEM_TIMEZONE_INVARIANT", "1", 0);
    if (monovm_initialize(2, keys, values))
        return 10;

    wros_bundle_assemblies();
    if (!mono_wasm_load_runtime_common(0, log_message, NULL))
        return 11;

    MonoAssembly *assembly = mono_assembly_open("Payload.dll", NULL);
    if (!assembly)
        return 12;
    MonoImage *image = mono_assembly_get_image(assembly);
    uint32_t token = mono_image_get_entry_point(image);
    MonoMethod *entry = token ? mono_get_method(image, token, NULL) : NULL;
    if (!entry)
        return 13;

    MonoObject *exception = NULL;
    int status = mono_runtime_run_main(entry, argc, argv, &exception);
    if (exception) {
        MonoClass *type = mono_object_get_class(exception);
        fprintf(stderr, "Unhandled managed exception %s.%s\n",
                mono_class_get_namespace(type), mono_class_get_name(type));
        mono_print_unhandled_exception(exception);
        return 14;
    }
    return status;
}

/* libSystem.Native references this POSIX diagnostic entry point. */
const char *gai_strerror(int error)
{
    (void)error;
    return "Name resolution is unavailable in WASIp1";
}
