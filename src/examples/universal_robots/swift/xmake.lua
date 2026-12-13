-- universal_robots swift robot extension & observation example
-- Built via Xmake (`xmake build && xmake test -j1`) or Python (`python3 build.py test`).
-- Switch ABI at configure time with `xmake f -a <wasm64_adm16|wasm64|wasm32>`.
set_xmakever("2.8.0")
set_project("universal_robots-swift-robot")
set_version("2.0.0")
includes(path.join(os.getenv("UWVM_ROS_SDK_ROOT"), "tools/xmake/ros.lua"))

target("universal_robots-swift-robot")
    set_kind("binary")
    set_wros_language("swift")
    set_wros_platform("universal_robots")
    add_files("main.swift", "main.c")
    set_wros_test_queries("platform-extension", "swift-runtime")
    add_wros_tests("int", "aot")
target_end()
