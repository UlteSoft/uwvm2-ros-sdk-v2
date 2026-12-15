/* WASIp1 command hosting the upstream Lua parser, VM and standard libraries. */
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "lua.h"
#include "lauxlib.h"
#include "lualib.h"
#include "project_loader.inc"

#ifdef WROS_ROBOT_STATE
#include "../../../platform/robot_state/projection.c"
#include "../../../platform/robot_state/session.c"
#include "../../../include/u2rosv2/platform/robot_state/lua/guest.c"
#endif
extern void wrlua_project_read(void *, uint32_t offset, uint32_t length);

static uint32_t project_word(uint32_t *offset) {
    uint32_t value;
    wrlua_project_read(&value, *offset, sizeof(value));
    *offset += sizeof(value);
    return value;
}

static void project_string(lua_State *L, uint32_t *offset, uint32_t length) {
    luaL_Buffer buffer;
    char *bytes = luaL_buffinitsize(L, &buffer, length);
    wrlua_project_read(bytes, *offset, length);
    luaL_pushresultsize(&buffer, length);
    *offset += length;
}

static int run(lua_State *L) {
    int argc = (int)lua_tointeger(L, 1);
    char **argv = lua_touserdata(L, 2);
    uint32_t offset = 0;
    uint32_t files = project_word(&offset);
    int first_argument = !files && argc > 1 ? 2 : 1;
    const char *script = first_argument == 2 ? argv[1] : "-";
    luaL_openlibs(L);
#ifdef WROS_ROBOT_STATE
    luaL_requiref(L, "wros_guest", luaopen_wros_guest, 0);
    lua_pop(L, 1);
#endif
    lua_createtable(L, argc, 1);
    lua_pushstring(L, argc > 0 ? argv[0] : "lua");
    lua_rawseti(L, -2, -1);
    lua_pushstring(L, script);
    lua_rawseti(L, -2, 0);
    for (int i = first_argument; i < argc; ++i) {
        lua_pushstring(L, argv[i]);
        lua_rawseti(L, -2, i - first_argument + 1);
    }
    lua_setglobal(L, "arg");

    if (!files) {
        if (first_argument == 2 && strcmp(script, "-v") == 0) {
            puts(LUA_RELEASE);
            return 0;
        }
        if (luaL_loadfilex(L, strcmp(script, "-") == 0 ? NULL : script, NULL) != LUA_OK)
            return lua_error(L);
        int count = argc > first_argument ? argc - first_argument : 0;
        luaL_checkstack(L, count, "too many script arguments");
        for (int i = first_argument; i < argc; ++i) lua_pushstring(L, argv[i]);
        lua_call(L, count, 0);
        return 0;
    }
    if (luaL_loadbufferx(L, project_loader, sizeof(project_loader), "=wrlua", "t") != LUA_OK)
        return lua_error(L);
    lua_newtable(L);
    int table = lua_gettop(L);
    for (uint32_t i = 0; i < files; ++i) {
        uint32_t name_size = project_word(&offset);
        uint32_t source_size = project_word(&offset);
        project_string(L, &offset, name_size);
        if (!i) lua_pushvalue(L, -1);  /* keep the entry name above the table */
        project_string(L, &offset, source_size);
        lua_rawset(L, table);
    }
    lua_call(L, 2, 0);  /* project_loader(files, entry) */
    return 0;
}

static int traceback(lua_State *L) {
    const char *message = lua_tostring(L, 1);
    luaL_traceback(L, L, message ? message : "Lua raised a non-string error", 1);
    return 1;
}

int main(int argc, char **argv) {
    lua_State *L = luaL_newstate();
    if (!L) {
        fputs("lua: cannot create Lua state\n", stderr);
        return EXIT_FAILURE;
    }
    lua_pushcfunction(L, traceback);
    lua_pushcfunction(L, run);
    lua_pushinteger(L, argc);
    lua_pushlightuserdata(L, argv);
    int status = lua_pcall(L, 2, 0, 1);
    if (status != LUA_OK) {
        const char *message = lua_tostring(L, -1);
        fprintf(stderr, "lua: %s\n", message ? message : "interpreter error");
    }
    lua_close(L);
    return status == LUA_OK ? EXIT_SUCCESS : EXIT_FAILURE;
}
