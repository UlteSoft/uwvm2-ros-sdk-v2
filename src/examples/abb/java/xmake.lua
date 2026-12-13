-- abb java robot extension & observation example
-- Built via Xmake (`xmake build && xmake test -j1`) or Python (`python3 build.py test`).
-- Switch ABI at configure time with `xmake f -a <wasm64_adm16|wasm64|wasm32>`.
set_xmakever("2.8.0")
set_project("abb-java-state")
set_version("2.0.0")
includes(path.join(os.getenv("UWVM_ROS_SDK_ROOT"), "tools/xmake/ros.lua"))

target("abb-java-state")
    set_kind("binary")
    set_wros_language("java")
    set_wros_platform("abb")
    set_wros_main_class("example.Guest")
    add_files("src/**.java")
    set_wros_test_queries("abi", "realtime-clock")
    add_wros_tests("int", "aot")
target_end()
