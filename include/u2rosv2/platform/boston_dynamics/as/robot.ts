@external("uwvm_ros_v2.platform_extension.boston_dynamics.v1", "profile")
export declare function profile(): u32;
@external("uwvm_ros_v2.platform_extension.boston_dynamics.v1", "version")
export declare function version(): u32;
@external("uwvm_ros_v2.platform_extension.boston_dynamics.v1", "wire.decode")
export declare function decode(type: u64, memory: u32, source: u64, size: u64, output: u64, capacity: u64, length: u64): u32;
@external("uwvm_ros_v2.platform_extension.boston_dynamics.v1", "wire.encode")
export declare function encode(typeAndOrder: u64, memory: u32, source: u64, size: u64, output: u64, capacity: u64, length: u64): u32;
@external("uwvm_ros_v2.platform_extension.boston_dynamics.v1", "feedback.submit")
export declare function feedbackSubmit(cap: u64, memory: u32, source: u64, size: u64, output: u64, capacity: u64, length: u64): u32;
@external("uwvm_ros_v2.platform_extension.boston_dynamics.v1", "feedback.take")
export declare function feedbackTake(cap: u64, memory: u32, source: u64, size: u64, output: u64, capacity: u64, length: u64): u32;
@external("uwvm_ros_v2.platform_extension.boston_dynamics.v1", "command.submit")
export declare function commandSubmit(cap: u64, memory: u32, source: u64, size: u64, output: u64, capacity: u64, length: u64): u32;
@external("uwvm_ros_v2.platform_extension.boston_dynamics.v1", "command.result")
export declare function commandResult(cap: u64, memory: u32, source: u64, size: u64, output: u64, capacity: u64, length: u64): u32;
