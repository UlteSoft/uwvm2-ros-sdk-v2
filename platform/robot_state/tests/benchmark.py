"""Compare previous and current codecs and the cost above native MuJoCo stepping."""
import argparse
import importlib.util
import json
from pathlib import Path
import statistics
import sys
import time

from robot_state import RobotState, ROUTES
from robot_state.peer import Simulation


def timing(samples):
    return dict(median=round(statistics.median(samples), 2), p95=round(sorted(samples)[19], 2))


def paired(actions, count):
    durations = {k: [] for k in actions}
    for i in range(22):
        for label in list(actions)[::1 if i % 2 else -1]:
            action = actions[label]
            start = time.perf_counter_ns()
            for _ in range(count):
                action()
            end = time.perf_counter_ns()
            if i:
                durations[label].append((end - start) / count)
    return {k: timing(v) for k, v in durations.items()}


def compare(previous, args):
    for tag, row in previous.ROUTES.items():
        assert row == ROUTES[tag]
        before, after = previous.RobotState(tag), RobotState(tag)
        packet = (args.samples / (row["name"] + ".bin")).read_bytes()
        old, new = before.decode(packet), after.decode(packet)
        assert old.__dict__ == new.__dict__ and before.encode(old) == packet == after.encode(new)
        ns = paired(dict(before_encode=lambda: before.encode(old), after_encode=lambda: after.encode(new),
                         before_decode=lambda: before.decode(packet), after_decode=lambda: after.decode(packet)), 60)
        print(json.dumps(dict(profile=row["name"], joints=len(new.names), ns=ns)), flush=True)


def simulate(name, sources, previous):
    api = RobotState(name + "@1.0.0")
    src = api.source
    directory = sources / src["repository"].split("/")[-1] / src["directory"]
    sim = Simulation(api, directory)
    baseline = previous.peer.Simulation(previous.RobotState(api.route["profile"]), directory)
    engine, model = sim.engine, sim.model
    raw, named = engine.MjData(model), engine.MjData(model)

    def direct():
        engine.mj_step(model, raw)

    def by_name():
        engine.mj_step(model, named)
        return tuple((named.joint(n).qpos[0], named.joint(n).qvel[0]) for n in api.expected)

    def read():
        return sim.read(time.monotonic_ns() + 10**9)

    def old_read():
        return baseline.read(time.monotonic_ns() + 10**9)

    ns = paired(dict(mj_step=direct, mj_step_and_joint_lookup=by_name, previous_read=old_read, sdk_read=read), 40)
    assert raw.time == named.time == sim.data.time
    for state in (raw, named, baseline.data):
        assert not any(w.number for w in state.warning)
        assert (state.qpos == sim.data.qpos).all() and (state.qvel == sim.data.qvel).all()
    print(json.dumps(dict(profile=name, simulation=engine.__version__, ns=ns)), flush=True)


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--baseline", type=Path, required=True, help="previous robot_state package")
    p.add_argument("--samples", type=Path, required=True)
    p.add_argument("--sources", type=Path)
    opts = p.parse_args()
    spec = importlib.util.spec_from_file_location("previous_state", opts.baseline / "__init__.py")
    module = importlib.util.module_from_spec(spec)
    sys.modules[spec.name] = module
    spec.loader.exec_module(module)
    import previous_state.peer
    compare(module, opts)
    if opts.sources:
        for profile in ("mj-bd-atlas", "mj-bd-stretch", "mj-agility-digit-v3", "mj-drcsim-atlas-v5"):
            simulate(profile, opts.sources, module)
