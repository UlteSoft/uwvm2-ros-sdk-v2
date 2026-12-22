/* Read and validate one site observation. Build against the reviewed profile
   and the deployment's frame reservation. No motion, clock or WASI imports. */
#include "../guest.h"

#if !defined(WROS_SITE_PROFILE) || !defined(WROS_SITE_FRAME_BYTES)
#error "Define WROS_SITE_PROFILE and WROS_SITE_FRAME_BYTES from the site manifest"
#endif
#if WROS_SITE_FRAME_BYTES < 1 || WROS_SITE_FRAME_BYTES > WROS_STATE_MAX_BYTES + 1
#error "Invalid site frame reservation"
#endif

static wros_state_session session;

static int observe(void) {
    const uint64_t until = WROS_STATE_NO_DEADLINE_NS;
#if WROS_SITE_PROFILE == WROS_STATE_AGILITY_DIGIT_OBSERVATION
    wros_digit_state observation;
    return wros_digit_poll(&session, until, WROS_SITE_FRAME_BYTES, &observation);
#elif WROS_SITE_PROFILE == WROS_STATE_AGILITY_DIGIT_SITE_FULL || \
      WROS_SITE_PROFILE == WROS_STATE_BOSTON_DYNAMICS_ATLAS_SITE_FULL || \
      WROS_SITE_PROFILE == WROS_STATE_BOSTON_DYNAMICS_STRETCH_SITE_FULL || \
      WROS_SITE_PROFILE == WROS_STATE_TESLA_OPTIMUS_SITE_FULL
    wros_ros_joint_state observation;
    return wros_ros_poll(&session, until, WROS_SITE_FRAME_BYTES, &observation);
#elif WROS_SITE_PROFILE == WROS_STATE_AGILITY_DIGIT_LLAPI || \
      WROS_SITE_PROFILE == WROS_STATE_AGILITY_DIGIT_SITE || \
      WROS_SITE_PROFILE == WROS_STATE_BOSTON_DYNAMICS_ATLAS_SITE || \
      WROS_SITE_PROFILE == WROS_STATE_BOSTON_DYNAMICS_STRETCH_SITE || \
      WROS_SITE_PROFILE == WROS_STATE_TESLA_OPTIMUS_SITE
    wros_state_reader observation;
    return wros_state_poll(&session, until, WROS_SITE_FRAME_BYTES, &observation);
#else
#error "Expected a site or LLAPI observation profile"
#endif
}

__attribute__((export_name("_start"))) void start(void) {
#ifdef WROS_GUEST_WORKSPACE
    /* Use the same module-owned region as the scalar session interface.
       An invalid selection must fail before opening the capability. */
    const wros_state_memory *workspace = WROS_GUEST_WORKSPACE();
    if (!workspace || wros_state_bind_memory(&session, workspace)) __builtin_trap();
#endif
    int status;
    do {
        status = wros_state_connect(&session, WROS_SITE_PROFILE, "joint-state", 11);
    } while (status == 11);
    if (status) __builtin_trap();
    do {
        status = observe();
    } while (status == 11);
    if (status) __builtin_trap();
    do {
        status = wros_state_disconnect(&session);
    } while (status == 11);
    if (status) __builtin_trap();
}
