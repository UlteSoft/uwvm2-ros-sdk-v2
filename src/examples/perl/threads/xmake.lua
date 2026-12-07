set_project("perl-threads")
includes(path.join(os.getenv("UWVM_ROS_SDK_ROOT"), "tools/xmake/ros.lua"))

for _, name in ipairs({"thread-join", "thread-shared"}) do
    target(name)
        set_kind("binary")
        set_language("perl")
        set_wros_profile({threads = true})
        set_wros_entry(name .. ".pl")
        add_files(name .. ".pl")
        add_wros_tests("int", "aot")
    target_end()
end
