-- unitree py robot extension & observation example
-- Built via Xmake (`xmake build && xmake test -j1`) or Python (`python3 build.py test`).
-- Switch ABI at configure time with `xmake f -a <wasm64_adm16|wasm64|wasm32>`.
set_xmakever("2.8.0")
set_project("unitree-python")
set_version("2.0.0")
includes(path.join(os.getenv("UWVM_ROS_SDK_ROOT"), "tools/xmake/ros.lua"))

target("unitree-python")
    set_kind("binary")
    set_wros_language("py")
    set_wros_platform("unitree")
    set_wros_entry("main.py")
    add_wros_operations("abi", "capability.open")
    add_files("main.py", "vectors.py")
    set_wros_test_queries("abi", "python-runtime")
    add_wros_tests("int", "aot")
target_end()
