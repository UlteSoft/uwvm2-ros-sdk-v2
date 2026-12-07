#include <inttypes.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <mono/jit/jit.h>
#include <mono/metadata/assembly.h>
#include <mono/metadata/class.h>
#include <mono/metadata/object.h>
#include <mono/utils/mono-error.h>

extern const unsigned char wros_corelib[], wros_corelib_end[];
extern const unsigned char wros_payload[], wros_payload_end[];
extern const unsigned char wros_system_runtime[], wros_system_runtime_end[];
extern void **mono_aot_module_Payload_info;
extern void *mono_aot_get_method(MonoMethod *, MonoError *);
extern void mono_ee_interp_init(const char *);
extern void mono_icall_table_init(void);
extern void mono_bundled_resources_add_assembly_resource(const char *, const char *, const uint8_t *, uint32_t,
                                                         void (*)(void *, void *), void *);
static void bundle(const char *name, const unsigned char *start, const unsigned char *end) {
    mono_bundled_resources_add_assembly_resource(name, name, start,
                                                 (uint32_t)((uintptr_t)end-(uintptr_t)start), NULL, NULL);
}

int main(void) {
    bundle("System.Private.CoreLib.dll", wros_corelib, wros_corelib_end);
    bundle("Payload.dll", wros_payload, wros_payload_end);
    bundle("System.Runtime.dll", wros_system_runtime, wros_system_runtime_end);
    mono_aot_register_module(mono_aot_module_Payload_info);
    mono_icall_table_init();
    mono_ee_interp_init(NULL);
    mono_jit_set_aot_mode(MONO_AOT_MODE_LLVMONLY_INTERP);
    MonoDomain *domain = mono_jit_init_version("wros-core", "v4.0.30319");
    if (!domain) return 11;
    MonoAssembly *assembly = mono_assembly_open("Payload.dll", NULL);
    if (!assembly) return 12;
    MonoImage *image = mono_assembly_get_image(assembly);
    MonoClass *klass = mono_class_from_name(image, "", "Payload");
    if (!klass) return 13;
    MonoMethod *method = mono_class_get_method_from_name(klass, "Crunch", 1);
    if (!method) return 14;
    MonoError error;
    mono_error_init(&error);
    void *method_body = mono_aot_get_method(method, &error);
    if (!mono_error_ok(&error) || !method_body) {
        fprintf(stderr, "AOT resolution failed: %s\n", mono_error_get_message(&error));
        mono_error_cleanup(&error);
        return 15;
    }
    mono_error_cleanup(&error);
    int64_t (*crunch)(int32_t, void *) = method_body;
    uint64_t answer=(uint64_t)crunch(32,NULL);
    if (answer!=UINT64_C(10643924237713316977)) return 16;
    printf("mono-managed-aot proof=%" PRIu64 "\n", answer);
    return 0;
}
