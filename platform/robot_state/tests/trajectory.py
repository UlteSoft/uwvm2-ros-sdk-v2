"""Compare every SDK sample with an independent MuJoCo state, using pinned assets."""
import argparse
import hashlib
import json
import time
from pathlib import Path

import mujoco
from robot_state import ROUTES, RobotState, RosJointState
from robot_state.peer import Simulation


def check(api, sources, steps, *, unitree=False):
    if unitree:
        sim = Simulation(api, sources, unitree=True)
    else:
        src = api.source
        path = sources / src["repository"].split("/")[-1] / src["directory"]
        sim = Simulation(api, path)
    src = sim.source
    reference = mujoco.MjData(sim.model)
    suffix = "_joint" if unitree and api.route["name"] == "mj-unitree-h1" else ""
    joints = [reference.joint(name + suffix) for name in api.expected]
    digest = hashlib.sha256()
    for i in range(steps):
        mujoco.mj_step(sim.model, reference)
        packet = sim.read(time.monotonic_ns() + 10**10)
        sample = api.decode(packet)
        if (sample.stamp_ns != round(reference.time * 1e9) or sample.names != api.expected
                or sample.position != tuple(j.qpos[0] for j in joints)
                or sample.velocity != tuple(j.qvel[0] for j in joints) or sample.effort
                or any(w.number for w in reference.warning) or packet != api.encode(sample)):
            raise ValueError(f"{api.route['name']} diverged at step {i + 1}")
        digest.update(packet)
    return {"profile": api.route["name"], "model": src["assets_sha256"], "engine": mujoco.__version__,
            "source": src["repository"], "revision": src["revision"],
            "steps": steps, "joints": len(joints), "seconds": reference.time, "sha256": digest.hexdigest()}


def generic_humanoid(xml, steps):
    """Use an explicitly generic source to test the site contract without claiming a Tesla model."""
    expected = "acc9167550bf20580717a551467e6e8d0d03d1916d24bbe4b734ce11afb99406"
    if hashlib.sha256(xml.read_bytes()).hexdigest() != expected:
        raise ValueError("unexpected generic humanoid XML")
    api = RobotState("tesla-optimus-site-full@1.0.0")
    model = mujoco.MjModel.from_xml_path(str(xml))
    sim, reference = mujoco.MjData(model), mujoco.MjData(model)
    slots = [i for i in range(model.njnt) if model.jnt_type[i] == mujoco.mjtJoint.mjJNT_HINGE]
    names = tuple("demo/" + model.joint(i).name for i in slots)
    digest = hashlib.sha256()
    for i in range(steps):
        mujoco.mj_step(model, sim)
        mujoco.mj_step(model, reference)
        sec, ns = divmod(round(sim.time * 1e9), 10**9)
        sample = RosJointState(sec, ns, "demo", names, tuple(sim.qpos[model.jnt_qposadr[slots]]),
                               tuple(sim.qvel[model.jnt_dofadr[slots]]))
        packet = api.encode(sample)
        result = api.decode(packet)
        if (result != sample or result.sec * 10**9 + result.nanosec != round(reference.time * 1e9)
                or any(sim.warning.number) or any(reference.warning.number)
                or result.position != tuple(reference.joint(j).qpos[0] for j in slots)
                or result.velocity != tuple(reference.joint(j).qvel[0] for j in slots)):
            raise ValueError(f"generic humanoid diverged at step {i + 1}")
        digest.update(packet)
    return {"profile": api.route["name"], "model": expected, "engine": mujoco.__version__,
            "source": "MuJoCo generic humanoid", "vendor_model": False, "steps": steps, "joints": len(names),
            "seconds": reference.time, "sha256": digest.hexdigest()}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("sources", type=Path)
    parser.add_argument("--steps", type=int, default=1000)
    parser.add_argument("--profile", action="append")
    parser.add_argument("--unitree", action="store_true", help="use a pinned unitree_mujoco checkout as sources")
    parser.add_argument("--generic-humanoid-xml", type=Path)
    args = parser.parse_args()
    if args.steps <= 0:
        parser.error("steps must be positive")
    failures = []
    profiles = sorted(ROUTES)
    if args.unitree:
        from robot_state.models import UNITREE_MODELS
        profiles = [k for k in profiles if RobotState(k).route["name"] in UNITREE_MODELS]
    for tag in args.profile or profiles:
        api = RobotState(tag)
        if api.kind == "mujoco":
            try:
                print(json.dumps(check(api, args.sources, args.steps, unitree=args.unitree)), flush=True)
            except (ValueError, OSError, RuntimeError, KeyError) as exc:
                failures.append((tag, str(exc)))
    if args.generic_humanoid_xml:
        print(json.dumps(generic_humanoid(args.generic_humanoid_xml, args.steps)), flush=True)
    if failures:
        raise SystemExit(str(failures))
