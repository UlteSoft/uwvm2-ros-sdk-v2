"""Render the scalar observation bindings from projection.h. No compiler is required."""
import argparse
import json
from pathlib import Path
import re

SDK = Path(__file__).resolve().parents[2]
ROOT = SDK / "include/u2rosv2/platform/robot_state"
HEADER = SDK / "platform/robot_state/projection.h"
NAMES = re.findall(r"\bWROS_([A-Z_]+)\b", HEADER.read_text().split("enum wros_state_field {")[1].split("};")[0])


def fields(template):
    return "\n".join(template.format(name=n, lower=n.lower(), upper=n.title().replace("_", ""),
                                     ada=n.title(), i=i) for i, n in enumerate(NAMES))


def profile_switch():
    records = json.loads(HEADER.with_name("routes.json").read_bytes())
    cases = []
    for row in sorted(records.values(), key=lambda r: r["id"]):
        kind = {"ros2-joint-state": 2, "digit-observation": 3}.get(row["source"], 1)
        cases.append(f"        case 0x{row['id']:08x}: return {kind};")
    return "\n".join(cases)


def script_profiles():
    registry = json.loads(HEADER.with_name("routes.json").read_bytes())
    tags = {"ros2-joint-state": "WRJ1", "digit-observation": "WDO1"}
    expected = sorted((row["id"], tags.get(row["source"], "WRS1")) for row in registry.values())
    formats = {
        "js/observation.mjs": ("const PROFILE_MAGIC = new Map([", "  [{pid}, MAGIC_{tag}],", "]);"),
        "perl/Observation.pm": ("my %profile_magic = (", "    {pid} => '{tag}',", ");"),
        "lua/observation.lua": ("local profile_magic = {", "  [{pid}] = '{tag}',", "}"),
        "php/observation.php": ("    static $profile_magic = [", "        '{pid}' => '{tag}',", "    ];"),
        "ruby/observation.rb": ("  PROFILE_MAGIC = {", "    {pid} => '{tag}',", "  }.freeze"),
    }
    for name, (opening, pattern, closing) in formats.items():
        source = (ROOT / name).read_text()
        rows = [pattern.format(pid=pid, tag=tag) for pid, tag in expected]
        start = source.index("\n", source.index("BEGIN registered profiles"))
        end = source.rindex("\n", start, source.index("END registered profiles"))
        yield name, source[:start] + "\n" + "\n".join([opening, *rows, closing]) + source[end:]


def render():
    yield from script_profiles()
    assert len(set(NAMES)) == len(NAMES) == 29
    yield "ada/wros_state.ads", """with Interfaces.C;
package Wros_State is
   subtype Word is Interfaces.Unsigned_32;
   type Bytes is array (Interfaces.C.size_t range <>) of Interfaces.C.unsigned_char with Convention => C;
""" + fields("   {ada} : constant Word := {i};") + """
   function Read (Data : Bytes; Profile, Field : Word; Index, Octet : Word := 0)
      return Interfaces.C.double;
end Wros_State;
"""
    yield "ada/wros_state.adb", """with System;
package body Wros_State is
   function Project (Data : System.Address; Size, Profile, Field, Index, Octet : Word)
      return Interfaces.C.double with Import, Convention => C, External_Name => "wros_state_read";
   function Read (Data : Bytes; Profile, Field : Word; Index, Octet : Word := 0)
      return Interfaces.C.double is
   begin
      if Data'Length > 15380 then
         raise Constraint_Error;
      end if;
      return Project (Data'Address, Word (Data'Length), Profile, Field, Index, Octet);
   end Read;
end Wros_State;
"""
    yield "fortran/wros_state.f90", """module wros_state
  use iso_c_binding
  implicit none
""" + fields("  integer(c_int32_t), parameter :: field_{lower} = {i}") + """
  interface
    function project(data,n,profile,field,idx,octet) bind(c,name="wros_state_read")
      import c_int8_t,c_int32_t,c_double
      integer(c_int8_t), intent(in) :: data(*)
      integer(c_int32_t), value :: n,profile,field,idx,octet
      real(c_double) :: project
    end function
  end interface
  private :: project
contains
  function read_state(data,profile,field,idx,octet) result(value)
    use ieee_arithmetic
    integer(c_int8_t), intent(in) :: data(:)
    integer(c_int64_t), intent(in) :: profile
    integer(c_int32_t), intent(in) :: field
    integer(c_int32_t), optional, intent(in) :: idx,octet
    integer(c_int32_t) :: i,j,p
    real(c_double) :: value
    value = ieee_value(0.0_c_double,ieee_quiet_nan)
    if (size(data,kind=c_int64_t)>15380 .or. profile<1 .or. profile>4294967295_c_int64_t) return
    i=0
    j=0
    if (present(idx)) i=idx
    if (present(octet)) j=octet
    p=int(profile-merge(4294967296_c_int64_t,0_c_int64_t,profile>2147483647),c_int32_t)
    value=project(data,size(data,kind=c_int32_t),p,field,i,j)
  end function
end module
"""
    yield "d/wros_state.d", """module wros_state;
private extern(C) double wros_state_read(const(ubyte)*, uint, uint, uint, uint, uint) nothrow @nogc;
enum Field : uint {
""" + fields("    {lower} = {i},") + """
}
double readState(scope const(ubyte)[] data, uint profile, Field field, uint index=0, uint octet=0)
    nothrow @nogc {
    if (data.length > 15380) return double.nan;
    return wros_state_read(data.ptr, cast(uint)data.length, profile, field, index, octet);
}
"""
    yield "nim/wros_state.nim", """proc project(data: pointer; size, profile, field, index, octet: uint32): float64
  {.cdecl, importc: "wros_state_read".}

type StateField* = enum
""" + fields("  sf{upper} = {i}") + """
proc readState*(data: openArray[byte]; profile: uint32; field: StateField;
                index = 0'u32; octet = 0'u32): float64 =
  if data.len < 8 or data.len > 15380: return NaN
  project(unsafeAddr data[0], uint32(data.len), profile, uint32(field), index, octet)
"""
    yield "odin/observation.odin", """package robot_state

foreign import state "system:wros_state"
foreign state {
    wros_state_read :: proc "c" (data: [^]u8, size, profile, field, index, octet: u32) -> f64 ---
}
Field :: enum u32 {
""" + fields("    {upper} = {i},") + """
}
read_state :: proc(data: []u8, profile: u32, field: Field, index: u32 = 0, octet: u32 = 0) -> f64 {
    if len(data) > 15380 { return transmute(f64)u64(0x7ff8000000000000) }
    return wros_state_read(raw_data(data), u32(len(data)), profile, u32(field), index, octet)
}
"""
    yield "pascal/wros_state.pas", """unit wros_state;
{$mode objfpc}
interface
const
""" + fields("  Field{upper} = {i};") + """
function ReadState(const Data: array of Byte; Profile, Field: LongWord;
                   Index: LongWord = 0; Octet: LongWord = 0): Double;
implementation
function Project(Data: Pointer; Size, Profile, Field, Index, Octet: LongWord): Double;
  cdecl; external name 'wros_state_read';
function ReadState(const Data: array of Byte; Profile, Field, Index, Octet: LongWord): Double;
begin
  if (Length(Data) < 8) or (Length(Data) > 15380) then
    Exit(Project(nil, 0, Profile, Field, Index, Octet));
  Result := Project(@Data[0], Length(Data), Profile, Field, Index, Octet);
end;
end.
"""
    yield "swift/Observation.swift", """// Compile with the C module in module.modulemap and link projection.c.
import WrosStateC
public enum StateField: UInt32 {
""" + fields("    case {lower} = {i}") + """
}
public func readState(_ data: [UInt8], profile: UInt32, field: StateField,
                      index: UInt32 = 0, octet: UInt32 = 0) -> Double {
    guard data.count <= 15380 else { return .nan }
    return data.withUnsafeBufferPointer { bytes in
        wros_state_read(bytes.baseAddress, UInt32(bytes.count), profile, field.rawValue, index, octet)
    }
}
"""
    yield "swift/module.modulemap", """module WrosStateC {
  header "../../../../../platform/robot_state/projection.h"
  header "../../../../../platform/robot_state/session.h"
  export *
}
"""
    yield "zig/root.zig", """extern fn wros_state_read(data: [*]const u8, size: u32, profile: u32, field: u32, index: u32, octet: u32) f64;
pub const Field = enum(u32) {
""" + fields("    {lower} = {i},").replace("    error =", '    @"error" =') + """
};
pub fn readState(data: []const u8, profile: u32, field: Field, index: u32, octet: u32) ?f64 {
    if (data.len > 15380) return null;
    const value = wros_state_read(data.ptr, @intCast(data.len), profile, @intFromEnum(field), index, octet);
    return if (value == value) value else null;
}
"""
    yield "go/go.mod", """module wros/robot_state

go 1.20
"""
    yield "go/observation.go", """// Package robotstate reads immutable WROS observation bodies with cgo.
package robotstate

// #include "../../../../../platform/robot_state/projection.c"
import "C"
import "math"

type Field uint32

const (
""" + fields("\t{upper} Field = {i}") + """
)

func ReadState(data []byte, profile uint32, field Field, index, octet uint32) (float64, bool) {
	if len(data) < 8 || len(data) > 15380 {
		return 0, false
	}
	value := float64(C.wros_state_read((*C.uint8_t)(&data[0]), C.uint32_t(len(data)),
		C.uint32_t(profile), C.uint32_t(field), C.uint32_t(index), C.uint32_t(octet)))
	return value, !math.IsNaN(value)
}
"""
    yield "csharp/Observation.cs", """using System;
using System.Runtime.InteropServices;
namespace Wros {
    public enum StateField : uint {
""" + fields("        {upper} = {i},") + """
    }
    public static class Observation {
        [DllImport("wros_state", EntryPoint="wros_state_read", CallingConvention=CallingConvention.Cdecl)]
        private static extern double Project([In] byte[] data, uint size, uint profile, uint field, uint index, uint octet);
        public static double ReadState(byte[] data, uint profile, StateField field, uint index = 0, uint octet = 0) =>
            data == null || data.Length > 15380 ? Double.NaN :
            Project(data, (uint)data.Length, profile, (uint)field, index, octet);
    }
}
"""
    yield "fsharp/Observation.fs", """module Wros.Observation
open System
open System.Runtime.InteropServices
type StateField =
""" + fields("    | {upper} = {i}") + """
[<DllImport("wros_state", EntryPoint="wros_state_read", CallingConvention=CallingConvention.Cdecl)>]
extern double private Project(byte[] data, uint32 size, uint32 profile, uint32 field, uint32 index, uint32 octet)
let readState (data: byte[]) profile (field: StateField) index octet =
    if isNull data || data.Length > 15380 then Double.NaN
    else Project(data, uint32 data.Length, profile, uint32 (int field), index, octet)
"""
    yield "visual-basic/Observation.vb", """Imports System
Imports System.Runtime.InteropServices
Namespace Wros
    Public Enum StateField As UInteger
""" + fields("        [{upper}] = {i}") + """
    End Enum
    Public Module Observation
        <DllImport("wros_state", EntryPoint:="wros_state_read", CallingConvention:=CallingConvention.Cdecl)>
        Private Function Project(data As Byte(), size As UInteger, profile As UInteger, field As UInteger,
                                 index As UInteger, octet As UInteger) As Double
        End Function
        Public Function ReadState(data As Byte(), profile As UInteger, field As StateField,
                                  Optional index As UInteger = 0, Optional octet As UInteger = 0) As Double
            If data Is Nothing OrElse data.Length > 15380 Then Return Double.NaN
            Return Project(data, CUInt(data.Length), profile, CUInt(field), index, octet)
        End Function
    End Module
End Namespace
"""
    yield "r/observation.R", '''# Load wrosstate.so built from bridge.c and projection.c with dyn.load.
read_state <- local({
  fields <- c(''' + ", ".join('"' + name.lower() + '"' for name in NAMES) + ''')
  function(body, profile, field, index = 0, octet = 0) {
    if (!is.character(field) || length(field) != 1L) stop("invalid field")
    key <- match(field, fields)
    if (is.na(key)) stop("unknown field")
    .Call("read_state", body, profile, key - 1L, index, octet, PACKAGE = "wrosstate")
  }
})
'''
    yield "tcl/observation.tcl", '''# Load wrosstate.so built from bridge.c and projection.c.
namespace eval ::robot_state {
    variable fields {''' + " ".join(s.lower() for s in NAMES) + '''}
    proc read_state {body profile field {index 0} {octet 0}} {
        variable fields
        set key [lsearch -exact $fields $field]
        if {$key < 0} {error "unknown observation field"}
        ::wros_state_project $body $profile $key $index $octet
    }
}
'''
    yield "cl/observation.lisp", ''';;; SBCL. Load the compiled projection library with sb-alien:load-shared-object.
(defpackage :wros-state (:use :cl) (:export :read-state))
(in-package :wros-state)
(sb-alien:define-alien-routine ("wros_state_read" %read-state) sb-alien:double
  (ptr sb-alien:system-area-pointer) (size sb-alien:unsigned-int)
  (profile sb-alien:unsigned-int) (field sb-alien:unsigned-int)
  (index sb-alien:unsigned-int) (octet sb-alien:unsigned-int))

(defun read-state (data profile field &optional (index 0) (octet 0))
  (check-type data (simple-array (unsigned-byte 8) (*)))
  (check-type profile (unsigned-byte 32))
  (check-type index (unsigned-byte 32))
  (check-type octet (unsigned-byte 32))
  (let ((id (position field #(''' + " ".join(":" + s.lower().replace("_", "-") for s in NAMES) + '''))))
    (when (and id (<= 8 (length data) 15380))
      (sb-sys:with-pinned-objects (data)
        (let ((value (%read-state (sb-sys:vector-sap data) (length data) profile id index octet)))
          (unless (sb-ext:float-nan-p value) value))))))
'''
    yield "moonbit/observation.mbt", fields("pub let field_{lower} : UInt = {i}U") + '''

#borrow(data)
extern "C" fn project(data : Bytes, size : UInt, profile : UInt, field : UInt, index : UInt, octet : UInt) -> Double = "wros_state_read"

pub fn read_state(data : Bytes, profile : UInt, field : UInt, index : UInt, octet : UInt) -> Double? {
  if data.length() > 15380 { return None }
  let value = project(data, data.length().reinterpret_as_uint(), profile, field, index, octet)
  if value.is_nan() { None } else { Some(value) }
}
'''
    yield "kotlin/Observation.kt", '''package wros.robot_state

fun readState(data: ByteArray, profile: Long, field: Observation.Field,
              index: Int = 0, octet: Int = 0): Double? {
    val value = Observation.readState(data, profile, field, index, octet)
    return if (value.isNaN()) null else value
}
'''
    yield "java/Observation.java", '''package wros.robot_state;

import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.charset.CharacterCodingException;
import java.nio.charset.StandardCharsets;

/** Stateless decoder. Keep the frame immutable for the duration of a read. */
public final class Observation {
    private Observation() {}
    public enum Field {
''' + fields("        {name},") + '''
    }

    public static double readState(byte[] data, long profile, Field field) {
        return readState(data, profile, field, 0, 0);
    }

    public static double readState(byte[] data, long profile, Field field, int index, int octet) {
        if (data == null || field == null || data.length < 8 || data.length > 15380 ||
            profile <= 0 || profile > 0xffffffffL || index < 0 || octet < 0 ||
            (octet != 0 && field != Field.NAME_BYTE && field != Field.FRAME_BYTE))
            return Double.NaN;
        ByteBuffer b = ByteBuffer.wrap(data).order(ByteOrder.LITTLE_ENDIAN);
        if (Integer.toUnsignedLong(b.getInt(4)) != profile) return Double.NaN;
        int kind = kind((int)profile);
        if (kind == 3 && b.getInt(0) == 0x314f4457) return digit(b, field, index);
        if (kind == 1 && b.getInt(0) == 0x31535257) return joints(b, field, index, octet);
        if (kind == 2 && b.getInt(0) == 0x314a5257) return ros(b, field, index, octet);
        return Double.NaN;
    }

    private static int kind(int id) {
        switch (id) {
''' + profile_switch() + '''
        default: return 0;
        }
    }

    private static double digit(ByteBuffer b, Field f, int index) {
        if (b.limit() != 872 || b.getChar(8) > 1 || b.getChar(10) > 100 ||
            b.getInt(12) != 0 || b.get(23) < 0) return Double.NaN;
        for (int i=16; i<872; i+=8) if (!Double.isFinite(b.getDouble(i))) return Double.NaN;
        if (index == 0) {
            if (f == Field.KIND) return 3;
            if (f == Field.TIME) return b.getDouble(16);
            if (f == Field.BATTERY_CHARGE) return b.getChar(10);
            if (f == Field.ERROR) return b.getChar(8);
        }
        int[] widths = {3,4,3,3,4,3,3,3,20,20,20,10,10};
        int group = f.ordinal() - Field.BASE_TRANSLATION.ordinal();
        if (group < 0 || index >= widths[group]) return Double.NaN;
        int offset = index;
        for (int i=0; i<group; i++) offset += widths[i];
        return b.getDouble(24 + 8*offset);
    }

    private static boolean text(ByteBuffer b, int at, int size) {
        if (at + size > b.limit()) return false;
        for (int j=0; j<size; j++) if (b.get(at+j) == 0) return false;
        try {
            StandardCharsets.UTF_8.newDecoder().decode(ByteBuffer.wrap(b.array(), at, size));
            return true;
        } catch (CharacterCodingException e) {
            return false;
        }
    }

    private static double ros(ByteBuffer b, Field f, int index, int octet) {
        if (b.limit() < 24 || b.getInt(12) < 0 || b.getInt(12) >= 1000000000 ||
            b.getChar(22) != 0) return Double.NaN;
        int count=b.getChar(16), flags=b.getChar(18), frame=b.getChar(20);
        if (count > 128 || flags > 7 || (count == 0 && flags != 0) ||
            frame > 255 || !text(b, 24, frame)) return Double.NaN;
        double answer=Double.NaN;
        if (index == 0) {
            if (f == Field.KIND) answer=2;
            if (f == Field.COUNT) answer=count;
            if (f == Field.SEC) answer=b.getInt(8);
            if (f == Field.NANOSEC) answer=b.getInt(12);
            if (f == Field.FRAME_LENGTH) answer=frame;
            if (f == Field.FRAME_BYTE && octet < frame) answer=b.get(24+octet)&255;
        }
        int at=24+frame;
        for (int i=0; i<count; i++) {
            if (at >= b.limit()) return Double.NaN;
            int n=b.get(at++)&255;
            if (n == 0 || n > 95 || !text(b, at, n)) return Double.NaN;
            if (i == index && f == Field.NAME_LENGTH) answer=n;
            if (i == index && f == Field.NAME_BYTE && octet < n) answer=b.get(at+octet)&255;
            at+=n;
        }
        if (b.limit()-at != 8*count*Integer.bitCount(flags)) return Double.NaN;
        for (int channel=0; channel<3; channel++) {
            if ((flags & (1 << channel)) == 0) continue;
            for (int i=0; i<count; i++, at+=8) {
                double value=b.getDouble(at);
                if (!Double.isFinite(value)) return Double.NaN;
                if (i == index && f.ordinal() == Field.POSITION.ordinal()+channel) answer=value;
            }
        }
        return answer;
    }

    private static double joints(ByteBuffer b, Field f, int index, int octet) {
        if (b.limit() < 20) return Double.NaN;
        int count=b.getChar(16), flags=b.getChar(18);
        if (count == 0 || count > 128 || flags > 3) return Double.NaN;
        double answer=Double.NaN;
        if (index == 0) {
            if (f == Field.KIND) answer=1;
            if (f == Field.COUNT) answer=count;
            if (f == Field.STAMP_LOW) answer=Integer.toUnsignedLong(b.getInt(8));
            if (f == Field.STAMP_HIGH) answer=Integer.toUnsignedLong(b.getInt(12));
        }
        String last="";
        int at=20;
        for (int i=0; i<count; i++) {
            if (at >= b.limit()) return Double.NaN;
            int n=b.get(at++)&255;
            if (n == 0 || n > 95 || at+n > b.limit()) return Double.NaN;
            String name=new String(b.array(), at, n, StandardCharsets.US_ASCII);
            if (!name.matches("[a-zA-Z0-9_./-]+") || name.compareTo(last) <= 0) return Double.NaN;
            last=name;
            if (i == index && f == Field.NAME_LENGTH) answer=n;
            if (i == index && f == Field.NAME_BYTE && octet < n) answer=b.get(at+octet)&255;
            at+=n;
            for (int channel=0; channel<3; channel++) {
                if (((1 | flags << 1) & (1 << channel)) == 0) continue;
                if (at+8 > b.limit()) return Double.NaN;
                double value=b.getDouble(at);
                if (!Double.isFinite(value)) return Double.NaN;
                if (i == index && f.ordinal() == Field.POSITION.ordinal()+channel) answer=value;
                at+=8;
            }
        }
        return at == b.limit() ? answer : Double.NaN;
    }
}
'''
    yield "as/observation.ts", '''// Generated with the same field numbers and profile registry as projection.c.
export enum Field {
''' + fields("  {upper} = {i},") + '''
}

function kind(profile: u32): i32 {
  switch (profile) {
''' + profile_switch().replace('        case', '    case') + '''
    default: return 0;
  }
}

function text(b: Uint8Array, at: i32, n: i32): bool {
  let end = at+n;
  if (end>b.length) return false;
  while (at<end) {
    let c = b[at++];
    if (c == 0) return false;
    if (c < 128) continue;
    let rest = c<224 ? 1 : c<240 ? 2 : 3;
    if (c<194 || c>244 || rest > end-at ||
        (c==224 && b[at]<160) || (c==237 && b[at]>=160) ||
        (c==240 && b[at]<144) || (c==244 && b[at]>=144)) return false;
    for (let j=0; j<rest; j++) if ((b[at++]&192)!=128) return false;
  }
  return true;
}

const widths: StaticArray<i32> = [3,4,3,3,4,3,3,3,20,20,20,10,10];

// A missing field or invalid frame yields NaN. Indices are zero based.
export function readState(b: Uint8Array, profile: u32, f: Field, index: i32=0, octet: i32=0): f64 {
  if (b.length<8 || b.length>15380 || index<0 || octet<0 ||
      (octet!=0 && f!=Field.NameByte && f!=Field.FrameByte)) return NaN;
  let p=b.dataStart;
  if (load<u32>(p+4)!=profile) return NaN;
  let k=kind(profile), magic=load<u32>(p);
  let result: f64=NaN;
  if (k==3) {
    if (magic!=0x314f4457 || b.length!=872 || load<u16>(p+8)>1 ||
        load<u16>(p+10)>100 || load<u32>(p+12)!=0 || b[23]>=128) return NaN;
    for (let j=16;j<872;j+=8) if (!isFinite(load<f64>(p+<usize>j))) return NaN;
    if (index==0) {
      if (f==Field.Kind) return 3;
      if (f==Field.Time) return load<f64>(p+16);
      if (f==Field.BatteryCharge) return b[10];
      if (f==Field.Error) return b[8];
    }
    let group=<i32>f-<i32>Field.BaseTranslation;
    if (group<0 || group>=widths.length || index>=widths[group]) return NaN;
    for (let j=0; j<group; j++) index+=widths[j];
    return load<f64>(p+24+<usize>index*8);
  }
  if (b.length<20) return NaN;
  let count=<i32>load<u16>(p+16), flags=<i32>load<u16>(p+18);
  if (count>128) return NaN;
  if (index==0) {
    if (f==Field.Kind) result=k;
    if (f==Field.Count) result=count;
  }
  let at=20;
  if (k==2) {
    if (magic!=0x314a5257 || b.length<24 || flags>7 || (count==0 && flags!=0) ||
        load<u32>(p+12)>=1000000000 || load<u16>(p+22)!=0) return NaN;
    let size=<i32>load<u16>(p+20);
    if (size>255 || !text(b,24,size)) return NaN;
    if (index==0) {
      if (f==Field.Sec) result=load<i32>(p+8);
      if (f==Field.Nanosec) result=load<u32>(p+12);
      if (f==Field.FrameLength) result=size;
      if (f==Field.FrameByte && octet<size) result=b[24+octet];
    }
    at=24+size;
  } else if (k==1) {
    if (magic!=0x31535257 || count==0 || flags>3) return NaN;
    if (index==0) {
      if (f==Field.StampLow) result=load<u32>(p+8);
      if (f==Field.StampHigh) result=load<u32>(p+12);
    }
    flags=1 | (flags<<1);
  } else return NaN;
  let last=0, lastSize=0;
  for (let i=0; i<count; i++) {
    if (at>=b.length) return NaN;
    let n=<i32>b[at++];
    if (n==0 || n>95 || n>b.length-at) return NaN;
    if (k==2) {
      if (!text(b,at,n)) return NaN;
    } else {
      for (let j=0;j<n;j++) {
        let c=b[at+j];
        if (!((c>=65 && c<=90)||(c>=97 && c<=122)||(c>=48 && c<=57)||
              c==95||c==45||c==46||c==47)) return NaN;
      }
      let j=0;
      while (j<n && j<lastSize && b[at+j]==b[last+j]) j++;
      if (j==n || (j<lastSize && b[at+j]<b[last+j])) return NaN;
      last=at;
      lastSize=n;
    }
    if (i==index && f==Field.NameLength) result=n;
    if (i==index && f==Field.NameByte && octet<n) result=b[at+octet];
    at+=n;
    if (k==1) {
      for (let c=0; c<3; c++) {
        if ((flags & (1<<c))==0) continue;
        if (at+8>b.length) return NaN;
        let v=load<f64>(p+<usize>at);
        if (!isFinite(v)) return NaN;
        if (index==i && <i32>f==<i32>Field.Position+c) result=v;
        at+=8;
      }
    }
  }
  if (k==2) {
    for (let c=0;c<3;c++) {
      if ((flags & (1<<c))==0) continue;
      for (let i=0;i<count;i++) {
        if (at+8>b.length) return NaN;
        let v=load<f64>(p+<usize>at);
        if (!isFinite(v)) return NaN;
        if (index==i && <i32>f==<i32>Field.Position+c) result=v;
        at+=8;
      }
    }
  }
  return at==b.length ? result : NaN;
}
'''


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    for name, text in render():
        path = ROOT / name
        if args.check:
            if path.read_text() != text:
                raise SystemExit(f"stale binding {name}")
        else:
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(text)
