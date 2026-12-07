/**
 * @file threads.c
 * @brief Run a Tcl thread callback through the exact WASIp1 pthread signature.
 * The C runtime releases TLS, join state and the thread stack when this wrapper returns.
 */
#include <tcl.h>
#include <errno.h>
#include <pthread.h>
#include <stdint.h>
#include <stdlib.h>
#ifdef WRTCL_NATIVE_EH
#include <setjmp.h>
#endif

struct wrtcl_start {
    Tcl_ThreadCreateProc *procedure;
    void *argument;
};
static _Thread_local int in_worker;
static _Thread_local int exit_status;
#ifdef WRTCL_NATIVE_EH
static _Thread_local jmp_buf return_to_pthread;
#else
/* Binaryen lowers these imports to guest-local control flow. Each WASIp1 worker
 * has instance-local Asyncify control globals and thread-local spill storage. */
struct unwind_table {
    void *next;
    void *end;
};
static _Thread_local struct unwind_table unwind;
static _Thread_local void *unwind_storage;
static _Thread_local void *worker_stack;
extern void *wrtcl_stack_pointer(void);
extern void wrtcl_restore_stack(void *stack);
__attribute__((import_module("asyncify"), import_name("start_unwind")))
extern void start_unwind(struct unwind_table *data);
__attribute__((import_module("asyncify"), import_name("stop_unwind")))
extern void stop_unwind(void);
#endif

/** @brief Invoke one callback and return its signed Tcl exit status to pthread_join. */
__attribute__((noinline)) void *wrtcl_run_worker(void *opaque)
{
    struct wrtcl_start start = *(struct wrtcl_start *)opaque;
    free(opaque);
    in_worker = 1;
#ifdef WRTCL_NATIVE_EH
    if (setjmp(return_to_pthread) == 0)
        start.procedure(start.argument);
#else
    worker_stack = wrtcl_stack_pointer();
    start.procedure(start.argument);
    if (unwind_storage) {
        stop_unwind();
        wrtcl_restore_stack(worker_stack);
        free(unwind_storage);
        unwind_storage = NULL;
    }
#endif
    in_worker = 0;
    return (void *)(intptr_t)exit_status;
}

/** @brief Create the worker using the caller's exact join and stack attributes. */
int wrtcl_create_worker(pthread_t *id, const pthread_attr_t *attr, Tcl_ThreadCreateProc *proc, void *data)
{
    struct wrtcl_start *start = malloc(sizeof(*start));
    if (!start) return ENOMEM;
    start->procedure = proc;
    start->argument = data;
    int status = pthread_create(id, attr, wrtcl_run_worker, start);
    if (status) free(start);
    return status;
}

#ifndef WRTCL_NATIVE_EH
/* This leaf must return normally so Binaryen can propagate the unwind to the
 * caller of TclpThreadExit, whose C declaration is noreturn. */
__attribute__((noinline)) static void begin_unwind(void)
{
    start_unwind(&unwind);
}
#endif

/** @brief Return through the WASIp1 worker entry after Tcl has finished its exit handlers. */
void wrtcl_exit_worker(int status)
{
    if (!in_worker) Tcl_Exit(status);
    exit_status = status;
#ifdef WRTCL_NATIVE_EH
    longjmp(return_to_pthread, 1);
#else
    /* One-way unwinding only needs its buffer while frames return to the worker entry. */
    const size_t bytes = 2 * 1024 * 1024;
    unwind_storage = malloc(bytes);
    if (!unwind_storage) Tcl_Panic("unable to allocate Tcl thread unwind storage");
    unwind.next = unwind_storage;
    unwind.end = (char *)unwind_storage + bytes;
    begin_unwind();
#endif
}
