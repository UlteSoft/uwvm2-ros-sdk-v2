-- unitree as robot extension & observation example
-- Built via Xmake (`xmake build && xmake test -j1`) or Python (`python3 build.py test`).
-- Switch ABI at configure time with `xmake f -a <wasm64_adm16|wasm64|wasm32>`.
set_xmakever("2.8.0")
set_project("unitree-observation")
set_version("2.0.0")
includes(path.join(os.getenv("UWVM_ROS_SDK_ROOT"), "tools/xmake/ros.lua"))

target("unitree-observation")
    set_kind("binary")
    set_wros_language("as")
    set_wros_platform("unitree")
    set_wros_abi("wasm32")
    set_wros_as_driver(true)
    add_files("main.ts")
    add_wros_tests("int", "aot")
target_end()
