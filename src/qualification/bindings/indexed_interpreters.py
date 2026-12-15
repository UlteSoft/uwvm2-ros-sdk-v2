"""Run the script carrier conformance suite in a caller-selected disk work directory."""
import argparse
import json
import os
from pathlib import Path
import shutil
import subprocess

ROOT = Path(__file__).resolve().parents[3]
BASE = ROOT / "include/u2rosv2/universal"
# Compare the embedding's received words against the original decimal spelling.
# This catches floating-point round trips, ordering bugs and implicit memory zero.
PROBES = {
    "lua": ("lua", "uwrosv2.lua", r'''
local sdk = dofile(os.getenv("SDK_BINDING"))
local call = sdk.call_raw_at
assert(call("capability.open", 1, 2, 3, 4) == 95)
local expected, count = "", 0
sdk.set_indexed_carrier(function(...)
    assert(table.concat({...}, " ") == expected)
    count = count + 1
    return 7
end)
for line in io.lines("cases") do
    local row = {}
    for w in line:gmatch("%S+") do row[#row+1] = w end
    local code = tonumber(table.remove(row, 1))
    expected = table.concat(row, " ")
    assert(call((table.unpack or unpack)(row)) == code, line)
end
assert(call("capability.open", 1.5, 2, 3, 4) == 22)
assert(count == tonumber(os.getenv("VALID")))
'''),
    "ruby": ("ruby", "uwrosv2.rb", r'''
require ENV.fetch("SDK_BINDING")
raise unless UwRosV2.call_raw_at("capability.open", 1, 2, 3, 4) == 95
count = 0
expected = ""
UwRosV2.set_indexed_carrier do |*args|
  raise unless args.join(" ") == expected
  count += 1
  7
end
File.foreach("cases") do |line|
  code, op, *args = line.split
  expected = [op, *args].join(" ")
  raise line unless UwRosV2.call_raw_at(op, *args.map(&:to_i)) == code.to_i
end
raise unless count == ENV["VALID"].to_i
'''),
    "perl": ("perl", "UwRosV2.pm", r'''
use strict;
use warnings;
require $ENV{SDK_BINDING};
die unless UwRosV2::call_raw_at("capability.open", 1, 2, 3, 4) == 95;
my ($expected, $count) = ("", 0);
UwRosV2::set_indexed_carrier(sub { die unless join(" ", @_) eq $expected; ++$count; 7 });
open my $f, '<', 'cases' or die;
while (<$f>) {
    my ($code, @args) = split;
    $expected = join(" ", @args);
    die $_ unless UwRosV2::call_raw_at(@args) == $code;
}
die unless $count == $ENV{VALID};
'''),
    "php": ("php", "uwrosv2.php", r'''<?php
use UwRosV2\Universal;
require getenv("SDK_BINDING");
if (Universal::callRawAt("capability.open", 1, 2, 3, 4) !== 95) exit(1);
$count = 0;
$expected = "";
Universal::setIndexedCarrier(function (...$args) use (&$expected, &$count) {
    if (join(" ", $args) !== $expected) exit(2);
    ++$count;
    return 7;
});
foreach (file("cases", FILE_IGNORE_NEW_LINES) as $line) {
    $args = explode(" ", $line);
    $code = array_shift($args);
    $expected = join(" ", $args);
    if (Universal::callRawAt(...$args) !== (int)$code) throw new Exception($line);
}
if ($count !== (int)getenv("VALID")) exit(3);
'''),
    "r": ("Rscript", "uwrosv2.R", r'''
source(Sys.getenv("SDK_BINDING"))
stopifnot(uwrosv2_call_raw_at("capability.open", 1, 2, 3, 4) == 95L)
count <- 0L
uwrosv2_set_indexed_carrier(function(...) {
    stopifnot(identical(list(...), expected))
    count <<- count + 1L
    7L
})
for (s in readLines("cases")) {
    row <- strsplit(s, " ", fixed = TRUE)[[1]]
    expected <- as.list(row[-1])
    stopifnot(do.call(uwrosv2_call_raw_at, expected) == as.integer(row[1]))
}
stopifnot(uwrosv2_call_raw_at("capability.open", 1, 2^53, 0, 0) == 22L)
stopifnot(count == as.integer(Sys.getenv("VALID")))
'''),
    "tcl": ("tclsh", "uwrosv2.tcl", r'''
source $::env(SDK_BINDING)
if {[::uwrosv2::call_raw_at capability.open 1 2 3 4] != 95} {error unbound}
set count 0
proc receive {args} {
    if {$args ne $::expected} {error $args}
    incr ::count
    return 7
}
::uwrosv2::set_indexed_carrier receive
set fd [open cases r]
while {[gets $fd line] >= 0} {
    set expected [lrange $line 1 end]
    if {[::uwrosv2::call_raw_at {*}$expected] != [lindex $line 0]} {error $line}
}
if {$count != $::env(VALID)} {error count}
'''),
    "cl": ("sbcl", "uwrosv2.lisp", r'''
(load (sb-ext:posix-getenv "SDK_BINDING"))
(assert (= 95 (uwrosv2-universal:call-raw-at "capability.open" 1 2 3 4)))
(let ((count 0) (expected nil))
  (uwrosv2-universal:set-indexed-carrier
    (lambda (&rest args)
      (assert (equal args expected))
      (incf count)
      7))
  (with-open-file (stream "cases")
    (loop for line = (read-line stream nil nil) while line do
      (let* ((first (position #\Space line))
             (start (1+ first))
             (end (position #\Space line :start start))
             (code (parse-integer line :end first))
             (op (subseq line start end))
             (args (with-input-from-string (s line :start end)
                     (loop for n = (read s nil nil) while n collect n))))
        (setf expected (cons op args))
        (assert (= code (apply #'uwrosv2-universal:call-raw-at op args))))))
  (assert (= count (parse-integer (sb-ext:posix-getenv "VALID")))))
'''),
}


def vectors():
    entries = json.loads((ROOT / "src/abi/contract.json").read_bytes())["operations"]
    records = [r["name"] for r in entries if len(r["parameters"]) == 7]
    platforms = json.loads((ROOT / "src/platform/platform_contracts.json").read_bytes())["platforms"]
    for p in platforms.values():
        records += [p["ident"] + "." + op for op in p["host_imports"] if op not in ("version", "profile")]
    for name in [*records, "capability.open"]:
        opening = name == "capability.open"
        args = [1, 2**64-1, 3, 2**63+5] if opening else [2**63+11, 1, 2**64-1, 17, 2**53+1, 24, 2**32+5]
        i = 0 if opening else 1
        yield 7, name, args
        for index in (0, 2**32-1, -1, 2**32):
            yield (7 if 0 <= index < 2**32 else 22), name, [*args[:i], index, *args[i+1:]]
        yield 22, name, args[:-1]
        yield 22, name, [*args[:-1], 2**64]
    for op in ("abi", "capability.close", "abb.version", "abb.profile", "foreign.op"):
        yield 22, op, [0] * 7


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--only", choices=PROBES, action="append")
    args = parser.parse_args()
    folder = args.output.resolve()
    folder.mkdir(parents=True, exist_ok=True)
    cases = list(vectors())
    (folder / "cases").write_text("".join(" ".join(map(str, (code, name, *words))) + "\n"
                                          for code, name, words in cases))
    valid = str(sum(code == 7 for code, *_ in cases))
    for lang in args.only or PROBES:
        command, binding, script = PROBES[lang]
        exe = shutil.which(command)
        if not exe:
            raise SystemExit("Missing interpreter " + command)
        path = folder / ("probe." + lang)
        path.write_text(script)
        flags = {"cl": ["--noinform", "--disable-debugger", "--script"], "r": ["--vanilla"]}
        subprocess.run([exe, *flags.get(lang, []), path], check=True, cwd=folder,
                       env={**os.environ, "SDK_BINDING": str(BASE / lang / binding), "VALID": valid})
        print(lang, len(cases), "cases,", valid, "calls", flush=True)


if __name__ == "__main__":
    main()
