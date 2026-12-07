"""Lower mruby's nonlocal jumps on Core profiles without Wasm exceptions.

Calls that can reach MRB_THROW propagate the pending jump frame before using
their return value. A function with MRB_TRY dispatches a matching frame to
its own original MRB_CATCH block. A rethrow follows mruby's enclosing frame.
"""
import re

FUNCTION = re.compile(r"^define (.*?)@([\w.$-]+)\(")
CALL = re.compile(r"\bcall\b.*?([@%])([\w.$-]+)\(")
LABEL = re.compile(r"^([\w.$-]+):")
PHI_INPUT = re.compile(r", %([\w.$-]+) \]")
ENTER = re.compile(r"^  (%[\w.$-]+) = call i32 @wrruby_enter\(ptr (?:[\w]+ )*(%[\w.$-]+)\)")
COMPARE = re.compile(r"^  (%[\w.$-]+) = icmp eq i32 (%[\w.$-]+), 0$")
BRANCH = re.compile(r"^  br i1 (%[\w.$-]+), label %[\w.$-]+, label %([\w.$-]+)")
RETURN = re.compile(r"(void|i\d+|ptr|double|float|%[\w.$-]+|\[[^\]]+\]|\{[^}]+\})\s*$")


def functions(text):
    lines = text.splitlines(keepends=True)
    start = 0
    for i, line in enumerate(lines):
        if line.startswith("define "):
            if start < i:
                yield None, lines[start:i]
            start = i
        elif line == "}\n":
            header = FUNCTION.match(lines[start])
            if not header:
                raise ValueError("unrecognized mruby LLVM definition: " + lines[start])
            yield header, lines[start:i + 1]
            start = i + 1
    if start < len(lines):
        yield None, lines[start:]


def targets(texts):
    edges = {}
    throwing = {"wrruby_raise"}
    for text in texts:
        for header, lines in functions(text):
            if header:
                for line in lines:
                    call = CALL.search(line)
                    if call and call[1] == "%":
                        throwing.add(header[2])
                    elif call:
                        edges.setdefault(header[2], set()).add(call[2])
    while True:
        more = {fn for fn, callees in edges.items() if callees & throwing} - throwing
        if not more:
            return throwing
        throwing.update(more)


def handler(lines):
    markers = [i for i, line in enumerate(lines) if "@wrruby_enter(" in line]
    if not markers:
        return None, None
    if len(markers) != 1:
        raise ValueError("expected one protected region per mruby function")
    i, = markers
    enter, compare, branch = ENTER.match(lines[i]), COMPARE.match(lines[i + 1]), BRANCH.match(lines[i + 2])
    if not (enter and compare and branch and enter[1] == compare[2] and compare[1] == branch[1]):
        raise ValueError("unrecognized mruby jump-frame marker: " + "".join(lines[i:i + 3]))
    return i, branch[2]


def rewrite_function(header, lines, throwing):
    marker, catch = handler(lines)
    output, exits = [], {}
    checks = 0
    block = None
    for i, line in enumerate(lines[:-1]):
        label = LABEL.match(line)
        if label:
            block = label[1]
        if i == marker:
            enter = ENTER.match(line)
            output.extend((f"  store ptr {enter[2]}, ptr %wrruby.frame\n", f"  {enter[1]} = or i32 0, 0\n"))
            continue
        output.append(line)
        if catch and label and i == 1:
            output.extend(("  %wrruby.frame = alloca ptr\n", "  store ptr null, ptr %wrruby.frame\n"))
        call = CALL.search(line)
        if not call or (call[1] == "@" and call[2] not in throwing):
            continue
        if not block or "musttail" in line:
            raise ValueError("unsupported control flow at mruby throw site: " + line)
        checks += 1
        next_block = f"wrruby.cont.{checks}"
        exits[block] = next_block
        output.extend((f"  %wrruby.target.{checks} = call ptr @wrruby_pending()\n",
                       f"  %wrruby.test.{checks} = icmp ne ptr %wrruby.target.{checks}, null\n",
                       f"  br i1 %wrruby.test.{checks}, label %wrruby.unwind, label %{next_block}\n",
                       f"{next_block}:\n"))
    if checks:
        output.append("wrruby.unwind:\n")
        if catch:
            output.extend(("  %wrruby.local = load ptr, ptr %wrruby.frame\n",
                           "  %wrruby.owned = call i32 @wrruby_consume(ptr %wrruby.local)\n",
                           "  %wrruby.caught = icmp ne i32 %wrruby.owned, 0\n",
                           f"  br i1 %wrruby.caught, label %{catch}, label %wrruby.return\n",
                           "wrruby.return:\n"))
        returns = RETURN.search(header[1])
        if not returns:
            raise ValueError("unrecognized mruby LLVM return type: " + header[0])
        ty = returns[1]
        output.append(f"  ret {ty}" + ("" if ty == "void" else " zeroinitializer") + "\n")
        output = [PHI_INPUT.sub(lambda m: ", %" + exits.get(m[1], m[1]) + " ]", line)
                  if " = phi " in line else line for line in output]
    return [*output, lines[-1]]


def rewrite(text, throwing):
    result = []
    for header, lines in functions(text):
        if header and (header[2] in throwing or any("@wrruby_enter(" in x for x in lines)):
            result.extend(rewrite_function(header, lines, throwing))
        else:
            result.extend(lines)
    result.append("\ndeclare ptr @wrruby_pending()\ndeclare i32 @wrruby_consume(ptr)\n")
    return "".join(result)
