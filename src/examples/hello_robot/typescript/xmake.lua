-- hello_robot typescript robot extension & observation example
-- Built via Xmake (`xmake build && xmake test -j1`) or Python (`python3 build.py test`).
-- Switch ABI at configure time with `xmake f -a <wasm64_adm16|wasm64|wasm32>`.
set_xmakever("2.8.0")
set_project("hello_robot-typescript-robot")
set_version("2.0.0")
includes(path.join(os.getenv("UWVM_ROS_SDK_ROOT"), "tools/xmake/ros.lua"))

target("hello_robot-typescript-robot")
    set_kind("binary")
    set_wros_language("typescript")
    set_wros_platform("hello_robot")
    add_wros_operations("hello_robot.version", "hello_robot.profile", "hello_robot.wire.decode", "hello_robot.wire.encode", "hello_robot.feedback.submit", "hello_robot.feedback.take", "hello_robot.command.submit", "hello_robot.command.result")
    add_files("main.ts")
    set_wros_test_queries("platform-extension", "realtime-clock", "js-runtime")
    add_wros_tests("int", "aot")
target_end()
