"""Generate offline SDK smoke programs in a new test directory.

No compiler is downloaded. Use the selected language's native compiler
and link platform/robot_state/projection.c as described in the SDK README.
Build Ada and Pascal in separate directories to keep verify.o independent.
The optional Kotlin and TypeScript programs also exercise their companion
Java and JS readers. This file is not part of a deployment.
"""
import argparse
import json
import os
from pathlib import Path
import shutil
import sys
from xml.sax.saxutils import escape

SDK = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(SDK / "platform"))
from robot_state import RobotState, RosJointState


def generate(root):
    api = RobotState("tesla-optimus-site-full@1.0.0")
    b = api.encode(RosJointState(-3, 8, "base", ("q",), (2.5,), (), (-1.25,)))
    pid = api.route["id"]
    Path("ros.bin").write_bytes(b)

    def make(name, content):
        data = ",".join(str(x) for x in b)
        path = Path(name)
        path.parent.mkdir(exist_ok=True)
        path.write_text(content.replace("@DATA", data).replace("@PID", str(pid))
                        .replace("@N", str(len(b))).replace("@HEX", b.hex())
                        .replace("@ESC", "".join(f"\\x{x:02x}" for x in b)))

    make('verify.adb','''with Wros_State; use Wros_State;
with Interfaces.C;
procedure Verify is
   use type Interfaces.C.double;
   B : constant Bytes := (@DATA);
begin
   if Read (B, @PID, Position) /= 2.5 or Read (B, @PID, Effort) /= -1.25 then raise Program_Error; end if;
   if Read (B, 1, Position) = 2.5 then raise Program_Error; end if;
end Verify;
''')
    make('verify.f90','''program verify
 use wros_state
 implicit none
 integer(c_int8_t) :: data(@N)
 data = [@DATA]
 if(read_state(data,@PID_c_int64_t,field_position)/=2.5) error stop 1
 if(read_state(data,@PID_c_int64_t,field_effort)/=-1.25) error stop 1
 if(read_state(data,1_c_int64_t,field_position)==2.5) error stop 1
end program
'''.replace('@DATA',', &\n       '.join(','.join(str(x if x<128 else x-256) for x in b[i:i+16])for i in range(0,len(b),16))))
    make('verify.d','''import wros_state;
void main() {
 ubyte[] d=[@DATA];
 assert(readState(d,@PIDu,Field.position)==2.5);
 assert(readState(d,@PIDu,Field.effort)== -1.25);
 assert(readState(d[1..$],@PIDu,Field.position)!=2.5);
}''')
    make('verify.nim',"""import wros_state
let d = [@DATA]
doAssert readState(d, @PID'u32, sfPosition) == 2.5
doAssert readState(d, @PID'u32, sfEffort) == -1.25
doAssert readState(d, 1'u32, sfPosition) != 2.5
""".replace('@DATA',','.join(str(x)+"'u8" for x in b)))
    make('verify.pas','''program verify;
uses wros_state;
const b:array[1..@N] of byte=(@DATA);
begin
 if ReadState(b,@PID,FieldPosition) <> 2.5 then halt(1);
 if ReadState(b,@PID,FieldEffort) <> -1.25 then halt(1);
end.
''')
    make('verify.zig','''const state=@import("root.zig");
pub fn main() void {
 const b=[_]u8{@DATA};
 if (state.readState(&b,@PID,.position,0,0).? != 2.5) @trap();
 if (state.readState(&b,@PID,.effort,0,0).? != -1.25) @trap();
 if (state.readState(&b,1,.position,0,0)!=null) @trap();
}''')
    shutil.copy(root / 'zig/root.zig','root.zig')
    make('odin/main.odin','''package robot_state
main :: proc() {
 b := [?]u8{@DATA}
 assert(read_state(b[:],@PID,.Position)==2.5)
 assert(read_state(b[:],@PID,.Effort)== -1.25)
 assert(read_state(b[:],1,.Position)!=2.5)
}''')
    shutil.copy(root / 'odin/observation.odin','odin/observation.odin')
    make('main.swift','''let d:[UInt8] = [@DATA]
precondition(readState(d,profile:@PID,field:.position)==2.5)
precondition(readState(d,profile:@PID,field:.effort) == -1.25)
precondition(readState(d,profile:1,field:.position).isNaN)
''')
    make('go/main.go','''package main
import st "wros/robot_state"
func main(){
 b:=[]byte{@DATA}
 if x,ok:=st.ReadState(b,@PID,st.Position,0,0);!ok||x!=2.5 { panic("position") }
 if x,ok:=st.ReadState(b,@PID,st.Effort,0,0);!ok||x!= -1.25 { panic("effort") }
 if _,ok:=st.ReadState(b,1,st.Effort,0,0);ok { panic("profile") }
}
''')
    Path('go/go.mod').write_text('module check\n\ngo 1.20\nrequire wros/robot_state v0.0.0\nreplace wros/robot_state => '+json.dumps(str(root / 'go'))+'\n')
    for name,suffix,code in [
     ('csharp','cs','''using Wros;
byte[] data={@DATA};
if(Observation.ReadState(data,@PID,StateField.Position)!=2.5 ||
   Observation.ReadState(data,@PID,StateField.Effort)!= -1.25 ||
   !double.IsNaN(Observation.ReadState(data,1,StateField.Position))) return 1;
return 0;'''),
     ('fsharp','fs','''open Wros.Observation
let data= [| @DATA |]
if readState data @PIDu StateField.Position 0u 0u <> 2.5 ||
   readState data @PIDu StateField.Effort 0u 0u <> -1.25 ||
   not (System.Double.IsNaN (readState data 1u StateField.Position 0u 0u)) then failwith "invalid"
'''.replace('@DATA',';'.join(str(x)+'uy' for x in b))),
     ('visual-basic','vb','''Imports Wros
Module Check
 Sub Main()
  Dim b As Byte() = {@DATA}
  If ReadState(b,@PIDUI,StateField.Position) <> 2.5 OrElse
    ReadState(b,@PIDUI,StateField.Effort) <> -1.25 OrElse
    Not Double.IsNaN(ReadState(b,1,StateField.Position)) Then Throw New Exception()
 End Sub
End Module
''')]:
        make(name+'/Program.'+suffix,code)
        src = escape(str(root / name / ("Observation." + suffix)), {chr(34): "&quot;"})
        project=f'''<Project Sdk="Microsoft.NET.Sdk">
 <PropertyGroup><RootNamespace></RootNamespace><OutputType>Exe</OutputType><TargetFramework>net10.0</TargetFramework><EnableDefaultCompileItems>false</EnableDefaultCompileItems><NuGetAudit>false</NuGetAudit></PropertyGroup>
 <ItemGroup><Compile Include="{src}"/><Compile Include="Program.{suffix}"/></ItemGroup>
</Project>'''
        Path(name+'/project.'+suffix+'proj').write_text(project)
    make("check.R", r'''dyn.load("./wrosstate.so")
source(file.path(Sys.getenv("LANGROOT"), "r/observation.R"))
b <- readBin("ros.bin","raw",n=400)
stopifnot(read_state(b,@PID,"position")==2.5,read_state(b,@PID,"effort")== -1.25,is.na(read_state(b,@PID,"velocity")))
''')
    make("check.tcl", r'''load ./wrosstate-tcl.so Wrosstate
source "$env(LANGROOT)/tcl/observation.tcl"
set b [binary decode hex @HEX]
if {[::robot_state::read_state $b @PID position] != 2.5} {error "sample"}
if {![catch {::robot_state::read_state $b @PID velocity}]} {error "absent"}
''')
    make("check.lisp", r'''(sb-alien:load-shared-object "../libwros_state.so")
(load (concatenate 'string (sb-ext:posix-getenv "LANGROOT") "/cl/observation.lisp"))
(with-open-file (f "ros.bin" :direction :input :element-type '(unsigned-byte 8))
 (let ((b (make-array (file-length f) :element-type '(unsigned-byte 8))))
  (read-sequence b f)
  (assert (= 2.5d0 (wros-state:read-state b @PID :position)))
  (assert (null (wros-state:read-state b @PID :velocity)))))
''')
    make("JvmCheck.kt", r'''import wros.robot_state.Observation
import wros.robot_state.readState
fun main() {
    val b = java.io.File("ros.bin").readBytes()
    check(Observation.readState(b,@PIDL,Observation.Field.POSITION) == 2.5)
    check(readState(b,@PIDL,Observation.Field.EFFORT) == -1.25)
    check(readState(b,@PIDL,Observation.Field.VELOCITY) == null)
}
''')
    make("ts/main.mts", r'''import { decode_state, type RobotStateObservation } from "./typescript/observation.mjs";
const input = new Uint8Array([@DATA]);
const sample: RobotStateObservation | null = decode_state(input,@PID);
if (sample === null || sample.kind !== "WRJ1" || sample.effort[0] !== -1.25 ||
    sample.position[0] !== 2.5 || sample.velocity.length !== 0 || sample.frame_id !== "base") throw Error("bad observation");
if(decode_state(input,1)!==null) throw Error("mismatched");
''')
    make("main.mbt", r'''fn main {
  let data : Bytes = b"@ESC"
  guard read_state(data, @PIDU, field_position, 0U, 0U) == Some(2.5) else { abort("wrong") }
  guard read_state(data, @PIDU, field_velocity, 0U, 0U) == None else { abort("missing") }
}
''')

    shutil.copytree(root / "typescript", "ts/typescript")
    shutil.copytree(root / "js", "ts/js")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, required=True, help="new directory under project scratch")
    args = parser.parse_args()
    args.output.mkdir(parents=True)
    os.chdir(args.output)
    generate(SDK / "include/u2rosv2/platform/robot_state")
