-- universal_robots objcpp robot extension & observation example
-- Built via Xmake (`xmake build && xmake test -j1`) or Python (`python3 build.py test`).
-- Switch ABI at configure time with `xmake f -a <wasm64_adm16|wasm64|wasm32>`.
set_xmakever("2.8.0")
set_project("universal_robots-objcpp-robot")
set_version("2.0.0")
includes(path.join(os.getenv("UWVM_ROS_SDK_ROOT"), "tools/xmake/ros.lua"))

target("universal_robots-objcpp-robot")
    set_kind("binary")
    set_wros_language("objcpp")
    set_wros_platform("universal_robots")
    set_wros_std("c++17")
    add_files("main.mm")
    set_wros_test_queries("platform-extension")
    add_wros_tests("int", "aot")
target_end()
