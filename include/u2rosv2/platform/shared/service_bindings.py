"""Generate named calls for typed, prepared ROS and vendor RPC requests.

The application supplies wros_dispatch(selector, slot) in the same compilation
unit. Both arguments and the status are signed 32-bit values. These are local
bindings, not new VM imports. A selector is a type check, never an authority.
"""

from __future__ import annotations

import argparse
import errno
import json
import re
import threading
from types import MappingProxyType
from hashlib import sha256
from pathlib import Path

if __package__:
    from .ros_services import MissingType, Services
else:
    from ros_services import MissingType, Services


class VendorMethod:
    """One versioned non-.srv vendor RPC, protocol operation, or message contract."""

    def __init__(self, platform, name, definition, group, codec=None):
        self._codec = codec
        self.platform, self.name = platform, name
        self.repository, self.revision = group["repo"], group["revision"]
        self.protocol, self.source, self.sha256 = definition

    def encode_request(self, values):
        if not isinstance(values, dict):
            raise TypeError("expected request dictionary")
        if self._codec is not None:
            raw = self._codec[0](values)
        else:
            if not values.keys() <= {"payload"}:
                raise TypeError("supply encoded payload bytes or register a method-specific codec")
            raw = values.get("payload", b"")
        if not isinstance(raw, (bytes, bytearray, memoryview)):
            raise TypeError("payload must be bytes")
        return bytes(raw)

    def decode_response(self, body):
        if not isinstance(body, (bytes, bytearray, memoryview)):
            raise TypeError("expected response byte buffer")
        raw = bytes(body)
        return self._codec[1](raw) if self._codec is not None else raw

    def bind(self, exchange):
        if not callable(exchange):
            raise TypeError("expected an exchange callback")

        def invoke(**request):
            data = self.encode_request(request)
            return self.decode_response(exchange(self, data))

        invoke.__name__ = self.name.rsplit("/", 1)[-1]
        return invoke


class VendorMethods:
    """Pinned vendor method/RPC catalog for the 16 non-.srv platforms."""

    def __init__(self, path=None, *, codecs=None):
        source = Path(path) if path else Path(__file__).with_name("vendor_methods.json")
        self._groups = json.loads(source.read_bytes())
        self._codecs = {}
        for (platform, name), (encode, decode) in (codecs or {}).items():
            if platform not in self._groups or name not in self._groups[platform]["methods"]:
                raise KeyError((platform, name))
            if not callable(encode) or not callable(decode):
                raise TypeError("codec requires an encoder and a decoder")
            self._codecs[platform, name] = encode, decode

    @property
    def platforms(self):
        return tuple(self._groups)

    def names(self, platform):
        return tuple(self._groups[platform]["methods"])

    def service(self, platform, name):
        group = self._groups[platform]
        return VendorMethod(platform, name, group["methods"][name], group, self._codecs.get((platform, name)))


class CombinedCatalog:
    """Unified catalog covering all 36 platforms (.srv + pinned vendor RPCs)."""

    def __init__(self, ros_path=None, vendor_path=None, *, allow_leju_compat=False, codecs=None):
        self.ros = Services(ros_path, allow_leju_compat=allow_leju_compat)
        self.vendor = VendorMethods(vendor_path, codecs=codecs)
        overlap = set(self.ros.platforms) & set(self.vendor.platforms)
        if overlap:
            raise ValueError(("overlapping catalog platforms", overlap))

    @property
    def platforms(self):
        return tuple(sorted((*self.ros.platforms, *self.vendor.platforms)))

    def names(self, platform):
        if platform in self.ros.platforms:
            return self.ros.names(platform)
        return self.vendor.names(platform)

    def service(self, platform, name):
        if platform in self.ros.platforms:
            return self.ros.service(platform, name)
        return self.vendor.service(platform, name)


def describe(catalog, *, platforms=None):
    out = {}
    seen = set()
    for platform in sorted(catalog.platforms):
        if platforms is not None and platform not in platforms and platform.split(".", 1)[0] not in platforms:
            continue
        for name in sorted(catalog.names(platform)):
            try:
                svc = catalog.service(platform, name)
            except MissingType:
                continue
            layout = getattr(svc, "layout", name)
            revision = svc.revision
            # Earlier clients hashed the GeoPose.msg digest as Leju's revision.
            # Retain their selector ABI only for this exact commit and the
            # directly supported services. Publish the actual source revision.
            if platform == "leju" and layout == name and revision == "2634d9fa891bb9b4987cddc7977599922342a316":
                revision = "e73d777935ab82ff6b76c0e5a15c1fb7dc31d30712dc2a1fd6614ea5f06ccf64"
            ident = "/".join((platform, revision, name, svc.sha256))
            if layout != name:
                ident += "/" + layout
            selector = int.from_bytes(sha256(ident.encode()).digest()[:4], "little") & 0x7FFFFFFF
            if not selector or selector in out:
                raise ValueError("duplicate service selector")
            prefix = re.sub("[^a-z0-9]+", "_", platform.lower())
            stem = re.sub("[^a-z0-9]+", "_", name.rsplit("/", 1)[-1].lower()).strip("_")
            fn = f"rpc_{prefix}_{stem}"[:49].rstrip("_") + f"_{selector:08x}"
            if fn in seen:
                raise ValueError(fn)
            seen.add(fn)
            entry = dict(
                symbol=fn,
                platform=platform,
                base_platform=platform.split(".", 1)[0],
                name=name,
                revision=svc.revision,
                sha256=svc.sha256,
            )
            if layout != name:
                entry["compatibility_layout"] = layout
            if hasattr(svc, "protocol"):
                entry["protocol"] = svc.protocol
            out[selector] = entry
    return out


def describe_all(ros_path=None, vendor_path=None, *, allow_leju_compat=False):
    return describe(CombinedCatalog(ros_path, vendor_path, allow_leju_compat=allow_leju_compat))


class PreparedCalls:
    """One instance per caller. The host binds the exchange and keeps the typed payload local."""

    def __init__(self, catalog):
        self._catalog = catalog
        self._selectors = MappingProxyType({(v["platform"], v["name"]): k for k, v in describe(catalog).items()})
        self._initialize_slots()

    def for_caller(self):
        """Share the compiled selector index only. Each caller starts with no pending calls."""
        result = PreparedCalls.__new__(PreparedCalls)
        result._catalog = self._catalog
        result._selectors = self._selectors
        result._initialize_slots()
        return result

    def _initialize_slots(self):
        self._entries = {}
        self._counter = 0
        self._lock = threading.Lock()

    def prepare(self, platform, name, exchange, /, **fields):
        service = self._catalog.service(platform, name)
        request = service.encode_request(fields)
        if not callable(exchange):
            raise TypeError("missing service transport")
        with self._lock:
            if self._counter >= 0x7FFFFFFF:
                raise OverflowError("request slots exhausted")
            self._counter += 1
            self._entries[self._counter] = (self._selectors[platform, name], service, request, exchange)
            return self._counter

    def cancel(self, slot):
        if type(slot) is not int:
            raise TypeError("slot")
        with self._lock:
            del self._entries[slot]

    def invoke(self, selector, slot):
        if type(selector) is not int or type(slot) is not int:
            raise TypeError("expected integer selector and slot")
        with self._lock:
            entry = self._entries.get(slot)
            if not entry or entry[0] != selector:
                raise ValueError("request unavailable or service mismatch")
            # Remove before transport so a failure or reentrant callback cannot resubmit it.
            _, service, request, exchange = self._entries.pop(slot)
        return service.decode_response(exchange(service, request))

    def dispatcher(self, response):
        """Adapt invoke to the signed status convention used in generated clients.

        A successful response is delivered synchronously to response(slot, fields).
        The site's exchange raises OSError for transport errors. Vendor status
        fields stay in the decoded result. Failed sends are never replayed.
        """
        if not callable(response):
            raise TypeError("missing response receiver")

        def wros_dispatch(selector, slot):
            try:
                result = self.invoke(selector, slot)
            except (ValueError, TypeError):
                return errno.EINVAL
            except TimeoutError:
                return errno.ETIMEDOUT
            except OSError as exc:
                code = exc.errno
                return code if type(code) is int and 0 < code <= 0x7FFFFFFF else errno.EIO
            response(slot, result)
            return 0

        return wros_dispatch


# Fragments are emitted into the application's existing client module. No
# pointer, memory index, peer address, or attachment token is embedded.
_TEMPLATES = {
    "c": "static inline int {f}(int slot) {{ return wros_dispatch({k},slot); }}",
    "rust": "pub fn {f}(slot:i32)->i32 {{ wros_dispatch({k},slot) }}",
    "go": "func {g}(slot int32) int32 {{ return wros_dispatch({k},slot) }}",
    "zig": "pub fn {f}(slot:i32) i32 {{ return wros_dispatch({k},slot); }}",
    "wat": '(func ${f} (export "{f}") (param i32) (result i32) (call $wros_dispatch (i32.const {k}) (local.get 0)))',
    "as": "export function {f}(slot:i32):i32 {{ return wros_dispatch({k},slot); }}",
    "typescript": "export function {f}(slot:number):number {{ return wros_dispatch({k},slot); }}",
    "js": "export function {f}(slot) {{ return wros_dispatch({k},slot); }}",
    "py": "def {f}(slot): return wros_dispatch({k},slot)",
    "lua": "function {f}(slot) return wros_dispatch({k},slot) end",
    "ruby": "def {f}(slot); wros_dispatch({k},slot); end",
    "php": "function {f}($slot) {{ return wros_dispatch({k},$slot); }}",
    "perl": "sub {f} {{ return wros_dispatch({k},$_[0]); }}",
    "tcl": "proc {f} {{slot}} {{ return [wros_dispatch {k} $slot] }}",
    "r": "{f} <- function(slot) wros_dispatch({k}L,slot)",
    "cl": "(defun {f} (slot) (wros_dispatch {k} slot))",
    "ada": "function {f} (Slot : Integer) return Integer is (Wros_Dispatch ({k}, Slot));",
    "fortran": "integer function {f}(slot)\ninteger, intent(in) :: slot\n{f}=wros_dispatch({k},slot)\nend function",
    "pascal": "function {f}(slot: LongInt): LongInt; begin {f}:=wros_dispatch({k},slot); end;",
    "swift": "public func {f}(_ slot:Int32) -> Int32 {{ return wros_dispatch({k},slot) }}",
    "moonbit": "pub fn {f}(slot : Int) -> Int {{ wros_dispatch({k},slot) }}",
    "java": "public static int {f}(int slot) {{ return wros_dispatch({k},slot); }}",
    "kotlin": "fun {f}(slot:Int):Int = wros_dispatch({k},slot)",
    "csharp": "public static int {f}(int slot) {{ return wros_dispatch({k},slot); }}",
    "fsharp": "let {f} (slot:int) = wros_dispatch({k},slot)",
    "visual-basic": "Public Function {f}(slot As Integer) As Integer\nReturn wros_dispatch({k},slot)\nEnd Function",
    "d": "int {f}(int slot) {{ return wros_dispatch({k},slot); }}",
    "nim": "proc {f}*(slot:int32):int32 = wros_dispatch({k}'i32,slot)",
    "odin": "{f} :: proc(slot:i32) -> i32 {{ return wros_dispatch({k},slot) }}",
}
for _language in ("c++", "objc", "objcpp"):
    _TEMPLATES[_language] = _TEMPLATES["c"]


def emit(language, entries):
    tmpl = _TEMPLATES["c++" if language == "cpp" else language]
    if not entries:
        raise ValueError("no services selected")
    return "".join(
        tmpl.format(f=v["symbol"], g=v["symbol"].capitalize(), k=k) + "\n" for k, v in entries.items()
    )


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--platform", action="append", required=True)
    parser.add_argument("--language", choices=sorted((*_TEMPLATES, "cpp")), required=True)
    parser.add_argument("--out", required=True, type=Path)
    parser.add_argument("--allow-leju-compat", action="store_true")
    args = parser.parse_args()
    catalog = CombinedCatalog(allow_leju_compat=args.allow_leju_compat)
    known = set(catalog.platforms) | {p.split(".", 1)[0] for p in catalog.platforms}
    if not set(args.platform) <= known:
        parser.error("unknown platform")
    selected = describe(catalog, platforms=set(args.platform))
    args.out.write_text(emit(args.language, selected))
    args.out.with_name(args.out.name + ".json").write_text(json.dumps(selected, indent=1) + "\n")


if __name__ == "__main__":
    main()
