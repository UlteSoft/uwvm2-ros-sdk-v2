"""Exercise test and run argument forwarding without starting any device."""
from pathlib import Path
import subprocess
import sys
from types import SimpleNamespace
import unittest
from unittest.mock import patch

ROOT = Path(__file__).resolve().parents[1] / "xmake"
sys.path.insert(0, str(ROOT))
import wros_build


class GuestDeadlines(unittest.TestCase):
    def test_python_commands(self):
        target = SimpleNamespace(name="observer", runargs=[])
        project = SimpleNamespace(root=Path.cwd(), targets=[target])
        resolved = SimpleNamespace(target=target, tests=["int"], sdk=ROOT, output=Path(__file__),
                                   lang="c", abi="wasm64", core="3.0", mte=False, threads=False,
                                   memory64=True, eh=False, runtime_memtag=None, queries=[])
        for command, explicit, expected in (("run", [], None), ("test", [], "600"),
                                            ("test", ["--timeout", "75"], "75"),
                                            ("run", ["--timeout", "7200"], "7200")):
            with self.subTest(command=command, explicit=explicit), \
                    patch.object(wros_build, "_load_config", return_value={}), \
                    patch.object(wros_build, "resolve_sdk", return_value=ROOT), \
                    patch.object(wros_build, "_resolve_target", return_value=resolved), \
                    patch.object(subprocess, "run", return_value=SimpleNamespace(returncode=0)) as run:
                self.assertEqual(wros_build.run_cli(project, [command, "--no-build", *explicit]), 0)
                run.assert_called_once()
                args = run.call_args.args[0]
                self.assertEqual(args.count("--timeout"), int(expected is not None))
                if expected is not None:
                    self.assertEqual(args[args.index("--timeout") + 1], expected)

    def test_lua_commands(self):
        subprocess.run(["lua", "-", str(ROOT / "project.lua")], check=True, text=True, timeout=15,
                       input="""
dofile(arg[1])
path = {join=function(a,b) return a.."/"..b end, absolute=function(a) return a end}
table.join2 = function(a,b) for _,v in ipairs(b) do table.insert(a,v) end end
local request = {sdk=".",core="3.0",abi="wasm64",queries={}}
local target = {data=function() return request end, targetfile=function() return "guest.wasm" end}
for _,engine in ipairs({"int","aot"}) do
    for _,test in ipairs({true,false}) do
        local calls = 0
        os.execv = function(program, args)
            calls = calls + 1
            local count = 0
            for i,v in ipairs(args) do
                if v == "--timeout" then assert(test and args[i+1]=="600") count = count+1 end
            end
            assert(count == (test and 1 or 0))
            return 0
        end
        run(target,engine,test)
        assert(calls == 1)
    end
end
""")


if __name__ == "__main__":
    unittest.main()
