"""Passive, offline Digit v4 USD regression. No controller, hardware or LLAPI.

Run with the SDK platform directory on PYTHONPATH. Provision the Isaac Sim
5.1 Digit asset and its configuration sublayer locally. Output consists of
little-endian length-prefixed WRJ1 records and a JSON manifest. The clock
is simulation time. This test never publishes ROS topics.
"""
import argparse
from collections import Counter
from hashlib import sha256
from importlib.metadata import version
import json
from pathlib import Path
import struct

from robot_state import RobotState, RosJointState


ROOT_HASH = "08d86ab59136b0b8099303b70715825641cc46efae43fe742324b3170b8a24d1"
SCHEMA = "configuration/digit_v4_robot_schema.usd"
SCHEMA_HASH = "cc3f7d36e7a52dc127a9943a41489300d9ca544eb06574cd81581afb80dbe0a7"
STEP_NS = 250_000


def simulate(asset, output, steps):
    if steps < 1:
        raise ValueError("positive step count required")
    for path, digest in [(asset, ROOT_HASH), (asset.parent / SCHEMA, SCHEMA_HASH)]:
        if sha256(path.read_bytes()).hexdigest() != digest:
            raise ValueError(f"unexpected USD content at {path}")
    output.mkdir(parents=True, exist_ok=True)
    import warp as wp
    wp.config.kernel_cache_dir = str(output.parent.resolve() / "warp-cache")
    wp.init()
    wp.set_device("cpu")
    import newton
    import numpy as np
    from pxr import Usd, UsdPhysics

    stage = Usd.Stage.Open(str(asset.resolve()))
    if not stage or stage.GetCompositionErrors():
        raise ValueError("USD layer composition failed")
    joints = [UsdPhysics.Joint(p) for p in stage.Traverse() if p.IsA(UsdPhysics.Joint)]
    rigid = sum(p.HasAPI(UsdPhysics.RigidBodyAPI) for p in stage.Traverse())
    topology = Counter(str(j.GetPrim().GetTypeName()) for j in joints)
    excluded = sum(bool(j.GetExcludeFromArticulationAttr().Get()) for j in joints)
    if rigid != 43 or len(joints) != 48 or excluded != 6:
        raise ValueError("unexpected Digit v4 structure")
    builder = newton.ModelBuilder()
    builder.add_usd(stage, load_visual_shapes=False, load_static_visual_shapes=False,
                    enable_self_collisions=True)
    # Keep loop constraints in the model. Only individual revolute axes
    # admit a position and velocity in the scalar JointState projection.
    if builder.body_count != rigid or builder.joint_count != len(joints) + 1:
        raise ValueError("unexpected body or joint count including the free base")
    indices = [i for i, t in enumerate(builder.joint_type) if t == newton.JointType.REVOLUTE]
    paths = [builder.joint_label[i] for i in indices]
    names = tuple(Path(p).name for p in paths)
    if (set(paths) != {str(j.GetPath()) for j in joints if j.GetPrim().IsA(UsdPhysics.RevoluteJoint)}
            or len(set(names)) != 34):
        raise ValueError("revolute joint mapping mismatch")
    builder.add_ground_plane()
    model = builder.finalize(device="cpu")
    pos = model.joint_q_start.numpy()[indices]
    vel = model.joint_qd_start.numpy()[indices]
    current, other = model.state(), model.state()
    newton.eval_fk(model, model.joint_q, model.joint_qd, current)
    solver = newton.solvers.SolverXPBD(model, iterations=12)
    pipeline = newton.CollisionPipeline(model)
    contacts = pipeline.contacts()
    control = model.control()
    api = RobotState("agility-digit-site-full@1.0.0")
    digest = sha256()
    peak = 0.0
    with (output / "trajectory.bin").open("wb") as stream:
        for step in range(1, steps + 1):
            current.clear_forces()
            pipeline.collide(current, contacts)
            solver.step(current, other, control, contacts, STEP_NS * 1e-9)
            current, other = other, current
            newton.eval_ik(model, current, current.joint_q, current.joint_qd)
            q, qd = current.joint_q.numpy(), current.joint_qd.numpy()
            if not all(np.isfinite(a).all() for a in (q, qd, current.body_q.numpy(), current.body_qd.numpy())):
                raise ValueError(f"non-finite state at step {step}")
            peak = max(peak, float(np.max(np.abs(qd[vel]))))
            sec, ns = divmod(step * STEP_NS, 1_000_000_000)
            sample = RosJointState(sec, ns, "", names, tuple(map(float, q[pos])), tuple(map(float, qd[vel])))
            frame = api.encode(sample)
            if api.decode(frame) != sample:
                raise ValueError(f"SDK round trip failed at step {step}")
            stream.write(struct.pack("<I", len(frame)) + frame)
            digest.update(frame)
    if not peak:
        raise ValueError("constant trajectory")
    meta = dict(profile=api.route["name"], asset_sha256=ROOT_HASH, schema_sha256=SCHEMA_HASH,
                versions={p: version(p) for p in ("newton", "numpy", "warp-lang", "usd-core", "newton-usd-schemas")},
                solver="XPBD CPU", iterations=12, rigid_bodies=rigid, joint_prims=dict(topology),
                excluded_from_articulation=excluded, revolute_names=names, peak_rad_s=peak,
                frames=steps, step_ns=STEP_NS, sha256=digest.hexdigest())
    (output / "manifest.json").write_text(json.dumps(meta, indent=2) + "\n")
    print(json.dumps(meta))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--asset", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--steps", type=int, default=1000)
    args = parser.parse_args()
    simulate(args.asset, args.output, args.steps)
