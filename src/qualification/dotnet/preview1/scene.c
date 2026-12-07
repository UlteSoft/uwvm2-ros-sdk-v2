#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <mono/jit/jit.h>
#include <mono/metadata/object.h>
#include <mono/utils/mono-logger.h>
#include <uwrosv2/capability.h>
#include "runtime.h"

static void log_message(const char *domain, const char *level, const char *message, mono_bool fatal, void *data)
{
    (void)data;
    fprintf(stderr, "[%s/%s] %s%s\n", domain ? domain : "mono", level ? level : "info",
        message, fatal ? " (fatal)" : "");
}

/** Initialize Mono and its generated managed-to-native lookup tables. */
int wros_mono_scene_init(void)
{
    setenv("DOTNET_SYSTEM_GLOBALIZATION_INVARIANT", "1", 0);
    setenv("DOTNET_SYSTEM_TIMEZONE_INVARIANT", "1", 0);
    return mono_wasm_load_runtime_common(0, log_message, NULL) != NULL;
}

/** Forward the managed query to the SDK's permission-checked ABI import. */
uint32_t wros_scene_abi(void)
{
    return uwrosv2_raw_abi();
}

extern MonoException *mono_thread_interruption_checkpoint(void);

/** Forward the pinned AOT entry to Mono's interruption checkpoint. */
MonoException *aot_wrapper_icall_mono_thread_interruption_checkpoint(void)
{
    return mono_thread_interruption_checkpoint();
}

const char *gai_strerror(int error)
{
    (void)error;
    return "Name resolution is unavailable in this build";
}
