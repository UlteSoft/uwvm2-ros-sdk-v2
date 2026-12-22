// WebAssemblyInstrMemtag.td - WebAssembly Memtag codegen support -*- memtaggen -*-
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
///
/// \file
/// WebAssembly Mem Table operand code-gen constructs.
/// Instructions that handle memtags
//===----------------------------------------------------------------------===//

// Compact TableGen selectors only. MC encoding expands 0xffXX to:
//   0xff ULEB32(0x01010000 | XX) ULEB32(memoryidx).
// The packed word is version 1 / linear-memory domain 1 / 16-bit operation.
// Standard 0xfc instructions keep their existing binary encodings.
multiclass MemoryTaggingOps<WebAssemblyRegClass rc, string B, bit is64> {

defm MEMTAG_STATUS_A#B: I<(outs rc:$statuscode), (ins i32imm:$tableidx),
                    (outs), (ins i32imm:$tableidx),
                    [(set rc:$statuscode,
                        (int_wasm_memtag_status (i32 imm:$tableidx)))],
                    "memtag.status\t$statuscode, $tableidx",
                    "memtag.status\t$tableidx",
                    0xff20, is64>;

defm MEMTAG_EXTRACT_A#B: I<(outs rc:$taggedval), (ins i32imm:$tableidx, rc:$ptr),
                    (outs), (ins i32imm:$tableidx),
                    [(set rc:$taggedval,
                        (int_wasm_memtag_extract (i32 imm:$tableidx), rc:$ptr))],
                    "memtag.extract\t$taggedval, $tableidx, $ptr",
                    "memtag.extract\t$tableidx",
                    0xff21, is64>;

defm MEMTAG_INSERT_A#B: I<(outs rc:$taggedptr), (ins i32imm:$tableidx, rc:$ptr, rc:$insertval),
                    (outs), (ins i32imm:$tableidx),
                    [(set rc:$taggedptr,
                        (int_wasm_memtag_insert (i32 imm:$tableidx), rc:$ptr, rc:$insertval))],
                    "memtag.insert\t$taggedptr, $tableidx, $ptr, $insertval",
                    "memtag.insert\t$tableidx",
                    0xff22, is64>;

defm MEMTAG_TAGBITS_A#B: I<(outs rc:$taggedbits), (ins i32imm:$tableidx),
                    (outs), (ins i32imm:$tableidx),
                    [(set rc:$taggedbits,
                        (int_wasm_memtag_tagbits (i32 imm:$tableidx)))],
                    "memtag.tagbits\t$taggedbits, $tableidx",
                    "memtag.tagbits\t$tableidx",
                    0xff23, is64>;

defm MEMTAG_STARTBIT_A#B: I<(outs rc:$startbit), (ins i32imm:$tableidx),
                    (outs), (ins i32imm:$tableidx),
                    [(set rc:$startbit,
                        (int_wasm_memtag_startbit (i32 imm:$tableidx)))],
                    "memtag.startbit\t$startbit, $tableidx",
                    "memtag.startbit\t$tableidx",
                    0xff24, is64>;

defm MEMTAG_COPY_A#B: I<(outs rc:$dstwsrctag), (ins i32imm:$tableidx, rc:$dst, rc:$src),
                    (outs), (ins i32imm:$tableidx),
                    [(set rc:$dstwsrctag,
                        (int_wasm_memtag_copy (i32 imm:$tableidx), rc:$dst, rc:$src))],
                    "memtag.copy\t$dstwsrctag, $tableidx, $dst, $src",
                    "memtag.copy\t$tableidx",
                    0xff25, is64>;

defm MEMTAG_SUB_A#B: I<(outs rc:$diff), (ins i32imm:$tableidx, rc:$minuendptr, rc:$subtrahendptr),
                    (outs), (ins i32imm:$tableidx),
                    [(set rc:$diff,
                        (int_wasm_memtag_sub (i32 imm:$tableidx), rc:$minuendptr, rc:$subtrahendptr))],
                    "memtag.sub\t$diff, $tableidx, $minuendptr, $subtrahendptr",
                    "memtag.sub\t$tableidx",
                    0xff26, is64>;

def : Pat<(int_wasm_memtag_sub_typed (i32 timm:$idx), rc:$lhs, rc:$rhs),
          (!cast<NI>("MEMTAG_SUB_A" # B) $idx, $lhs, $rhs)>,
      Requires<[HasMemtag, HasMultiMemory]>;

let mayLoad = 1 in
defm MEMTAG_LOAD_A#B: I<(outs rc:$taggedptr), (ins i32imm:$tableidx, rc:$src),
                    (outs), (ins i32imm:$tableidx),
                    [(set rc:$taggedptr,
                        (int_wasm_memtag_load (i32 imm:$tableidx), rc:$src))],
                    "memtag.load\t$taggedptr, $tableidx, $src",
                    "memtag.load\t$tableidx",
                    0xff27, is64>;

defm MEMTAG_UNTAG_A#B: I<(outs rc:$untaggedptr), (ins i32imm:$tableidx, rc:$ptr),
                    (outs), (ins i32imm:$tableidx),
                    [(set rc:$untaggedptr,
                        (int_wasm_memtag_untag (i32 imm:$tableidx), rc:$ptr))],
                    "memtag.untag\t$untaggedptr, $tableidx, $ptr",
                    "memtag.untag\t$tableidx",
                    0xff28, is64>;

let mayStore = 1 in
defm MEMTAG_UNTAGSTORE_A#B: I<(outs rc:$untaggedptr), (ins i32imm:$tableidx, rc:$src, rc:$b16),
                    (outs), (ins i32imm:$tableidx),
                    [(set rc:$untaggedptr,
                        (int_wasm_memtag_untagstore (i32 imm:$tableidx), rc:$src, rc:$b16))],
                    "memtag.untagstore\t$tableidx, $src, $b16",
                    "memtag.untagstore\t$tableidx",
                    0xff29, is64>;

let mayStore = 1 in
defm MEMTAG_UNTAGSTOREZ_A#B: I<(outs rc:$untaggedptr), (ins i32imm:$tableidx, rc:$src, rc:$b16),
                    (outs), (ins i32imm:$tableidx),
                    [(set rc:$untaggedptr,
                        (int_wasm_memtag_untagstorez (i32 imm:$tableidx), rc:$src, rc:$b16))],
                    "memtag.untagstorez\t$tableidx, $src, $b16",
                    "memtag.untagstorez\t$tableidx",
                    0xff2a, is64>;

let mayStore = 1 in
defm MEMTAG_STORE_A#B: I<(outs), (ins i32imm:$tableidx, rc:$src, rc:$b16),
                    (outs), (ins i32imm:$tableidx),
                    [(int_wasm_memtag_store (i32 imm:$tableidx), rc:$src, rc:$b16)],
                    "memtag.store\t$tableidx, $src, $b16",
                    "memtag.store\t$tableidx",
                    0xff2b, is64>;

let mayStore = 1 in
defm MEMTAG_STOREZ_A#B: I<(outs), (ins i32imm:$tableidx, rc:$src, rc:$b16),
                    (outs), (ins i32imm:$tableidx),
                    [(int_wasm_memtag_storez (i32 imm:$tableidx), rc:$src, rc:$b16)],
                    "memtag.storez\t$tableidx, $src, $b16",
                    "memtag.storez\t$tableidx",
                    0xff2c, is64>;

def : Pat<(int_wasm_memtag_store_typed (i32 timm:$idx), rc:$addr, rc:$len),
          (!cast<NI>("MEMTAG_STORE_A" # B) $idx, $addr, $len)>,
      Requires<[HasMemtag, HasMultiMemory]>;
def : Pat<(int_wasm_memtag_storez_typed (i32 timm:$idx), rc:$addr, rc:$len),
          (!cast<NI>("MEMTAG_STOREZ_A" # B) $idx, $addr, $len)>,
      Requires<[HasMemtag, HasMultiMemory]>;

let hasSideEffects = 1 in
defm MEMTAG_RANDOM_A#B: I<(outs rc:$dst), (ins i32imm:$tableidx, rc:$src),
                    (outs), (ins i32imm:$tableidx),
                    [(set rc:$dst,
                        (int_wasm_memtag_random (i32 imm:$tableidx), rc:$src))],
                    "memtag.random\t$dst, $tableidx, $src",
                    "memtag.random\t$tableidx",
                    0xff2d, is64>;

let hasSideEffects = 1, mayStore = 1 in
defm MEMTAG_RANDOMSTORE_A#B: I<(outs rc:$dst), (ins i32imm:$tableidx, rc:$src, rc:$b16),
                    (outs), (ins i32imm:$tableidx),
                    [(set rc:$dst,
                        (int_wasm_memtag_randomstore (i32 imm:$tableidx), rc:$src, rc:$b16))],
                    "memtag.randomstore\t$dst, $tableidx, $src, $b16",
                    "memtag.randomstore\t$tableidx",
                    0xff2e, is64>;

let hasSideEffects = 1, mayStore = 1 in
defm MEMTAG_RANDOMSTOREZ_A#B: I<(outs rc:$dst), (ins i32imm:$tableidx, rc:$src, rc:$b16),
                    (outs), (ins i32imm:$tableidx),
                    [(set rc:$dst,
                        (int_wasm_memtag_randomstorez (i32 imm:$tableidx), rc:$src, rc:$b16))],
                    "memtag.randomstorez\t$dst, $src, $tableidx, $b16",
                    "memtag.randomstorez\t$tableidx",
                    0xff2f, is64>;

let hasSideEffects = 1, mayLoad = 1, mayStore = 1 in
defm MEMTAG_CLAIM_A#B: I<(outs rc:$dst), (ins i32imm:$memidx, rc:$src, rc:$length),
                    (outs), (ins i32imm:$memidx),
                    [(set rc:$dst,
                        (int_wasm_memtag_claim (i32 timm:$memidx), rc:$src, rc:$length))],
                    "memtag.claim\t$dst, $src, $memidx, $length",
                    "memtag.claim\t$memidx",
                    0xff40, is64>;

let hasSideEffects = 1, mayLoad = 1, mayStore = 1 in
defm MEMTAG_CLAIMZ_A#B: I<(outs rc:$dst), (ins i32imm:$memidx, rc:$src, rc:$length),
                    (outs), (ins i32imm:$memidx),
                    [(set rc:$dst,
                        (int_wasm_memtag_claimz (i32 timm:$memidx), rc:$src, rc:$length))],
                    "memtag.claimz\t$dst, $src, $memidx, $length",
                    "memtag.claimz\t$memidx",
                    0xff41, is64>;

let hasSideEffects = 1, mayLoad = 1, mayStore = 1 in
defm MEMTAG_RESERVE_A#B: I<(outs rc:$dst), (ins i32imm:$memidx, rc:$src, rc:$length),
                    (outs), (ins i32imm:$memidx),
                    [(set rc:$dst,
                        (int_wasm_memtag_reserve (i32 timm:$memidx), rc:$src, rc:$length))],
                    "memtag.reserve\t$dst, $src, $memidx, $length",
                    "memtag.reserve\t$memidx",
                    0xff42, is64>;

let hasSideEffects = 1, mayLoad = 1, mayStore = 1 in
defm MEMTAG_ACTIVATE_A#B: I<(outs rc:$dst), (ins i32imm:$memidx, rc:$src, rc:$length),
                    (outs), (ins i32imm:$memidx),
                    [(set rc:$dst,
                        (int_wasm_memtag_activate (i32 timm:$memidx), rc:$src, rc:$length))],
                    "memtag.activate\t$dst, $src, $memidx, $length",
                    "memtag.activate\t$memidx",
                    0xff43, is64>;

let hasSideEffects = 1, mayLoad = 1, mayStore = 1 in
defm MEMTAG_RELEASE_A#B: I<(outs rc:$dst), (ins i32imm:$memidx, rc:$src, rc:$length),
                    (outs), (ins i32imm:$memidx),
                    [(set rc:$dst,
                        (int_wasm_memtag_release (i32 timm:$memidx), rc:$src, rc:$length))],
                    "memtag.release\t$dst, $src, $memidx, $length",
                    "memtag.release\t$memidx",
                    0xff44, is64>;



defm MEMTAG_ADD_A#B: I<(outs rc:$dst), (ins i32imm:$tableidx, rc:$src, rc:$addroffset, rc:$tagoffset),
                    (outs), (ins i32imm:$tableidx),
                    [(set rc:$dst,
                        (int_wasm_memtag_add (i32 imm:$tableidx), rc:$src, rc:$addroffset, rc:$tagoffset))],
                    "memtag.add\t$dst, $tableidx, $src, $addroffset, $tagoffset",
                    "memtag.add\t$tableidx",
                    0xff33, is64>;

defm MEMTAG_HINT_A#B: I<(outs rc:$dst), (ins i32imm:$tableidx, rc:$src, rc:$hintaddr, rc:$index),
                    (outs), (ins i32imm:$tableidx),
                    [(set rc:$dst,
                        (int_wasm_memtag_hint (i32 imm:$tableidx), rc:$src, rc:$hintaddr, rc:$index))],
                    "memtag.hint\t$dst, $tableidx, $src, $hintaddr, $index",
                    "memtag.hint\t$tableidx",
                    0xff36, is64>;

let mayStore = 1 in
defm MEMTAG_HINTSTORE_A#B: I<(outs rc:$dst), (ins i32imm:$tableidx, rc:$src, rc:$b16, rc:$hintaddr, rc:$index),
                    (outs), (ins i32imm:$tableidx),
                    [(set rc:$dst,
                        (int_wasm_memtag_hintstore (i32 imm:$tableidx), rc:$src, rc:$b16, rc:$hintaddr, rc:$index))],
                    "memtag.hintstore\t$dst, $tableidx, $src, $b16, $hintaddr, $index",
                    "memtag.hintstore\t$tableidx",
                    0xff37, is64>;

let mayStore = 1 in
defm MEMTAG_HINTSTOREZ_A#B: I<(outs rc:$dst), (ins i32imm:$tableidx, rc:$src, rc:$b16, rc:$hintaddr, rc:$index),
                    (outs), (ins i32imm:$tableidx),
                    [(set rc:$dst,
                        (int_wasm_memtag_hintstorez (i32 imm:$tableidx), rc:$src, rc:$b16, rc:$hintaddr, rc:$index))],
                    "memtag.hintstorez\t$dst, $tableidx, $src, $b16, $hintaddr, $index",
                    "memtag.hintstorez\t$tableidx",
                    0xff38, is64>;

foreach op = ["extract", "untag"] in
  def : Pat<(!cast<Intrinsic>("int_wasm_memtag_" # op # "_typed") (i32 timm:$idx), rc:$p),
            (!cast<NI>("MEMTAG_" # !toupper(op) # "_A" # B) $idx, $p)>,
        Requires<[HasMemtag]>;
def : Pat<(int_wasm_memtag_insert_typed (i32 timm:$idx), rc:$p, rc:$tag),
          (!cast<NI>("MEMTAG_INSERT_A" # B) $idx, $p, $tag)>,
      Requires<[HasMemtag]>;


}

defm "" : MemoryTaggingOps<I32, "32", false>;
defm "" : MemoryTaggingOps<I64, "64", true>;
