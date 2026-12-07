"""C-family profile selection and receipt admission without a native toolchain."""
import argparse
from pathlib import Path
import sys
import unittest
from unittest.mock import patch

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "compilers/cc/policy"))
import artifacts
import frontend
import portable_cc
import qualification
from guest_profile import Profile, add_arguments, from_arguments


class ProfilePolicy(unittest.TestCase):
    def test_default_and_explicit_width(self):
        parser = argparse.ArgumentParser()
        add_arguments(parser)

        def request(*flags):
            return from_arguments(parser.parse_args(flags))

        default = Profile.for_target("wasm64_adm16")
        self.assertEqual(Profile(), default)
        self.assertEqual(request(), default)
        self.assertEqual(default.identity, "wasm64-wasip1-core3.0-eh-mte-adm16")
        self.assertTrue(default.mte)
        self.assertFalse(default.threads)
        self.assertEqual(request("--exceptions", "noeh"), Profile.for_target("wasm64_adm16", exceptions="noeh"))
        for width in (32, 64):
            plain = Profile.for_target(f"wasm{width}")
            self.assertEqual(Profile(width, "3.0", False, False, "eh"), plain)
            self.assertEqual(request("--address-bits", str(width)), plain)
            self.assertFalse(plain.mte)
            self.assertIn("-mwasm-adm-bits=0", plain.llvm_feature_flags())
            with self.assertRaises(ValueError):
                request("--address-bits", str(width), "--mte")
            with self.assertRaises(ValueError):
                Profile(width, "3.0", False, True, "eh")
        self.assertEqual(request("--no-mte"), Profile.for_target("wasm64_adm16", mte=False))
        self.assertEqual(request("--address-bits", "32", "--adm-bits", "4"), Profile.for_target("wasm32_adm4"))
        with self.assertRaises(ValueError):
            request("--adm-bits", "3", "--mte")

    def test_read_historical_plain_receipt(self):
        plain = Profile(32)
        legacy = plain.to_dict()
        del legacy["adm_bits"]
        self.assertEqual(Profile.from_receipt(legacy), plain)
        self.assertEqual(artifacts.validate_profile(legacy), plain.to_dict())
        target = dict(guest_profile=legacy, triple=plain.triple, profile=plain.exceptions, threads=False)
        self.assertEqual(portable_cc.target_profile(target), plain)
        relocatable = artifacts.MAGIC + b"\x00\x09\x07linking\x02"
        sealed = artifacts.seal_object(relocatable, legacy, "a" * 64, "b" * 64)
        self.assertEqual(artifacts.check_object(sealed, legacy)["profile"], plain.to_dict())
        self.assertNotIn("adm_bits", legacy)
        packed = dict(legacy, mte=True, memtag_wire="packed-v1", extensions=["wasmmte"])
        tagged = Profile().to_dict()
        for invalid in (packed, dict(tagged, memtag_wire="packed-v1"), dict(tagged, memtag_wire=None),
                        dict(tagged, adm_bits=0), dict(tagged, adm_bits=None), dict(legacy, extensions=["wasmadm"]),
                        dict(legacy, memtag_wire="adm-tag4-v1")):
            with self.subTest(invalid=invalid), self.assertRaises(ValueError):
                artifacts.validate_profile(invalid)

    def test_signed_site_selects_its_exact_adm_layout(self):
        custom = Profile.for_target("wasm32_adm5", threads=True, exceptions="noeh")
        sha = "a" * 64
        row = dict(language="c", profile=custom.to_dict(), settings=dict(optimization="2", debug=False),
                   inputs=dict.fromkeys(("compiler", "sysroot", "linker", "archiver", "sdk"), sha),
                   vm_sha256=sha, evidence=dict.fromkeys(qualification.PROOFS | {"threads-tls"}, sha))
        retired = dict(row, profile=dict(row["profile"], memtag_wire="packed-v1"))
        del retired["profile"]["adm_bits"]
        self.assertFalse(qualification.complete_release(retired))
        with self.assertRaises(ValueError):
            qualification.select_site_release([retired, row], "c", qualification.canonical(retired))
        site = dict(trust={}, toolchain="/tools", sysroots=["/sysroots.json"])
        options = argparse.Namespace(toolchain=None, sysroots=None, target=None, core=None, mte=None, threads=None,
                                     eh=None, O=None, g=None, require_qualified=False)
        with (patch.object(qualification.local_release, "site_config", return_value=site),
              patch.object(qualification.local_release, "verified_releases", return_value=[retired, row])):
            selected, approved = qualification.frontend_profile(options, "c")
        self.assertEqual((selected, approved), (custom, qualification.canonical(row)))
        self.assertEqual(options.target, "wasm32_adm5")

    def test_linked_primary_memory(self):
        def module(*limits):
            body = bytes((1, *limits))
            return artifacts.MAGIC + b"\x05" + artifacts.uleb(len(body)) + body

        plain = Profile(64).to_dict()
        del plain["adm_bits"]
        plain = Profile.from_receipt(plain)
        plain_memory = module(0x04, 1)
        masked_memory = module(0x14, 16, 1)
        tagged_memory = module(0x34, 16, 1)
        with patch.object(Path, "read_text", return_value='{"module":"uwvm_ros_v2","operations":[]}'):
            frontend.audit(plain_memory, plain)
            frontend.audit(tagged_memory, Profile())
            for data, profile in ((masked_memory, plain), (plain_memory, Profile()), (masked_memory, Profile()),
                                  (tagged_memory, Profile.for_target("wasm64_adm4")), (artifacts.MAGIC, Profile())):
                with self.subTest(profile=profile, data=data), self.assertRaises(ValueError):
                    frontend.audit(data, profile)

    def test_bundled_defaults_are_per_host_and_exact(self):
        sha = "a" * 64
        profile = Profile()
        hosts = ("linux-x86_64", "linux-i686", "linux-aarch64", "linux-arm", "linux-armhf")
        rows = [dict(language=language, host=host, profile=profile.to_dict(),
                     settings=dict(optimization="3", debug=True), vm_sha256=sha,
                     inputs=dict.fromkeys(("compiler", "sysroot", "linker", "archiver", "sdk"), sha),
                     evidence=dict.fromkeys(qualification.PROOFS | {"exception-unwind"}, sha))
                for language in ("c", "cpp") for host in hosts]
        pins = {language: {r["host"]: qualification.canonical(r) for r in rows if r["language"] == language}
                for language in ("c", "cpp")}

        def resolve(host, language, vm_sha=sha, **overrides):
            opts = dict(toolchain=None, sysroots=None, target=None, core=None, mte=None, threads=None,
                        eh=None, O=None, g=None, require_qualified=False)
            options = argparse.Namespace(**(opts | overrides))
            with (patch.object(qualification.local_release, "site_config", return_value=None),
                  patch.object(portable_cc, "available", return_value=True),
                  patch.object(portable_cc, "native_host", return_value=host),
                  patch.object(portable_cc, "prepare", return_value=(Path("/tools"), Path("/sysroots.json"))),
                  patch.object(qualification, "digest", return_value=vm_sha),
                  patch.object(qualification, "read_json", return_value=dict(routes=rows, defaults=pins))):
                return qualification.frontend_profile(options, language)

        for language in pins:
            for host in hosts:
                self.assertEqual(resolve(host, language), (profile, pins[language][host]))
                self.assertEqual(resolve(host, language, eh=True), (profile, pins[language][host]))
            for options in (dict(O="0"), dict(g=False), dict(eh=False), dict(threads=True), dict(mte=False),
                            dict(target="wasm32"), dict(simd128=False), dict(bulk_memory_opt=False)):
                with self.subTest(language=language, options=options):
                    self.assertIsNone(resolve(hosts[0], language, **options)[1])
        self.assertIsNone(resolve(hosts[0], "cpp", herbceptions=False)[1])
        with self.assertRaisesRegex(ValueError, "installed VM"):
            resolve(hosts[0], "c", vm_sha="b" * 64)
        pins["c"][hosts[0]] = pins["c"][hosts[1]]
        with self.assertRaisesRegex(ValueError, "host"):
            resolve(hosts[0], "c")
        del pins["c"][hosts[0]]
        with self.assertRaisesRegex(ValueError, "digest"):
            resolve(hosts[0], "c")

        options = argparse.Namespace(O="3", g=True, require_qualified=True)
        row = rows[0]
        noeh = Profile.for_target(profile.target, exceptions="noeh")
        without_unwind = {k: v for k, v in row["evidence"].items() if k != "exception-unwind"}
        self.assertTrue(qualification.complete_release(row))
        self.assertFalse(qualification.complete_release(dict(row, profile=noeh.to_dict())))
        self.assertFalse(qualification.complete_release(dict(row, evidence=without_unwind)))
        self.assertTrue(qualification.complete_release(dict(row, profile=noeh.to_dict(), evidence=without_unwind)))
        with (patch.object(qualification, "releases", return_value=rows),
              patch.object(qualification, "measure_inputs", return_value=row["inputs"])):
            admitted = qualification.admit("c", options, profile, selected_release=qualification.canonical(row))
            self.assertEqual(admitted["mode"], "strict")
            with self.assertRaisesRegex(ValueError, "Herbceptions"):
                qualification.admit("cpp", argparse.Namespace(**vars(options), herbceptions=False), profile)
            options.O = "0"
            with self.assertRaisesRegex(ValueError, "no reviewed"):
                qualification.admit("c", options, profile)
            options.require_qualified = False
            self.assertEqual(qualification.admit("c", options, profile)["mode"], "instrumented")


if __name__ == "__main__":
    unittest.main()
