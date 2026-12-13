-- nvidia-isaac-ros moonbit robot extension & observation example
-- Built via Xmake (`xmake build && xmake test -j1`) or Python (`python3 build.py test`).
-- Switch ABI at configure time with `xmake f -a <wasm64_adm16|wasm64|wasm32>`.
set_xmakever("2.8.0")
set_project("nvidia-isaac-ros-moonbit-robot")
set_version("2.0.0")
includes(path.join(os.getenv("UWVM_ROS_SDK_ROOT"), "tools/xmake/ros.lua"))

target("nvidia-isaac-ros-moonbit-robot")
    set_kind("binary")
    set_wros_language("moonbit")
    set_wros_platform("nvidia-isaac-ros")
    add_files("moon.mod")
    set_wros_test_queries("platform-extension", "moonbit-runtime")
    add_wros_tests("int", "aot")
target_end()
