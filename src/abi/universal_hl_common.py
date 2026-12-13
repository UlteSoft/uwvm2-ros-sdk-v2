"""Shared metadata and C11 runtime generator for universal u2rosv2 high-level SDKs."""
from __future__ import annotations

FACADES: tuple[tuple[str, str, str], ...] = (
    ("Context", "context", "ROS 2 context lifecycle (context.open / context.describe / context.shutdown)"),
    ("Node", "node", "ROS node registration and namespace identity (node.open / node.describe)"),
    ("Publisher", "topic", "Zero-copy topic publication with backpressure (topic.open / topic.publish)"),
    ("Subscriber", "topic", "Lease-based topic subscription and acknowledgement (topic.take / reserve / acknowledge / release)"),
    ("Service", "service", "Service client/server request-response flow (service.submit / take / respond / reserve)"),
    ("Action", "action", "Preemptible long-running action goal/feedback/result client & server"),
    ("Parameter", "parameter", "Typed & atomic ROS 2 parameter server client"),
    ("TransformBuffer", "transform", "SE(3) transform buffer, velocity queries, and pure-guest tf2_compose"),
    ("Lifecycle", "lifecycle", "Managed lifecycle node state transitions and transition queries"),
    ("Clock", "clock", "Steady / System / ROS time source handle"),
    ("Timer", "timer", "Periodic deadline timer management"),
    ("Rate", "wait", "Deterministic loop rate and WaitSet scheduling helpers"),
    ("WaitSet", "wait", "Multi-handle event polling & acknowledgement wait set"),
    ("QoS", "qos", "QoS profile, liveliness assertion, and acknowledgement waiting"),
    ("Logger", "log", "Structured diagnostic logging (log.emit / diagnostic.read)"),
    ("Control", "control", "Closed-loop controller submit/sample/result/stop"),
    ("Sensor", "sensor", "Real-time sensor stream acquisition (sensor.open / describe / take)"),
    ("Device", "device", "Hardware device session handle (device.open / submit / result / stop)"),
    ("Driver", "driver", "Managed vendor driver connection and command/feedback exchange"),
    ("Artifact", "artifact", "Chunked immutable binary artifact begin/append/commit/read"),
    ("Recording", "recording", "Flight/telemetry bag recording (recording.open / append / checkpoint / stop)"),
    ("Replay", "replay", "Deterministic recorded stream replay & seek"),
    ("ModuleCall", "module_call", "Cross-module typed IPC call submit/take/respond/result"),
)

# Authoritative mapping from every high-level ROS 2 facade to exact contract operations.
FACADE_METHODS: dict[str, tuple[tuple[str, str], ...]] = {
    "Context": (("open", "context.open"), ("describe", "context.describe"), ("shutdown", "context.shutdown")),
    "Node": (("open", "node.open"), ("describe", "node.describe"), ("graph_snapshot", "graph.snapshot"), ("permission_report", "permission.report")),
    "Publisher": (("open", "topic.open"), ("publish", "topic.publish"), ("describe", "topic.describe"), ("liveliness_assert", "qos.liveliness.assert")),
    "Subscriber": (("open", "topic.open"), ("take", "topic.take"), ("reserve", "topic.reserve"), ("acknowledge", "topic.acknowledge"), ("release", "topic.release"), ("describe", "topic.describe")),
    "Service": (("open", "service.open"), ("submit", "service.submit"), ("take", "service.take"), ("respond", "service.respond"), ("reserve", "service.reserve"), ("acknowledge", "service.acknowledge"), ("release", "service.release"), ("abandon", "service.abandon"), ("available", "service.available"), ("describe", "service.describe")),
    "Action": (("open", "action.open"), ("submit", "action.submit"), ("take", "action.take"), ("respond", "action.respond"), ("cancel", "action.cancel"), ("cancel_set", "action.cancel.set"), ("describe", "action.describe")),
    "Parameter": (("open", "parameter.open"), ("declare", "parameter.declare"), ("undeclare", "parameter.undeclare"), ("exists", "parameter.exists"), ("get", "parameter.get"), ("set", "parameter.set"), ("set_atomic", "parameter.set.atomic"), ("list", "parameter.list"), ("search", "parameter.search"), ("take", "parameter.take"), ("respond", "parameter.respond"), ("describe", "parameter.describe")),
    "TransformBuffer": (("open", "transform.open"), ("publish", "transform.publish"), ("lookup", "transform.lookup"), ("velocity", "transform.velocity"), ("available", "transform.available"), ("submit", "transform.submit"), ("take", "transform.take"), ("cancel", "transform.cancel"), ("clear", "transform.clear")),
    "Lifecycle": (("open", "lifecycle.open"), ("state", "lifecycle.state"), ("transitions", "lifecycle.transitions"), ("submit", "lifecycle.submit"), ("take", "lifecycle.take"), ("respond", "lifecycle.respond")),
    "Clock": (("create", "clock.create"), ("read", "clock.read"), ("update", "clock.update")),
    "Timer": (("create", "timer.create"), ("take", "timer.take"), ("reset", "timer.reset"), ("cancel", "timer.cancel")),
    "Rate": (("create", "wait.create"), ("add", "wait.add"), ("poll", "wait.poll"), ("acknowledge", "wait.acknowledge")),
    "WaitSet": (("create", "wait.create"), ("add", "wait.add"), ("remove", "wait.remove"), ("poll", "wait.poll"), ("acknowledge", "wait.acknowledge")),
    "QoS": (("describe", "qos.describe"), ("liveliness_assert", "qos.liveliness.assert"), ("acknowledgements_wait", "qos.acknowledgements.wait")),
    "Logger": (("emit", "log.emit"), ("diagnostic_read", "diagnostic.read")),
    "Control": (("open", "control.open"), ("submit", "control.submit"), ("sample", "control.sample"), ("result", "control.result"), ("stop", "control.stop")),
    "Sensor": (("open", "sensor.open"), ("describe", "sensor.describe"), ("take", "sensor.take")),
    "Device": (("open", "device.open"), ("describe", "device.describe"), ("submit", "device.submit"), ("result", "device.result"), ("stop", "device.stop")),
    "Driver": (("connect", "driver.connect"), ("describe", "driver.describe"), ("submit", "driver.submit"), ("result", "driver.result"), ("disconnect", "driver.disconnect")),
    "Artifact": (("open", "artifact.open"), ("begin", "artifact.begin"), ("append", "artifact.append"), ("commit", "artifact.commit"), ("publish", "artifact.publish"), ("read", "artifact.read"), ("receipt", "artifact.receipt"), ("status", "artifact.status"), ("describe", "artifact.describe"), ("abort", "artifact.abort"), ("remove", "artifact.remove")),
    "Recording": (("open", "recording.open"), ("append", "recording.append"), ("checkpoint", "recording.checkpoint"), ("stop", "recording.stop")),
    "Replay": (("open", "replay.open"), ("read", "replay.read"), ("seek", "replay.seek")),
    "ModuleCall": (("submit", "module.call.submit"), ("take", "module.call.take"), ("respond", "module.call.respond"), ("result", "module.call.result"), ("acknowledge", "module.call.acknowledge"), ("cancel", "module.call.cancel")),
}


def op_kind(op_name: str) -> str:
    """Return ABI signature classification for a universal contract operation."""
    if op_name == "abi":
        return "abi"
    if op_name == "capability.open":
        return "cap_open"
    if op_name == "capability.close":
        return "cap_close"
    return "carrier"


def op_c_ident(op_name: str) -> str:
    """Return canonical C symbol suffix for an operation name."""
    return op_name.replace(".", "_")


def domain_member_name(domain: str, op_name: str) -> str:
    """Return domain-relative member name (snake_case) for an operation."""
    if op_name == "abi":
        return "abi"
    # Map module.* operations inside `modules` domain and `type.describe` inside `types` cleanly.
    prefix_map = {
        "modules": "module.",
        "types": "type.",
        "module_call": "module.call.",
    }
    prefix = prefix_map.get(domain, f"{domain}.")
    tail = op_name[len(prefix):] if op_name.startswith(prefix) else op_name
    return tail.replace(".", "_")


def extract_contract_summary(contract: dict) -> dict:
    """Build deterministic domain, operation, status, and schema tables from src/abi/contract.json."""
    ops = sorted({row["name"]: row for row in contract["operations"]}.values(), key=lambda r: r["name"])
    domain_ops: dict[str, list[str]] = {}
    ops_by_domain: dict[str, list[dict]] = {}
    op_kind_map: dict[str, str] = {}
    for row in ops:
        name = row["name"]
        dom = row["domain"]
        domain_ops.setdefault(dom, []).append(name)
        ops_by_domain.setdefault(dom, []).append({
            "name": name,
            "domain": dom,
            "member": domain_member_name(dom, name),
            "c_ident": op_c_ident(name),
            "kind": op_kind(name),
        })
        op_kind_map[name] = op_kind(name)
    domains = sorted(domain_ops)
    schemas = sorted(contract["schemas"])
    statuses = list(contract["statuses"].items())
    schema_details = []
    for sname in schemas:
        spec = contract["schemas"][sname]
        fields = spec.get("fields", [])
        variants = spec.get("variant", {})
        enums = spec.get("enums", {})
        schema_details.append({
            "name": sname,
            "kind": "variant" if variants else "struct",
            "field_count": len(fields) if fields else len(variants),
            "variant_count": len(variants),
            "enum_count": len(enums),
            "fields": fields,
            "variant": variants,
            "variant_tags": spec.get("variant_tags", {}),
            "enums": enums,
        })
    return {
        "module": contract["module"],
        "domain_count": len(domains),
        "operation_count": len(ops),
        "status_count": len(statuses),
        "schema_count": len(schemas),
        "domains": domains,
        "domain_ops": {d: sorted(v) for d, v in sorted(domain_ops.items())},
        "ops_by_domain": {d: sorted(v, key=lambda x: x["name"]) for d, v in sorted(ops_by_domain.items())},
        "op_kind": op_kind_map,
        "operations": [r["name"] for r in ops],
        "schemas": schemas,
        "schema_details": schema_details,
        "statuses": statuses,
        "facades": FACADES,
        "facade_methods": FACADE_METHODS,
    }


def _c_string_array(items: list[str], decl: str, *, static: bool) -> str:
    attr = "#if defined(__clang__) || defined(__GNUC__)\n__attribute__((unused))\n#endif\n" if static else ""
    lines = [f"{attr}static const char * const {decl}[] = {{"]
    for i in range(0, len(items), 4):
        chunk = ", ".join(f'"{x}"' for x in items[i:i + 4])
        lines.append(f"    {chunk},")
    lines.append("};")
    return "\n".join(lines)


def build_c_string_match_switch(
    items: list[tuple[str, str]],
    *,
    eq_fn: str,
    var: str = "name",
    default_expr: str = "0",
    suffix: str = "u",
) -> str:
    """Emit O(1) bounded-length + first-byte switch lookup for C/C++ without libc calls."""
    if not items:
        return f"    (void){var};\n    return {default_expr};"
    max_len = max(len(k) for k, _ in items)
    by_len: dict[int, list[tuple[str, str]]] = {}
    for k, val in items:
        by_len.setdefault(len(k), []).append((k, val))
    lines = [
        f"    if (!{var} || !{var}[0]) return {default_expr};",
        f"    size_t _n = 0{suffix};",
        f"    while ({var}[_n]) {{ if (++_n > {max_len}{suffix}) return {default_expr}; }}",
        f"    switch (_n) {{",
    ]
    for slen in sorted(by_len):
        bucket = by_len[slen]
        lines.append(f"    case {slen}{suffix}:")
        if len(bucket) == 1:
            k, val = bucket[0]
            lines.append(f'        if ({eq_fn}({var}, "{k}", {slen}{suffix})) return {val};')
            lines.append("        break;")
            continue
        by_c0: dict[str, list[tuple[str, str]]] = {}
        for k, val in bucket:
            by_c0.setdefault(k[0], []).append((k, val))
        lines.append(f"        switch ((unsigned char){var}[0]) {{")
        for c0 in sorted(by_c0):
            c_esc = c0 if c0 not in ("\\", "'") else "\\" + c0
            sub = by_c0[c0]
            lines.append(f"        case '{c_esc}':")
            if slen == 1:
                lines.append(f"            return {sub[0][1]};")
            else:
                for k, val in sub:
                    lines.append(f'            if ({eq_fn}({var} + 1{suffix}, "{k[1:]}", {slen - 1}{suffix})) return {val};')
                lines.append("            break;")
        lines.append("        default: break;")
        lines.append("        }")
        lines.append("        break;")
    lines.append("    default: break;")
    lines.append("    }")
    lines.append(f"    return {default_expr};")
    return "\n".join(lines)


def render_c_declarations(summary: dict, *, prefix: str = "u2r_hl_", inline: bool = False) -> str:
    """Emit C header declarations for the shared pure-C11 universal ROS 1 / ROS 2 / TF2 runtime."""
    lines = [
        f"#define {prefix.upper()}DOMAIN_COUNT {summary['domain_count']}u",
        f"#define {prefix.upper()}OPERATION_COUNT {summary['operation_count']}u",
        f"#define {prefix.upper()}STATUS_COUNT {summary['status_count']}u",
        f"#define {prefix.upper()}SCHEMA_COUNT {summary['schema_count']}u",
        "",
        f"typedef struct {{ uint8_t *buf; size_t cap; size_t pos; }} {prefix}writer_t;",
        f"typedef struct {{ const uint8_t *buf; size_t len; size_t pos; }} {prefix}reader_t;",
        f"typedef struct {{ int32_t sec; uint32_t nanosec; }} {prefix}time_t;",
        f"typedef struct {{ uint32_t seq; int32_t sec; uint32_t nanosec; }} {prefix}header_meta_t;",
        f"typedef struct {{ double x; double y; double z; }} {prefix}vec3_t;",
        f"typedef struct {{ double x; double y; double z; double w; }} {prefix}quat_t;",
        f"typedef struct {{ {prefix}vec3_t position; {prefix}quat_t orientation; }} {prefix}pose_t;",
        f"typedef struct {{ {prefix}vec3_t linear; {prefix}vec3_t angular; }} {prefix}twist_t;",
        f"typedef struct {{ uint64_t session; uint64_t sequence; }} {prefix}request_key_t;",
        f"typedef struct {{ uint64_t clock; uint64_t epoch; int64_t nanoseconds; }} {prefix}stamp_t;",
    ]
    for cls_name, domain, doc in summary["facades"]:
        cname = cls_name.lower()
        lines.append(
            f"typedef struct {{ uint64_t cap; uint64_t handle; uint64_t generation; uint64_t seq; }} {prefix}{cname}_t;"
        )
    if inline:
        return "\n".join(lines) + "\n"
    lines.extend([
        "",
        f"uint32_t {prefix}domain_count(void);",
        f"uint32_t {prefix}operation_count(void);",
        f"uint32_t {prefix}status_count(void);",
        f"uint32_t {prefix}schema_count(void);",
        f"int32_t {prefix}has_domain(const char *name);",
        f"int32_t {prefix}has_operation(const char *name);",
        f"int32_t {prefix}has_schema(const char *name);",
        f"const char *{prefix}status_name(uint32_t status);",
        "",
        f"void {prefix}writer_init({prefix}writer_t *w, uint8_t *buf, size_t cap);",
        f"int32_t {prefix}write_u32({prefix}writer_t *w, uint32_t v);",
        f"int32_t {prefix}write_i32({prefix}writer_t *w, int32_t v);",
        f"int32_t {prefix}write_u64({prefix}writer_t *w, uint64_t v);",
        f"int32_t {prefix}write_i64({prefix}writer_t *w, int64_t v);",
        f"int32_t {prefix}write_f64({prefix}writer_t *w, double v);",
        f"int32_t {prefix}write_blob({prefix}writer_t *w, const uint8_t *p, size_t n);",
        f"int32_t {prefix}write_text({prefix}writer_t *w, const char *s, size_t n);",
        f"void {prefix}reader_init({prefix}reader_t *r, const uint8_t *buf, size_t len);",
        f"int32_t {prefix}read_u32({prefix}reader_t *r, uint32_t *out);",
        f"int32_t {prefix}read_i32({prefix}reader_t *r, int32_t *out);",
        f"int32_t {prefix}read_u64({prefix}reader_t *r, uint64_t *out);",
        f"int32_t {prefix}read_i64({prefix}reader_t *r, int64_t *out);",
        f"int32_t {prefix}read_f64({prefix}reader_t *r, double *out);",
        f"int32_t {prefix}read_blob({prefix}reader_t *r, const uint8_t **out_ptr, size_t *out_len);",
        f"int32_t {prefix}read_text({prefix}reader_t *r, char *out_buf, size_t out_cap, size_t *out_len);",
        f"int32_t {prefix}reader_complete(const {prefix}reader_t *r);",
        f"size_t {prefix}encode_request_key(uint64_t session, uint64_t sequence, uint8_t *out, size_t cap);",
        f"int32_t {prefix}decode_request_key(const uint8_t *buf, size_t len, uint64_t *session, uint64_t *sequence);",
        f"size_t {prefix}encode_stamp(uint64_t clock_id, uint64_t epoch, int64_t ns, uint8_t *out, size_t cap);",
        f"int32_t {prefix}decode_stamp(const uint8_t *buf, size_t len, uint64_t *clock_id, uint64_t *epoch, int64_t *ns);",
        "",
        f"size_t {prefix}ros1_encode_string(const char *s, size_t slen, uint8_t *out, size_t cap);",
        f"int32_t {prefix}ros1_decode_string(const uint8_t *buf, size_t len, char *out, size_t cap, size_t *out_len);",
        f"size_t {prefix}ros1_encode_time(int32_t sec, uint32_t nsec, uint8_t *out, size_t cap);",
        f"int32_t {prefix}ros1_decode_time(const uint8_t *buf, size_t len, int32_t *sec, uint32_t *nsec);",
        f"size_t {prefix}ros1_encode_header(uint32_t seq, int32_t sec, uint32_t nsec, const char *fid, size_t fid_len, uint8_t *out, size_t cap);",
        f"int32_t {prefix}ros1_decode_header(const uint8_t *buf, size_t len, uint32_t *seq, int32_t *sec, uint32_t *nsec, char *fid, size_t fid_cap, size_t *fid_len);",
        f"size_t {prefix}ros1_encode_pose(const double pos[3], const double quat[4], uint8_t *out, size_t cap);",
        f"int32_t {prefix}ros1_decode_pose(const uint8_t *buf, size_t len, double pos[3], double quat[4]);",
        f"size_t {prefix}ros1_encode_twist(const double lin[3], const double ang[3], uint8_t *out, size_t cap);",
        f"int32_t {prefix}ros1_decode_twist(const uint8_t *buf, size_t len, double lin[3], double ang[3]);",
        f"size_t {prefix}ros1_encode_set_bool_req(int32_t data, uint8_t *out, size_t cap);",
        f"int32_t {prefix}ros1_decode_set_bool_req(const uint8_t *buf, size_t len, int32_t *data);",
        f"size_t {prefix}ros1_encode_set_bool_resp(int32_t success, const char *msg, size_t msg_len, uint8_t *out, size_t cap);",
        f"int32_t {prefix}ros1_decode_set_bool_resp(const uint8_t *buf, size_t len, int32_t *success, char *msg, size_t msg_cap, size_t *msg_len);",
        f"size_t {prefix}ros1_encode_add_two_ints_req(int64_t a, int64_t b, uint8_t *out, size_t cap);",
        f"int32_t {prefix}ros1_decode_add_two_ints_req(const uint8_t *buf, size_t len, int64_t *a, int64_t *b);",
        f"size_t {prefix}ros1_encode_add_two_ints_resp(int64_t sum, uint8_t *out, size_t cap);",
        f"int32_t {prefix}ros1_decode_add_two_ints_resp(const uint8_t *buf, size_t len, int64_t *sum);",
        f"size_t {prefix}ros1_encode_fibonacci_goal(int32_t order, uint8_t *out, size_t cap);",
        f"int32_t {prefix}ros1_decode_fibonacci_goal(const uint8_t *buf, size_t len, int32_t *order);",
        f"size_t {prefix}ros1_encode_fibonacci_result(const int32_t *seq, size_t count, uint8_t *out, size_t cap);",
        f"int32_t {prefix}ros1_decode_fibonacci_result(const uint8_t *buf, size_t len, int32_t *seq, size_t max_count, size_t *out_count);",
        "",
        f"size_t {prefix}cdr1_encode_string(int32_t big_endian, const char *s, size_t slen, uint8_t *out, size_t cap);",
        f"int32_t {prefix}cdr1_decode_string(const uint8_t *buf, size_t len, char *out, size_t cap, size_t *out_len);",
        f"size_t {prefix}cdr1_encode_time(int32_t big_endian, int32_t sec, uint32_t nsec, uint8_t *out, size_t cap);",
        f"int32_t {prefix}cdr1_decode_time(const uint8_t *buf, size_t len, int32_t *sec, uint32_t *nsec);",
        f"size_t {prefix}cdr1_encode_header(int32_t big_endian, int32_t sec, uint32_t nsec, const char *fid, size_t fid_len, uint8_t *out, size_t cap);",
        f"int32_t {prefix}cdr1_decode_header(const uint8_t *buf, size_t len, int32_t *sec, uint32_t *nsec, char *fid, size_t fid_cap, size_t *fid_len);",
        f"size_t {prefix}cdr1_encode_pose(int32_t big_endian, const double pos[3], const double quat[4], uint8_t *out, size_t cap);",
        f"int32_t {prefix}cdr1_decode_pose(const uint8_t *buf, size_t len, double pos[3], double quat[4]);",
        f"size_t {prefix}cdr1_encode_twist(int32_t big_endian, const double lin[3], const double ang[3], uint8_t *out, size_t cap);",
        f"int32_t {prefix}cdr1_decode_twist(const uint8_t *buf, size_t len, double lin[3], double ang[3]);",
        f"size_t {prefix}cdr1_encode_set_bool_req(int32_t big_endian, int32_t data, uint8_t *out, size_t cap);",
        f"int32_t {prefix}cdr1_decode_set_bool_req(const uint8_t *buf, size_t len, int32_t *data);",
        f"size_t {prefix}cdr1_encode_set_bool_resp(int32_t big_endian, int32_t success, const char *msg, size_t msg_len, uint8_t *out, size_t cap);",
        f"int32_t {prefix}cdr1_decode_set_bool_resp(const uint8_t *buf, size_t len, int32_t *success, char *msg, size_t msg_cap, size_t *msg_len);",
        f"size_t {prefix}cdr1_encode_add_two_ints_req(int32_t big_endian, int64_t a, int64_t b, uint8_t *out, size_t cap);",
        f"int32_t {prefix}cdr1_decode_add_two_ints_req(const uint8_t *buf, size_t len, int64_t *a, int64_t *b);",
        f"size_t {prefix}cdr1_encode_add_two_ints_resp(int32_t big_endian, int64_t sum, uint8_t *out, size_t cap);",
        f"int32_t {prefix}cdr1_decode_add_two_ints_resp(const uint8_t *buf, size_t len, int64_t *sum);",
        f"size_t {prefix}cdr1_encode_fibonacci_goal(int32_t big_endian, int32_t order, uint8_t *out, size_t cap);",
        f"int32_t {prefix}cdr1_decode_fibonacci_goal(const uint8_t *buf, size_t len, int32_t *order);",
        f"size_t {prefix}cdr1_encode_fibonacci_result(int32_t big_endian, const int32_t *seq, size_t count, uint8_t *out, size_t cap);",
        f"int32_t {prefix}cdr1_decode_fibonacci_result(const uint8_t *buf, size_t len, int32_t *seq, size_t max_count, size_t *out_count);",
        "",
        f"void {prefix}tf2_compose(const double a_pos[3], const double a_quat[4], const double b_pos[3], const double b_quat[4], double out_pos[3], double out_quat[4]);",
        f"uint32_t {prefix}encode_creation_receipt(uint64_t key, uint64_t request, uint64_t state, uint64_t status, uint64_t effect, uint64_t cleanup_debt, uint8_t *out, size_t cap, size_t *written);",
        f"uint32_t {prefix}decode_creation_receipt(const uint8_t *buf, size_t len, uint64_t *key, uint64_t *request, uint64_t *state, uint64_t *status, uint64_t *effect, uint64_t *cleanup_debt);",
        f"uint32_t {prefix}encode_reservation_ref(uint64_t endpoint, uint64_t generation, uint64_t sequence, uint64_t nonce, uint8_t *out, size_t cap, size_t *written);",
        f"uint32_t {prefix}decode_reservation_ref(const uint8_t *buf, size_t len, uint64_t *endpoint, uint64_t *generation, uint64_t *sequence, uint64_t *nonce);",
        f"uint32_t {prefix}encode_ready_record(uint64_t source, uint64_t token, uint64_t events, uint64_t sequence, uint8_t *out, size_t cap, size_t *written);",
        f"uint32_t {prefix}decode_ready_record(const uint8_t *buf, size_t len, uint64_t *source, uint64_t *token, uint64_t *events, uint64_t *sequence);",
        f"uint32_t {prefix}encode_clock_sample(int64_t now_ns, uint64_t epoch, uint64_t started, uint64_t kind, uint8_t *out, size_t cap, size_t *written);",
        f"uint32_t {prefix}decode_clock_sample(const uint8_t *buf, size_t len, int64_t *now_ns, uint64_t *epoch, uint64_t *started, uint64_t *kind);",
        f"uint32_t {prefix}encode_timer_sample(int64_t expected_ns, int64_t actual_ns, uint64_t occurrences, uint64_t clock_epoch, uint8_t *out, size_t cap, size_t *written);",
        f"uint32_t {prefix}decode_timer_sample(const uint8_t *buf, size_t len, int64_t *expected_ns, int64_t *actual_ns, uint64_t *occurrences, uint64_t *clock_epoch);",
        f"uint32_t {prefix}encode_artifact_cache_receipt(const uint64_t words[9], uint8_t *out, size_t cap, size_t *written);",
        f"uint32_t {prefix}decode_artifact_cache_receipt(const uint8_t *buf, size_t len, uint64_t out_words[9]);",
        f"uint32_t {prefix}schema_field_count(const char *schema_name);",
        f"uint32_t {prefix}domain_op_count(const char *domain_name);",
        "",
    ])
    return "\n".join(lines)


def render_c_definitions(summary: dict, *, prefix: str = "u2r_hl_", inline: bool = False) -> str:
    """Emit pure-C11 definitions (no stdlib beyond string.h/stdint.h/stddef.h, safe with -ffunction-sections)."""
    q = "static inline " if inline else ""
    dom_arr = _c_string_array(summary["domains"], f"{prefix}domains", static=True)
    op_arr = _c_string_array(summary["operations"], f"{prefix}operations", static=True)
    sch_arr = _c_string_array(summary["schemas"], f"{prefix}schemas", static=True)
    status_cases = "\n".join(
        f'        case {val}u: return "{name}";' for name, val in summary["statuses"]
    )
    has_domain_body = build_c_string_match_switch(
        [(d, "1") for d in summary["domains"]], eq_fn=f"{prefix}_eq_bytes", default_expr="0"
    )
    has_op_body = build_c_string_match_switch(
        [(o, "1") for o in summary["operations"]], eq_fn=f"{prefix}_eq_bytes", default_expr="0"
    )
    has_schema_body = build_c_string_match_switch(
        [(s, "1") for s in summary["schemas"]], eq_fn=f"{prefix}_eq_bytes", default_expr="0"
    )
    schema_cnt_body = build_c_string_match_switch(
        [(d["name"], f'{d["field_count"]}u') for d in summary.get("schema_details", [])],
        eq_fn=f"{prefix}_eq_bytes",
        var="schema_name",
        default_expr="0u",
    )
    domain_cnt_body = build_c_string_match_switch(
        [(dom, f'{len(summary["domain_ops"][dom])}u') for dom in summary["domains"]],
        eq_fn=f"{prefix}_eq_bytes",
        var="domain_name",
        default_expr="0u",
    )
    return f"""
{dom_arr}
{op_arr}
{sch_arr}

static inline int32_t {prefix}_eq_bytes(const char *a, const char *b, size_t n) {{
    for (size_t i = 0u; i < n; ++i) {{ if (a[i] != b[i]) return 0; }}
    return 1;
}}
static inline int32_t {prefix}_valid_utf8(const uint8_t *s, size_t n, int32_t forbid_nul) {{
    if (n && !s) return 0;
    size_t i = 0u;
    while (i + 8u <= n) {{
        uint64_t w = 0u;
        memcpy(&w, s + i, 8u);
        if (w & 0x8080808080808080ULL) break;
        if (forbid_nul && (~(w + 0x7f7f7f7f7f7f7f7fULL) & 0x8080808080808080ULL)) return 0;
        i += 8u;
    }}
    while (i < n) {{
        uint8_t b0 = s[i];
        if (b0 < 0x80u) {{
            if (forbid_nul && b0 == 0u) return 0;
            i += 1u;
            continue;
        }}
        if (b0 >= 0xc2u && b0 <= 0xdfu) {{
            if (i + 2u > n) return 0;
            uint8_t b1 = s[i + 1u];
            if ((b1 & 0xc0u) != 0x80u) return 0;
            i += 2u;
            continue;
        }}
        if (b0 >= 0xe0u && b0 <= 0xefu) {{
            if (i + 3u > n) return 0;
            uint8_t b1 = s[i + 1u], b2 = s[i + 2u];
            if ((b1 & 0xc0u) != 0x80u || (b2 & 0xc0u) != 0x80u) return 0;
            if ((b0 == 0xe0u && b1 < 0xa0u) || (b0 == 0xedu && b1 > 0x9fu)) return 0;
            i += 3u;
            continue;
        }}
        if (b0 >= 0xf0u && b0 <= 0xf4u) {{
            if (i + 4u > n) return 0;
            uint8_t b1 = s[i + 1u], b2 = s[i + 2u], b3 = s[i + 3u];
            if ((b1 & 0xc0u) != 0x80u || (b2 & 0xc0u) != 0x80u || (b3 & 0xc0u) != 0x80u) return 0;
            if ((b0 == 0xf0u && b1 < 0x90u) || (b0 == 0xf4u && b1 > 0x8fu)) return 0;
            i += 4u;
            continue;
        }}
        return 0;
    }}
    return 1;
}}
static inline void {prefix}_put_u32_e(uint8_t *p, uint32_t v, int32_t be) {{
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    if (be) v = __builtin_bswap32(v);
    memcpy(p, &v, 4u);
#else
    if (be) {{ p[0]=(uint8_t)(v>>24); p[1]=(uint8_t)(v>>16); p[2]=(uint8_t)(v>>8); p[3]=(uint8_t)v; }}
    else {{ p[0]=(uint8_t)v; p[1]=(uint8_t)(v>>8); p[2]=(uint8_t)(v>>16); p[3]=(uint8_t)(v>>24); }}
#endif
}}
static inline uint32_t {prefix}_get_u32_e(const uint8_t *p, int32_t be) {{
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    uint32_t v = 0u;
    memcpy(&v, p, 4u);
    return be ? __builtin_bswap32(v) : v;
#else
    if (be) return ((uint32_t)p[0]<<24)|((uint32_t)p[1]<<16)|((uint32_t)p[2]<<8)|(uint32_t)p[3];
    return (uint32_t)p[0]|((uint32_t)p[1]<<8)|((uint32_t)p[2]<<16)|((uint32_t)p[3]<<24);
#endif
}}
static inline void {prefix}_put_u64_e(uint8_t *p, uint64_t v, int32_t be) {{
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    if (be) v = __builtin_bswap64(v);
    memcpy(p, &v, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) p[be ? (7u - i) : i] = (uint8_t)((v >> (8u * i)) & 0xffu);
#endif
}}
static inline uint64_t {prefix}_get_u64_e(const uint8_t *p, int32_t be) {{
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    uint64_t v = 0u;
    memcpy(&v, p, 8u);
    return be ? __builtin_bswap64(v) : v;
#else
    uint64_t v = 0u;
    for (size_t i = 0u; i < 8u; ++i) v |= ((uint64_t)p[be ? (7u - i) : i]) << (8u * i);
    return v;
#endif
}}
static inline void {prefix}_put_f64_e(uint8_t *p, double v, int32_t be) {{
    uint64_t bits = 0u; memcpy(&bits, &v, 8u); {prefix}_put_u64_e(p, bits, be);
}}
static inline double {prefix}_get_f64_e(const uint8_t *p, int32_t be) {{
    uint64_t bits = {prefix}_get_u64_e(p, be); double v = 0.0; memcpy(&v, &bits, 8u); return v;
}}

{q}uint32_t {prefix}domain_count(void) {{ return {summary['domain_count']}u; }}
{q}uint32_t {prefix}operation_count(void) {{ return {summary['operation_count']}u; }}
{q}uint32_t {prefix}status_count(void) {{ return {summary['status_count']}u; }}
{q}uint32_t {prefix}schema_count(void) {{ return {summary['schema_count']}u; }}
{q}int32_t {prefix}has_domain(const char *name) {{
{has_domain_body}
}}
{q}int32_t {prefix}has_operation(const char *name) {{
{has_op_body}
}}
{q}int32_t {prefix}has_schema(const char *name) {{
{has_schema_body}
}}
{q}const char *{prefix}status_name(uint32_t status) {{
    switch (status) {{
{status_cases}
        default: return "unknown";
    }}
}}

{q}void {prefix}writer_init({prefix}writer_t *w, uint8_t *buf, size_t cap) {{
    if (!w) return; w->buf = buf; w->cap = cap; w->pos = 0u;
}}
{q}int32_t {prefix}write_u32({prefix}writer_t *w, uint32_t v) {{
    if (!w || !w->buf || w->pos > w->cap || w->cap - w->pos < 4u) return 0;
    {prefix}_put_u32_e(w->buf + w->pos, v, 0); w->pos += 4u; return 1;
}}
{q}int32_t {prefix}write_i32({prefix}writer_t *w, int32_t v) {{ return {prefix}write_u32(w, (uint32_t)v); }}
{q}int32_t {prefix}write_u64({prefix}writer_t *w, uint64_t v) {{
    if (!w || !w->buf || w->pos > w->cap || w->cap - w->pos < 8u) return 0;
    {prefix}_put_u64_e(w->buf + w->pos, v, 0); w->pos += 8u; return 1;
}}
{q}int32_t {prefix}write_i64({prefix}writer_t *w, int64_t v) {{ return {prefix}write_u64(w, (uint64_t)v); }}
{q}int32_t {prefix}write_f64({prefix}writer_t *w, double v) {{
    uint64_t bits = 0u; memcpy(&bits, &v, 8u); return {prefix}write_u64(w, bits);
}}
{q}int32_t {prefix}write_blob({prefix}writer_t *w, const uint8_t *p, size_t n) {{
    if (!w || !w->buf || (n && !p) || w->pos > w->cap || w->cap - w->pos < 8u || n > w->cap - w->pos - 8u) return 0;
    {prefix}_put_u64_e(w->buf + w->pos, (uint64_t)n, 0); w->pos += 8u;
    if (n) memcpy(w->buf + w->pos, p, n); w->pos += n; return 1;
}}
{q}int32_t {prefix}write_text({prefix}writer_t *w, const char *s, size_t n) {{
    if (!{prefix}_valid_utf8((const uint8_t *)s, n, 0)) return 0;
    return {prefix}write_blob(w, (const uint8_t *)s, n);
}}
{q}void {prefix}reader_init({prefix}reader_t *r, const uint8_t *buf, size_t len) {{
    if (!r) return; r->buf = buf; r->len = len; r->pos = 0u;
}}
{q}int32_t {prefix}read_u32({prefix}reader_t *r, uint32_t *out) {{
    if (!r || !r->buf || !out || r->pos > r->len || r->len - r->pos < 4u) return 0;
    *out = {prefix}_get_u32_e(r->buf + r->pos, 0); r->pos += 4u; return 1;
}}
{q}int32_t {prefix}read_i32({prefix}reader_t *r, int32_t *out) {{
    uint32_t u = 0u; if (!out || !{prefix}read_u32(r, &u)) return 0;
    *out = (int32_t)u; return 1;
}}
{q}int32_t {prefix}read_u64({prefix}reader_t *r, uint64_t *out) {{
    if (!r || !r->buf || !out || r->pos > r->len || r->len - r->pos < 8u) return 0;
    *out = {prefix}_get_u64_e(r->buf + r->pos, 0); r->pos += 8u; return 1;
}}
{q}int32_t {prefix}read_i64({prefix}reader_t *r, int64_t *out) {{
    uint64_t u = 0u; if (!out || !{prefix}read_u64(r, &u)) return 0;
    *out = (int64_t)u; return 1;
}}
{q}int32_t {prefix}read_f64({prefix}reader_t *r, double *out) {{
    uint64_t u = 0u; if (!out || !{prefix}read_u64(r, &u)) return 0;
    memcpy(out, &u, 8u); return 1;
}}
{q}int32_t {prefix}read_blob({prefix}reader_t *r, const uint8_t **out_ptr, size_t *out_len) {{
    uint64_t n = 0u;
    if (!r || !r->buf || !out_len) return 0;
    size_t saved = r->pos;
    if (!{prefix}read_u64(r, &n) || n > (uint64_t)(r->len - r->pos)) {{
        r->pos = saved; return 0;
    }}
    if (out_ptr) *out_ptr = r->buf + r->pos;
    *out_len = (size_t)n; r->pos += (size_t)n; return 1;
}}
{q}int32_t {prefix}read_text({prefix}reader_t *r, char *out_buf, size_t out_cap, size_t *out_len) {{
    if (!r || !out_len) return 0;
    size_t saved = r->pos;
    const uint8_t *ptr = NULL; size_t n = 0u;
    if (!{prefix}read_blob(r, &ptr, &n) || n > out_cap || (n && !out_buf) || !{prefix}_valid_utf8(ptr, n, 0)) {{
        r->pos = saved; return 0;
    }}
    if (n) memcpy(out_buf, ptr, n); *out_len = n; return 1;
}}
{q}int32_t {prefix}reader_complete(const {prefix}reader_t *r) {{ return (r && r->pos == r->len) ? 1 : 0; }}
{q}size_t {prefix}encode_request_key(uint64_t session, uint64_t sequence, uint8_t *out, size_t cap) {{
    if (!out || cap < 16u) return 0u;
    {prefix}_put_u64_e(out, session, 0); {prefix}_put_u64_e(out + 8u, sequence, 0); return 16u;
}}
{q}int32_t {prefix}decode_request_key(const uint8_t *buf, size_t len, uint64_t *session, uint64_t *sequence) {{
    if (!buf || len != 16u || !session || !sequence) return 0;
    *session = {prefix}_get_u64_e(buf, 0); *sequence = {prefix}_get_u64_e(buf + 8u, 0); return 1;
}}
{q}size_t {prefix}encode_stamp(uint64_t clock_id, uint64_t epoch, int64_t ns, uint8_t *out, size_t cap) {{
    if (!out || cap < 24u) return 0u;
    {prefix}_put_u64_e(out, clock_id, 0); {prefix}_put_u64_e(out + 8u, epoch, 0);
    {prefix}_put_u64_e(out + 16u, (uint64_t)ns, 0); return 24u;
}}
{q}int32_t {prefix}decode_stamp(const uint8_t *buf, size_t len, uint64_t *clock_id, uint64_t *epoch, int64_t *ns) {{
    if (!buf || len != 24u || !clock_id || !epoch || !ns) return 0;
    *clock_id = {prefix}_get_u64_e(buf, 0); *epoch = {prefix}_get_u64_e(buf + 8u, 0);
    *ns = (int64_t){prefix}_get_u64_e(buf + 16u, 0); return 1;
}}

/* -------- ROS 1 roscpp_serialization codecs -------- */
{q}size_t {prefix}ros1_encode_string(const char *s, size_t slen, uint8_t *out, size_t cap) {{
    if (!out || (slen && !s) || slen > (size_t)UINT32_MAX || cap < 4u || slen > cap - 4u || !{prefix}_valid_utf8((const uint8_t *)s, slen, 0)) return 0u;
    {prefix}_put_u32_e(out, (uint32_t)slen, 0);
    if (slen) memcpy(out + 4u, s, slen);
    return 4u + slen;
}}
{q}int32_t {prefix}ros1_decode_string(const uint8_t *buf, size_t len, char *out, size_t cap, size_t *out_len) {{
    if (!buf || len < 4u || !out_len) return 0;
    uint32_t n = {prefix}_get_u32_e(buf, 0);
    if ((size_t)n != len - 4u || (size_t)n > cap || (n && !out) || !{prefix}_valid_utf8(buf + 4u, (size_t)n, 0)) return 0;
    if (n) memcpy(out, buf + 4u, n);
    *out_len = (size_t)n; return 1;
}}
{q}size_t {prefix}ros1_encode_time(int32_t sec, uint32_t nsec, uint8_t *out, size_t cap) {{
    if (!out || cap < 8u) return 0u;
    {prefix}_put_u32_e(out, (uint32_t)sec, 0); {prefix}_put_u32_e(out + 4u, nsec, 0); return 8u;
}}
{q}int32_t {prefix}ros1_decode_time(const uint8_t *buf, size_t len, int32_t *sec, uint32_t *nsec) {{
    if (!buf || len != 8u || !sec || !nsec) return 0;
    *sec = (int32_t){prefix}_get_u32_e(buf, 0); *nsec = {prefix}_get_u32_e(buf + 4u, 0); return 1;
}}
{q}size_t {prefix}ros1_encode_header(uint32_t seq, int32_t sec, uint32_t nsec, const char *fid, size_t fid_len, uint8_t *out, size_t cap) {{
    if (!out || (fid_len && !fid) || fid_len > (size_t)UINT32_MAX || cap < 16u || fid_len > cap - 16u || !{prefix}_valid_utf8((const uint8_t *)fid, fid_len, 0)) return 0u;
    {prefix}_put_u32_e(out, seq, 0); {prefix}_put_u32_e(out + 4u, (uint32_t)sec, 0);
    {prefix}_put_u32_e(out + 8u, nsec, 0); {prefix}_put_u32_e(out + 12u, (uint32_t)fid_len, 0);
    if (fid_len) memcpy(out + 16u, fid, fid_len);
    return 16u + fid_len;
}}
{q}int32_t {prefix}ros1_decode_header(const uint8_t *buf, size_t len, uint32_t *seq, int32_t *sec, uint32_t *nsec, char *fid, size_t fid_cap, size_t *fid_len) {{
    if (!buf || len < 16u || !seq || !sec || !nsec || !fid_len) return 0;
    uint32_t fl = {prefix}_get_u32_e(buf + 12u, 0);
    if ((size_t)fl != len - 16u || (size_t)fl > fid_cap || (fl && !fid) || !{prefix}_valid_utf8(buf + 16u, (size_t)fl, 0)) return 0;
    *seq = {prefix}_get_u32_e(buf, 0);
    *sec = (int32_t){prefix}_get_u32_e(buf + 4u, 0);
    *nsec = {prefix}_get_u32_e(buf + 8u, 0);
    if (fl) memcpy(fid, buf + 16u, fl);
    *fid_len = (size_t)fl; return 1;
}}
{q}size_t {prefix}ros1_encode_pose(const double pos[3], const double quat[4], uint8_t *out, size_t cap) {{
    if (!out || !pos || !quat || cap < 56u) return 0u;
    for (size_t i = 0u; i < 3u; ++i) {prefix}_put_f64_e(out + 8u * i, pos[i], 0);
    for (size_t i = 0u; i < 4u; ++i) {prefix}_put_f64_e(out + 24u + 8u * i, quat[i], 0);
    return 56u;
}}
{q}int32_t {prefix}ros1_decode_pose(const uint8_t *buf, size_t len, double pos[3], double quat[4]) {{
    if (!buf || len != 56u || !pos || !quat) return 0;
    for (size_t i = 0u; i < 3u; ++i) pos[i] = {prefix}_get_f64_e(buf + 8u * i, 0);
    for (size_t i = 0u; i < 4u; ++i) quat[i] = {prefix}_get_f64_e(buf + 24u + 8u * i, 0);
    return 1;
}}
{q}size_t {prefix}ros1_encode_twist(const double lin[3], const double ang[3], uint8_t *out, size_t cap) {{
    if (!out || !lin || !ang || cap < 48u) return 0u;
    for (size_t i = 0u; i < 3u; ++i) {prefix}_put_f64_e(out + 8u * i, lin[i], 0);
    for (size_t i = 0u; i < 3u; ++i) {prefix}_put_f64_e(out + 24u + 8u * i, ang[i], 0);
    return 48u;
}}
{q}int32_t {prefix}ros1_decode_twist(const uint8_t *buf, size_t len, double lin[3], double ang[3]) {{
    if (!buf || len != 48u || !lin || !ang) return 0;
    for (size_t i = 0u; i < 3u; ++i) lin[i] = {prefix}_get_f64_e(buf + 8u * i, 0);
    for (size_t i = 0u; i < 3u; ++i) ang[i] = {prefix}_get_f64_e(buf + 24u + 8u * i, 0);
    return 1;
}}
{q}size_t {prefix}ros1_encode_set_bool_req(int32_t data, uint8_t *out, size_t cap) {{
    if (!out || cap < 1u) return 0u; out[0] = data ? 1u : 0u; return 1u;
}}
{q}int32_t {prefix}ros1_decode_set_bool_req(const uint8_t *buf, size_t len, int32_t *data) {{
    if (!buf || len != 1u || !data || buf[0] > 1u) return 0; *data = (int32_t)buf[0]; return 1;
}}
{q}size_t {prefix}ros1_encode_set_bool_resp(int32_t success, const char *msg, size_t msg_len, uint8_t *out, size_t cap) {{
    if (!out || (msg_len && !msg) || msg_len > (size_t)UINT32_MAX || cap < 5u || msg_len > cap - 5u || !{prefix}_valid_utf8((const uint8_t *)msg, msg_len, 0)) return 0u;
    out[0] = success ? 1u : 0u; {prefix}_put_u32_e(out + 1u, (uint32_t)msg_len, 0);
    if (msg_len) memcpy(out + 5u, msg, msg_len);
    return 5u + msg_len;
}}
{q}int32_t {prefix}ros1_decode_set_bool_resp(const uint8_t *buf, size_t len, int32_t *success, char *msg, size_t msg_cap, size_t *msg_len) {{
    if (!buf || len < 5u || !success || !msg_len || buf[0] > 1u) return 0;
    uint32_t ml = {prefix}_get_u32_e(buf + 1u, 0);
    if ((size_t)ml != len - 5u || (size_t)ml > msg_cap || (ml && !msg) || !{prefix}_valid_utf8(buf + 5u, (size_t)ml, 0)) return 0;
    *success = (int32_t)buf[0]; if (ml) memcpy(msg, buf + 5u, ml); *msg_len = (size_t)ml; return 1;
}}
{q}size_t {prefix}ros1_encode_add_two_ints_req(int64_t a, int64_t b, uint8_t *out, size_t cap) {{
    if (!out || cap < 16u) return 0u;
    {prefix}_put_u64_e(out, (uint64_t)a, 0); {prefix}_put_u64_e(out + 8u, (uint64_t)b, 0); return 16u;
}}
{q}int32_t {prefix}ros1_decode_add_two_ints_req(const uint8_t *buf, size_t len, int64_t *a, int64_t *b) {{
    if (!buf || len != 16u || !a || !b) return 0;
    *a = (int64_t){prefix}_get_u64_e(buf, 0); *b = (int64_t){prefix}_get_u64_e(buf + 8u, 0); return 1;
}}
{q}size_t {prefix}ros1_encode_add_two_ints_resp(int64_t sum, uint8_t *out, size_t cap) {{
    if (!out || cap < 8u) return 0u; {prefix}_put_u64_e(out, (uint64_t)sum, 0); return 8u;
}}
{q}int32_t {prefix}ros1_decode_add_two_ints_resp(const uint8_t *buf, size_t len, int64_t *sum) {{
    if (!buf || len != 8u || !sum) return 0; *sum = (int64_t){prefix}_get_u64_e(buf, 0); return 1;
}}
{q}size_t {prefix}ros1_encode_fibonacci_goal(int32_t order, uint8_t *out, size_t cap) {{
    if (!out || cap < 4u) return 0u; {prefix}_put_u32_e(out, (uint32_t)order, 0); return 4u;
}}
{q}int32_t {prefix}ros1_decode_fibonacci_goal(const uint8_t *buf, size_t len, int32_t *order) {{
    if (!buf || len != 4u || !order) return 0; *order = (int32_t){prefix}_get_u32_e(buf, 0); return 1;
}}
{q}size_t {prefix}ros1_encode_fibonacci_result(const int32_t *seq, size_t count, uint8_t *out, size_t cap) {{
    if (!out || (count && !seq) || count > (size_t)UINT32_MAX || cap < 4u || count > (cap - 4u) / 4u) return 0u;
    {prefix}_put_u32_e(out, (uint32_t)count, 0);
    for (size_t i = 0u; i < count; ++i) {prefix}_put_u32_e(out + 4u + i * 4u, (uint32_t)seq[i], 0);
    return 4u + count * 4u;
}}
{q}int32_t {prefix}ros1_decode_fibonacci_result(const uint8_t *buf, size_t len, int32_t *seq, size_t max_count, size_t *out_count) {{
    if (!buf || len < 4u || !out_count) return 0;
    uint32_t c = {prefix}_get_u32_e(buf, 0);
    if ((size_t)c > (len - 4u) / 4u || (size_t)c * 4u != len - 4u || (size_t)c > max_count || (c && !seq)) return 0;
    for (size_t i = 0u; i < (size_t)c; ++i) seq[i] = (int32_t){prefix}_get_u32_e(buf + 4u + i * 4u, 0);
    *out_count = (size_t)c; return 1;
}}

/* -------- ROS 2 XCDRv1 PLAIN_CDR (LE=00 01 00 00 / BE=00 00 00 00) -------- */
static inline int32_t {prefix}_cdr1_hdr(const uint8_t *buf, size_t len, int32_t *be) {{
    if (!buf || len < 4u || buf[0] != 0u || buf[1] > 1u || buf[2] != 0u || buf[3] > 3u) return 0;
    if (be) *be = (buf[1] == 0u) ? 1 : 0;
    return 1;
}}
static inline int32_t {prefix}_cdr1_hdr_fixed(const uint8_t *buf, size_t len, int32_t *be) {{
    if (!buf || len < 4u || buf[0] != 0u || buf[1] > 1u || buf[2] != 0u || buf[3] != 0u) return 0;
    if (be) *be = (buf[1] == 0u) ? 1 : 0;
    return 1;
}}
static inline int32_t {prefix}_cdr1_check_tail(uint8_t tail, size_t end, size_t len) {{
    if (end > len) return 0;
    size_t left = len - end;
    size_t exp_tail = (4u - ((end - 4u) & 3u)) & 3u;
    if (left > 3u || (size_t)tail != left || (tail != 0u && (size_t)tail != exp_tail)) return 0;
    return 1;
}}
{q}size_t {prefix}cdr1_encode_string(int32_t big_endian, const char *s, size_t slen, uint8_t *out, size_t cap) {{
    if (!out || (slen && !s) || slen > (size_t)UINT32_MAX - 1u || cap < 9u || slen > cap - 9u || !{prefix}_valid_utf8((const uint8_t *)s, slen, 1)) return 0u;
    out[0] = 0u; out[1] = big_endian ? 0u : 1u; out[2] = 0u; out[3] = 0u;
    {prefix}_put_u32_e(out + 4u, (uint32_t)(slen + 1u), big_endian);
    if (slen) memcpy(out + 8u, s, slen);
    out[8u + slen] = 0u;
    return 9u + slen;
}}
{q}int32_t {prefix}cdr1_decode_string(const uint8_t *buf, size_t len, char *out, size_t cap, size_t *out_len) {{
    int32_t be = 0; if (!{prefix}_cdr1_hdr(buf, len, &be) || len < 9u || !out_len) return 0;
    uint32_t n = {prefix}_get_u32_e(buf + 4u, be);
    if (n == 0u || (size_t)n > len - 8u) return 0;
    size_t end = 8u + (size_t)n;
    if (buf[end - 1u] != 0u || !{prefix}_cdr1_check_tail(buf[3], end, len)) return 0;
    size_t sl = (size_t)(n - 1u);
    if (sl > cap || (sl && !out) || !{prefix}_valid_utf8(buf + 8u, sl, 1)) return 0;
    if (sl) memcpy(out, buf + 8u, sl);
    *out_len = sl; return 1;
}}
{q}size_t {prefix}cdr1_encode_time(int32_t big_endian, int32_t sec, uint32_t nsec, uint8_t *out, size_t cap) {{
    if (!out || cap < 12u) return 0u;
    out[0] = 0u; out[1] = big_endian ? 0u : 1u; out[2] = 0u; out[3] = 0u;
    {prefix}_put_u32_e(out + 4u, (uint32_t)sec, big_endian);
    {prefix}_put_u32_e(out + 8u, nsec, big_endian);
    return 12u;
}}
{q}int32_t {prefix}cdr1_decode_time(const uint8_t *buf, size_t len, int32_t *sec, uint32_t *nsec) {{
    int32_t be = 0; if (!{prefix}_cdr1_hdr_fixed(buf, len, &be) || len != 12u || !sec || !nsec) return 0;
    *sec = (int32_t){prefix}_get_u32_e(buf + 4u, be);
    *nsec = {prefix}_get_u32_e(buf + 8u, be);
    return 1;
}}
{q}size_t {prefix}cdr1_encode_header(int32_t big_endian, int32_t sec, uint32_t nsec, const char *fid, size_t fid_len, uint8_t *out, size_t cap) {{
    if (!out || (fid_len && !fid) || fid_len > (size_t)UINT32_MAX - 1u || cap < 17u || fid_len > cap - 17u || !{prefix}_valid_utf8((const uint8_t *)fid, fid_len, 1)) return 0u;
    out[0] = 0u; out[1] = big_endian ? 0u : 1u; out[2] = 0u; out[3] = 0u;
    {prefix}_put_u32_e(out + 4u, (uint32_t)sec, big_endian);
    {prefix}_put_u32_e(out + 8u, nsec, big_endian);
    {prefix}_put_u32_e(out + 12u, (uint32_t)(fid_len + 1u), big_endian);
    if (fid_len) memcpy(out + 16u, fid, fid_len);
    out[16u + fid_len] = 0u;
    return 17u + fid_len;
}}
{q}int32_t {prefix}cdr1_decode_header(const uint8_t *buf, size_t len, int32_t *sec, uint32_t *nsec, char *fid, size_t fid_cap, size_t *fid_len) {{
    int32_t be = 0; if (!{prefix}_cdr1_hdr(buf, len, &be) || len < 17u || !sec || !nsec || !fid_len) return 0;
    uint32_t n = {prefix}_get_u32_e(buf + 12u, be);
    if (n == 0u || (size_t)n > len - 16u) return 0;
    size_t end = 16u + (size_t)n;
    if (buf[end - 1u] != 0u || !{prefix}_cdr1_check_tail(buf[3], end, len)) return 0;
    size_t fl = (size_t)(n - 1u);
    if (fl > fid_cap || (fl && !fid) || !{prefix}_valid_utf8(buf + 16u, fl, 1)) return 0;
    *sec = (int32_t){prefix}_get_u32_e(buf + 4u, be);
    *nsec = {prefix}_get_u32_e(buf + 8u, be);
    if (fl) memcpy(fid, buf + 16u, fl);
    *fid_len = fl; return 1;
}}
{q}size_t {prefix}cdr1_encode_pose(int32_t big_endian, const double pos[3], const double quat[4], uint8_t *out, size_t cap) {{
    if (!out || !pos || !quat || cap < 60u) return 0u;
    out[0] = 0u; out[1] = big_endian ? 0u : 1u; out[2] = 0u; out[3] = 0u;
    for (size_t i = 0u; i < 3u; ++i) {prefix}_put_f64_e(out + 4u + 8u * i, pos[i], big_endian);
    for (size_t i = 0u; i < 4u; ++i) {prefix}_put_f64_e(out + 28u + 8u * i, quat[i], big_endian);
    return 60u;
}}
{q}int32_t {prefix}cdr1_decode_pose(const uint8_t *buf, size_t len, double pos[3], double quat[4]) {{
    int32_t be = 0; if (!{prefix}_cdr1_hdr_fixed(buf, len, &be) || len != 60u || !pos || !quat) return 0;
    for (size_t i = 0u; i < 3u; ++i) pos[i] = {prefix}_get_f64_e(buf + 4u + 8u * i, be);
    for (size_t i = 0u; i < 4u; ++i) quat[i] = {prefix}_get_f64_e(buf + 28u + 8u * i, be);
    return 1;
}}
{q}size_t {prefix}cdr1_encode_twist(int32_t big_endian, const double lin[3], const double ang[3], uint8_t *out, size_t cap) {{
    if (!out || !lin || !ang || cap < 52u) return 0u;
    out[0] = 0u; out[1] = big_endian ? 0u : 1u; out[2] = 0u; out[3] = 0u;
    for (size_t i = 0u; i < 3u; ++i) {prefix}_put_f64_e(out + 4u + 8u * i, lin[i], big_endian);
    for (size_t i = 0u; i < 3u; ++i) {prefix}_put_f64_e(out + 28u + 8u * i, ang[i], big_endian);
    return 52u;
}}
{q}int32_t {prefix}cdr1_decode_twist(const uint8_t *buf, size_t len, double lin[3], double ang[3]) {{
    int32_t be = 0; if (!{prefix}_cdr1_hdr_fixed(buf, len, &be) || len != 52u || !lin || !ang) return 0;
    for (size_t i = 0u; i < 3u; ++i) lin[i] = {prefix}_get_f64_e(buf + 4u + 8u * i, be);
    for (size_t i = 0u; i < 3u; ++i) ang[i] = {prefix}_get_f64_e(buf + 28u + 8u * i, be);
    return 1;
}}
{q}size_t {prefix}cdr1_encode_set_bool_req(int32_t big_endian, int32_t data, uint8_t *out, size_t cap) {{
    if (!out || cap < 8u) return 0u;
    out[0] = 0u; out[1] = big_endian ? 0u : 1u; out[2] = 0u; out[3] = 0u;
    out[4] = data ? 1u : 0u; out[5] = 0u; out[6] = 0u; out[7] = 0u;
    return 8u;
}}
{q}int32_t {prefix}cdr1_decode_set_bool_req(const uint8_t *buf, size_t len, int32_t *data) {{
    int32_t be = 0; if (!{prefix}_cdr1_hdr(buf, len, &be) || !data) return 0;
    if (!((len == 5u && buf[3] == 0u) ||
          (len == 8u && (buf[3] == 0u || buf[3] == 3u) && buf[5] == 0u && buf[6] == 0u && buf[7] == 0u))) return 0;
    if (buf[4] > 1u) return 0;
    *data = (int32_t)buf[4]; return 1;
}}
{q}size_t {prefix}cdr1_encode_set_bool_resp(int32_t big_endian, int32_t success, const char *msg, size_t msg_len, uint8_t *out, size_t cap) {{
    if (!out || (msg_len && !msg) || msg_len > (size_t)UINT32_MAX - 1u || cap < 13u || msg_len > cap - 13u || !{prefix}_valid_utf8((const uint8_t *)msg, msg_len, 1)) return 0u;
    out[0] = 0u; out[1] = big_endian ? 0u : 1u; out[2] = 0u; out[3] = 0u;
    out[4] = success ? 1u : 0u; out[5] = 0u; out[6] = 0u; out[7] = 0u;
    {prefix}_put_u32_e(out + 8u, (uint32_t)(msg_len + 1u), big_endian);
    if (msg_len) memcpy(out + 12u, msg, msg_len);
    out[12u + msg_len] = 0u;
    return 13u + msg_len;
}}
{q}int32_t {prefix}cdr1_decode_set_bool_resp(const uint8_t *buf, size_t len, int32_t *success, char *msg, size_t msg_cap, size_t *msg_len) {{
    int32_t be = 0; if (!{prefix}_cdr1_hdr(buf, len, &be) || len < 13u || !success || !msg_len) return 0;
    if (buf[4] > 1u || buf[5] != 0u || buf[6] != 0u || buf[7] != 0u) return 0;
    uint32_t n = {prefix}_get_u32_e(buf + 8u, be);
    if (n == 0u || (size_t)n > len - 12u) return 0;
    size_t end = 12u + (size_t)n;
    if (buf[end - 1u] != 0u || !{prefix}_cdr1_check_tail(buf[3], end, len)) return 0;
    size_t ml = (size_t)(n - 1u);
    if (ml > msg_cap || (ml && !msg) || !{prefix}_valid_utf8(buf + 12u, ml, 1)) return 0;
    *success = (int32_t)buf[4]; if (ml) memcpy(msg, buf + 12u, ml);
    *msg_len = ml; return 1;
}}
{q}size_t {prefix}cdr1_encode_add_two_ints_req(int32_t big_endian, int64_t a, int64_t b, uint8_t *out, size_t cap) {{
    if (!out || cap < 20u) return 0u;
    out[0] = 0u; out[1] = big_endian ? 0u : 1u; out[2] = 0u; out[3] = 0u;
    {prefix}_put_u64_e(out + 4u, (uint64_t)a, big_endian);
    {prefix}_put_u64_e(out + 12u, (uint64_t)b, big_endian);
    return 20u;
}}
{q}int32_t {prefix}cdr1_decode_add_two_ints_req(const uint8_t *buf, size_t len, int64_t *a, int64_t *b) {{
    int32_t be = 0; if (!{prefix}_cdr1_hdr_fixed(buf, len, &be) || len != 20u || !a || !b) return 0;
    *a = (int64_t){prefix}_get_u64_e(buf + 4u, be);
    *b = (int64_t){prefix}_get_u64_e(buf + 12u, be);
    return 1;
}}
{q}size_t {prefix}cdr1_encode_add_two_ints_resp(int32_t big_endian, int64_t sum, uint8_t *out, size_t cap) {{
    if (!out || cap < 12u) return 0u;
    out[0] = 0u; out[1] = big_endian ? 0u : 1u; out[2] = 0u; out[3] = 0u;
    {prefix}_put_u64_e(out + 4u, (uint64_t)sum, big_endian);
    return 12u;
}}
{q}int32_t {prefix}cdr1_decode_add_two_ints_resp(const uint8_t *buf, size_t len, int64_t *sum) {{
    int32_t be = 0; if (!{prefix}_cdr1_hdr_fixed(buf, len, &be) || len != 12u || !sum) return 0;
    *sum = (int64_t){prefix}_get_u64_e(buf + 4u, be);
    return 1;
}}
{q}size_t {prefix}cdr1_encode_fibonacci_goal(int32_t big_endian, int32_t order, uint8_t *out, size_t cap) {{
    if (!out || cap < 8u) return 0u;
    out[0] = 0u; out[1] = big_endian ? 0u : 1u; out[2] = 0u; out[3] = 0u;
    {prefix}_put_u32_e(out + 4u, (uint32_t)order, big_endian);
    return 8u;
}}
{q}int32_t {prefix}cdr1_decode_fibonacci_goal(const uint8_t *buf, size_t len, int32_t *order) {{
    int32_t be = 0; if (!{prefix}_cdr1_hdr_fixed(buf, len, &be) || len != 8u || !order) return 0;
    *order = (int32_t){prefix}_get_u32_e(buf + 4u, be);
    return 1;
}}
{q}size_t {prefix}cdr1_encode_fibonacci_result(int32_t big_endian, const int32_t *seq, size_t count, uint8_t *out, size_t cap) {{
    if (!out || (count && !seq) || count > (size_t)UINT32_MAX || cap < 8u || count > (cap - 8u) / 4u) return 0u;
    out[0] = 0u; out[1] = big_endian ? 0u : 1u; out[2] = 0u; out[3] = 0u;
    {prefix}_put_u32_e(out + 4u, (uint32_t)count, big_endian);
    for (size_t i = 0u; i < count; ++i) {prefix}_put_u32_e(out + 8u + i * 4u, (uint32_t)seq[i], big_endian);
    return 8u + count * 4u;
}}
{q}int32_t {prefix}cdr1_decode_fibonacci_result(const uint8_t *buf, size_t len, int32_t *seq, size_t max_count, size_t *out_count) {{
    int32_t be = 0; if (!{prefix}_cdr1_hdr_fixed(buf, len, &be) || len < 8u || !out_count) return 0;
    uint32_t c = {prefix}_get_u32_e(buf + 4u, be);
    if ((size_t)c > (len - 8u) / 4u || (size_t)c * 4u != len - 8u || (size_t)c > max_count || (c && !seq)) return 0;
    for (size_t i = 0u; i < (size_t)c; ++i) seq[i] = (int32_t){prefix}_get_u32_e(buf + 8u + i * 4u, be);
    *out_count = (size_t)c; return 1;
}}

/* -------- Pure-guest SE(3) tf2_compose -------- */
{q}void {prefix}tf2_compose(const double a_pos[3], const double a_quat[4], const double b_pos[3], const double b_quat[4], double out_pos[3], double out_quat[4]) {{
    if (!a_pos || !a_quat || !b_pos || !b_quat || !out_pos || !out_quat) return;
    double ax = a_quat[0], ay = a_quat[1], az = a_quat[2], aw = a_quat[3];
    double bx = b_quat[0], by = b_quat[1], bz = b_quat[2], bw = b_quat[3];
    double px = b_pos[0], py = b_pos[1], pz = b_pos[2];
    double cx = ay * pz - az * py + aw * px;
    double cy = az * px - ax * pz + aw * py;
    double cz = ax * py - ay * px + aw * pz;
    out_pos[0] = a_pos[0] + px + 2.0 * (ay * cz - az * cy);
    out_pos[1] = a_pos[1] + py + 2.0 * (az * cx - ax * cz);
    out_pos[2] = a_pos[2] + pz + 2.0 * (ax * cy - ay * cx);
    out_quat[0] = aw * bx + ax * bw + ay * bz - az * by;
    out_quat[1] = aw * by - ax * bz + ay * bw + az * bx;
    out_quat[2] = aw * bz + ax * by - ay * bx + az * bw;
    out_quat[3] = aw * bw - ax * bx - ay * by - az * bz;
}}
static inline uint32_t {prefix}_enc_words_le(const uint64_t *words, size_t nwords, uint8_t *out, size_t cap, size_t *written) {{
    size_t need = nwords * 8u;
    if (!words || !out || cap < need) return 1u;
    for (size_t i = 0u; i < nwords; ++i) {prefix}_put_u64_e(out + i * 8u, words[i], 0);
    if (written) *written = need;
    return 0u;
}}
static inline uint32_t {prefix}_dec_words_le(const uint8_t *buf, size_t len, uint64_t *words, size_t nwords) {{
    if (!buf || !words || len != nwords * 8u) return 1u;
    for (size_t i = 0u; i < nwords; ++i) words[i] = {prefix}_get_u64_e(buf + i * 8u, 0);
    return 0u;
}}
{q}uint32_t {prefix}encode_creation_receipt(uint64_t key, uint64_t request, uint64_t state, uint64_t status, uint64_t effect, uint64_t cleanup_debt, uint8_t *out, size_t cap, size_t *written) {{
    const uint64_t w[6] = {{ key, request, state, status, effect, cleanup_debt ? 1u : 0u }};
    return {prefix}_enc_words_le(w, 6u, out, cap, written);
}}
{q}uint32_t {prefix}decode_creation_receipt(const uint8_t *buf, size_t len, uint64_t *key, uint64_t *request, uint64_t *state, uint64_t *status, uint64_t *effect, uint64_t *cleanup_debt) {{
    uint64_t w[6]; if ({prefix}_dec_words_le(buf, len, w, 6u) != 0u) return 1u;
    if (key) *key = w[0]; if (request) *request = w[1]; if (state) *state = w[2];
    if (status) *status = w[3]; if (effect) *effect = w[4]; if (cleanup_debt) *cleanup_debt = w[5];
    return 0u;
}}
{q}uint32_t {prefix}encode_reservation_ref(uint64_t endpoint, uint64_t generation, uint64_t sequence, uint64_t nonce, uint8_t *out, size_t cap, size_t *written) {{
    const uint64_t w[4] = {{ endpoint, generation, sequence, nonce }};
    return {prefix}_enc_words_le(w, 4u, out, cap, written);
}}
{q}uint32_t {prefix}decode_reservation_ref(const uint8_t *buf, size_t len, uint64_t *endpoint, uint64_t *generation, uint64_t *sequence, uint64_t *nonce) {{
    uint64_t w[4]; if ({prefix}_dec_words_le(buf, len, w, 4u) != 0u) return 1u;
    if (endpoint) *endpoint = w[0]; if (generation) *generation = w[1]; if (sequence) *sequence = w[2]; if (nonce) *nonce = w[3];
    return 0u;
}}
{q}uint32_t {prefix}encode_ready_record(uint64_t source, uint64_t token, uint64_t events, uint64_t sequence, uint8_t *out, size_t cap, size_t *written) {{
    const uint64_t w[4] = {{ source, token, events, sequence }};
    return {prefix}_enc_words_le(w, 4u, out, cap, written);
}}
{q}uint32_t {prefix}decode_ready_record(const uint8_t *buf, size_t len, uint64_t *source, uint64_t *token, uint64_t *events, uint64_t *sequence) {{
    uint64_t w[4]; if ({prefix}_dec_words_le(buf, len, w, 4u) != 0u) return 1u;
    if (source) *source = w[0]; if (token) *token = w[1]; if (events) *events = w[2]; if (sequence) *sequence = w[3];
    return 0u;
}}
{q}uint32_t {prefix}encode_clock_sample(int64_t now_ns, uint64_t epoch, uint64_t started, uint64_t kind, uint8_t *out, size_t cap, size_t *written) {{
    const uint64_t w[4] = {{ (uint64_t)now_ns, epoch, started ? 1u : 0u, kind }};
    return {prefix}_enc_words_le(w, 4u, out, cap, written);
}}
{q}uint32_t {prefix}decode_clock_sample(const uint8_t *buf, size_t len, int64_t *now_ns, uint64_t *epoch, uint64_t *started, uint64_t *kind) {{
    uint64_t w[4]; if ({prefix}_dec_words_le(buf, len, w, 4u) != 0u) return 1u;
    if (now_ns) *now_ns = (int64_t)w[0]; if (epoch) *epoch = w[1]; if (started) *started = w[2]; if (kind) *kind = w[3];
    return 0u;
}}
{q}uint32_t {prefix}encode_timer_sample(int64_t expected_ns, int64_t actual_ns, uint64_t occurrences, uint64_t clock_epoch, uint8_t *out, size_t cap, size_t *written) {{
    const uint64_t w[4] = {{ (uint64_t)expected_ns, (uint64_t)actual_ns, occurrences, clock_epoch }};
    return {prefix}_enc_words_le(w, 4u, out, cap, written);
}}
{q}uint32_t {prefix}decode_timer_sample(const uint8_t *buf, size_t len, int64_t *expected_ns, int64_t *actual_ns, uint64_t *occurrences, uint64_t *clock_epoch) {{
    uint64_t w[4]; if ({prefix}_dec_words_le(buf, len, w, 4u) != 0u) return 1u;
    if (expected_ns) *expected_ns = (int64_t)w[0]; if (actual_ns) *actual_ns = (int64_t)w[1];
    if (occurrences) *occurrences = w[2]; if (clock_epoch) *clock_epoch = w[3];
    return 0u;
}}
{q}uint32_t {prefix}encode_artifact_cache_receipt(const uint64_t words[9], uint8_t *out, size_t cap, size_t *written) {{
    return {prefix}_enc_words_le(words, 9u, out, cap, written);
}}
{q}uint32_t {prefix}decode_artifact_cache_receipt(const uint8_t *buf, size_t len, uint64_t out_words[9]) {{
    return {prefix}_dec_words_le(buf, len, out_words, 9u);
}}
{q}uint32_t {prefix}schema_field_count(const char *schema_name) {{
{schema_cnt_body}
}}
{q}uint32_t {prefix}domain_op_count(const char *domain_name) {{
{domain_cnt_body}
}}
"""
