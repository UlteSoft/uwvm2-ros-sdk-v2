/* Target configuration included by upstream lua.h through LUA_USER_H. */
#ifndef WRLUA_WASIP1_H
#define WRLUA_WASIP1_H

#include <errno.h>

/* Preview1 has no shell or child process. Preserve os.execute()'s Lua API. */
#define l_system(command) ((command) == NULL ? 0 : (errno = ENOSYS, -1))

/* Preview1 libc exposes anonymous tmpfile, but has no tmpnam or mkstemp. */
#define LUA_TMPNAMBUFSIZE 1
#define lua_tmpnam(buffer, status) ((void)(buffer), (status) = 1)

#if defined(WRLUA_STATUS_UNWIND)
/* luaD_rawrunprotected is the one catcher. The no-EH producer propagates the
   pending target with ordinary C returns until this frame regains control. */
void wrlua_raise(void *frame);
void wrlua_catch(void *frame);
#define l_noret void
#define luai_jmpbuf int
#define LUAI_THROW(L, c) do { wrlua_raise(c); return; } while (0)
#define LUAI_TRY(L, c, action) do { action; wrlua_catch(c); } while (0)
#endif

#endif
