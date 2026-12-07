.section .rodata.wros_corelib,"",@
.globl wros_corelib
.globl wros_corelib_end
.type wros_corelib,@object
wros_corelib:
.incbin "System.Private.CoreLib.dll"
.size wros_corelib, .-wros_corelib
wros_corelib_end:
.size wros_corelib_end, 0
.section .rodata.wros_payload,"",@
.globl wros_payload
.globl wros_payload_end
.type wros_payload,@object
wros_payload:
.incbin "Payload.dll"
.size wros_payload, .-wros_payload
wros_payload_end:
.size wros_payload_end, 0
.section .rodata.wros_system_runtime,"",@
.globl wros_system_runtime
.globl wros_system_runtime_end
.type wros_system_runtime,@object
wros_system_runtime:
.incbin "System.Runtime.dll"
.size wros_system_runtime, .-wros_system_runtime
wros_system_runtime_end:
.size wros_system_runtime_end, 0
