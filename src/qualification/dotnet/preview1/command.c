#include <stdint.h>
#include <stdio.h>
#include <mono/jit/jit.h>
#include <mono/metadata/assembly.h>
#include <mono/metadata/class.h>
#include <mono/metadata/loader.h>
#include <mono/metadata/metadata.h>
#include <mono/utils/mono-error.h>

extern const unsigned char wros_corelib[], wros_corelib_end[];
extern const unsigned char wros_payload[], wros_payload_end[];
extern const unsigned char wros_system_runtime[], wros_system_runtime_end[];
extern void **mono_aot_module_Payload_info;
extern void *mono_aot_get_method(MonoMethod *, MonoError *);
extern void mono_ee_interp_init(const char *);
extern void mono_icall_table_init(void);
extern int wros_mono_scene_init(void);
extern void mono_bundled_resources_add_assembly_resource(
    const char *, const char *, const uint8_t *, uint32_t, void (*)(void *, void *), void *);

static void bundle(const char *name, const unsigned char *start, const unsigned char *end)
{
    mono_bundled_resources_add_assembly_resource(name, name, start,
        (uint32_t)((uintptr_t)end - (uintptr_t)start), NULL, NULL);
}

int main(void)
{
    bundle("System.Private.CoreLib.dll", wros_corelib, wros_corelib_end);
    bundle("Payload.dll", wros_payload, wros_payload_end);
    bundle("System.Runtime.dll", wros_system_runtime, wros_system_runtime_end);
#if WROS_MONO_SCENE
    if (!wros_mono_scene_init())
        return 11;
#else
    mono_aot_register_module(mono_aot_module_Payload_info);
    mono_icall_table_init();
    mono_ee_interp_init(NULL);
    mono_jit_set_aot_mode(MONO_AOT_MODE_LLVMONLY_INTERP);
    if (!mono_jit_init_version("wros-core", "v4.0.30319"))
        return 11;
#endif

    MonoAssembly *assembly = mono_assembly_open("Payload.dll", NULL);
    if (!assembly)
        return 12;
    MonoImage *image = mono_assembly_get_image(assembly);
    uint32_t token = mono_image_get_entry_point(image);
    MonoMethod *method = token ? mono_get_method(image, token, NULL) : NULL;
    if (!method || !mono_class_init(mono_method_get_class(method)))
        return 13;
    MonoMethodSignature *signature = mono_method_signature(method);
    if (!signature || mono_signature_is_instance(signature) ||
        mono_signature_get_param_count(signature) != 0 ||
        mono_type_get_type(mono_signature_get_return_type(signature)) != MONO_TYPE_I4)
        return 13;

    MonoError error;
    mono_error_init(&error);
    void *body = mono_aot_get_method(method, &error);
    if (!body || !mono_error_ok(&error)) {
        fprintf(stderr, "Mono did not resolve the compiled entry point\n");
        mono_error_cleanup(&error);
        return 14;
    }
    mono_error_cleanup(&error);

    /* This fixture's Wasm LLVM-only AOT body has one hidden context parameter. */
    int32_t (*entry)(void *) = body;
    int32_t status = entry(NULL);
    if (!status)
        puts("mono-managed-main proof=10643924237713316977");
    return status;
}
