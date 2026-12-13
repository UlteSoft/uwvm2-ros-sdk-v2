-- elephant py robot extension & observation example
-- Built via Xmake (`xmake build && xmake test -j1`) or Python (`python3 build.py test`).
-- Switch ABI at configure time with `xmake f -a <wasm64_adm16|wasm64|wasm32>`.
set_xmakever("2.8.0")
set_project("elephant-py-robot")
set_version("2.0.0")
includes(path.join(os.getenv("UWVM_ROS_SDK_ROOT"), "tools/xmake/ros.lua"))

target("elephant-py-robot")
    set_kind("binary")
    set_wros_language("py")
    set_wros_platform("elephant")
    add_wros_operations("elephant.version", "elephant.profile", "elephant.wire.decode", "elephant.wire.encode", "elephant.feedback.submit", "elephant.feedback.take", "elephant.command.submit", "elephant.command.result")
    add_files("main.py")
    set_wros_test_queries("platform-extension", "python-runtime")
    add_wros_tests("int", "aot")
target_end()
