type Converter = (typeAndOrder: bigint, memory: number, source: bigint, size: bigint,
                  output: bigint, capacity: bigint, length: bigint) => number;
export declare function aimdk(imports: {
    "uwvm_ros_v2.platform_extension.agibot.v1": { version(): number, "cdr.decode": Converter, "cdr.encode": Converter,
        "feedback.submit": Converter, "feedback.take": Converter, "command.submit": Converter, "command.result": Converter }
}): { version(): number, decode: Converter, encode: Converter, feedbackSubmit: Converter, feedbackTake: Converter,
    commandSubmit: Converter, commandResult: Converter };
