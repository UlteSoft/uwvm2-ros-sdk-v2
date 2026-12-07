/** @file project.h
 *  @brief Expose the packaged project's immutable files through PHP streams.
 */
#ifndef WRPHP_PROJECT_H
#define WRPHP_PROJECT_H
#include "php.h"

/** @brief Register the request's file index and return an owned entry filename.
 *  @param entry Receives NULL when the interpreter should read standard input.
 *  @return SUCCESS for a valid archive, or FAILURE for an invalid project.
 */
zend_result wrphp_project_open(zend_string **entry);

/** @brief Release the request-owned file index before PHP request shutdown. */
void wrphp_project_close(void);
#endif
