/** Bind an external Wasm import object or this QuickJS guest's selected imports. */
export function robot(imports) {
    const raw = imports === undefined ? globalThis.wros.raw : null;
    const host = raw ? null : imports["uwvm_ros_v2.platform_extension.boston_dynamics.v1"];
    const field = name => raw ? raw["boston_dynamics." + name] : host[name];
    return { profile: field("profile"), version: field("version"), decode: field("wire.decode"), encode: field("wire.encode"),
        feedbackSubmit: field("feedback.submit"), feedbackTake: field("feedback.take"),
        commandSubmit: field("command.submit"), commandResult: field("command.result") };
}
