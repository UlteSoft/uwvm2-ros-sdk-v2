"""Marshal approved JSON arguments into the native types declared by the selected RDK headers."""
import math
import re
from flexiv import HERE, catalog


def bare(name):
    return name.replace("const ", "").strip(" &").replace("flexiv::rdk::", "").replace("rdk::", "").replace("flexiv::", "")


def parts(text):
    values = []
    start = depth = 0
    for i, char in enumerate(text):
        if char == "<":
            depth += 1
        elif char == ">":
            depth -= 1
        elif char == "," and not depth:
            values.append(text[start:i].strip())
            start = i + 1
    return values + [text[start:].strip()]


def extent(name, sdk):
    def integer(s):
        s = s.strip()
        return int(s) if s.isdecimal() else int(getattr(sdk, s))
    a, sep, b = name.partition("/")
    return integer(a) // integer(b) if sep else integer(a)


class Values:
    def __init__(self, revision, sdk):
        self.schema = catalog(HERE / "rdk_types.json")[revision]
        self.sdk = sdk

    def argument(self, name, value):
        name = bare(name)
        if isinstance(value, dict) and set(value) == {"$type", "value"}:
            if name != bare(value["$type"]):
                if name in self.schema["aliases"]:
                    return self.argument(self.schema["aliases"][name], value)
                if not name.startswith("std::variant<"):
                    raise ValueError("tag does not select the declared RDK type")
            else:
                value = value["value"]
        if name == "std::string" and isinstance(value, str):
            return value
        if name == "bool" and type(value) is bool:
            return value
        if name in ("double", "float") and type(value) in (int, float) and math.isfinite(value):
            return float(value)
        if name in ("int", "unsigned int", "size_t") and type(value) is int:
            lower, upper = (-(2**31), 2**31) if name == "int" else (0, 2**32 if name == "unsigned int" else 2**64)
            if lower <= value < upper:
                return value
        if name in self.schema["enums"]:
            cls = getattr(self.sdk, name)
            if type(value) is int:
                return cls(value)
            if isinstance(value, dict) and set(value) == {"$enum"} and value["$enum"] in self.schema["enums"][name]:
                return getattr(cls, value["$enum"])
            raise ValueError("invalid RDK enum value")
        if name in self.schema["records"] and isinstance(value, dict):
            fields = self.schema["records"][name]
            if not set(value) <= fields.keys():
                raise ValueError("unknown RDK structure member")
            native = getattr(self.sdk, name)()
            for key, child in value.items():
                setattr(native, key, self.argument(fields[key], child))
            return native
        if name in self.schema["aliases"]:
            return self.argument(self.schema["aliases"][name], value)
        match = re.fullmatch(r"std::(map|array|vector|pair|variant)<(.+)>", name)
        if match:
            kind, types = match[1], parts(match[2])
            if kind == "map" and isinstance(value, dict):
                result = {}
                for key, child in value.items():
                    if types[0] in self.schema["enums"]:
                        key = {"$enum": key} if key in self.schema["enums"][types[0]] else int(key)
                    elif types[0] in ("int", "unsigned int", "size_t"):
                        key = int(key)
                    native = self.argument(types[0], key)
                    if native in result:
                        raise ValueError("duplicate native map key")
                    result[native] = self.argument(types[1], child)
                return result
            if kind in ("array", "vector") and isinstance(value, list):
                if kind == "array" and len(value) != extent(types[1], self.sdk):
                    raise ValueError("incorrect RDK array extent")
                return [self.argument(types[0], child) for child in value]
            if kind == "pair" and isinstance(value, list) and len(value) == 2:
                return tuple(self.argument(typ, item) for typ, item in zip(types, value))
            if kind == "variant":
                for typ in types:
                    try:
                        return self.argument(typ, value)
                    except (TypeError, ValueError):
                        continue
        raise ValueError("invalid value for RDK type " + name)

    def prepare(self, owner, method, values):
        for signature in self.schema["methods"][owner+"."+method]:
            parameters = signature["parameters"]
            inputs = [p for p in parameters if not self.output(p)]
            if len(values) > len(inputs) or len(values) < sum(not p["optional"] for p in inputs):
                continue
            args, outputs, index = [], {}, 0
            try:
                for p in parameters:
                    if self.output(p):
                        obj = getattr(self.sdk, bare(p["type"]))()
                        outputs[p["name"]] = obj
                        args.append(obj)
                    elif index < len(values):
                        args.append(self.argument(p["type"], values[index]))
                        index += 1
                    else:
                        break
                return args, outputs
            except (ValueError, TypeError, OverflowError):
                continue
        raise ValueError("no matching overload for " + owner + "." + method)

    @staticmethod
    def output(parameter):
        return "&" in parameter["type"] and "const " not in parameter["type"]

    def result(self, value):
        if value is None or isinstance(value, (str, bool, int, float)):
            return value
        if isinstance(value, dict):
            return {str(getattr(k, "name", k)): self.result(v) for k, v in value.items()}
        if isinstance(value, (tuple, list)):
            return [self.result(v) for v in value]
        if hasattr(value, "tolist"):
            return self.result(value.tolist())
        if hasattr(value, "name") and hasattr(value, "value"):
            return value.name
        name = type(value).__name__
        if name in self.schema["records"]:
            return {k: self.result(getattr(value, k)) for k in self.schema["records"][name]}
        raise TypeError("a site result adapter is required for " + name)
