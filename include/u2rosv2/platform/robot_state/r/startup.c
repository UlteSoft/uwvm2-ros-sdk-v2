/* Preserve R's startup order and register only after the native table exists. */
#include <R_ext/Rdynload.h>
extern void R_init_wrosguest(DllInfo *);
extern void setup_Rmainloop(void);
extern void run_Rmainloop(void);
void __wrap_Rf_mainloop(void) {
    setup_Rmainloop();
    R_init_wrosguest(R_getEmbeddingDllInfo());
    run_Rmainloop();
}
