//===- Writer.cpp ---------------------------------------------------------===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//

#include "Writer.h"
#include "Config.h"
#include "InputChunks.h"
#include "InputElement.h"
#include "MapFile.h"
#include "OutputSections.h"
#include "OutputSegment.h"
#include "Relocations.h"
#include "SymbolTable.h"
#include "SyntheticSections.h"
#include "WriterUtils.h"
#include "lld/Common/Arrays.h"
#include "lld/Common/CommonLinkerContext.h"
#include "lld/Common/Strings.h"
#include "llvm/ADT/ArrayRef.h"
#include "llvm/ADT/MapVector.h"
#include "llvm/ADT/SmallSet.h"
#include "llvm/ADT/SmallVector.h"
#include "llvm/ADT/StringMap.h"
#include "llvm/BinaryFormat/Wasm.h"
#include "llvm/Support/CommandLine.h"
#include "llvm/Support/FileOutputBuffer.h"
#include "llvm/Support/FormatVariadic.h"
#include "llvm/Support/Parallel.h"
#include "llvm/Support/RandomNumberGenerator.h"
#include "llvm/Support/SHA1.h"
#include "llvm/Support/xxhash.h"

#include <cstdarg>
#include <optional>

#define DEBUG_TYPE "lld"

using namespace llvm;
using namespace llvm::wasm;

namespace lld::wasm {
// The SDK provides this non-allocating function before the shared-memory
// start function runs. A distinct symbol prevents user memset interposition.
static cl::opt<bool> scalarBss(
    "wasm-scalar-bss", cl::Hidden, cl::init(false),
    cl::desc("Use the checked SDK scalar zeroing routine for passive BSS"));

static constexpr int stackAlignment = 16;
static constexpr int heapAlignment = 16;

namespace {

// The writer writes a SymbolTable result to a file.
class Writer {
public:
  void run();

private:
  void openFile();

  bool needsPassiveInitialization(const OutputSegment *segment);
  bool hasPassiveInitializedSegments();

  void createSyntheticInitFunctions();
  void createInitMemoryFunction();
  void createMemtagRelocationsFunction();
  bool writeMemtagRelocations(raw_ostream &os, bool currentTLS,
                             SmallVectorImpl<size_t> *chunkEnds = nullptr);
  void createStartFunction();
  void createApplyDataRelocationsFunction();
  void createApplyGlobalRelocationsFunction();
  void createApplyTLSRelocationsFunction();
  void createApplyGlobalTLSRelocationsFunction();
  void createCallCtorsFunction();
  void createInitTLSFunction();
  bool layoutManagedTLS();
  void writeTLSReservations(raw_ostream &os);
  void writeTLSActivation(raw_ostream &os, bool retire);
  void createTLSContextFunctions();
  void createCommandExportWrappers();
  void createCommandExportWrapper(uint32_t functionIndex, DefinedFunction *f);

  void assignIndexes();
  void populateSymtab();
  void populateProducers();
  void populateTargetFeatures();
  // populateTargetFeatures happens early on so some checks are delayed
  // until imports and exports are finalized.  There are run unstead
  // in checkImportExportTargetFeatures
  void checkImportExportTargetFeatures();
  void calculateInitFunctions();
  void calculateImports();
  void calculateExports();
  void calculateCustomSections();
  void calculateTypes();
  void createOutputSegments();
  OutputSegment *createOutputSegment(StringRef name);
  void combineActiveOutputSegments();
  void layoutMemory();
  void createHeader();

  void addSection(OutputSection *sec);

  void addSections();

  void createCustomSections();
  void createSyntheticSections();
  void createSyntheticSectionsPostLayout();
  void finalizeSections();

  // Custom sections
  void createRelocSections();

  void writeHeader();
  void writeSections();
  void writeBuildId();

  uint64_t fileSize = 0;

  std::vector<WasmInitEntry> initFunctions;
  llvm::MapVector<StringRef, std::vector<InputChunk *>> customSectionMapping;

  // Stable storage for command export wrapper function name strings.
  std::list<std::string> commandExportWrapperNames;

  // Elements that are used to construct the final output
  std::string header;
  std::vector<OutputSection *> outputSections;

  std::unique_ptr<FileOutputBuffer> buffer;

  DefinedFunction *memtagRelocs = nullptr;
  SmallVector<DefinedFunction *, 0> memtagRelocChunks;
  std::vector<std::pair<uint64_t, uint64_t>> managedTLS;
  uint64_t tlsTokensOffset = 0;
  uint64_t tlsAllocationSize = 0;
  std::vector<OutputSegment *> segments;
  llvm::SmallDenseMap<StringRef, OutputSegment *> segmentMap;
};

void writeSetTLSBase(const Ctx &ctx, raw_ostream &os) {
  if (ctx.arg.libcallThreadContext) {
    writeU8(os, WASM_OPCODE_CALL, "call");
    writeUleb128(os, ctx.sym.setTLSBase->getFunctionIndex(), "function index");
  } else {
    writeU8(os, WASM_OPCODE_GLOBAL_SET, "GLOBAL_SET");
    writeUleb128(os, ctx.sym.tlsBase->getGlobalIndex(), "__tls_base");
  }
}

// The pointer argument is the untinted TLS base. Each token slot lies after
// the template, outside all managed spans, and belongs to this TLS instance.
void writeTLSAddress(raw_ostream &os, uint64_t offset) {
  bool is64 = ctx.arg.is64.value_or(false);
  writeU8(os, WASM_OPCODE_LOCAL_GET, "local.get");
  writeUleb128(os, 0, "TLS base argument");
  writePtrConst(os, offset, is64, "TLS offset");
  writeU8(os, is64 ? WASM_OPCODE_I64_ADD : WASM_OPCODE_I32_ADD, "add");
}

void writeMemtagOp(raw_ostream &os, uint8_t operation) {
  writeU8(os, 0xff, "WasmMTE prefix");
  writeUleb128(os, 0x01010000 | operation, "packed memory tag opcode");
  writeUleb128(os, 0, "linear memory index");
}
} // anonymous namespace

void Writer::calculateCustomSections() {
  log("calculateCustomSections");
  bool stripDebug = ctx.arg.stripDebug || ctx.arg.stripAll;
  for (ObjFile *file : ctx.objectFiles) {
    for (InputChunk *section : file->customSections) {
      // Exclude COMDAT sections that are not selected for inclusion
      if (section->discarded)
        continue;
      // Ignore empty custom sections.  In particular objcopy/strip will
      // sometimes replace stripped sections with empty custom sections to
      // avoid section re-numbering.
      if (section->getSize() == 0)
        continue;
      StringRef name = section->name;
      // These custom sections are known the linker and synthesized rather than
      // blindly copied.
      if (name == "linking" || name == "name" || name == "producers" ||
          name == "target_features" || name == MemoryContractSection ||
          name.starts_with("reloc."))
        continue;
      // These custom sections are generated by `clang -fembed-bitcode`.
      // These are used by the rust toolchain to ship LTO data along with
      // compiled object code, but they don't want this included in the linker
      // output.
      if (name == ".llvmbc" || name == ".llvmcmd")
        continue;
      // Strip debug section in that option was specified.
      if (stripDebug && name.starts_with(".debug_"))
        continue;
      // Otherwise include custom sections by default and concatenate their
      // contents.
      customSectionMapping[name].push_back(section);
    }
  }
}

void Writer::createCustomSections() {
  log("createCustomSections");
  for (auto &pair : customSectionMapping) {
    StringRef name = pair.first;
    LLVM_DEBUG(dbgs() << "createCustomSection: " << name << "\n");

    OutputSection *sec = make<CustomSection>(std::string(name), pair.second);
    if (ctx.arg.relocatable || ctx.arg.emitRelocs) {
      auto *sym = make<OutputSectionSymbol>(sec);
      out.linkingSec->addToSymtab(sym);
      sec->sectionSym = sym;
    }
    addSection(sec);
  }
}

// Create relocations sections in the final output.
// These are only created when relocatable output is requested.
void Writer::createRelocSections() {
  log("createRelocSections");
  // Don't use iterator here since we are adding to OutputSection
  size_t origSize = outputSections.size();
  for (size_t i = 0; i < origSize; i++) {
    LLVM_DEBUG(dbgs() << "check section " << i << "\n");
    OutputSection *sec = outputSections[i];

    // Count the number of needed sections.
    uint32_t count = sec->getNumRelocations();
    if (!count)
      continue;

    StringRef name;
    if (sec->type == WASM_SEC_DATA)
      name = "reloc.DATA";
    else if (sec->type == WASM_SEC_CODE)
      name = "reloc.CODE";
    else if (sec->type == WASM_SEC_CUSTOM)
      name = saver().save("reloc." + sec->name);
    else
      llvm_unreachable(
          "relocations only supported for code, data, or custom sections");

    addSection(make<RelocSection>(name, sec));
  }
}

void Writer::populateProducers() {
  for (ObjFile *file : ctx.objectFiles) {
    const WasmProducerInfo &info = file->getWasmObj()->getProducerInfo();
    out.producersSec->addInfo(info);
  }
}

void Writer::writeHeader() {
  memcpy(buffer->getBufferStart(), header.data(), header.size());
}

void Writer::writeSections() {
  uint8_t *buf = buffer->getBufferStart();
  parallelForEach(outputSections, [buf](OutputSection *s) {
    assert(s->isNeeded());
    s->writeTo(buf);
  });
}

// Computes a hash value of Data using a given hash function.
// In order to utilize multiple cores, we first split data into 1MB
// chunks, compute a hash for each chunk, and then compute a hash value
// of the hash values.

static void
computeHash(llvm::MutableArrayRef<uint8_t> hashBuf,
            llvm::ArrayRef<uint8_t> data,
            std::function<void(uint8_t *dest, ArrayRef<uint8_t> arr)> hashFn) {
  std::vector<ArrayRef<uint8_t>> chunks = split(data, 1024 * 1024);
  std::vector<uint8_t> hashes(chunks.size() * hashBuf.size());

  // Compute hash values.
  parallelFor(0, chunks.size(), [&](size_t i) {
    hashFn(hashes.data() + i * hashBuf.size(), chunks[i]);
  });

  // Write to the final output buffer.
  hashFn(hashBuf.data(), hashes);
}

static void makeUUID(unsigned version, llvm::ArrayRef<uint8_t> fileHash,
                     llvm::MutableArrayRef<uint8_t> output) {
  assert((version == 4 || version == 5) && "Unknown UUID version");
  assert(output.size() == 16 && "Wrong size for UUID output");
  if (version == 5) {
    // Build a valid v5 UUID from a hardcoded (randomly-generated) namespace
    // UUID, and the computed hash of the output.
    std::array<uint8_t, 16> namespaceUUID{0xA1, 0xFA, 0x48, 0x2D, 0x0E, 0x22,
                                          0x03, 0x8D, 0x33, 0x8B, 0x52, 0x1C,
                                          0xD6, 0xD2, 0x12, 0xB2};
    SHA1 sha;
    sha.update(namespaceUUID);
    sha.update(fileHash);
    auto s = sha.final();
    std::copy(s.data(), &s.data()[output.size()], output.data());
  } else if (version == 4) {
    if (auto ec = llvm::getRandomBytes(output.data(), output.size()))
      error("entropy source failure: " + ec.message());
  }
  // Set the UUID version and variant fields.
  // The version is the upper nibble of byte 6 (0b0101xxxx or 0b0100xxxx)
  output[6] = (static_cast<uint8_t>(version) << 4) | (output[6] & 0xF);

  // The variant is DCE 1.1/ISO 11578 (0b10xxxxxx)
  output[8] &= 0xBF;
  output[8] |= 0x80;
}

void Writer::writeBuildId() {
  if (!out.buildIdSec->isNeeded())
    return;
  if (ctx.arg.buildId == BuildIdKind::Hexstring) {
    out.buildIdSec->writeBuildId(ctx.arg.buildIdVector);
    return;
  }

  // Compute a hash of all sections of the output file.
  size_t hashSize = out.buildIdSec->hashSize;
  std::vector<uint8_t> buildId(hashSize);
  llvm::ArrayRef<uint8_t> buf{buffer->getBufferStart(), size_t(fileSize)};

  switch (ctx.arg.buildId) {
  case BuildIdKind::Fast: {
    std::vector<uint8_t> fileHash(8);
    computeHash(fileHash, buf, [](uint8_t *dest, ArrayRef<uint8_t> arr) {
      support::endian::write64le(dest, xxh3_64bits(arr));
    });
    makeUUID(5, fileHash, buildId);
    break;
  }
  case BuildIdKind::Sha1:
    computeHash(buildId, buf, [&](uint8_t *dest, ArrayRef<uint8_t> arr) {
      memcpy(dest, SHA1::hash(arr).data(), hashSize);
    });
    break;
  case BuildIdKind::Uuid:
    makeUUID(4, {}, buildId);
    break;
  default:
    llvm_unreachable("unknown BuildIdKind");
  }
  out.buildIdSec->writeBuildId(buildId);
}

static void setGlobalPtr(DefinedGlobal *g, uint64_t memoryPtr) {
  LLVM_DEBUG(dbgs() << "setGlobalPtr " << g->getName() << " -> " << memoryPtr
                    << "\n");
  g->global->setPointerValue(memoryPtr);
}

static void checkPageAligned(StringRef name, uint64_t value) {
  if (value != alignTo(value, ctx.arg.pageSize))
    error(name + " must be aligned to the page size (" +
          Twine(ctx.arg.pageSize) + " bytes)");
}

// Fix the memory layout of the output binary.  This assigns memory offsets
// to each of the input data sections as well as the explicit stack region.
// The default memory layout is as follows, from low to high.
//
//  - initialized data (starting at ctx.arg.globalBase)
//  - BSS data (not currently implemented in llvm)
//  - explicit stack (ctx.arg.ZStackSize)
//  - heap start / unallocated
//
// The --stack-first option means that stack is placed before any static data.
// This can be useful since it means that stack overflow traps immediately
// rather than overwriting global data, but also increases code size since all
// static data loads and stores requires larger offsets.
void Writer::layoutMemory() {
  uint64_t memoryPtr = 0;

  auto placeStack = [&]() {
    if (ctx.arg.relocatable || ctx.isPic)
      return;
    memoryPtr = alignTo(memoryPtr, stackAlignment);
    if (ctx.sym.stackLow)
      ctx.sym.stackLow->setVA(memoryPtr);
    if (ctx.arg.zStackSize != alignTo(ctx.arg.zStackSize, stackAlignment))
      error("stack size must be " + Twine(stackAlignment) + "-byte aligned");
    log("mem: stack size  = " + Twine(ctx.arg.zStackSize));
    log("mem: stack base  = " + Twine(memoryPtr));
    memoryPtr += ctx.arg.zStackSize;
    setGlobalPtr(cast<DefinedGlobal>(ctx.sym.stackPointer), memoryPtr);
    if (ctx.sym.stackHigh)
      ctx.sym.stackHigh->setVA(memoryPtr);
    log("mem: stack top   = " + Twine(memoryPtr));
  };

  ctx.arg.memtagNullGuardEnd = 0;
  const bool reserveMemtagNullGuard =
      ctx.arg.memtagMemory && !ctx.arg.relocatable && !ctx.isPic;
  if (ctx.arg.stackFirst) {
    if (reserveMemtagNullGuard &&
        (!ctx.arg.globalBase ||
         ctx.arg.globalBase >= 1024 + ctx.arg.zStackSize) &&
        (!ctx.arg.maxMemory ||
         1024 + ctx.arg.zStackSize <= ctx.arg.maxMemory)) {
      memoryPtr = 1024;
      ctx.arg.memtagNullGuardEnd = 1024;
    }
    placeStack();
    if (ctx.arg.globalBase) {
      if (ctx.arg.globalBase < memoryPtr) {
        error("--global-base cannot be less than stack size when --stack-first "
              "is used");
        return;
      }
      memoryPtr = ctx.arg.globalBase;
    }
  } else {
    memoryPtr = ctx.arg.globalBase;
    if (reserveMemtagNullGuard && memoryPtr >= 16)
      ctx.arg.memtagNullGuardEnd = std::min<uint64_t>(memoryPtr, 1024);
  }

  log("mem: global base = " + Twine(memoryPtr));
  if (ctx.sym.globalBase)
    ctx.sym.globalBase->setVA(memoryPtr);

  uint64_t dataStart = memoryPtr;

  // Arbitrarily set __dso_handle handle to point to the start of the data
  // segments.
  if (ctx.sym.dsoHandle)
    ctx.sym.dsoHandle->setVA(dataStart);

  out.dylinkSec->memAlign = 0;
  uint64_t fixedTLSBase = memoryPtr;
  for (OutputSegment *seg : segments) {
    out.dylinkSec->memAlign = std::max(out.dylinkSec->memAlign, seg->alignment);
    memoryPtr = alignTo(memoryPtr, 1ULL << seg->alignment);
    seg->startVA = memoryPtr;
    log(formatv("mem: {0,-15} offset={1,-8} size={2,-8} align={3}", seg->name,
                memoryPtr, seg->size, seg->alignment));

    if (!ctx.arg.relocatable && seg->isTLS()) {
      if (ctx.sym.tlsSize) {
        setGlobalPtr(ctx.sym.tlsSize,
                     managedTLS.empty() ? seg->size : tlsAllocationSize);
      }
      if (ctx.sym.tlsAlign) {
        setGlobalPtr(ctx.sym.tlsAlign, int64_t{1} << seg->alignment);
      }
      fixedTLSBase = memoryPtr;
    }

    if (ctx.sym.rodataStart && seg->name.starts_with(".rodata") &&
        !ctx.sym.rodataStart->getVA())
      ctx.sym.rodataStart->setVA(memoryPtr);

    memoryPtr += seg->isTLS() && !managedTLS.empty() ? tlsAllocationSize
                                                     : seg->size;

    // Might get set more than once if segment merging is not enabled.
    if (ctx.sym.rodataEnd && seg->name.starts_with(".rodata"))
      ctx.sym.rodataEnd->setVA(memoryPtr);
  }

  // In single-threaded builds we set __tls_base statically.
  // Even in the absense of any actual TLS data, this symbol can still be
  // referenced (for example by __builtin_thread_pointer, which should not
  // return NULL).
  if (!ctx.arg.isMultithreaded() && ctx.sym.tlsBase) {
    setGlobalPtr(ctx.sym.tlsBase, fixedTLSBase);
  }

  // Make space for the memory initialization flag
  if (ctx.arg.sharedMemory && hasPassiveInitializedSegments()) {
    memoryPtr = alignTo(memoryPtr, 4);
    ctx.sym.initMemoryFlag = symtab->addSyntheticDataSymbol(
        "__wasm_init_memory_flag", WASM_SYMBOL_VISIBILITY_HIDDEN);
    ctx.sym.initMemoryFlag->markLive();
    ctx.sym.initMemoryFlag->setVA(memoryPtr);
    log(formatv("mem: {0,-15} offset={1,-8} size={2,-8} align={3}",
                "__wasm_init_memory_flag", memoryPtr, 4, 4));
    memoryPtr += 4;
  }

  if (ctx.sym.dataEnd)
    ctx.sym.dataEnd->setVA(memoryPtr);

  uint64_t staticDataSize = memoryPtr - dataStart;
  log("mem: static data = " + Twine(staticDataSize));
  if (ctx.isPic)
    out.dylinkSec->memSize = staticDataSize;

  if (!ctx.arg.stackFirst)
    placeStack();

  if (ctx.arg.heapBase) {
    if (*ctx.arg.heapBase % heapAlignment || *ctx.arg.heapBase < memoryPtr) {
      error("--heap-base must be 16-byte aligned and follow static data and stack");
      return;
    }
    memoryPtr = *ctx.arg.heapBase;
  }

  if (ctx.sym.heapBase) {
    // Set `__heap_base` to follow the end of the stack or global data. The
    // fact that this comes last means that a malloc/brk implementation can
    // grow the heap at runtime.
    // We'll align the heap base here because memory allocators might expect
    // __heap_base to be aligned already.
    memoryPtr = alignTo(memoryPtr, heapAlignment);
    log("mem: heap base   = " + Twine(memoryPtr));
    ctx.sym.heapBase->setVA(memoryPtr);
  }

  unsigned width = ctx.arg.is64.value_or(false) ? 64 : 32;
  if (ctx.arg.memoryAdmBits >= width) {
    error("ADM must leave at least one usable address bit");
    return;
  }
  unsigned usable = width - ctx.arg.memoryAdmBits;
  if (ctx.arg.memtagMemory && width == 64)
    usable = std::min(usable, 48U);
  // LLD accepts explicit byte counts representable as uint64_t. An absent
  // memory64 maximum is emitted without a limit.
  uint64_t maxMemorySetting =
      usable == 64 ? UINT64_MAX : UINT64_C(1) << usable;
  if (memoryPtr > maxMemorySetting) {
    error("static data and stack exceed the linear address domain");
    return;
  }

  if (ctx.arg.initialHeap != 0) {
    checkPageAligned("initial heap", ctx.arg.initialHeap);
    uint64_t maxInitialHeap = maxMemorySetting - memoryPtr;
    if (ctx.arg.initialHeap > maxInitialHeap) {
      error("initial heap too large, cannot be greater than " +
            Twine(maxInitialHeap));
      return;
    }
    memoryPtr += ctx.arg.initialHeap;
  }

  if (ctx.arg.initialMemory != 0) {
    checkPageAligned("initial memory", ctx.arg.initialMemory);
    if (memoryPtr > ctx.arg.initialMemory)
      error("initial memory too small, " + Twine(memoryPtr) + " bytes needed");
    if (ctx.arg.initialMemory > maxMemorySetting)
      error("initial memory too large, cannot be greater than " +
            Twine(maxMemorySetting));
    memoryPtr = ctx.arg.initialMemory;
  }

  if (memoryPtr > alignDown(maxMemorySetting, ctx.arg.pageSize)) {
    error("page-aligned initial memory exceeds the linear address domain");
    return;
  }
  memoryPtr = alignTo(memoryPtr, ctx.arg.pageSize);

  out.memorySec->numMemoryPages = memoryPtr / ctx.arg.pageSize;
  log("mem: total pages = " + Twine(out.memorySec->numMemoryPages));

  if (ctx.sym.heapEnd) {
    // Set `__heap_end` to follow the end of the statically allocated linear
    // memory. The fact that this comes last means that a malloc/brk
    // implementation can grow the heap at runtime.
    log("mem: heap end    = " + Twine(memoryPtr));
    ctx.sym.heapEnd->setVA(memoryPtr);
  }

  uint64_t maxMemory = 0;
  if (ctx.arg.maxMemory != 0) {
    checkPageAligned("maximum memory", ctx.arg.maxMemory);
    if (memoryPtr > ctx.arg.maxMemory)
      error("maximum memory too small, " + Twine(memoryPtr) + " bytes needed");
    if (ctx.arg.maxMemory > maxMemorySetting)
      error("maximum memory too large, cannot be greater than " +
            Twine(maxMemorySetting));

    maxMemory = ctx.arg.maxMemory;
  } else if (ctx.arg.noGrowableMemory) {
    maxMemory = memoryPtr;
  }

  // If no maxMemory config was supplied but we are building with
  // shared memory, we need to pick a sensible upper limit.
  if (ctx.arg.sharedMemory && maxMemory == 0 && !ctx.arg.noGrowableMemory) {
    if (ctx.isPic) {
      maxMemory = maxMemorySetting;
    } else if (ctx.arg.memoryImport) {
      maxMemory = memoryPtr;
    } else {
      // A program defining its own shared memory needs room for malloc and
      // thread stacks after static initialization. Only the maximum changes.
      // Clamp the extra pages to the target's address domain before adding.
      constexpr uint64_t defaultHeapGrowth = UINT64_C(64) * 1024 * 1024;
      uint64_t limit = alignDown(maxMemorySetting, ctx.arg.pageSize);
      maxMemory = memoryPtr + std::min(defaultHeapGrowth, limit - memoryPtr);
    }
  }

  if (maxMemory != 0 || ctx.arg.sharedMemory) {
    out.memorySec->maxMemoryPages = maxMemory / ctx.arg.pageSize;
    log("mem: max pages   = " + Twine(out.memorySec->maxMemoryPages));
  }
}

void Writer::addSection(OutputSection *sec) {
  if (!sec->isNeeded())
    return;
  log("addSection: " + toString(*sec));
  sec->sectionIndex = outputSections.size();
  outputSections.push_back(sec);
}

// If a section name is valid as a C identifier (which is rare because of
// the leading '.'), linkers are expected to define __start_<secname> and
// __stop_<secname> symbols. They are at beginning and end of the section,
// respectively. This is not requested by the ELF standard, but GNU ld and
// gold provide the feature, and used by many programs.
static void addStartStopSymbols(const OutputSegment *seg) {
  StringRef name = seg->name;
  if (!isValidCIdentifier(name))
    return;
  LLVM_DEBUG(dbgs() << "addStartStopSymbols: " << name << "\n");
  uint64_t start = seg->startVA;
  uint64_t stop = start + seg->size;
  symtab->addOptionalDataSymbol(saver().save("__start_" + name), start);
  symtab->addOptionalDataSymbol(saver().save("__stop_" + name), stop);
}

void Writer::addSections() {
  addSection(out.dylinkSec);
  addSection(out.typeSec);
  addSection(out.importSec);
  addSection(out.functionSec);
  addSection(out.tableSec);
  addSection(out.memorySec);
  addSection(out.tagSec);
  addSection(out.globalSec);
  addSection(out.exportSec);
  addSection(out.startSec);
  addSection(out.elemSec);
  addSection(out.dataCountSec);

  addSection(make<CodeSection>(out.functionSec->inputFunctions));
  addSection(make<DataSection>(segments));

  createCustomSections();
  addSection(make<MemtagGlobalsSection>());
  addSection(make<MemoryContractsSection>());

  addSection(out.linkingSec);
  if (ctx.arg.emitRelocs || ctx.arg.relocatable) {
    createRelocSections();
  }

  addSection(out.nameSec);
  addSection(out.producersSec);
  addSection(out.targetFeaturesSec);
  addSection(out.buildIdSec);
}

void Writer::finalizeSections() {
  for (OutputSection *s : outputSections) {
    s->setOffset(fileSize);
    s->finalizeContents();
    fileSize += s->getSize();
  }
}

void Writer::populateTargetFeatures() {
  StringMap<std::string> used;
  StringMap<std::string> disallowed;
  SmallSet<std::string, 8> allowed;
  bool tlsUsed = false;

  if (ctx.isPic) {
    // This should not be necessary because all PIC objects should
    // contain the `mutable-globals` feature.
    // TODO (https://github.com/llvm/llvm-project/issues/51681)
    allowed.insert("mutable-globals");
  }

  if (ctx.arg.extraFeatures.has_value()) {
    auto &extraFeatures = *ctx.arg.extraFeatures;
    allowed.insert_range(extraFeatures);
  }

  // Only infer used features if user did not specify features
  bool inferFeatures = !ctx.arg.features.has_value();

  if (!inferFeatures) {
    auto &explicitFeatures = *ctx.arg.features;
    allowed.insert_range(explicitFeatures);
    if (!ctx.arg.checkFeatures && !ctx.arg.relocatable)
      goto done;
  }

  // Find the sets of used and disallowed features
  for (ObjFile *file : ctx.objectFiles) {
    StringRef fileName(file->getName());
    for (auto &feature : file->getWasmObj()->getTargetFeatures()) {
      switch (feature.Prefix) {
      case WASM_FEATURE_PREFIX_USED:
        used.insert({feature.Name, std::string(fileName)});
        break;
      case WASM_FEATURE_PREFIX_DISALLOWED:
        disallowed.insert({feature.Name, std::string(fileName)});
        break;
      default:
        error("Unrecognized feature policy prefix " +
              std::to_string(feature.Prefix));
      }
    }

    // With an explicit unchecked feature list, a partial link only needs the
    // input feature policies for the next link.
    if (!inferFeatures && !ctx.arg.checkFeatures)
      continue;

    // Find TLS data segments
    auto isTLS = [](InputChunk *segment) {
      return segment->live && segment->isTLS();
    };
    tlsUsed = tlsUsed || llvm::any_of(file->segments, isTLS);

    // Ensure that we're not mixing incompatible thread context models
    if (ctx.arg.libcallThreadContext &&
        llvm::any_of(file->getSymbols(), [](const auto &sym) {
          return sym && sym->getName() == "__stack_pointer" &&
                 sym->kind() == Symbol::UndefinedGlobalKind &&
                 sym->importModule && sym->importModule == "env";
        }))
      error(fileName + ": object file uses globals for thread context, "
                       "but --cooperative-threading was specified");
  }

  if (inferFeatures)
    for (const auto &key : used.keys())
      allowed.insert(std::string(key));

  if (!ctx.arg.checkFeatures)
    goto done;

  if (ctx.arg.sharedMemory) {
    if (disallowed.contains("shared-mem"))
      error("--shared-memory is disallowed by " + disallowed["shared-mem"] +
            " because it was not compiled with 'atomics' or 'bulk-memory' "
            "features.");

    for (auto feature : {"atomics", "bulk-memory"})
      if (!allowed.contains(feature))
        error(StringRef("'") + feature +
              "' feature must be used in order to use shared memory");
  }

  if (tlsUsed) {
    if (!allowed.contains("bulk-memory"))
      error("'bulk-memory' feature must be used in order to use thread-local "
            "storage");
    if (!allowed.contains("atomics") && !ctx.arg.cooperativeThreading)
      error("'atomics' feature must be used in order to use thread-local "
            "storage");
  }

  // Validate that used features are allowed in output
  if (!inferFeatures) {
    for (const auto &feature : used.keys()) {
      if (!allowed.contains(std::string(feature)))
        error(Twine("Target feature '") + feature + "' used by " +
              used[feature] + " is not allowed.");
    }
  }

  // Validate the disallowed constraints for each file
  for (ObjFile *file : ctx.objectFiles) {
    StringRef fileName(file->getName());
    SmallSet<std::string, 8> objectFeatures;
    for (const auto &feature : file->getWasmObj()->getTargetFeatures()) {
      if (feature.Prefix == WASM_FEATURE_PREFIX_DISALLOWED)
        continue;
      objectFeatures.insert(feature.Name);
      if (disallowed.contains(feature.Name))
        error(Twine("Target feature '") + feature.Name + "' used in " +
              fileName + " is disallowed by " + disallowed[feature.Name] +
              ". Use --no-check-features to suppress.");
    }
  }

done:
  // Normally we don't include bss segments in the binary.  In particular if
  // memory is not being imported then we can assume its zero initialized.
  // In the case the memory is imported, and we can use the memory.fill
  // instruction, then we can also avoid including the segments.
  // Finally, if we are emitting relocations, they may refer to locations within
  // the bss segments, so these segments need to exist in the binary.
  if (ctx.arg.emitRelocs ||
      (ctx.arg.memoryImport.has_value() && !allowed.contains("bulk-memory")))
    ctx.emitBssSegments = true;

  if (allowed.contains("extended-const"))
    ctx.arg.extendedConst = true;

  for (const auto &feature : allowed) {
    log("Allowed feature: " + feature);
    out.targetFeaturesSec->features[feature] = WASM_FEATURE_PREFIX_USED;
  }

  // A partial link has yet to choose the memory type. Even when the output
  // feature list is explicit, a private input still constrains the next link.
  if (ctx.arg.relocatable && disallowed.contains("shared-mem"))
    out.targetFeaturesSec->features["shared-mem"] =
        WASM_FEATURE_PREFIX_DISALLOWED;
}

void Writer::checkImportExportTargetFeatures() {
  if (ctx.arg.relocatable || !ctx.arg.checkFeatures)
    return;

  if (!out.targetFeaturesSec->isUsed("mutable-globals")) {
    for (const Symbol *sym : out.importSec->importedSymbols) {
      if (auto *global = dyn_cast<GlobalSymbol>(sym)) {
        if (global->getGlobalType()->Mutable) {
          error(Twine("mutable global imported but 'mutable-globals' feature "
                      "not present in inputs: `") +
                toString(*sym) + "`. Use --no-check-features to suppress.");
        }
      }
    }
    for (const Symbol *sym : out.exportSec->exportedSymbols) {
      if (auto *global = dyn_cast<GlobalSymbol>(sym)) {
        if (global->getGlobalType()->Mutable) {
          error(Twine("mutable global exported but 'mutable-globals' feature "
                      "not present in inputs: `") +
                toString(*sym) + "`. Use --no-check-features to suppress.");
        }
      }
    }
  }
}

static bool shouldImport(Symbol *sym) {
  // We don't generate imports for data symbols. They however can be imported
  // as GOT entries.
  if (isa<DataSymbol>(sym))
    return false;
  if (!sym->isLive())
    return false;
  if (!sym->isUsedInRegularObj)
    return false;

  // When a symbol is weakly defined in a shared library we need to allow
  // it to be overridden by another module so need to both import
  // and export the symbol.
  if (ctx.arg.shared && sym->isWeak() && !sym->isUndefined() &&
      !sym->isHidden())
    return true;
  if (sym->isShared())
    return true;
  if (!sym->isUndefined())
    return false;
  if (sym->isWeak() && !ctx.arg.relocatable && !ctx.isPic)
    return false;

  // In PIC mode we only need to import functions when they are called directly.
  // Indirect usage all goes via GOT imports.
  if (ctx.isPic) {
    if (auto *f = dyn_cast<UndefinedFunction>(sym))
      if (!f->isCalledDirectly)
        return false;
  }

  if (ctx.isPic || ctx.arg.relocatable || ctx.arg.importUndefined ||
      ctx.arg.unresolvedSymbols == UnresolvedPolicy::ImportDynamic)
    return true;
  if (ctx.arg.allowUndefinedSymbols.contains(sym->getName()))
    return true;

  return sym->isImported();
}

void Writer::calculateImports() {
  // Some inputs require that the indirect function table be assigned to table
  // number 0, so if it is present and is an import, allocate it before any
  // other tables.
  if (ctx.sym.indirectFunctionTable &&
      shouldImport(ctx.sym.indirectFunctionTable))
    out.importSec->addImport(ctx.sym.indirectFunctionTable);

  for (Symbol *sym : symtab->symbols()) {
    if (!shouldImport(sym))
      continue;
    if (sym == ctx.sym.indirectFunctionTable)
      continue;
    LLVM_DEBUG(dbgs() << "import: " << sym->getName() << "\n");
    out.importSec->addImport(sym);
  }
}

void Writer::calculateExports() {
  if (ctx.arg.relocatable)
    return;

  if (!ctx.arg.relocatable && ctx.arg.memoryExport.has_value()) {
    out.exportSec->exports.push_back(
        WasmExport{*ctx.arg.memoryExport, WASM_EXTERNAL_MEMORY, 0});
  }

  for (const auto &m : out.memorySec->definitions)
    if (!m.Field.empty())
      out.exportSec->exports.push_back(
          {m.Field, WASM_EXTERNAL_MEMORY, m.Index});

  unsigned globalIndex =
      out.importSec->getNumImportedGlobals() + out.globalSec->numGlobals();

  bool hasMutableGlobals = out.targetFeaturesSec->isUsed("mutable-globals");

  for (Symbol *sym : symtab->symbols()) {
    if (!sym->isExported())
      continue;
    if (!sym->isLive())
      continue;
    if (isa<SharedFunctionSymbol>(sym) || sym->isShared())
      continue;

    StringRef name = sym->getName();
    LLVM_DEBUG(dbgs() << "Export: " << name << "\n");
    WasmExport export_;
    if (auto *f = dyn_cast<DefinedFunction>(sym)) {
      if (std::optional<StringRef> exportName = f->function->getExportName()) {
        name = *exportName;
      }
      export_ = {name, WASM_EXTERNAL_FUNCTION, f->getExportedFunctionIndex()};
    } else if (auto *g = dyn_cast<DefinedGlobal>(sym)) {
      if (!hasMutableGlobals && g->getGlobalType()->Mutable && !g->getFile() &&
          !g->isExportedExplicit()) {
        // Avoid exporting mutable globals are linker synthesized (e.g.
        // __stack_pointer or __tls_base) unless they are explicitly exported
        // from the command line.
        // Without this check `--export-all` would cause any program using the
        // stack pointer to export a mutable global even if none of the input
        // files were built with the `mutable-globals` feature.
        continue;
      }
      export_ = {name, WASM_EXTERNAL_GLOBAL, g->getGlobalIndex()};
    } else if (auto *t = dyn_cast<DefinedTag>(sym)) {
      export_ = {name, WASM_EXTERNAL_TAG, t->getTagIndex()};
    } else if (auto *d = dyn_cast<DefinedData>(sym)) {
      out.globalSec->dataAddressGlobals.push_back(d);
      export_ = {name, WASM_EXTERNAL_GLOBAL, globalIndex++};
    } else {
      auto *t = cast<DefinedTable>(sym);
      export_ = {name, WASM_EXTERNAL_TABLE, t->getTableNumber()};
    }

    out.exportSec->exports.push_back(export_);
    out.exportSec->exportedSymbols.push_back(sym);
  }
}

void Writer::populateSymtab() {
  if (!ctx.arg.relocatable && !ctx.arg.emitRelocs)
    return;

  for (Symbol *sym : symtab->symbols())
    if (sym->isUsedInRegularObj && sym->isLive() && !sym->isShared())
      out.linkingSec->addToSymtab(sym);

  for (ObjFile *file : ctx.objectFiles) {
    LLVM_DEBUG(dbgs() << "Local symtab entries: " << file->getName() << "\n");
    for (Symbol *sym : file->getSymbols())
      if (sym->isLocal() && !isa<SectionSymbol>(sym) && sym->isLive())
        out.linkingSec->addToSymtab(sym);
  }
}

void Writer::calculateTypes() {
  // The output type section is the union of the following sets:
  // 1. Any signature used in the TYPE relocation
  // 2. The signatures of all imported functions
  // 3. The signatures of all defined functions
  // 4. The signatures of all imported tags
  // 5. The signatures of all defined tags

  for (ObjFile *file : ctx.objectFiles) {
    ArrayRef<WasmSignature> types = file->getWasmObj()->types();
    for (uint32_t i = 0; i < types.size(); i++)
      if (file->typeIsUsed[i])
        file->typeMap[i] = out.typeSec->registerType(types[i]);
  }

  for (const Symbol *sym : out.importSec->importedSymbols) {
    if (auto *f = dyn_cast<FunctionSymbol>(sym))
      out.typeSec->registerType(*f->signature);
    else if (auto *t = dyn_cast<TagSymbol>(sym))
      out.typeSec->registerType(*t->signature);
  }

  for (const InputFunction *f : out.functionSec->inputFunctions)
    out.typeSec->registerType(f->signature);

  for (const InputTag *t : out.tagSec->inputTags)
    out.typeSec->registerType(t->signature);
}

// In a command-style link, create a wrapper for each exported symbol
// which calls the constructors and destructors.
void Writer::createCommandExportWrappers() {
  // This logic doesn't currently support Emscripten-style PIC mode.
  assert(!ctx.isPic);

  // If there are no ctors and there's no libc `__wasm_call_dtors` to
  // call, don't wrap the exports.
  if (initFunctions.empty() && ctx.sym.callDtors == nullptr)
    return;

  std::vector<DefinedFunction *> toWrap;

  for (Symbol *sym : symtab->symbols())
    if (sym->isExported())
      if (auto *f = dyn_cast<DefinedFunction>(sym))
        toWrap.push_back(f);

  for (auto *f : toWrap) {
    auto funcNameStr = (f->getName() + ".command_export").str();
    commandExportWrapperNames.push_back(funcNameStr);
    const std::string &funcName = commandExportWrapperNames.back();

    auto func = make<SyntheticFunction>(*f->getSignature(), funcName);
    if (f->function->getExportName())
      func->setExportName(f->function->getExportName()->str());
    else
      func->setExportName(f->getName().str());

    DefinedFunction *def =
        symtab->addSyntheticFunction(funcName, f->flags, func);
    def->markLive();

    def->flags |= WASM_SYMBOL_EXPORTED;
    def->flags &= ~WASM_SYMBOL_VISIBILITY_HIDDEN;
    def->forceExport = f->forceExport;

    f->flags |= WASM_SYMBOL_VISIBILITY_HIDDEN;
    f->flags &= ~WASM_SYMBOL_EXPORTED;
    f->forceExport = false;

    out.functionSec->addFunction(func);

    createCommandExportWrapper(f->getFunctionIndex(), def);
  }
}

static void finalizeIndirectFunctionTable() {
  if (!ctx.sym.indirectFunctionTable)
    return;

  if (shouldImport(ctx.sym.indirectFunctionTable) &&
      !ctx.sym.indirectFunctionTable->hasTableNumber()) {
    // Processing -Bsymbolic relocations resulted in a late requirement that the
    // indirect function table be present, and we are running in --import-table
    // mode.  Add the table now to the imports section.  Otherwise it will be
    // added to the tables section later in assignIndexes.
    out.importSec->addImport(ctx.sym.indirectFunctionTable);
  }

  uint32_t tableSize = ctx.arg.tableBase + out.elemSec->numEntries();
  WasmLimits limits = {0, tableSize, 0, 0};
  if (ctx.sym.indirectFunctionTable->isDefined() && !ctx.arg.growableTable) {
    limits.Flags |= WASM_LIMITS_FLAG_HAS_MAX;
    limits.Maximum = limits.Minimum;
  }
  if (ctx.arg.is64.value_or(false))
    limits.Flags |= WASM_LIMITS_FLAG_IS_64;
  ctx.sym.indirectFunctionTable->setLimits(limits);
}

static void scanRelocations() {
  for (ObjFile *file : ctx.objectFiles) {
    LLVM_DEBUG(dbgs() << "scanRelocations: " << file->getName() << "\n");
    for (InputChunk *chunk : file->functions)
      scanRelocations(chunk);
    for (InputChunk *chunk : file->segments)
      scanRelocations(chunk);
    for (auto &p : file->customSections)
      scanRelocations(p);
  }
}

void Writer::assignIndexes() {
  // Seal the import section, since other index spaces such as function and
  // global are effected by the number of imports.
  out.importSec->seal();

  for (InputFunction *func : ctx.syntheticFunctions)
    out.functionSec->addFunction(func);

  for (ObjFile *file : ctx.objectFiles) {
    LLVM_DEBUG(dbgs() << "Functions: " << file->getName() << "\n");
    for (InputFunction *func : file->functions)
      out.functionSec->addFunction(func);
  }

  for (InputGlobal *global : ctx.syntheticGlobals)
    out.globalSec->addGlobal(global);

  for (ObjFile *file : ctx.objectFiles) {
    LLVM_DEBUG(dbgs() << "Globals: " << file->getName() << "\n");
    for (InputGlobal *global : file->globals)
      out.globalSec->addGlobal(global);
  }

  for (ObjFile *file : ctx.objectFiles) {
    LLVM_DEBUG(dbgs() << "Tags: " << file->getName() << "\n");
    for (InputTag *tag : file->tags)
      out.tagSec->addTag(tag);
  }

  for (ObjFile *file : ctx.objectFiles) {
    LLVM_DEBUG(dbgs() << "Tables: " << file->getName() << "\n");
    for (InputTable *table : file->tables)
      out.tableSec->addTable(table);
  }

  for (InputTable *table : ctx.syntheticTables)
    out.tableSec->addTable(table);

  out.globalSec->assignIndexes();
  out.tableSec->assignIndexes();
}

static StringRef getOutputDataSegmentName(const InputChunk &seg) {
  // We always merge .tbss and .tdata into a single TLS segment so all TLS
  // symbols are be relative to single __tls_base.
  if (seg.isTLS())
    return ".tdata";
  if (!ctx.arg.mergeDataSegments)
    return seg.name;
  if (seg.name.starts_with(".text."))
    return ".text";
  if (seg.name.starts_with(".data."))
    return ".data";
  if (seg.name.starts_with(".bss."))
    return ".bss";
  if (seg.name.starts_with(".rodata."))
    return ".rodata";
  return seg.name;
}

OutputSegment *Writer::createOutputSegment(StringRef name) {
  LLVM_DEBUG(dbgs() << "new segment: " << name << "\n");
  OutputSegment *s = make<OutputSegment>(name);
  // In the shared memory case, all data segments must be passive since they
  // will be initialized once by the main thread and then shared with other
  // threads. In the cooperative threading case, TLS segments need to exist to
  // be able to run TLS initialization on spawned threads, so that's managed
  // here by flagging TLS as passive as well.
  bool needsPassiveInit =
      ctx.arg.sharedMemory || (ctx.arg.cooperativeThreading && s->isTLS());
  if (needsPassiveInit)
    s->initFlags = WASM_DATA_SEGMENT_IS_PASSIVE;
  if (!ctx.arg.relocatable && name.starts_with(".bss"))
    s->isBss = true;
  segments.push_back(s);
  return s;
}

void Writer::createOutputSegments() {
  for (ObjFile *file : ctx.objectFiles) {
    for (InputChunk *segment : file->segments) {
      if (!segment->live)
        continue;
      StringRef name = getOutputDataSegmentName(*segment);
      OutputSegment *s = nullptr;
      // When running in relocatable mode we can't merge segments that are part
      // of comdat groups since the ultimate linker needs to be able exclude or
      // include them individually.
      if (ctx.arg.relocatable && !segment->getComdatName().empty()) {
        s = createOutputSegment(name);
      } else {
        if (!segmentMap.contains(name))
          segmentMap[name] = createOutputSegment(name);
        s = segmentMap[name];
      }
      s->addInputSegment(segment);
    }
  }

  // Sort segments by type, placing .bss last. Note that one requirement of
  // this sort is that all eventually-active segments must come first in
  // case `combineActiveOutputSegments` is used. When combined the relative
  // address of the data segment must be 0 (to be compatible with PIC and a
  // lack of extended-const).
  llvm::stable_sort(segments,
                    [](const OutputSegment *a, const OutputSegment *b) {
                      auto order = [](StringRef name) {
                        return StringSwitch<int>(name)
                            .StartsWith(".rodata", 0)
                            .StartsWith(".data", 1)
                            .StartsWith(".tdata", 3)
                            .StartsWith(".bss", 4)
                            .Default(2);
                      };
                      return order(a->name) < order(b->name);
                    });

  for (size_t i = 0; i < segments.size(); ++i)
    segments[i]->index = i;

  // Merge MergeInputSections into a single MergeSyntheticSection.
  LLVM_DEBUG(dbgs() << "-- finalize input semgments\n");
  for (OutputSegment *seg : segments)
    seg->finalizeInputSegments();
}

void Writer::combineActiveOutputSegments() {
  // With PIC code we currently only support a single active data segment since
  // we only have a single __memory_base to use as our base address.  This pass
  // combines all active data segments into a single .data segment.
  // This restriction does not apply when the extended const extension is
  // available: https://github.com/WebAssembly/extended-const
  assert(!ctx.arg.extendedConst);
  assert(ctx.isPic);
  auto isActive = [](const OutputSegment *s) {
    return s->requiredInBinary() && s->isActive();
  };
  if (llvm::count_if(segments, isActive) <= 1)
    return;
  OutputSegment *combined = make<OutputSegment>(".data");
  std::vector<OutputSegment *> newSegments = {combined};
  for (OutputSegment *s : segments) {
    if (!isActive(s)) {
      newSegments.push_back(s);
      continue;
    }
    if (combined->inputSegments.empty())
      combined->startVA = s->startVA;
    bool first = true;
    for (InputChunk *inSeg : s->inputSegments) {
      if (first)
        inSeg->alignment = std::max(inSeg->alignment, s->alignment);
      first = false;
#ifndef NDEBUG
      uint64_t oldVA = inSeg->getVA();
#endif
      combined->addInputSegment(inSeg);
#ifndef NDEBUG
      uint64_t newVA = inSeg->getVA();
      LLVM_DEBUG(dbgs() << "added input segment. name=" << inSeg->name
                        << " oldVA=" << oldVA << " newVA=" << newVA << "\n");
      assert(oldVA == newVA);
#endif
    }
  }

  segments = std::move(newSegments);

  // Fixup indices for any segments that have moved around.
  for (size_t i = 0; i < segments.size(); ++i)
    segments[i]->index = i;
}

static void createFunction(DefinedFunction *func, StringRef bodyContent) {
  std::string functionBody;
  {
    raw_string_ostream os(functionBody);
    writeUleb128(os, bodyContent.size(), "function size");
    os << bodyContent;
  }
  ArrayRef<uint8_t> body = arrayRefFromStringRef(saver().save(functionBody));
  cast<SyntheticFunction>(func->function)->setBody(body);
}

bool Writer::needsPassiveInitialization(const OutputSegment *segment) {
  // If bulk memory features is supported then we can perform bss initialization
  // (via memory.fill) during `__wasm_init_memory`.
  if (ctx.arg.memoryImport.has_value() && !segment->requiredInBinary())
    return true;
  return segment->isPassive();
}

bool Writer::hasPassiveInitializedSegments() {
  return llvm::any_of(segments, [this](const OutputSegment *s) {
    return this->needsPassiveInitialization(s);
  });
}

// Pointer constants in data relocations are raw link-time addresses. Materialize
// their allocation tags after data initialization, including pointers defined in
// another translation unit. Use the symbol's tag before adding the addend so a
// one-past pointer retains the originating allocation's identity.
bool Writer::writeMemtagRelocations(raw_ostream &os, bool currentTLS,
                                    SmallVectorImpl<size_t> *chunkEnds) {
  const auto globals = collectMemtagGlobals();
  if (globals.empty())
    return false;
  const bool memory64 = ctx.arg.is64.value_or(false);
  bool generated = false;
  constexpr size_t relocationChunkBytes = 4 * 1024;
  size_t chunkBegin = os.tell();
  for (const OutputSegment *seg : segments) {
    if (currentTLS && !seg->isTLS())
      continue;
    for (const InputChunk *chunk : seg->inputSegments) {
      for (const WasmRelocation &rel : chunk->getRelocations()) {
        if (rel.Type != R_WASM_MEMORY_ADDR_I32 &&
            rel.Type != R_WASM_MEMORY_ADDR_I64)
          continue;
        auto *target = dyn_cast<DefinedData>(chunk->file->getSymbol(rel));
        if (!target || target->isDiscarded() || !target->isLive() ||
            !target->segment || (target->isTLS() && managedTLS.empty()))
          continue;
        const uint64_t base = target->getVA(/*absolute=*/true);
        const bool tagged = llvm::any_of(globals, [base](auto allocation) {
          return base >= allocation.first &&
                 base - allocation.first < allocation.second;
        });
        // Even an unmarked TLS target needs rebasing on every private copy.
        if (!tagged && !target->isTLS())
          continue;

        const bool reloc64 = rel.Type == R_WASM_MEMORY_ADDR_I64;
        if (!managedTLS.empty() && target->isTLS() && memory64 && !reloc64) {
          error("--require-managed-tls: 32-bit data relocation truncates a "
                "memory64 TLS pointer to " + toString(*target));
          continue;
        }
        uint64_t destination =
            chunk->getVA(rel.Offset) - chunk->getInputSectionOffset();
        if (currentTLS) {
          writeTLSAddress(os, destination - seg->startVA);
        } else {
          writePtrConst(os, destination, memory64, "pointer slot address");
        }
        writeMemtagOp(os, 0x27); // load the destination object's tag
        if (currentTLS && target->isTLS())
          writeTLSAddress(os, target->getOutputSegmentOffset());
        else
          writePtrConst(os, base, memory64, "pointer allocation base");
        if (tagged)
          writeMemtagOp(os, 0x27); // apply the addend to the tagged base
        if (reloc64 != memory64)
          writeU8(os, reloc64 ? 0xad /* i64.extend_i32_u */
                             : 0xa7 /* i32.wrap_i64 */,
                  "relocation width conversion");
        if (rel.Addend) {
          writePtrConst(os, rel.Addend, reloc64, "pointer addend");
          writeU8(os, reloc64 ? WASM_OPCODE_I64_ADD : WASM_OPCODE_I32_ADD,
                  "add");
        }
        writeU8(os, reloc64 ? WASM_OPCODE_I64_STORE : WASM_OPCODE_I32_STORE,
                "store tagged pointer");
        // Data relocations may be in packed aggregates. Do not claim alignment.
        writeMemArg(os, 0, 0);
        if (chunkEnds && os.tell() - chunkBegin >= relocationChunkBytes) {
          chunkBegin = os.tell();
          chunkEnds->push_back(chunkBegin);
        }
        generated = true;
      }
    }
  }
  return generated;
}

void Writer::createMemtagRelocationsFunction() {
  std::string body;
  raw_string_ostream os(body);
  writeUleb128(os, 0, "num locals");
  size_t begin = os.tell();
  SmallVector<size_t, 8> chunkEnds;
  if (!writeMemtagRelocations(os, false, &chunkEnds))
    return;
  static WasmSignature signature = {{}, {}};
  memtagRelocs = symtab->addSyntheticFunction(
      "__wasm_memtag_init_globals", WASM_SYMBOL_VISIBILITY_HIDDEN,
      make<SyntheticFunction>(signature, "__wasm_memtag_init_globals"));
  memtagRelocs->markLive();
  if (chunkEnds.empty() || chunkEnds.back() != body.size())
    chunkEnds.push_back(body.size());
  if (chunkEnds.size() == 1) {
    writeU8(os, WASM_OPCODE_END, "end");
    createFunction(memtagRelocs, body);
    return;
  }

  // Each chunk ends with a complete pointer relocation and an empty operand
  // stack. Keeping large initializer bodies separate bounds native AOT work.
  for (size_t end : chunkEnds) {
    StringRef name = saver().save(Twine("__wasm_memtag_init_globals.") +
                                  Twine(memtagRelocChunks.size()));
    DefinedFunction *chunk = symtab->addSyntheticFunction(
        name, WASM_SYMBOL_VISIBILITY_HIDDEN,
        make<SyntheticFunction>(signature, name));
    chunk->markLive();
    std::string content;
    raw_string_ostream chunkStream(content);
    writeUleb128(chunkStream, 0, "num locals");
    chunkStream << StringRef(body).slice(begin, end);
    writeU8(chunkStream, WASM_OPCODE_END, "end");
    createFunction(chunk, content);
    memtagRelocChunks.push_back(chunk);
    begin = end;
  }
}

void Writer::createSyntheticInitFunctions() {
  if (ctx.arg.relocatable)
    return;

  static WasmSignature nullSignature = {{}, {}};

  createApplyDataRelocationsFunction();
  createMemtagRelocationsFunction();
  if (memtagRelocs && ctx.arg.libcallThreadContext && ctx.sym.getTLSBase)
    ctx.sym.getTLSBase->markLive();

  // Passive segments are used to avoid memory being reinitialized on each
  // thread's instantiation. These passive segments are initialized and
  // dropped in __wasm_init_memory, which is registered as the start function
  // We also initialize bss segments (using memory.fill) as part of this
  // function.
  if (hasPassiveInitializedSegments()) {
    ctx.sym.initMemory = symtab->addSyntheticFunction(
        "__wasm_init_memory", WASM_SYMBOL_VISIBILITY_HIDDEN,
        make<SyntheticFunction>(nullSignature, "__wasm_init_memory"));
    ctx.sym.initMemory->markLive();
    // __wasm_init_memory uses __tls_base/__wasm_set_tls_base
    if (ctx.sym.setTLSBase)
      ctx.sym.setTLSBase->markLive();
    else if (ctx.arg.sharedMemory)
      ctx.sym.tlsBase->markLive();
  }

  if (ctx.arg.isMultithreaded()) {
    if (out.globalSec->needsTLSRelocations()) {
      ctx.sym.applyGlobalTLSRelocs = symtab->addSyntheticFunction(
          "__wasm_apply_global_tls_relocs", WASM_SYMBOL_VISIBILITY_HIDDEN,
          make<SyntheticFunction>(nullSignature,
                                  "__wasm_apply_global_tls_relocs"));
      ctx.sym.applyGlobalTLSRelocs->markLive();
      // TLS relocations depend on the __tls_base/__wasm_get_tls_base symbols
      if (ctx.sym.getTLSBase)
        ctx.sym.getTLSBase->markLive();
      else if (ctx.arg.sharedMemory)
        ctx.sym.tlsBase->markLive();
    }

    auto hasTLSRelocs = [](const OutputSegment *segment) {
      if (segment->isTLS())
        for (const auto *is : segment->inputSegments)
          if (is->getRelocations().size())
            return true;
      return false;
    };
    if (llvm::any_of(segments, hasTLSRelocs)) {
      ctx.sym.applyTLSRelocs = symtab->addSyntheticFunction(
          "__wasm_apply_tls_relocs", WASM_SYMBOL_VISIBILITY_HIDDEN,
          make<SyntheticFunction>(nullSignature, "__wasm_apply_tls_relocs"));
      ctx.sym.applyTLSRelocs->markLive();
    }
  }

  if (ctx.isPic && out.globalSec->needsRelocations()) {
    ctx.sym.applyGlobalRelocs = symtab->addSyntheticFunction(
        "__wasm_apply_global_relocs", WASM_SYMBOL_VISIBILITY_HIDDEN,
        make<SyntheticFunction>(nullSignature, "__wasm_apply_global_relocs"));
    ctx.sym.applyGlobalRelocs->markLive();
  }

  // If there is only one start function we can just use that function
  // itself as the Wasm start function, otherwise we need to synthesize
  // a new function to call them in sequence.
  if (ctx.sym.applyGlobalRelocs && (ctx.sym.initMemory || memtagRelocs)) {
    ctx.sym.startFunction = symtab->addSyntheticFunction(
        "__wasm_start", WASM_SYMBOL_VISIBILITY_HIDDEN,
        make<SyntheticFunction>(nullSignature, "__wasm_start"));
    ctx.sym.startFunction->markLive();
  }
}

void Writer::createInitMemoryFunction() {
  LLVM_DEBUG(dbgs() << "createInitMemoryFunction\n");
  assert(ctx.sym.initMemory);
  assert(hasPassiveInitializedSegments());
  uint64_t flagAddress;
  if (ctx.arg.sharedMemory) {
    assert(ctx.sym.initMemoryFlag);
    flagAddress = ctx.sym.initMemoryFlag->getVA();
  }
  bool is64 = ctx.arg.is64.value_or(false);
  std::string bodyContent;
  {
    raw_string_ostream os(bodyContent);
    // Initialize memory in a thread-safe manner. The thread that successfully
    // increments the flag from 0 to 1 is responsible for performing the memory
    // initialization. Other threads go sleep on the flag until the first thread
    // finishing initializing memory, increments the flag to 2, and wakes all
    // the other threads. Once the flag has been set to 2, subsequently started
    // threads will skip the sleep. All threads unconditionally drop their
    // passive data segments once memory has been initialized. The generated
    // code is as follows:
    //
    // (func $__wasm_init_memory
    //  (block $drop
    //   (block $wait
    //    (block $init
    //     (br_table $init $wait $drop
    //      (i32.atomic.rmw.cmpxchg align=2 offset=0
    //       (i32.const $__init_memory_flag)
    //       (i32.const 0)
    //       (i32.const 1)
    //      )
    //     )
    //    ) ;; $init
    //    ( ... initialize data segments ... )
    //    (i32.atomic.store align=2 offset=0
    //     (i32.const $__init_memory_flag)
    //     (i32.const 2)
    //    )
    //    (drop
    //     (i32.atomic.notify align=2 offset=0
    //      (i32.const $__init_memory_flag)
    //      (i32.const -1u)
    //     )
    //    )
    //    (br $drop)
    //   ) ;; $wait
    //   (drop
    //    (i32.atomic.wait align=2 offset=0
    //     (i32.const $__init_memory_flag)
    //     (i32.const 1)
    //     (i32.const -1)
    //    )
    //   )
    //  ) ;; $drop
    //  ( ... drop data segments ... )
    // )
    //
    // When we are building with PIC, calculate the flag location using:
    //
    //    (global.get $__memory_base)
    //    (i32.const $__init_memory_flag)
    //    (i32.const 1)

    // First figure out what locals need to be emitted for this function. Locals
    // aren't always needed, though. Map them out here where they're allocated
    // based on the same conditions that they're used in various situations
    // below. For now all locals have the same type which makes the declaration
    // side a bit simpler, and this'll have to get fancier if multiple types of
    // locals are ever needed in the future.
    unsigned numAddressLocals = 0;
    unsigned tlsAddressLocal = -1;
    unsigned flagAddressLocal = -1;
    if (ctx.isPic && ctx.arg.sharedMemory)
      flagAddressLocal = numAddressLocals++;
    bool needsTLSAddressLocal =
        ctx.isPic && ctx.arg.isMultithreaded() &&
        llvm::any_of(segments, [this](const OutputSegment *s) {
          return s->isTLS() && needsPassiveInitialization(s);
        });
    if (needsTLSAddressLocal)
      tlsAddressLocal = numAddressLocals++;
    writeUleb128(os, numAddressLocals ? 1 : 0, "num local groups");
    if (numAddressLocals > 0) {
      writeUleb128(os, numAddressLocals, "num address locals");
      writeU8(os, is64 ? WASM_TYPE_I64 : WASM_TYPE_I32, "address type");
    }

    auto writeGetFlagAddress = [&]() {
      if (ctx.isPic) {
        writeU8(os, WASM_OPCODE_LOCAL_GET, "local.get");
        writeUleb128(os, flagAddressLocal, "flag address local index");
      } else {
        writePtrConst(os, flagAddress, is64, "flag address");
      }
    };

    if (ctx.arg.sharedMemory) {
      // With PIC code we cache the flag address in a local.
      if (ctx.isPic) {
        writeU8(os, WASM_OPCODE_GLOBAL_GET, "GLOBAL_GET");
        writeUleb128(os, ctx.sym.memoryBase->getGlobalIndex(), "memory_base");
        writePtrConst(os, flagAddress, is64, "flag address");
        writeU8(os, is64 ? WASM_OPCODE_I64_ADD : WASM_OPCODE_I32_ADD, "add");
        writeU8(os, WASM_OPCODE_LOCAL_SET, "local.set");
        writeUleb128(os, flagAddressLocal, "flag address local index");
      }

      // Set up destination blocks
      writeU8(os, WASM_OPCODE_BLOCK, "block $drop");
      writeU8(os, WASM_TYPE_NORESULT, "block type");
      writeU8(os, WASM_OPCODE_BLOCK, "block $wait");
      writeU8(os, WASM_TYPE_NORESULT, "block type");
      writeU8(os, WASM_OPCODE_BLOCK, "block $init");
      writeU8(os, WASM_TYPE_NORESULT, "block type");

      // Atomically check whether we win the race.
      writeGetFlagAddress();
      writeI32Const(os, 0, "expected flag value");
      writeI32Const(os, 1, "new flag value");
      writeU8(os, WASM_OPCODE_ATOMICS_PREFIX, "atomics prefix");
      writeUleb128(os, WASM_OPCODE_I32_RMW_CMPXCHG, "i32.atomic.rmw.cmpxchg");
      writeMemArg(os, 2, 0);

      // Based on the value, decide what to do next.
      writeU8(os, WASM_OPCODE_BR_TABLE, "br_table");
      writeUleb128(os, 2, "label vector length");
      writeUleb128(os, 0, "label $init");
      writeUleb128(os, 1, "label $wait");
      writeUleb128(os, 2, "default label $drop");

      // Initialize passive data segments
      writeU8(os, WASM_OPCODE_END, "end $init");
    }

    const auto taggedGlobals = collectMemtagGlobals();
    for (const OutputSegment *s : segments) {
      if (needsPassiveInitialization(s)) {
        // The VM tags globals before the start function. Split bulk writes at
        // allocation-tag boundaries and obtain the matching pointer tag for
        // each range. Never disable checking, retag a live global, or assume all
        // globals in an output segment have the same tag. Untagged programs
        // retain the original single bulk operation and emit no MTE opcode.
        SmallVector<uint64_t, 16> boundaries{0, s->size};
        bool tagged = false;
        const uint64_t endVA = s->startVA + s->size;
        for (auto [addr, size] : taggedGlobals) {
          if (size == 0)
            continue;
          const uint64_t tagStart = alignDown(addr, uint64_t(16));
          const uint64_t tagEnd = alignTo(addr + size, uint64_t(16));
          if (tagStart >= endVA || tagEnd <= s->startVA)
            continue;
          tagged = true;
          boundaries.push_back(std::max(tagStart, s->startVA) - s->startVA);
          boundaries.push_back(std::min(tagEnd, endVA) - s->startVA);
        }
        if (tagged) {
          llvm::sort(boundaries);
          boundaries.erase(llvm::unique(boundaries), boundaries.end());
        }
        // For passive BSS segments we can simple issue a memory.fill(0).
        // For non-BSS segments we do a memory.init.  Both these
        // instructions take as their first argument the destination
        // address.
        writePtrConst(os, s->startVA, is64, "destination address");
        if (ctx.isPic) {
          writeU8(os, WASM_OPCODE_GLOBAL_GET, "GLOBAL_GET");
          writeUleb128(os, ctx.sym.memoryBase->getGlobalIndex(),
                       "__memory_base");
          writeU8(os, is64 ? WASM_OPCODE_I64_ADD : WASM_OPCODE_I32_ADD,
                  "i32.add");
        }

        // When we initialize the TLS segment we also set the TLS base.
        // This allows the runtime to use this static copy of the TLS data
        // for the first/main thread.
        //
        // Note that for `--cooperative-threading` this additionally configures
        // the `__init_tls_base` global which is the initial TLS value that can
        // be used for all new component model tasks. For non-PIC builds this
        // global's statically known value is now calculated, so it's updated
        // here. For PIC builds the result of the address computation above is
        // what's stored into the global.
        if (ctx.arg.isMultithreaded() && s->isTLS()) {
          if (ctx.isPic) {
            // Cache the result of the addition in the TLS address local
            writeU8(os, WASM_OPCODE_LOCAL_TEE, "local.tee");
            writeUleb128(os, tlsAddressLocal, "tls address local");
            if (ctx.arg.libcallThreadContext) {
              writeU8(os, WASM_OPCODE_LOCAL_GET, "local.get");
              writeUleb128(os, tlsAddressLocal, "tls address local");
              writeU8(os, WASM_OPCODE_GLOBAL_SET, "global.set");
              writeUleb128(os, ctx.sym.tlsBase->getGlobalIndex(),
                           "__init_tls_base");
            }
          } else {
            writePtrConst(os, s->startVA, is64, "destination address");
            if (ctx.arg.libcallThreadContext)
              ctx.sym.tlsBase->global->setPointerValue(s->startVA);
          }
          writeSetTLSBase(ctx, os);
          if (ctx.isPic) {
            writeU8(os, WASM_OPCODE_LOCAL_GET, "local.get");
            writeUleb128(os, tlsAddressLocal, "tls address local");
          }
        }

        for (size_t i = 1; i < boundaries.size(); ++i) {
          const uint64_t begin = boundaries[i - 1];
          const uint64_t size = boundaries[i] - begin;
          if (i != 1) {
            writePtrConst(os, s->startVA + begin, is64, "destination address");
            if (ctx.isPic) {
              writeU8(os, WASM_OPCODE_GLOBAL_GET, "global.get");
              writeUleb128(os, ctx.sym.memoryBase->getGlobalIndex(), "__memory_base");
              writeU8(os, is64 ? WASM_OPCODE_I64_ADD : WASM_OPCODE_I32_ADD, "add");
            }
          }
          if (tagged) {
            // Packed WasmMTE v1, linear-memory domain 1, memtag.load (0x27).
            // Its disabled-runtime semantics are the identity operation.
            writeU8(os, 0xff, "WasmMTE prefix");
            writeUleb128(os, 0x01010027, "memtag.load packed opcode");
            writeUleb128(os, 0, "linear memory index");
          }
          if (s->isBss) {
            if (scalarBss) {
              auto *zero = dyn_cast_or_null<DefinedFunction>(
                  symtab->find("__wros_scalar_zero_bss"));
              const auto ptr = is64 ? ValType::I64 : ValType::I32;
              WasmSignature signature{{}, {ptr, ptr}};
              if (!zero || !zero->isLive() || !zero->signature ||
                  *zero->signature != signature) {
                error("scalar BSS needs a live __wros_scalar_zero_bss "
                      "definition with the target pointer ABI");
                return;
              }
              writePtrConst(os, size, is64, "memory region size");
              writeU8(os, WASM_OPCODE_CALL, "call");
              writeUleb128(os, zero->getFunctionIndex(), "zero BSS");
            } else {
              writeI32Const(os, 0, "fill value");
              writePtrConst(os, size, is64, "memory region size");
              writeU8(os, WASM_OPCODE_MISC_PREFIX, "bulk-memory prefix");
              writeUleb128(os, WASM_OPCODE_MEMORY_FILL, "memory.fill");
              writeU8(os, 0, "memory index immediate");
            }
          } else {
            writeI32Const(os, begin, "source segment offset");
            writeI32Const(os, size, "memory region size");
            writeU8(os, WASM_OPCODE_MISC_PREFIX, "bulk-memory prefix");
            writeUleb128(os, WASM_OPCODE_MEMORY_INIT, "memory.init");
            writeUleb128(os, s->index, "segment index immediate");
            writeU8(os, 0, "memory index immediate");
          }
        }
      }
    }

    // Only the initializing thread updates pointer slots, before publishing the
    // completed memory image. Child instantiations must not overwrite live data.
    if (!managedTLS.empty() && ctx.sym.applyGlobalTLSRelocs) {
      writeU8(os, WASM_OPCODE_CALL, "call");
      writeUleb128(os, ctx.sym.applyGlobalTLSRelocs->getFunctionIndex(),
                   "install main-thread TLS globals");
    }
    if (memtagRelocs) {
      writeU8(os, WASM_OPCODE_CALL, "call");
      writeUleb128(os, memtagRelocs->getFunctionIndex(), "memtag relocations");
    }

    if (ctx.arg.sharedMemory) {
      // Set flag to 2 to mark end of initialization
      writeGetFlagAddress();
      writeI32Const(os, 2, "flag value");
      writeU8(os, WASM_OPCODE_ATOMICS_PREFIX, "atomics prefix");
      writeUleb128(os, WASM_OPCODE_I32_ATOMIC_STORE, "i32.atomic.store");
      writeMemArg(os, 2, 0);

      // Notify any waiters that memory initialization is complete
      writeGetFlagAddress();
      writeI32Const(os, -1, "number of waiters");
      writeU8(os, WASM_OPCODE_ATOMICS_PREFIX, "atomics prefix");
      writeUleb128(os, WASM_OPCODE_ATOMIC_NOTIFY, "atomic.notify");
      writeMemArg(os, 2, 0);
      writeU8(os, WASM_OPCODE_DROP, "drop");

      // Branch to drop the segments
      writeU8(os, WASM_OPCODE_BR, "br");
      writeUleb128(os, 1, "label $drop");

      // Wait for the winning thread to initialize memory
      writeU8(os, WASM_OPCODE_END, "end $wait");
      writeGetFlagAddress();
      writeI32Const(os, 1, "expected flag value");
      writeI64Const(os, -1, "timeout");

      writeU8(os, WASM_OPCODE_ATOMICS_PREFIX, "atomics prefix");
      writeUleb128(os, WASM_OPCODE_I32_ATOMIC_WAIT, "i32.atomic.wait");
      writeMemArg(os, 2, 0);
      writeU8(os, WASM_OPCODE_DROP, "drop");

      // Unconditionally drop passive data segments
      writeU8(os, WASM_OPCODE_END, "end $drop");
    }

    for (const OutputSegment *s : segments) {
      if (needsPassiveInitialization(s) && !s->isBss) {
        // The TLS region should not be dropped since its is needed
        // during the initialization of each thread (__wasm_init_tls).
        if (ctx.arg.isMultithreaded() && s->isTLS())
          continue;
        // data.drop instruction
        writeU8(os, WASM_OPCODE_MISC_PREFIX, "bulk-memory prefix");
        writeUleb128(os, WASM_OPCODE_DATA_DROP, "data.drop");
        writeUleb128(os, s->index, "segment index immediate");
      }
    }

    // End the function
    writeU8(os, WASM_OPCODE_END, "END");
  }

  createFunction(ctx.sym.initMemory, bodyContent);
}

void Writer::createStartFunction() {
  if (!memtagRelocChunks.empty()) {
    std::string body;
    raw_string_ostream os(body);
    writeUleb128(os, 0, "num locals");
    for (auto *chunk : memtagRelocChunks) {
      writeU8(os, WASM_OPCODE_CALL, "call");
      writeUleb128(os, chunk->getFunctionIndex(), "memtag relocation chunk");
    }
    writeU8(os, WASM_OPCODE_END, "end");
    createFunction(memtagRelocs, body);
  }
  DefinedFunction *init = ctx.sym.initMemory ? ctx.sym.initMemory : memtagRelocs;
  if (init && ctx.sym.applyGlobalRelocs) {
    assert(ctx.sym.startFunction);
    std::string bodyContent;
    raw_string_ostream os(bodyContent);
    writeUleb128(os, 0, "num locals");
    writeU8(os, WASM_OPCODE_CALL, "call");
    writeUleb128(os, ctx.sym.applyGlobalRelocs->getFunctionIndex(), "global relocations");
    writeU8(os, WASM_OPCODE_CALL, "call");
    writeUleb128(os, init->getFunctionIndex(), "memory initialization");
    writeU8(os, WASM_OPCODE_END, "end");
    createFunction(ctx.sym.startFunction, bodyContent);
  } else if (init) {
    ctx.sym.startFunction = init;
  } else if (ctx.sym.applyGlobalRelocs) {
    ctx.sym.startFunction = ctx.sym.applyGlobalRelocs;
  }
}

// For -shared (PIC) output, we create create a synthetic function which will
// apply any relocations to the data segments on startup.  This function is
// called `__wasm_apply_data_relocs` and is expected to be called before
// any user code (i.e. before `__wasm_call_ctors`).
void Writer::createApplyDataRelocationsFunction() {
  LLVM_DEBUG(dbgs() << "createApplyDataRelocationsFunction\n");
  // First write the body's contents to a string.
  std::string bodyContent;
  {
    raw_string_ostream os(bodyContent);
    writeUleb128(os, 0, "num locals");
    bool generated = false;
    for (const OutputSegment *seg : segments)
      if (!ctx.arg.isMultithreaded() || !seg->isTLS())
        for (const InputChunk *inSeg : seg->inputSegments)
          generated |= inSeg->generateRelocationCode(os);

    if (!generated) {
      LLVM_DEBUG(dbgs() << "skipping empty __wasm_apply_data_relocs\n");
      return;
    }
    writeU8(os, WASM_OPCODE_END, "END");
  }

  // __wasm_apply_data_relocs
  // Function that applies relocations to data segment post-instantiation.
  static WasmSignature nullSignature = {{}, {}};
  auto def = symtab->addSyntheticFunction(
      "__wasm_apply_data_relocs",
      WASM_SYMBOL_VISIBILITY_DEFAULT | WASM_SYMBOL_EXPORTED,
      make<SyntheticFunction>(nullSignature, "__wasm_apply_data_relocs"));
  def->markLive();

  createFunction(def, bodyContent);
}

void Writer::createApplyTLSRelocationsFunction() {
  LLVM_DEBUG(dbgs() << "createApplyTLSRelocationsFunction\n");
  std::string bodyContent;
  {
    raw_string_ostream os(bodyContent);
    writeUleb128(os, 0, "num locals");
    for (const OutputSegment *seg : segments)
      if (seg->isTLS())
        for (const InputChunk *inSeg : seg->inputSegments)
          inSeg->generateRelocationCode(os);

    writeU8(os, WASM_OPCODE_END, "END");
  }

  createFunction(ctx.sym.applyTLSRelocs, bodyContent);
}

// Similar to createApplyDataRelocationsFunction but generates relocation code
// for WebAssembly globals. Because these globals are not shared between threads
// these relocation need to run on every thread.
void Writer::createApplyGlobalRelocationsFunction() {
  // First write the body's contents to a string.
  std::string bodyContent;
  {
    raw_string_ostream os(bodyContent);
    writeUleb128(os, 0, "num locals");
    out.globalSec->generateRelocationCode(os, false);
    writeU8(os, WASM_OPCODE_END, "END");
  }

  createFunction(ctx.sym.applyGlobalRelocs, bodyContent);
}

// Similar to createApplyGlobalRelocationsFunction but for
// TLS symbols.  This cannot be run during the start function
// but must be delayed until __wasm_init_tls is called.
void Writer::createApplyGlobalTLSRelocationsFunction() {
  // First write the body's contents to a string.
  std::string bodyContent;
  {
    raw_string_ostream os(bodyContent);
    writeUleb128(os, 0, "num locals");
    out.globalSec->generateRelocationCode(os, true);
    writeU8(os, WASM_OPCODE_END, "END");
  }

  createFunction(ctx.sym.applyGlobalTLSRelocs, bodyContent);
}

// Create synthetic "__wasm_call_ctors" function based on ctor functions
// in input object.
void Writer::createCallCtorsFunction() {
  // If __wasm_call_ctors isn't referenced, there aren't any ctors, don't
  // define the `__wasm_call_ctors` function.
  if (!ctx.sym.callCtors->isLive() && initFunctions.empty())
    return;

  // First write the body's contents to a string.
  std::string bodyContent;
  {
    raw_string_ostream os(bodyContent);
    writeUleb128(os, 0, "num locals");

    // Call constructors
    for (const WasmInitEntry &f : initFunctions) {
      writeU8(os, WASM_OPCODE_CALL, "CALL");
      writeUleb128(os, f.sym->getFunctionIndex(), "function index");
      for (size_t i = 0; i < f.sym->signature->Returns.size(); i++) {
        writeU8(os, WASM_OPCODE_DROP, "DROP");
      }
    }

    writeU8(os, WASM_OPCODE_END, "END");
  }

  createFunction(ctx.sym.callCtors, bodyContent);
}

// Create a wrapper around a function export which calls the
// static constructors and destructors.
void Writer::createCommandExportWrapper(uint32_t functionIndex,
                                        DefinedFunction *f) {
  // First write the body's contents to a string.
  std::string bodyContent;
  {
    raw_string_ostream os(bodyContent);
    writeUleb128(os, 0, "num locals");

    // Call `__wasm_call_ctors` which call static constructors (and
    // applies any runtime relocations in Emscripten-style PIC mode)
    if (ctx.sym.callCtors->isLive()) {
      writeU8(os, WASM_OPCODE_CALL, "CALL");
      writeUleb128(os, ctx.sym.callCtors->getFunctionIndex(), "function index");
    }

    // Call the user's code, leaving any return values on the operand stack.
    for (size_t i = 0; i < f->signature->Params.size(); ++i) {
      writeU8(os, WASM_OPCODE_LOCAL_GET, "local.get");
      writeUleb128(os, i, "local index");
    }
    writeU8(os, WASM_OPCODE_CALL, "CALL");
    writeUleb128(os, functionIndex, "function index");

    // Call the function that calls the destructors.
    if (DefinedFunction *callDtors = ctx.sym.callDtors) {
      writeU8(os, WASM_OPCODE_CALL, "CALL");
      writeUleb128(os, callDtors->getFunctionIndex(), "function index");
    }

    // End the function, returning the return values from the user's code.
    writeU8(os, WASM_OPCODE_END, "END");
  }

  createFunction(f, bodyContent);
}

void Writer::createInitTLSFunction() {
  std::string bodyContent;
  {
    raw_string_ostream os(bodyContent);

    OutputSegment *tlsSeg = nullptr;
    for (auto *seg : segments) {
      if (seg->name == ".tdata") {
        tlsSeg = seg;
        break;
      }
    }

    writeUleb128(os, 0, "num locals");
    if (tlsSeg) {
      writeTLSReservations(os);
      writeU8(os, WASM_OPCODE_LOCAL_GET, "local.get");
      writeUleb128(os, 0, "TLS base argument");
      writeSetTLSBase(ctx, os);

      // memory.init checks the destination using its zero background while
      // the objects are reserved. The passive segment includes .tbss bytes.
      writeU8(os, WASM_OPCODE_LOCAL_GET, "local.get");
      writeUleb128(os, 0, "local index");

      writeI32Const(os, 0, "segment offset");

      writeI32Const(os, tlsSeg->size, "memory region size");

      writeU8(os, WASM_OPCODE_MISC_PREFIX, "bulk-memory prefix");
      writeUleb128(os, WASM_OPCODE_MEMORY_INIT, "MEMORY.INIT");
      writeUleb128(os, tlsSeg->index, "segment index immediate");
      writeU8(os, 0, "memory index immediate");

    }

    if (ctx.sym.applyTLSRelocs) {
      writeU8(os, WASM_OPCODE_CALL, "CALL");
      writeUleb128(os, ctx.sym.applyTLSRelocs->getFunctionIndex(),
                   "function index");
    }

    if (ctx.sym.applyGlobalTLSRelocs) {
      writeU8(os, WASM_OPCODE_CALL, "CALL");
      writeUleb128(os, ctx.sym.applyGlobalTLSRelocs->getFunctionIndex(),
                   "function index");
    }
    writeTLSActivation(os, false);
    if (tlsSeg && !ctx.isPic && ctx.arg.allowLegacyTaggedTLS) {
      // The allocator tags the containing TLS block. Each instrumented TLS
      // object needs its own granule-aligned allocation tag after copying the
      // template, and before constructors or user code can observe it. Keep
      // padding and allocator metadata outside these symbol ranges untouched.
      std::vector<std::pair<uint64_t, uint64_t>> taggedTLS;
      for (InputFile *file : ctx.objectFiles) {
        for (Symbol *sym : file->getSymbols()) {
          auto *data = dyn_cast<DefinedData>(sym);
          if (!data || !data->isMemtag() || !data->isTLS() ||
              data->isDiscarded() || !data->isLive() || !data->segment)
            continue;
          taggedTLS.push_back({data->getOutputSegmentOffset(), data->getSize()});
        }
      }
      llvm::sort(taggedTLS);
      taggedTLS.erase(llvm::unique(taggedTLS), taggedTLS.end());
      for (auto [offset, size] : taggedTLS) {
        if (!size)
          continue;
        if ((offset | size) & 15 || offset > tlsSeg->size ||
            size > tlsSeg->size - offset) {
          error("invalid granule-aligned MTE TLS symbol range");
          continue;
        }
        writeU8(os, WASM_OPCODE_LOCAL_GET, "local.get");
        writeUleb128(os, 0, "TLS base argument");
        writePtrConst(os, offset, ctx.arg.is64.value_or(false), "TLS object offset");
        writeU8(os, ctx.arg.is64.value_or(false) ? WASM_OPCODE_I64_ADD
                                               : WASM_OPCODE_I32_ADD, "add");
        writePtrConst(os, size, ctx.arg.is64.value_or(false), "TLS object size");
        writeU8(os, 0xff, "WasmMTE prefix");
        writeUleb128(os, 0x0101002e, "memtag.randomstore packed opcode");
        writeUleb128(os, 0, "linear memory index");
        writeU8(os, WASM_OPCODE_DROP, "drop tagged address");
      }
    }
    // Passive TLS data contains raw pointer constants for every new thread.
    // Retag these private slots after copying the template and applying relocs.
    if (tlsSeg)
      writeMemtagRelocations(os, true);
    writeU8(os, WASM_OPCODE_END, "end function");
  }

  createFunction(ctx.sym.initTLS, bodyContent);
}

// Populate InitFunctions vector with init functions from all input objects.
// This is then used either when creating the output linking section or to
// synthesize the "__wasm_call_ctors" function.
void Writer::calculateInitFunctions() {
  if (!ctx.arg.relocatable && !ctx.sym.callCtors->isLive())
    return;

  for (ObjFile *file : ctx.objectFiles) {
    const WasmLinkingData &l = file->getWasmObj()->linkingData();
    for (const WasmInitFunc &f : l.InitFunctions) {
      FunctionSymbol *sym = file->getFunctionSymbol(f.Symbol);
      // comdat exclusions can cause init functions be discarded.
      if (sym->isDiscarded() || !sym->isLive())
        continue;
      if (sym->signature->Params.size() != 0)
        error("constructor functions cannot take arguments: " + toString(*sym));
      LLVM_DEBUG(dbgs() << "initFunctions: " << toString(*sym) << "\n");
      initFunctions.emplace_back(WasmInitEntry{sym, f.Priority});
    }
  }

  // Sort in order of priority (lowest first) so that they are called
  // in the correct order.
  llvm::stable_sort(initFunctions,
                    [](const WasmInitEntry &l, const WasmInitEntry &r) {
                      return l.priority < r.priority;
                    });
}

void Writer::createSyntheticSections() {
  out.dylinkSec = make<DylinkSection>();
  out.typeSec = make<TypeSection>();
  out.importSec = make<ImportSection>();
  out.functionSec = make<FunctionSection>();
  out.tableSec = make<TableSection>();
  out.memorySec = make<MemorySection>();
  out.tagSec = make<TagSection>();
  out.globalSec = make<GlobalSection>();
  out.exportSec = make<ExportSection>();
  out.startSec = make<StartSection>();
  out.elemSec = make<ElemSection>();
  out.producersSec = make<ProducersSection>();
  out.targetFeaturesSec = make<TargetFeaturesSection>();
  out.buildIdSec = make<BuildIdSection>();
}

void Writer::createSyntheticSectionsPostLayout() {
  out.dataCountSec = make<DataCountSection>(segments);
  out.linkingSec = make<LinkingSection>(initFunctions, segments);
  out.nameSec = make<NameSection>(segments);
}

void Writer::run() {
  // For PIC code the table base is assigned dynamically by the loader.
  // For non-PIC, we start at 1 so that accessing table index 0 always traps.
  if (!ctx.isPic && ctx.sym.tableBase)
    setGlobalPtr(cast<DefinedGlobal>(ctx.sym.tableBase), ctx.arg.tableBase);

  log("-- createOutputSegments");
  createOutputSegments();
  if (!layoutManagedTLS())
    return;
  log("-- createSyntheticSections");
  createSyntheticSections();
  out.memorySec->collectContracts();
  if (errorCount())
    return;
  log("-- layoutMemory");
  layoutMemory();

  if (!ctx.arg.relocatable) {
    // Create linker synthesized __start_SECNAME/__stop_SECNAME symbols
    // This has to be done after memory layout is performed.
    for (const OutputSegment *seg : segments) {
      addStartStopSymbols(seg);
    }
  }

  for (auto &pair : ctx.arg.exportedSymbols) {
    Symbol *sym = symtab->find(pair.first());
    if (sym && sym->isDefined())
      sym->forceExport = true;
  }

  // Delay reporting errors about explicit exports until after
  // addStartStopSymbols which can create optional symbols.
  for (auto &name : ctx.arg.requiredExports) {
    Symbol *sym = symtab->find(name);
    if (!sym || !sym->isDefined()) {
      if (ctx.arg.unresolvedSymbols == UnresolvedPolicy::ReportError)
        error(Twine("symbol exported via --export not found: ") + name);
      if (ctx.arg.unresolvedSymbols == UnresolvedPolicy::Warn)
        warn(Twine("symbol exported via --export not found: ") + name);
    }
  }

  log("-- populateTargetFeatures");
  populateTargetFeatures();

  // When outputting PIC code each segment lives at at fixes offset from the
  // `__memory_base` import.  Unless we support the extended const expression we
  // can't do addition inside the constant expression, so we much combine the
  // segments into a single one that can live at `__memory_base`.
  if (ctx.isPic && !ctx.arg.extendedConst) {
    log("-- combineActiveOutputSegments");
    combineActiveOutputSegments();
  }

  log("-- createSyntheticSectionsPostLayout");
  createSyntheticSectionsPostLayout();
  log("-- populateProducers");
  populateProducers();
  log("-- calculateImports");
  calculateImports();
  log("-- scanRelocations");
  scanRelocations();
  log("-- finalizeIndirectFunctionTable");
  finalizeIndirectFunctionTable();
  log("-- createSyntheticInitFunctions");
  createSyntheticInitFunctions();
  log("-- assignIndexes");
  assignIndexes();
  log("-- calculateInitFunctions");
  calculateInitFunctions();

  if (!ctx.arg.relocatable) {
    // Create linker synthesized functions
    if (ctx.sym.applyGlobalRelocs) {
      createApplyGlobalRelocationsFunction();
    }
    if (ctx.sym.applyTLSRelocs) {
      createApplyTLSRelocationsFunction();
    }
    if (ctx.sym.applyGlobalTLSRelocs) {
      createApplyGlobalTLSRelocationsFunction();
    }
    if (ctx.sym.initMemory) {
      createInitMemoryFunction();
    }
    createStartFunction();

    createCallCtorsFunction();

    // Create export wrappers for commands if needed.
    //
    // If the input contains a call to `__wasm_call_ctors`, either in one of
    // the input objects or an explicit export from the command-line, we
    // assume ctors and dtors are taken care of already.
    if (!ctx.arg.relocatable && !ctx.isPic &&
        !ctx.sym.callCtors->isUsedInRegularObj &&
        !ctx.sym.callCtors->isExported()) {
      log("-- createCommandExportWrappers");
      createCommandExportWrappers();
    }
  }

  if (ctx.sym.initTLS && ctx.sym.initTLS->isLive()) {
    log("-- createInitTLSFunction");
    createInitTLSFunction();
  }
  createTLSContextFunctions();

  if (errorCount())
    return;

  log("-- calculateTypes");
  calculateTypes();
  log("-- calculateExports");
  calculateExports();
  log("-- calculateCustomSections");
  calculateCustomSections();
  log("-- populateSymtab");
  populateSymtab();
  log("-- checkImportExportTargetFeatures");
  checkImportExportTargetFeatures();
  log("-- addSections");
  addSections();

  if (errorHandler().verbose) {
    log("Defined Functions: " + Twine(out.functionSec->inputFunctions.size()));
    log("Defined Globals  : " + Twine(out.globalSec->numGlobals()));
    log("Defined Tags     : " + Twine(out.tagSec->inputTags.size()));
    log("Defined Tables   : " + Twine(out.tableSec->inputTables.size()));
    log("Function Imports : " +
        Twine(out.importSec->getNumImportedFunctions()));
    log("Global Imports   : " + Twine(out.importSec->getNumImportedGlobals()));
    log("Tag Imports      : " + Twine(out.importSec->getNumImportedTags()));
    log("Table Imports    : " + Twine(out.importSec->getNumImportedTables()));
  }

  createHeader();
  log("-- finalizeSections");
  finalizeSections();

  log("-- writeMapFile");
  writeMapFile(outputSections);

  log("-- openFile");
  openFile();
  if (errorCount())
    return;

  writeHeader();

  log("-- writeSections");
  writeSections();
  writeBuildId();
  if (errorCount())
    return;

  if (Error e = buffer->commit())
    fatal("failed to write output '" + buffer->getPath() +
          "': " + toString(std::move(e)));
}

// Open a result file.
void Writer::openFile() {
  log("writing: " + ctx.arg.outputFile);

  Expected<std::unique_ptr<FileOutputBuffer>> bufferOrErr =
      FileOutputBuffer::create(ctx.arg.outputFile, fileSize,
                               FileOutputBuffer::F_executable);

  if (!bufferOrErr)
    error("failed to open " + ctx.arg.outputFile + ": " +
          toString(bufferOrErr.takeError()));
  else
    buffer = std::move(*bufferOrErr);
}

void Writer::createHeader() {
  raw_string_ostream os(header);
  writeBytes(os, WasmMagic, sizeof(WasmMagic), "wasm magic");
  writeU32(os, WasmVersion, "wasm version");
  fileSize += header.size();
}

// Examine selected archive/LTO definitions after garbage collection and
// segment layout. Exact aliases share a token. Distinct objects must own
// distinct granules, including in the main thread's static manifest.
bool Writer::layoutManagedTLS() {
  if (ctx.arg.relocatable || !ctx.arg.isMultithreaded() ||
      ctx.arg.allowLegacyTaggedTLS)
    return true;
  auto *runtime = symtab->find("__wasilibc_copy_managed_tls_v1");
  const OutputSegment *tls = nullptr;
  for (InputFile *file : ctx.objectFiles)
    for (Symbol *sym : file->getSymbols()) {
      auto *data = dyn_cast<DefinedData>(sym);
      if (!data || !data->isLive() || data->isDiscarded() || !data->segment ||
          !data->isTLS() || !data->isMemtag() || !data->getSize())
        continue;
      if (!ctx.arg.sharedMemory || ctx.isPic || ctx.arg.libcallThreadContext ||
          ctx.arg.cooperativeThreading || !isa_and_nonnull<DefinedFunction>(runtime) ||
          !runtime->isLive() || !runtime->getFile() || runtime->isWeak()) {
        error("--require-managed-tls: live tagged thread-local object " +
              toString(*data) + " requires a dedicated TLS allocation and "
              "retirement contract (static WASI threads, libc ABI v1)");
        return false;
      }
      tls = data->segment->outputSeg;
      uint64_t offset = data->getOutputSegmentOffset(), size = data->getSize();
      if (!tls || !tls->isTLS() || tls->alignment < 4 || tls->alignment >= 32 ||
          ((offset | size) & 15) || data->value > data->segment->getSize() ||
          size > data->segment->getSize() - data->value ||
          offset > tls->size || size > tls->size - offset) {
        error("--require-managed-tls: invalid TLS object extent for " +
              toString(*data));
        return false;
      }
      managedTLS.emplace_back(offset, size);
    }
  if (!tls)
    return true;

  // Check the child entry path as well as the copy routine. A mixture of new
  // CRT objects and an older pthread archive cannot establish quiescence.
  if (const auto *entry = symtab->find("wasi_thread_start");
      entry && entry->isLive() && entry->isDefined()) {
    const auto *release = symtab->find("__wasilibc_release_managed_thread_v1");
    if (!isa_and_nonnull<DefinedFunction>(release) || !release->isLive() ||
        release->isWeak() || !release->getFile() || !ctx.sym.retireTLS->isLive() ||
        !ctx.sym.installTLS->isLive()) {
      error("--require-managed-tls: thread entry requires the managed pthread "
            "allocation and retirement ABI v1");
      return false;
    }
  }

  llvm::sort(managedTLS);
  managedTLS.erase(llvm::unique(managedTLS), managedTLS.end());
  uint64_t end = 0;
  for (auto [offset, size] : managedTLS) {
    if (offset < end) {
      error("--require-managed-tls: overlapping TLS object extents");
      return false;
    }
    end = offset + size;
  }
  // Reserve storage for original tokens. Retirement must never manufacture a
  // token by looking up a new tag at a stale address.
  unsigned ptrSize = ctx.arg.is64.value_or(false) ? 8 : 4;
  tlsTokensOffset = alignTo(uint64_t(tls->size), ptrSize);
  tlsAllocationSize = tlsTokensOffset + uint64_t(managedTLS.size()) * ptrSize;
  if (tlsAllocationSize > UINT32_MAX) {
    error("--require-managed-tls: TLS template and token storage exceed 4 GiB");
    return false;
  }
  return true;
}

void Writer::writeTLSReservations(raw_ostream &os) {
  bool is64 = ctx.arg.is64.value_or(false);
  uint64_t slot = tlsTokensOffset;
  for (auto [offset, size] : managedTLS) {
    writeTLSAddress(os, slot);
    writeTLSAddress(os, offset);
    writePtrConst(os, size, is64, "TLS object extent");
    writeMemtagOp(os, 0x42); // reserve
    writeU8(os, is64 ? WASM_OPCODE_I64_STORE : WASM_OPCODE_I32_STORE, "store token");
    writeMemArg(os, is64 ? 3 : 2, 0);
    slot += is64 ? 8 : 4;
  }
}

void Writer::writeTLSActivation(raw_ostream &os, bool retire) {
  bool is64 = ctx.arg.is64.value_or(false);
  uint64_t slot = tlsTokensOffset;
  for (const auto &span : managedTLS) {
    writeTLSAddress(os, slot);
    writeU8(os, is64 ? 0x29 : 0x28, "load original token");
    writeMemArg(os, is64 ? 3 : 2, 0);
    writePtrConst(os, span.second, is64, "TLS object extent");
    writeMemtagOp(os, retire ? 0x44 : 0x43); // release or activate
    writeU8(os, WASM_OPCODE_DROP, "drop");
    slot += is64 ? 8 : 4;
  }
}

void Writer::createTLSContextFunctions() {
  if (ctx.sym.retireTLS && ctx.sym.retireTLS->isLive()) {
    std::string body;
    raw_string_ostream os(body);
    writeUleb128(os, 0, "num locals");
    writeTLSActivation(os, true);
    writeU8(os, WASM_OPCODE_END, "end");
    createFunction(ctx.sym.retireTLS, body);
  }
  if (ctx.sym.installTLS && ctx.sym.installTLS->isLive()) {
    std::string body;
    raw_string_ostream os(body);
    writeUleb128(os, 0, "num locals");
    writeU8(os, WASM_OPCODE_LOCAL_GET, "local.get");
    writeUleb128(os, 0, "TLS base argument");
    writeSetTLSBase(ctx, os);
    if (ctx.sym.applyGlobalTLSRelocs) {
      writeU8(os, WASM_OPCODE_CALL, "call");
      writeUleb128(os, ctx.sym.applyGlobalTLSRelocs->getFunctionIndex(),
                   "install per-instance TLS globals");
    }
    writeU8(os, WASM_OPCODE_END, "end");
    createFunction(ctx.sym.installTLS, body);
  }
}

void writeResult() { Writer().run(); }

} // namespace lld::wasm
