#include <lua.h>
#include <lauxlib.h>
#include "../../../../../platform/robot_state/session.h"
static uint32_t word(lua_State *L, int i) {
    lua_Integer n = luaL_checkinteger(L, i);
    if (n < 0 || (uint64_t)n > UINT32_MAX) luaL_argerror(L, i, "expected uint32");
    return (uint32_t)n;
}
static int guest_connect(lua_State *L) {
    if (lua_gettop(L) != 2) return luaL_error(L, "wrong argument count");
    lua_pushinteger(L, wros_guest_connect(word(L, 1), word(L, 2)));
    return 1;
}
static int guest_poll(lua_State *L) {
    if (lua_gettop(L) != 0) return luaL_error(L, "wrong argument count");
    lua_pushinteger(L, wros_guest_poll());
    return 1;
}
static int guest_disconnect(lua_State *L) {
    if (lua_gettop(L) != 0) return luaL_error(L, "wrong argument count");
    lua_pushinteger(L, wros_guest_disconnect());
    return 1;
}
static int guest_size(lua_State *L) {
    if (lua_gettop(L) != 0) return luaL_error(L, "wrong argument count");
    lua_pushinteger(L, wros_guest_size());
    return 1;
}
static int guest_byte(lua_State *L) {
    if (lua_gettop(L) != 1) return luaL_error(L, "wrong argument count");
    lua_pushinteger(L, wros_guest_byte(word(L, 1)));
    return 1;
}
static int guest_read(lua_State *L) {
    if (lua_gettop(L) != 3) return luaL_error(L, "wrong argument count");
    lua_pushnumber(L, wros_guest_read(word(L, 1), word(L, 2), word(L, 3)));
    return 1;
}
int luaopen_wros_guest(lua_State *L) {
    static const luaL_Reg api[] = {
        {"connect", guest_connect},
        {"poll", guest_poll},
        {"disconnect", guest_disconnect},
        {"size", guest_size},
        {"byte_at", guest_byte},
        {"read", guest_read},
        {NULL, NULL}
    };
    luaL_newlib(L, api);
    return 1;
}
