import unittest
import xml.etree.ElementTree as ET

from robot_state.deployment import signing_capabilities, startup_rights
from robot_state.commission import DeploymentError, _check_startup_denials


class StartupTests(unittest.TestCase):
    def test_only_requested_imports(self):
        rights = ET.Element("recommendations")
        startup_rights(rights, ())
        self.assertEqual(len(rights), 0)
        self.assertEqual(signing_capabilities(), 32)
        self.assertEqual(signing_capabilities(["proc_exit", "clock_time_get_wasm64"]), 33)
        self.assertEqual(signing_capabilities(["proc_exit", "fd_read"]), 35)
        startup_rights(rights, ["args_sizes_get", "args_get", "args_get", "fd_read", "path_open_wasm64"])
        self.assertEqual([e.get("name") for e in rights.findall("wasip1-grant")], ["args"])
        self.assertEqual([e.get("name") for e in rights if e.get("expose") == "deny"],
                         ["fd_read", "path_open_wasm64"])
        for name in ("sock_recv", "path_not_supported", "args_get_wasm64_wasm64", "proc_raise"):
            with self.assertRaises(ValueError):
                signing_capabilities([name])

    def test_workspace_requires_review(self):
        with self.assertRaisesRegex(ValueError, "matching startup"):
            startup_rights(ET.Element("recommendations"), ["args_get"], private_workspace=True)
        rights = ET.Element("recommendations")
        startup_rights(rights, ["path_open", "fd_read_wasm64", "path_link"], private_workspace=True)
        self.assertEqual([e.get("name") for e in rights.findall("wasip1-grant")], ["private-workspace"])
        self.assertEqual({e.get("name"): e.get("expose") for e in rights.findall("wasip1-startup")},
                         {"path_open": "allow", "fd_read_wasm64": "allow", "path_link": "deny"})

    def test_acknowledgements_are_exact(self):
        warning = dict(code="SEC_WARN_EXPLICIT_DENY_LINKED", vm="main",
                       message='"wasi_snapshot_preview1"."fd_read" can link; calls are explicitly denied by "wasip1.startup.fd_read"')
        _check_startup_denials([warning], ("fd_read",))
        for warnings, fields in [
            ([], ("fd_read",)), ([warning], ()), ([warning], ("fd_pread",)),
            ([dict(warning, vm="other")], ("fd_read",)), ([dict(warning, code="other")], ("fd_read",)),
            ([warning, warning], ("fd_read", "fd_read")), ([warning], ("proc_exit",)),
        ]:
            with self.assertRaises(DeploymentError):
                _check_startup_denials(warnings, fields)
