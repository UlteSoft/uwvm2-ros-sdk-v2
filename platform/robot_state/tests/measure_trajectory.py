"""Paired CPU time for MuJoCo alone and the same steps with SDK state encoding."""

import argparse
import hashlib
import json
import statistics
import time
from pathlib import Path

import mujoco
from robot_state import ROUTES, RobotState, RosJointState
from robot_state.peer import Simulation


def benchmark(api, sources, xml, count, rounds, *, unitree=False):
    if xml is not None:
        digest = hashlib.sha256(xml.read_bytes()).hexdigest()
        if digest != "acc9167550bf20580717a551467e6e8d0d03d1916d24bbe4b734ce11afb99406":
            raise ValueError("unexpected generic humanoid")
        model = mujoco.MjModel.from_xml_path(str(xml))
        data = mujoco.MjData(model)
        slots = [i for i in range(model.njnt) if model.jnt_type[i] == mujoco.mjtJoint.mjJNT_HINGE]
        names = tuple("demo/" + model.joint(i).name for i in slots)
        pos, vel = model.jnt_qposadr[slots], model.jnt_dofadr[slots]

        def read():
            mujoco.mj_step(model, data)
            sec, ns = divmod(round(data.time * 1e9), 10**9)
            return api.encode(
                RosJointState(sec, ns, "demo", names, tuple(data.qpos[pos]), tuple(data.qvel[vel]))
            )

        repository = "MuJoCo generic humanoid"
    else:
        if unitree:
            sim = Simulation(api, sources, unitree=True)
        else:
            src = api.source
            sim = Simulation(api, sources / src["repository"].split("/")[-1] / src["directory"])
        repository = sim.source["repository"]
        digest = sim.source["assets_sha256"]
        model, data = sim.model, sim.data
        names = api.expected
        # Look up each joint independently of the SDK's gather indices.
        ids = [
            model.joint(n + "_joint" if unitree and api.route["name"] == "mj-unitree-h1" else n).id
            for n in names
        ]
        pos, vel = model.jnt_qposadr[ids], model.jnt_dofadr[ids]

        def read():
            return sim.read(time.monotonic_ns() + 10**10)

    reference = mujoco.MjData(model)
    results = {"step": [], "step_sdk": []}
    for repeat in range(rounds + 1):
        packet = None
        for case in ("step", "step_sdk") if repeat % 2 else ("step_sdk", "step"):
            current = reference if case == "step" else data
            mujoco.mj_resetData(model, current)
            t0 = time.thread_time_ns()
            if case == "step":
                for _ in range(count):
                    mujoco.mj_step(model, reference)
            else:
                for _ in range(count):
                    packet = read()
            elapsed = time.thread_time_ns() - t0
            if repeat:
                results[case].append(elapsed / count)
            if any(current.warning.number):
                raise ValueError("MuJoCo warning")
        sample = api.decode(packet)
        if (
            (sample.name if xml is not None else sample.names) != names
            or sample.position != tuple(reference.qpos[pos])
            or sample.velocity != tuple(reference.qvel[vel])
            or reference.time != data.time
            or api.encode(sample) != packet
        ):
            raise ValueError(f"state diverged in {api.route['name']}")
    step, sdk = (statistics.median(results[k]) for k in ("step", "step_sdk"))
    return {
        "profile": api.route["name"],
        "source": repository,
        "model": digest,
        "revision": sim.source["revision"] if xml is None else None,
        "engine": mujoco.__version__,
        "steps": count,
        "rounds": rounds,
        "joints": len(names),
        "bytes": len(packet),
        "step_ns": step,
        "step_sdk_ns": sdk,
        "ratio": sdk / step,
        "runs_ns": results,
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("sources", type=Path)
    parser.add_argument("--profile", action="append")
    parser.add_argument(
        "--unitree", action="store_true", help="use a pinned unitree_mujoco checkout as sources"
    )
    parser.add_argument("--generic-humanoid-xml", type=Path)
    parser.add_argument("--steps", type=int, default=1000)
    parser.add_argument("--rounds", type=int, default=4)
    args = parser.parse_args()
    if min(args.steps, args.rounds) <= 0:
        parser.error("steps and rounds must be positive")
    profiles = sorted(ROUTES)
    if args.unitree:
        from robot_state.models import UNITREE_MODELS

        profiles = [k for k in profiles if RobotState(k).route["name"] in UNITREE_MODELS]
    for tag in args.profile or profiles:
        api = RobotState(tag)
        if api.kind == "mujoco":
            print(
                json.dumps(
                    benchmark(api, args.sources, None, args.steps, args.rounds, unitree=args.unitree)
                ),
                flush=True,
            )
    if args.generic_humanoid_xml:
        api = RobotState("tesla-optimus-site-full@1.0.0")
        print(
            json.dumps(benchmark(api, args.sources, args.generic_humanoid_xml, args.steps, args.rounds)),
            flush=True,
        )
