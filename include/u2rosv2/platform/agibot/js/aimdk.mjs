/** Bind the AgiBot host namespace supplied by the deployment. */
export function aimdk(imports) {
    const host = imports["uwvm_ros_v2.platform_extension.agibot.v1"];
    return { version: host.version, decode: host["cdr.decode"], encode: host["cdr.encode"],
        feedbackSubmit: host["feedback.submit"], feedbackTake: host["feedback.take"],
        commandSubmit: host["command.submit"], commandResult: host["command.result"] };
}
