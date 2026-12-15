"""Compare every decoded field, in each native scripting interpreter, with the Python SDK."""
import argparse
from dataclasses import asdict
import json
import math
from pathlib import Path
import struct
import subprocess
from robot_state_frames import vectors, RobotState, ROUTES, JointState

ROOT = Path(__file__).resolve().parents[3] / "include/u2rosv2/platform/robot_state"
# Small test drivers read a profile and a hex payload and write a single JSON value.
TEST = {
    "js": ["node", "--input-type=module", "-e", '''
import {decode_state} from "./js/observation.mjs";
import {readFileSync} from "node:fs";
for(const line of readFileSync(0,"utf8").trimEnd().split("\\n")){
    const [id, hex]=line.split(" ");
    const b=Buffer.from(hex,"hex");
    console.log(JSON.stringify(decode_state(b,Number(id))));
}
'''],
    "perl": ["perl", "-MJSON::PP", "-e", '''
require "./perl/Observation.pm";
while(<STDIN>){
    my ($id,$hex)=split;my $r=WrosRobotState::decode_state(pack("H*",$hex),int($id));
    if (defined $r && exists $r->{error}) { $r->{error}=$r->{error}?JSON::PP::true:JSON::PP::false; }
    # JSON::PP can round long double literals. Compare the original IEEE bits.
    if (defined $r) {
        for my $k (keys %$r) {
            next if $k eq "name";
            if (ref($r->{$k}) eq "ARRAY") {
                $r->{$k} = [map {unpack("H*",pack("d<",$_))} @{$r->{$k}}];
            }
        }
        if (exists($r->{time})) { $r->{time} = unpack("H*",pack("d<",$r->{time})); }
    }
    print encode_json($r),"\\n";
}
'''],
    "php": ["php", "-d", "display_errors=stderr", "-r", '''
require "./php/observation.php";
while (($line=fgets(STDIN)) !== false) {
    [$id,$hex]=explode(" ",trim($line));
    echo json_encode(wros_decode_state(hex2bin($hex),$id+0),JSON_THROW_ON_ERROR),"\\n";
}
'''],
    "ruby": ["ruby", "-rjson", "-e", '''
require "./ruby/observation.rb"
STDIN.each_line do |line|
  id,hex=line.split
  puts JSON.generate(WrosRobotState.decode_state([hex].pack("H*"),Integer(id)))
end
'''],
    "lua": ["lua5.4", "-e", r'''
local reader=dofile("lua/observation.lua")
local function quote(v)
  return '"'..v:gsub('[%z\1-\31\\"]',function(c) return string.format("\\u%04x",string.byte(c)) end)..'"'
end
local function encode(v)
  if type(v)=="string" then return quote(v) end
  if type(v)=="number" then return string.format("%.17g",v) end
  if type(v)=="boolean" then return tostring(v) end
  if v==nil then return "null" end
  local out={}
  if v.kind then
    for k,x in pairs(v) do out[#out+1]=quote(k)..":"..encode(x) end
    return "{"..table.concat(out,",").."}"
  end
  for i,x in ipairs(v) do out[i]=encode(x) end
  return "["..table.concat(out,",").."]"
end
for line in io.lines() do
  local id,hex=line:match("^(%d+) (%x+)$")
  local b=hex:gsub("%x%x",function(c) return string.char(tonumber(c,16)) end)
  print(encode(reader.decode_state(b,tonumber(id))))
end
'''],
}


def compare(lang, samples, root):
    jobs = []
    expected = []
    profiles = {route["id"]: RobotState(tag) for tag, route in ROUTES.items()}
    for pid, raw, checks in vectors(samples):
        jobs.append(f"{pid} {raw.hex()}\n")
        if math.isnan(checks[0][3]):
            expected.append(None)
            continue
        result = profiles[pid].decode(raw)
        data = asdict(result)
        if isinstance(result, JointState):
            data["name"] = data.pop("names")
            data["stamp_ns"] = str(data["stamp_ns"])
        data.update(kind=raw[:4].decode(), profile=pid)
        expected.append(json.loads(json.dumps(data)))
        # A registered id from another format must not authorize this payload.
        for other in (3985133563, 3556486060, 1935638617):
            if profiles[other].route["wire"] != profiles[pid].route["wire"]:
                body = raw[:4] + struct.pack("<I", other) + raw[8:]
                jobs.append(f"{other} {body.hex()}\n")
                expected.append(None)
    run = subprocess.run(TEST[lang], input="".join(jobs), text=True, capture_output=True, cwd=root, check=False)
    if run.returncode or run.stderr:
        raise RuntimeError(f"{lang} exit {run.returncode}: {run.stderr[:500]}")
    values = run.stdout.splitlines()
    if len(values) != len(jobs):
        raise ValueError(f"{lang} returned {len(values)} of {len(jobs)}")
    for i, (line, want) in enumerate(zip(values, expected)):
        got = json.loads(line)
        if lang == "perl" and want is not None:
            for key, values in want.items():
                if isinstance(values, list) and key != "name":
                    want[key] = [struct.pack("<d", value).hex() for value in values]
            if "time" in want:
                want["time"] = struct.pack("<d", want["time"]).hex()
        if got != want or (got and "error" in got and type(got["error"]) is not bool):
            raise AssertionError(f"{lang} row {i+1} {jobs[i][:32]}: {str(got)[:200]} != {str(want)[:200]}")
    valid = sum(x is not None for x in expected)
    print(json.dumps(dict(language=lang, valid=valid, rejected=len(expected)-valid, profiles=len(profiles))))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("samples", type=Path)
    parser.add_argument("--root", type=Path, default=ROOT)
    parser.add_argument("--language", choices=TEST)
    options = parser.parse_args()
    for lang in ([options.language] if options.language else TEST):
        compare(lang, options.samples, options.root)
