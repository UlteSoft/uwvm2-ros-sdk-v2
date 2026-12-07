"""Lower the upstream Lua error/yield protocol to checked calls for Core profiles without EH.

Clang emits named, unoptimized LLVM IR. An ordinary return from a call that can
reach luaD_throw is checked before its result or any following instruction is
used. The protected-call boundary consumes its own pending frame. Afterwards
the same production Clang optimizes and compiles these functions normally.
"""
import re


FUNCTION = re.compile(r"^define (.*?)@([\w.$-]+)\(")
CALL = re.compile(r"\bcall\b.*?([@%])([\w.$-]+)\(")
LABEL = re.compile(r"^([\w.$-]+):")
PHI_SOURCE = re.compile(r", %([\w.$-]+) \]")
CATCHER = "luaD_rawrunprotected"


def functions(text):
    """Yield complete definitions between Clang's single-line function boundaries."""
    lines = text.splitlines(keepends=True)
    offset = 0
    for i, line in enumerate(lines):
        if line.startswith("define "):
            if i > offset:
                yield None, lines[offset:i]
            offset = i
        elif line == "}\n":
            header = FUNCTION.match(lines[offset])
            if header is None:
                raise ValueError("unrecognized Clang function header: " + lines[offset])
            yield header, lines[offset:i + 1]
            offset = i + 1
    if offset < len(lines):
        yield None, lines[offset:]


def targets(texts):
    calls = {}
    pending = {"luaD_throw", CATCHER}
    for text in texts:
        for header, lines in functions(text):
            if not header:
                continue
            function = header[2]
            for line in lines:
                call = CALL.search(line)
                if call and call[1] == "%":
                    pending.add(function)  # Lua calls its C callbacks indirectly.
                elif call:
                    calls.setdefault(function, set()).add(call[2])
    while True:
        more = {name for name, callees in calls.items() if callees & pending} - pending
        if not more:
            return pending
        pending.update(more)


def rewrite(text, throwing):
    result = []
    changed = False
    for header, lines in functions(text):
        if not header or header[2] == CATCHER or header[2] not in throwing:
            result.extend(lines)
            continue
        rewritten = []
        exits = {}
        block = None
        checks = 0
        for line in lines[:-1]:
            label = LABEL.match(line)
            if label:
                block = label[1]
            rewritten.append(line)
            call = CALL.search(line)
            if not call or (call[1] == "@" and call[2] not in throwing):
                continue
            if not block or "musttail" in line or "invoke " in line:
                raise ValueError("unexpected LLVM control flow in Lua: " + line)
            checks += 1
            next_block = f"wrlua.cont.{checks}"
            exits[block] = next_block
            rewritten.extend((f"  %wrlua.status.{checks} = call i32 @wrlua_unwinding()\n",
                              f"  %wrlua.pending.{checks} = icmp ne i32 %wrlua.status.{checks}, 0\n",
                              f"  br i1 %wrlua.pending.{checks}, label %wrlua.unwind, label %{next_block}\n",
                              f"{next_block}:\n"))
        if checks:
            changed = True
            return_type = header[1].split()[-1]
            if not re.fullmatch(r"void|i\d+|ptr|double|float", return_type):
                raise ValueError("unrecognized Lua IR return type: " + header[0])
            value = "" if return_type == "void" else " zeroinitializer"
            rewritten.extend(("wrlua.unwind:\n", f"  ret {return_type}{value}\n"))
            # A phi uses the final split block containing its predecessor's terminator.
            rewritten = [PHI_SOURCE.sub(lambda m: ", %" + exits.get(m[1], m[1]) + " ]", line)
                         if " = phi " in line else line for line in rewritten]
        result.extend((*rewritten, lines[-1]))
    if changed:
        result.append("\ndeclare i32 @wrlua_unwinding()\n")
    return "".join(result)
