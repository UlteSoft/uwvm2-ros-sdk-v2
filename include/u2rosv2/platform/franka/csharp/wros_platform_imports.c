__attribute__((import_module("uwvm_ros_v2.platform_extension.franka.v1"), import_name("version")))
extern uint32_t _raw_franka_version(void);
uint32_t wros_plat_franka_version(void) { return _raw_franka_version(); }

__attribute__((import_module("uwvm_ros_v2.platform_extension.franka.v1"), import_name("profile")))
extern uint32_t _raw_franka_profile(void);
uint32_t wros_plat_franka_profile(void) { return _raw_franka_profile(); }

__attribute__((import_module("uwvm_ros_v2.platform_extension.franka.v1"), import_name("wire.decode")))
extern uint32_t _raw_franka_wire_decode(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_franka_wire_decode(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_franka_wire_decode(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2.platform_extension.franka.v1"), import_name("wire.encode")))
extern uint32_t _raw_franka_wire_encode(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_franka_wire_encode(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_franka_wire_encode(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2.platform_extension.franka.v1"), import_name("rt.compute")))
extern uint32_t _raw_franka_rt_compute(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_franka_rt_compute(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_franka_rt_compute(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2.platform_extension.franka.v1"), import_name("rt.validate")))
extern uint32_t _raw_franka_rt_validate(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_franka_rt_validate(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_franka_rt_validate(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2.platform_extension.franka.v1"), import_name("feedback.submit")))
extern uint32_t _raw_franka_feedback_submit(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_franka_feedback_submit(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_franka_feedback_submit(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2.platform_extension.franka.v1"), import_name("feedback.take")))
extern uint32_t _raw_franka_feedback_take(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_franka_feedback_take(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_franka_feedback_take(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2.platform_extension.franka.v1"), import_name("command.submit")))
extern uint32_t _raw_franka_command_submit(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_franka_command_submit(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_franka_command_submit(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2.platform_extension.franka.v1"), import_name("command.result")))
extern uint32_t _raw_franka_command_result(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_franka_command_result(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_franka_command_result(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("abi")))
extern uint32_t _raw_u2r_abi(void);
uint32_t wros_plat_u2r_abi(void) { return _raw_u2r_abi(); }

__attribute__((import_module("uwvm_ros_v2"), import_name("action.cancel")))
extern uint32_t _raw_u2r_action_cancel(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_action_cancel(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_action_cancel(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("action.cancel.set")))
extern uint32_t _raw_u2r_action_cancel_set(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_action_cancel_set(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_action_cancel_set(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("action.describe")))
extern uint32_t _raw_u2r_action_describe(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_action_describe(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_action_describe(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("action.open")))
extern uint32_t _raw_u2r_action_open(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_action_open(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_action_open(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("action.respond")))
extern uint32_t _raw_u2r_action_respond(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_action_respond(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_action_respond(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("action.submit")))
extern uint32_t _raw_u2r_action_submit(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_action_submit(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_action_submit(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("action.take")))
extern uint32_t _raw_u2r_action_take(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_action_take(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_action_take(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("artifact.abort")))
extern uint32_t _raw_u2r_artifact_abort(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_artifact_abort(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_artifact_abort(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("artifact.append")))
extern uint32_t _raw_u2r_artifact_append(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_artifact_append(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_artifact_append(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("artifact.begin")))
extern uint32_t _raw_u2r_artifact_begin(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_artifact_begin(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_artifact_begin(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("artifact.commit")))
extern uint32_t _raw_u2r_artifact_commit(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_artifact_commit(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_artifact_commit(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("artifact.describe")))
extern uint32_t _raw_u2r_artifact_describe(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_artifact_describe(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_artifact_describe(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("artifact.open")))
extern uint32_t _raw_u2r_artifact_open(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_artifact_open(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_artifact_open(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("artifact.publish")))
extern uint32_t _raw_u2r_artifact_publish(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_artifact_publish(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_artifact_publish(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("artifact.read")))
extern uint32_t _raw_u2r_artifact_read(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_artifact_read(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_artifact_read(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("artifact.receipt")))
extern uint32_t _raw_u2r_artifact_receipt(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_artifact_receipt(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_artifact_receipt(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("artifact.remove")))
extern uint32_t _raw_u2r_artifact_remove(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_artifact_remove(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_artifact_remove(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("artifact.status")))
extern uint32_t _raw_u2r_artifact_status(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_artifact_status(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_artifact_status(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("bridge.create")))
extern uint32_t _raw_u2r_bridge_create(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_bridge_create(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_bridge_create(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("bridge.describe")))
extern uint32_t _raw_u2r_bridge_describe(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_bridge_describe(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_bridge_describe(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("bridge.start")))
extern uint32_t _raw_u2r_bridge_start(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_bridge_start(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_bridge_start(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("bridge.stop")))
extern uint32_t _raw_u2r_bridge_stop(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_bridge_stop(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_bridge_stop(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("buffer.create")))
extern uint32_t _raw_u2r_buffer_create(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_buffer_create(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_buffer_create(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("buffer.describe")))
extern uint32_t _raw_u2r_buffer_describe(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_buffer_describe(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_buffer_describe(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("buffer.read")))
extern uint32_t _raw_u2r_buffer_read(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_buffer_read(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_buffer_read(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("buffer.seal")))
extern uint32_t _raw_u2r_buffer_seal(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_buffer_seal(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_buffer_seal(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("buffer.write")))
extern uint32_t _raw_u2r_buffer_write(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_buffer_write(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_buffer_write(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("capability.close")))
extern uint32_t _raw_u2r_capability_close(uint64_t a0);
uint32_t wros_plat_u2r_capability_close(uint64_t a0) { return _raw_u2r_capability_close(a0); }

__attribute__((import_module("uwvm_ros_v2"), import_name("capability.open")))
extern uint32_t _raw_u2r_capability_open(uint32_t a0, uint64_t a1, uint64_t a2, uint64_t a3);
uint32_t wros_plat_u2r_capability_open(uint32_t a0, uint64_t a1, uint64_t a2, uint64_t a3) { return _raw_u2r_capability_open(a0, a1, a2, a3); }

__attribute__((import_module("uwvm_ros_v2"), import_name("capability.revoke")))
extern uint32_t _raw_u2r_capability_revoke(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_capability_revoke(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_capability_revoke(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("clock.create")))
extern uint32_t _raw_u2r_clock_create(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_clock_create(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_clock_create(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("clock.read")))
extern uint32_t _raw_u2r_clock_read(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_clock_read(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_clock_read(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("clock.update")))
extern uint32_t _raw_u2r_clock_update(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_clock_update(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_clock_update(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("communication.open.cancel")))
extern uint32_t _raw_u2r_communication_open_cancel(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_communication_open_cancel(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_communication_open_cancel(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("communication.open.take")))
extern uint32_t _raw_u2r_communication_open_take(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_communication_open_take(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_communication_open_take(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("context.describe")))
extern uint32_t _raw_u2r_context_describe(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_context_describe(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_context_describe(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("context.open")))
extern uint32_t _raw_u2r_context_open(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_context_open(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_context_open(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("context.shutdown")))
extern uint32_t _raw_u2r_context_shutdown(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_context_shutdown(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_context_shutdown(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("control.open")))
extern uint32_t _raw_u2r_control_open(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_control_open(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_control_open(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("control.result")))
extern uint32_t _raw_u2r_control_result(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_control_result(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_control_result(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("control.sample")))
extern uint32_t _raw_u2r_control_sample(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_control_sample(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_control_sample(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("control.stop")))
extern uint32_t _raw_u2r_control_stop(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_control_stop(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_control_stop(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("control.submit")))
extern uint32_t _raw_u2r_control_submit(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_control_submit(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_control_submit(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("device.describe")))
extern uint32_t _raw_u2r_device_describe(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_device_describe(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_device_describe(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("device.open")))
extern uint32_t _raw_u2r_device_open(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_device_open(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_device_open(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("device.result")))
extern uint32_t _raw_u2r_device_result(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_device_result(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_device_result(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("device.stop")))
extern uint32_t _raw_u2r_device_stop(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_device_stop(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_device_stop(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("device.submit")))
extern uint32_t _raw_u2r_device_submit(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_device_submit(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_device_submit(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("diagnostic.read")))
extern uint32_t _raw_u2r_diagnostic_read(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_diagnostic_read(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_diagnostic_read(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("driver.connect")))
extern uint32_t _raw_u2r_driver_connect(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_driver_connect(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_driver_connect(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("driver.describe")))
extern uint32_t _raw_u2r_driver_describe(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_driver_describe(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_driver_describe(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("driver.disconnect")))
extern uint32_t _raw_u2r_driver_disconnect(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_driver_disconnect(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_driver_disconnect(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("driver.result")))
extern uint32_t _raw_u2r_driver_result(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_driver_result(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_driver_result(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("driver.submit")))
extern uint32_t _raw_u2r_driver_submit(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_driver_submit(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_driver_submit(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("event.stream.close")))
extern uint32_t _raw_u2r_event_stream_close(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_event_stream_close(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_event_stream_close(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("event.stream.open")))
extern uint32_t _raw_u2r_event_stream_open(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_event_stream_open(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_event_stream_open(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("event.stream.poll")))
extern uint32_t _raw_u2r_event_stream_poll(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_event_stream_poll(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_event_stream_poll(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("graph.snapshot")))
extern uint32_t _raw_u2r_graph_snapshot(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_graph_snapshot(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_graph_snapshot(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("graph.watch")))
extern uint32_t _raw_u2r_graph_watch(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_graph_watch(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_graph_watch(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("guard.create")))
extern uint32_t _raw_u2r_guard_create(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_guard_create(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_guard_create(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("guard.take")))
extern uint32_t _raw_u2r_guard_take(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_guard_take(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_guard_take(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("guard.trigger")))
extern uint32_t _raw_u2r_guard_trigger(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_guard_trigger(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_guard_trigger(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("lifecycle.open")))
extern uint32_t _raw_u2r_lifecycle_open(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_lifecycle_open(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_lifecycle_open(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("lifecycle.respond")))
extern uint32_t _raw_u2r_lifecycle_respond(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_lifecycle_respond(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_lifecycle_respond(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("lifecycle.state")))
extern uint32_t _raw_u2r_lifecycle_state(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_lifecycle_state(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_lifecycle_state(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("lifecycle.submit")))
extern uint32_t _raw_u2r_lifecycle_submit(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_lifecycle_submit(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_lifecycle_submit(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("lifecycle.take")))
extern uint32_t _raw_u2r_lifecycle_take(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_lifecycle_take(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_lifecycle_take(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("lifecycle.transitions")))
extern uint32_t _raw_u2r_lifecycle_transitions(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_lifecycle_transitions(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_lifecycle_transitions(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("log.emit")))
extern uint32_t _raw_u2r_log_emit(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_log_emit(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_log_emit(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("media.close")))
extern uint32_t _raw_u2r_media_close(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_media_close(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_media_close(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("media.open")))
extern uint32_t _raw_u2r_media_open(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_media_open(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_media_open(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("media.submit")))
extern uint32_t _raw_u2r_media_submit(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_media_submit(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_media_submit(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("media.take")))
extern uint32_t _raw_u2r_media_take(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_media_take(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_media_take(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("model.cancel")))
extern uint32_t _raw_u2r_model_cancel(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_model_cancel(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_model_cancel(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("model.describe")))
extern uint32_t _raw_u2r_model_describe(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_model_describe(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_model_describe(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("model.open")))
extern uint32_t _raw_u2r_model_open(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_model_open(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_model_open(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("model.submit")))
extern uint32_t _raw_u2r_model_submit(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_model_submit(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_model_submit(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("model.take")))
extern uint32_t _raw_u2r_model_take(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_model_take(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_model_take(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("module.call.acknowledge")))
extern uint32_t _raw_u2r_module_call_acknowledge(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_module_call_acknowledge(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_module_call_acknowledge(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("module.call.cancel")))
extern uint32_t _raw_u2r_module_call_cancel(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_module_call_cancel(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_module_call_cancel(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("module.call.respond")))
extern uint32_t _raw_u2r_module_call_respond(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_module_call_respond(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_module_call_respond(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("module.call.result")))
extern uint32_t _raw_u2r_module_call_result(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_module_call_result(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_module_call_result(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("module.call.submit")))
extern uint32_t _raw_u2r_module_call_submit(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_module_call_submit(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_module_call_submit(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("module.call.take")))
extern uint32_t _raw_u2r_module_call_take(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_module_call_take(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_module_call_take(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("module.describe")))
extern uint32_t _raw_u2r_module_describe(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_module_describe(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_module_describe(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("module.exports")))
extern uint32_t _raw_u2r_module_exports(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_module_exports(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_module_exports(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("module.group")))
extern uint32_t _raw_u2r_module_group(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_module_group(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_module_group(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("module.importers")))
extern uint32_t _raw_u2r_module_importers(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_module_importers(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_module_importers(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("module.imports")))
extern uint32_t _raw_u2r_module_imports(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_module_imports(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_module_imports(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("module.permission.report")))
extern uint32_t _raw_u2r_module_permission_report(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_module_permission_report(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_module_permission_report(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("node.describe")))
extern uint32_t _raw_u2r_node_describe(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_node_describe(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_node_describe(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("node.open")))
extern uint32_t _raw_u2r_node_open(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_node_open(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_node_open(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("parameter.declare")))
extern uint32_t _raw_u2r_parameter_declare(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_parameter_declare(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_parameter_declare(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("parameter.describe")))
extern uint32_t _raw_u2r_parameter_describe(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_parameter_describe(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_parameter_describe(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("parameter.exists")))
extern uint32_t _raw_u2r_parameter_exists(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_parameter_exists(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_parameter_exists(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("parameter.get")))
extern uint32_t _raw_u2r_parameter_get(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_parameter_get(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_parameter_get(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("parameter.list")))
extern uint32_t _raw_u2r_parameter_list(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_parameter_list(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_parameter_list(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("parameter.open")))
extern uint32_t _raw_u2r_parameter_open(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_parameter_open(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_parameter_open(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("parameter.respond")))
extern uint32_t _raw_u2r_parameter_respond(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_parameter_respond(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_parameter_respond(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("parameter.search")))
extern uint32_t _raw_u2r_parameter_search(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_parameter_search(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_parameter_search(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("parameter.set")))
extern uint32_t _raw_u2r_parameter_set(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_parameter_set(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_parameter_set(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("parameter.set.atomic")))
extern uint32_t _raw_u2r_parameter_set_atomic(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_parameter_set_atomic(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_parameter_set_atomic(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("parameter.take")))
extern uint32_t _raw_u2r_parameter_take(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_parameter_take(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_parameter_take(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("parameter.undeclare")))
extern uint32_t _raw_u2r_parameter_undeclare(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_parameter_undeclare(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_parameter_undeclare(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("permission.report")))
extern uint32_t _raw_u2r_permission_report(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_permission_report(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_permission_report(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("proposal.accept")))
extern uint32_t _raw_u2r_proposal_accept(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_proposal_accept(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_proposal_accept(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("proposal.capture")))
extern uint32_t _raw_u2r_proposal_capture(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_proposal_capture(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_proposal_capture(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("proposal.publish")))
extern uint32_t _raw_u2r_proposal_publish(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_proposal_publish(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_proposal_publish(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("proposal.read")))
extern uint32_t _raw_u2r_proposal_read(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_proposal_read(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_proposal_read(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("qos.acknowledgements.wait")))
extern uint32_t _raw_u2r_qos_acknowledgements_wait(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_qos_acknowledgements_wait(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_qos_acknowledgements_wait(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("qos.describe")))
extern uint32_t _raw_u2r_qos_describe(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_qos_describe(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_qos_describe(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("qos.liveliness.assert")))
extern uint32_t _raw_u2r_qos_liveliness_assert(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_qos_liveliness_assert(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_qos_liveliness_assert(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("recording.append")))
extern uint32_t _raw_u2r_recording_append(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_recording_append(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_recording_append(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("recording.checkpoint")))
extern uint32_t _raw_u2r_recording_checkpoint(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_recording_checkpoint(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_recording_checkpoint(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("recording.open")))
extern uint32_t _raw_u2r_recording_open(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_recording_open(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_recording_open(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("recording.stop")))
extern uint32_t _raw_u2r_recording_stop(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_recording_stop(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_recording_stop(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("replay.open")))
extern uint32_t _raw_u2r_replay_open(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_replay_open(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_replay_open(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("replay.read")))
extern uint32_t _raw_u2r_replay_read(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_replay_read(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_replay_read(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("replay.seek")))
extern uint32_t _raw_u2r_replay_seek(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_replay_seek(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_replay_seek(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("request.describe")))
extern uint32_t _raw_u2r_request_describe(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_request_describe(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_request_describe(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("request.release")))
extern uint32_t _raw_u2r_request_release(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_request_release(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_request_release(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("resource.close")))
extern uint32_t _raw_u2r_resource_close(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_resource_close(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_resource_close(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("sensor.describe")))
extern uint32_t _raw_u2r_sensor_describe(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_sensor_describe(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_sensor_describe(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("sensor.open")))
extern uint32_t _raw_u2r_sensor_open(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_sensor_open(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_sensor_open(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("sensor.take")))
extern uint32_t _raw_u2r_sensor_take(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_sensor_take(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_sensor_take(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("service.abandon")))
extern uint32_t _raw_u2r_service_abandon(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_service_abandon(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_service_abandon(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("service.acknowledge")))
extern uint32_t _raw_u2r_service_acknowledge(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_service_acknowledge(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_service_acknowledge(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("service.available")))
extern uint32_t _raw_u2r_service_available(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_service_available(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_service_available(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("service.describe")))
extern uint32_t _raw_u2r_service_describe(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_service_describe(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_service_describe(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("service.open")))
extern uint32_t _raw_u2r_service_open(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_service_open(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_service_open(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("service.release")))
extern uint32_t _raw_u2r_service_release(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_service_release(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_service_release(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("service.reserve")))
extern uint32_t _raw_u2r_service_reserve(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_service_reserve(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_service_reserve(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("service.respond")))
extern uint32_t _raw_u2r_service_respond(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_service_respond(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_service_respond(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("service.submit")))
extern uint32_t _raw_u2r_service_submit(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_service_submit(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_service_submit(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("service.take")))
extern uint32_t _raw_u2r_service_take(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_service_take(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_service_take(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("timer.cancel")))
extern uint32_t _raw_u2r_timer_cancel(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_timer_cancel(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_timer_cancel(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("timer.create")))
extern uint32_t _raw_u2r_timer_create(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_timer_create(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_timer_create(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("timer.reset")))
extern uint32_t _raw_u2r_timer_reset(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_timer_reset(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_timer_reset(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("timer.take")))
extern uint32_t _raw_u2r_timer_take(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_timer_take(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_timer_take(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("topic.acknowledge")))
extern uint32_t _raw_u2r_topic_acknowledge(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_topic_acknowledge(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_topic_acknowledge(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("topic.describe")))
extern uint32_t _raw_u2r_topic_describe(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_topic_describe(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_topic_describe(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("topic.open")))
extern uint32_t _raw_u2r_topic_open(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_topic_open(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_topic_open(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("topic.publish")))
extern uint32_t _raw_u2r_topic_publish(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_topic_publish(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_topic_publish(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("topic.release")))
extern uint32_t _raw_u2r_topic_release(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_topic_release(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_topic_release(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("topic.reserve")))
extern uint32_t _raw_u2r_topic_reserve(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_topic_reserve(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_topic_reserve(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("topic.take")))
extern uint32_t _raw_u2r_topic_take(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_topic_take(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_topic_take(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("transform.available")))
extern uint32_t _raw_u2r_transform_available(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_transform_available(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_transform_available(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("transform.cancel")))
extern uint32_t _raw_u2r_transform_cancel(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_transform_cancel(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_transform_cancel(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("transform.clear")))
extern uint32_t _raw_u2r_transform_clear(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_transform_clear(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_transform_clear(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("transform.lookup")))
extern uint32_t _raw_u2r_transform_lookup(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_transform_lookup(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_transform_lookup(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("transform.open")))
extern uint32_t _raw_u2r_transform_open(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_transform_open(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_transform_open(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("transform.publish")))
extern uint32_t _raw_u2r_transform_publish(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_transform_publish(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_transform_publish(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("transform.submit")))
extern uint32_t _raw_u2r_transform_submit(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_transform_submit(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_transform_submit(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("transform.take")))
extern uint32_t _raw_u2r_transform_take(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_transform_take(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_transform_take(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("transform.velocity")))
extern uint32_t _raw_u2r_transform_velocity(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_transform_velocity(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_transform_velocity(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("type.describe")))
extern uint32_t _raw_u2r_type_describe(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_type_describe(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_type_describe(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("vm.describe")))
extern uint32_t _raw_u2r_vm_describe(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_vm_describe(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_vm_describe(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("wait.acknowledge")))
extern uint32_t _raw_u2r_wait_acknowledge(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_wait_acknowledge(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_wait_acknowledge(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("wait.add")))
extern uint32_t _raw_u2r_wait_add(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_wait_add(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_wait_add(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("wait.create")))
extern uint32_t _raw_u2r_wait_create(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_wait_create(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_wait_create(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("wait.poll")))
extern uint32_t _raw_u2r_wait_poll(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_wait_poll(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_wait_poll(a0, a1, a2, a3, a4, a5, a6); }

__attribute__((import_module("uwvm_ros_v2"), import_name("wait.remove")))
extern uint32_t _raw_u2r_wait_remove(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6);
uint32_t wros_plat_u2r_wait_remove(uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6) { return _raw_u2r_wait_remove(a0, a1, a2, a3, a4, a5, a6); }
