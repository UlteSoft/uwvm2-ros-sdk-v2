"""Static import contract for statically linked interpreter sessions."""
SESSION_IMPORTS = frozenset(
    {("uwvm_ros_v2", field) for field in ("capability.open", "driver.connect", "driver.disconnect")}
    | {("uwvm_ros_v2.platform_extension.robot_state.v1", field)
       for field in ("version", "profile", "feedback.submit", "feedback.take")}
)


def session_imports(rows):
    found = [(row["module"], row["name"]) for row in rows
             if row["module"].startswith("uwvm_ros") and row["kind"] == 0]
    if len(found) != len(SESSION_IMPORTS) or set(found) != SESSION_IMPORTS:
        raise ValueError("incomplete or unexpected ROS observer imports")
    for row in rows:
        if (row["module"], row["name"]) not in SESSION_IMPORTS:
            continue
        if row["name"] in ("profile", "version"):
            args = []
        elif row["name"] == "capability.open":
            args = ["i32"] + ["i64"] * 3
        else:
            args = ["i64", "i32"] + ["i64"] * 5
        if row["kind"] != 0 or row["params"] != args or row["results"] != ["i32"]:
            raise ValueError(f"incorrect ROS import signature for {row['name']}")
    return SESSION_IMPORTS
