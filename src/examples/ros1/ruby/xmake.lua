-- ros1 ruby robot extension & observation example
-- Built via Xmake (`xmake build && xmake test -j1`) or Python (`python3 build.py test`).
-- Switch ABI at configure time with `xmake f -a <wasm64_adm16|wasm64|wasm32>`.
set_xmakever("2.8.0")
set_project("ros1-ruby-robot")
set_version("2.0.0")
includes(path.join(os.getenv("UWVM_ROS_SDK_ROOT"), "tools/xmake/ros.lua"))

target("ros1-ruby-robot")
    set_kind("binary")
    set_wros_language("ruby")
    set_wros_platform("ros1")
    set_wros_entry("main.rb")
    add_files("main.rb")
    set_wros_test_queries("ruby-runtime")
    add_wros_tests("int", "aot")
target_end()
