"""Review vendor entry points from local copies of ROS distribution indexes.

This offline survey neither enables VM routes nor fetches or executes ROS packages.
It needs PyYAML only when refreshing the report.
"""
import argparse
import hashlib
from pathlib import Path
import re
from urllib.parse import urlsplit

import yaml

DISTRIBUTIONS = ("humble", "jazzy", "kilted", "rolling")
# These are prospective integration surfaces, not endorsements or driver claims.
PROJECTS = {
    "工业与协作臂": [
        ("Elite Robots", "elite_cs_series_sdk"), ("Elite Robots 仿真", "elite_robots_simulation_gz"),
        ("HEBI Robotics", "hebi_hardware"), ("OpenArm", "openarm"),
        ("Robotiq", "robotiq-ros"), ("Rainbow Robotics RBQ", "rbq_ros2"),
    ],
    "移动与仓储": [
        ("MiR 社区接口（DFKI）", "mir_robot"), ("Husarion", "husarion_ugv_ros"),
        ("Neobotix", "neo_nav2_bringup"), ("iRobot Create 3", "create3_sim"),
        ("Fetch Robotics 的通用控制组件", "robot_controllers"), ("4am Robotics", "cob_common"),
        ("Locus Robotics 的定位组件", "fuse"), ("Open Navigation", "opennav_docking"),
    ],
    "感知、视觉与导航": [
        ("RealSense", "realsense2_camera"), ("Orbbec", "orbbec_camera_v2"),
        ("Luxonis", "depthai-ros"), ("Stereolabs", "zed-ros2-interfaces"),
        ("SICK", "sick_scan_xd"), ("Ouster", "ouster-ros"),
        ("RoboSense", "rslidar_sdk"), ("SLAMTEC", "rplidar_ros"),
        ("Roboception", "rc_dynamics_api"), ("PickNik", "pick_ik"),
        ("ROS Controls 与 MuJoCo", "mujoco_ros2_control"),
    ],
}


def survey(folder, revision):
    if not re.fullmatch(r"[0-9a-f]{40}", revision):
        raise ValueError("pin the rosdistro commit")
    entries, receipts = {}, []
    for distro in DISTRIBUTIONS:
        raw = (folder / (distro + ".yaml")).read_bytes()
        refs = yaml.load(raw, Loader=getattr(yaml, "CSafeLoader", yaml.SafeLoader))["repositories"]
        url = f"https://github.com/ros/rosdistro/blob/{revision}/{distro}/distribution.yaml"
        receipts.append(f"| [{distro}]({url}) | {len(refs)} | `{hashlib.sha256(raw).hexdigest()}` |")
        for name, repo in refs.items():
            for field in ("source", "doc"):
                url = (repo.get(field) or {}).get("url")
                if url and urlsplit(url).scheme == "https":
                    entries.setdefault(name, {})[distro] = url.removesuffix(".git")
                    break
    lines = ["# ROS 2 商业接入线索", "",
             "按仓库名合并四个发行版，从中选取下列可追踪的接口。表中只列有源码或文档地址的条目。"
             "同一厂商可以有多个项目，社区桥接与通用组件也在其中。条目数不代表客户数、签约数或已适配的机器人数量。", "",
             "| 发行版 | 原始仓库数 | 索引 SHA-256 |", "| --- | ---: | --- |", *receipts, "",
             "下表的链接指向有记录的最近一个发行版中的仓库。发行版一栏仅表示目录收录。"
             "接入前还要核对维护者、机型、协议、授权和仿真条件。"]
    for group, projects in PROJECTS.items():
        lines.extend(["", "## " + group, "", "| 对象 | 项目 | 发行版 |", "| --- | --- | --- |"])
        for company, name in projects:
            refs = entries[name]
            url = list(refs.values())[-1]
            if not re.fullmatch(r"https://github.com/[a-zA-Z0-9_.-]+/[a-zA-Z0-9_.-]+/?", url):
                raise ValueError("review changed project URL " + name)
            lines.append(f"| {company} | [`{name}`]({url}) | {', '.join(refs)} |")
    return "\n".join(lines) + "\n", entries


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("folder", type=Path)
    parser.add_argument("revision")
    parser.add_argument("--candidates", action="store_true", help="print unreviewed robotics repository names")
    args = parser.parse_args()
    report, entries = survey(args.folder, args.revision)
    if args.candidates:
        known = {key for group in PROJECTS.values() for _, key in group}
        for name in sorted(entries.keys() - known):
            if re.search(r"robot|arm|driver|hardware|simulat|description|_sdk$|_ros2$", name, re.I):
                print(name, list(entries[name].values())[-1])
    else:
        print(report, end="")
