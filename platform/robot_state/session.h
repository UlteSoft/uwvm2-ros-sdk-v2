/* Read-only Wasm Guest ABI for languages with C interop. Link session.c and
   projection.c in the same guest. No host pointers cross this interface.
   Reserve one logical owner per guest (per initialized TLS thread in a
   threaded module). The owner must complete or cancel a pending operation.
   Status 11 means resume, 0 means success. No implicit polling timeout. */
#pragma once
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
int32_t wros_guest_connect(uint32_t profile, uint32_t frame_bytes);
int32_t wros_guest_poll(void);
int32_t wros_guest_disconnect(void);
/* The snapshot expires at the beginning of the next poll or disconnect.
   size returns zero when empty, byte returns -1 when invalid. read uses
   projection.h field numbers and returns NaN for unavailable fields. */
int32_t wros_guest_size(void);
int32_t wros_guest_byte(uint32_t index);
double wros_guest_read(uint32_t field, uint32_t index, uint32_t byte_index);
#ifdef __cplusplus
}
#endif
