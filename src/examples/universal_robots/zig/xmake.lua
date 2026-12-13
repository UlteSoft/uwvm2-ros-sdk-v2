-- universal_robots zig robot extension & observation example
-- Built via Xmake (`xmake build && xmake test -j1`) or Python (`python3 build.py test`).
-- Switch ABI at configure time with `xmake f -a <wasm64_adm16|wasm64|wasm32>`.
set_xmakever("2.8.0")
set_project("universal_robots-observation")
set_version("2.0.0")
includes(path.join(os.getenv("UWVM_ROS_SDK_ROOT"), "tools/xmake/ros.lua"))

target("universal_robots-observation")
    set_kind("binary")
    set_wros_language("zig")
    set_wros_platform("universal_robots")
    set_wros_entry("main.zig")
    add_files("main.zig", "frames.zig")
    set_wros_test_queries("zig-runtime")
    add_wros_tests("int", "aot")
target_end()
