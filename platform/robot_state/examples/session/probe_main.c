/* Link with a language probe exporting the C function state_main. */
extern int state_main(void);
__attribute__((export_name("_start"))) void start(void) {
    if (state_main() != 0) __builtin_trap();
}
