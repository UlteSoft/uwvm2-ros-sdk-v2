/**
 * @file entry.c
 * @brief Run the upstream PHP parser and Zend executor in a WASIp1 command.
 */
#include <stdio.h>
#include <string.h>

#include "php_embed.h"
#include "project.h"
#include "zend_exceptions.h"
#include "zend_stream.h"

#ifdef WROS_ROBOT_STATE
extern zend_module_entry wrosguest_module_entry;
#endif
static int (*embed_deactivate)(void);

/* SAPI deactivation follows PHP shutdown functions and object destructors,
 * and precedes destruction of the request's stream tables and allocator. */
static int deactivate_project(void)
{
    wrphp_project_close();
    return embed_deactivate();
}

extern int uwvm_asyncify_start(int (*entry)(int, char **), int argc, char **argv);

/**
 * @brief Run a script from standard input or a path provided by the guest.
 * @param argc Number of WASI command arguments.
 * @param argv WASI command arguments, including the command name.
 * @return The PHP exit status or a failure status on initialization or script errors.
 */
static int run_php(int argc, char **argv)
{
    const char *script = argc > 1 ? argv[1] : "-";
    if (!strcmp(script, "--version")) {
        puts("PHP " PHP_VERSION " (WROS WASIp1)");
        return 0;
    }

    php_embed_module.php_ini_ignore = 1;
    embed_deactivate = php_embed_module.deactivate;
    php_embed_module.deactivate = deactivate_project;
    if (php_embed_init(argc, argv) != SUCCESS) {
        return 1;
    }

    zend_string *entry;
#ifdef WROS_ROBOT_STATE
    if (zend_startup_module(&wrosguest_module_entry) != SUCCESS) {
        php_embed_shutdown();
        return 1;
    }
#endif
    if (wrphp_project_open(&entry) == FAILURE) {
        fputs("invalid PHP project archive\n", stderr);
        php_embed_shutdown();
        return 1;
    }
    zend_file_handle file;
    if (entry) {
        zend_stream_init_filename_ex(&file, entry);
        zend_string_release(entry);
    } else if (!strcmp(script, "-")) {
        zend_stream_init_fp(&file, stdin, "Standard input code");
    } else {
        zend_stream_init_filename(&file, script);
    }
    file.primary_script = true;
    volatile int status = 1;
    zend_first_try {
        bool finished = php_execute_script(&file);
        status = EG(exit_status);
        if (!finished && status == 0)
            status = 1;
    } zend_catch {
        status = EG(exit_status) ? EG(exit_status) : 1;
    } zend_end_try();
    zend_destroy_file_handle(&file);
    php_embed_shutdown();
    return status;
}

/**
 * @brief Enter the dispatcher that also resumes suspended PHP fibers.
 * @param argc Number of guest command arguments.
 * @param argv Guest command arguments.
 * @return PHP command exit status.
 */
int main(int argc, char **argv)
{
    return uwvm_asyncify_start(run_php, argc, argv);
}
