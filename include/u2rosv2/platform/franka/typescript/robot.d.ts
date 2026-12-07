type Converter = (typeAndOrder: bigint, memory: number, source: bigint, size: bigint,
                  output: bigint, capacity: bigint, length: bigint) => number;
export declare function robot(imports?: {
    "uwvm_ros_v2.platform_extension.franka.v1": { profile(): number, version(): number, "wire.decode": Converter, "wire.encode": Converter, "rt.compute": Converter, "rt.validate": Converter,
        "feedback.submit": Converter, "feedback.take": Converter, "command.submit": Converter, "command.result": Converter }
}): { profile(): number, version(): number, decode: Converter, encode: Converter, compute: Converter, validate: Converter, feedbackSubmit: Converter, feedbackTake: Converter,
    commandSubmit: Converter, commandResult: Converter };
