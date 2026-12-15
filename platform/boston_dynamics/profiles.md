# Boston Dynamics profiles

Each VM selects one profile for `uwvm_ros_v2.platform_extension.boston_dynamics.v1`. Existing deployments retain Spot SDK 5.0.1. Each release has distinct route digests, even for identically named methods. Use separate VMs and site peers to access Spot and Orbit concurrently.

| Profile | Interface | Routes |
| --- | --- | ---: |
| `spot-sdk@5.0.1` | Spot gRPC, default | 257 |
| `spot-sdk@5.2.0` | [Spot 5.2 Protobuf definitions](https://github.com/boston-dynamics/spot-sdk/tree/04537ddafe0641d1751af3eb9e76cb785fc18594/protos) | 264 |
| `spot-ros1@1.1.0` | Spot ROS 1 | 164 |
| `spot-ros2@0.0.0` | Spot ROS 2 | 178 |
| `orbit-api@1.0.0` | Three read-only [Orbit 5.2 v1](https://dev.bostondynamics.com/docs/concepts/orbit/orbit_api.html) queries | 3 |

## Select an interface

Set `boston-dynamics-version` on the deployment's `<vm>`. Set the matching `boston-dynamics-route`, `contract-sha256`, `boston-dynamics-peer-uid` and `boston-dynamics-frame-bytes` on its `<attachment>`. Look up the key and digest in `routes.json`. Selecting a profile grants no driver authority. For a local codec guest, use the following commands.

```sh
python3 spot.py --version spot-sdk@5.2.0 schema bosdyn.api.GetFanInformationResponse
python3 spot.py --version orbit-api@1.0.0 routes
uwvm2-ros --wasm-set-main-module-name main --ros-scene-create robot \
  --ros-scene-bind robot main \
  --ros-scene robot platform_extension.version uwvm_ros_v2.platform_extension.boston_dynamics.v1 spot-sdk@5.2.0 \
  --ros-scene robot platform_extension uwvm_ros_v2.platform_extension.boston_dynamics.v1 enable \
  --run guest.wasm
```

## Site peers

Local messages require Python protobuf. Install the matching bosdyn-client and bosdyn-api releases for a Spot gRPC peer. Configure `SPOT_ADDRESS`, `SPOT_TOKEN_FILE` and optionally `SPOT_SERVICE_NAME` in the site service manager. Controlled writes still require the site's interlock or a registered operator handler.

For Orbit set `ORBIT_URL` to an HTTPS origin without a path, `ORBIT_TOKEN_FILE` to a file containing a read-only token, and optionally `ORBIT_CA_FILE` to the site's CA bundle. Keep credentials out of guests and manifests. The peer verifies the server certificate and hostname, refuses redirects, and reads up to 1 MiB of JSON per GET.

[orbit.proto](orbit.proto) defines the local WROS projection. Each key starts with `orbit-api@1.0.0:call:/wros.orbit.v1.`. The read-only service calls use `command.submit` and `command.result`. Both frames contain a zero byte followed by a Protobuf message. List requests default to 25 items and accept at most 100. Start at offset zero, advance by the number of returned items and stop on an empty page or at page.count.

| Suffix | Request | Response fields |
| --- | --- | --- |
| `Fleet/ListRobots` | limit, offset | items with id and nickname, page metadata |
| `Fleet/GetRobot` | id | id, nickname |
| `Facilities/ListSiteWalks` | limit, offset | items with id and name, page metadata |

These operations cannot schedule missions or move a robot. Local tests provide no evidence of hardware qualification, vendor certification, a SpaceX deployment, or Atlas, Stretch or Optimus control.

## Regenerate the interfaces

Use grpcio-tools 1.78.0. Compile all .proto files from the pinned Spot commit above in lexicographic path order, with protos and the grpc_tools/_proto directory as include roots and `--include_imports --descriptor_set_out=spot-5.2.0.pb`. Compile orbit.proto from this directory with `python3 -m grpc_tools.protoc -I. --include_imports --descriptor_set_out=orbit.pb orbit.proto`. Keep the original spot.pb for 5.0.1. Run `python3 generate.py --runtime PATH_TO_VM --deployer PATH_TO_DEPLOYER` here. The script checks the descriptor digests and reuses the two pinned ROS releases from catalog.json unless --ros-upstream is supplied. Regenerate the SDK contracts and bindings with src/platform/extract_platform_contracts.py and src/platform/generate.py in the SDK checkout.
