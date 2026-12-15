/* Statically linked session support for the SDK's ISO Pascal command. */
#include "../../../../../platform/robot_state/projection.c"
#include "../../../../../platform/robot_state/session.c"

/* ISO Pascal has no portable unsigned 32-bit integer type. A binary64 Real
   exactly represents each profile number, including those above INT32_MAX. */
int32_t wros_pas_connect(double profile, int32_t frame_bytes) {
    if (!(profile >= 0 && profile <= UINT32_MAX) || profile != (uint32_t)profile || frame_bytes < 0)
        return 22;
    return wros_guest_connect((uint32_t)profile, (uint32_t)frame_bytes);
}
