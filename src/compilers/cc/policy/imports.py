"""Inspect final Wasm imports without instantiating a guest. Derived from the UlteSoft SDK binary reader."""
import re


# Legacy WIT lowering uses package:interface/name with an optional version.
WIT_INTERFACE = re.compile(r"^(?:\[export\])?[a-z][a-z0-9-]*:[a-z][a-z0-9-]*/[a-z][a-z0-9-]*(?:[@#/]|$)")

HEAPS={0x69:'exn',0x6a:'array',0x6b:'struct',0x6c:'i31',0x6d:'eq',0x6e:'any',
       0x6f:'extern',0x70:'func',0x71:'none',0x72:'noextern',0x73:'nofunc',0x74:'noexn'}
VALUES={0x7f:'i32',0x7e:'i64',0x7d:'f32',0x7c:'f64',0x7b:'v128',0x70:'funcref',0x6f:'externref'}
# Match the VM's default parser.limit.codesec_codes for local function types.
MAX_FUNCTION_DEFINITIONS = 1 << 18


def memory_page_limit(bits, ignored, tagged, shift):
    """Largest representable page count for a Wasm memory declaration."""
    if bits not in (32, 64) or not 0 <= ignored < bits or (tagged and ignored < 4):
        raise ValueError("invalid WasmADM or WasmMTE memory declaration")
    if shift not in (0, 16):
        raise ValueError("invalid Wasm page size")
    domain = min(bits - ignored, 48) if tagged and bits == 64 else bits - ignored
    return min((1 << domain) >> shift, (1 << bits) - 1)


def secondary_memory(width, adm, flags, shift, minimum, maximum):
    """One explicitly bounded local memory after the existing memories."""
    tagged = bool(flags & 1)
    limit = memory_page_limit(width, adm, tagged, shift)
    if flags & ~3 or not 0 <= minimum <= maximum <= limit:
        raise ValueError("invalid secondary memory flags or page limits")
    return dict(width=width, adm_bits=adm, tagged=tagged, page_shift=shift,
                shared=bool(flags & 2), minimum=minimum, maximum=maximum)


class Reader:
    """Consume a bounded section; reject truncated fields before advancing."""
    def __init__(self,data):
        self.data=memoryview(data);self.position=0

    def take(self,size):
        """Return exactly size bytes without reading outside this section."""
        if size<0 or size>len(self.data)-self.position:raise ValueError('truncated Wasm field')
        result=self.data[self.position:self.position+size];self.position+=size;return result

    def byte(self):
        """Read one byte; a missing byte is never interpreted as zero."""
        return self.take(1)[0]

    def uint(self,bits=32):
        """Read a width-bounded unsigned LEB field, including legal padding."""
        value=0
        for index in range((bits+6)//7):
            part=self.byte();value|=(part&127)<<(index*7)
            if not part&128:
                if value>=1<<bits:raise ValueError('Wasm LEB value exceeds its width')
                return value
        raise ValueError('unterminated/overwide Wasm LEB field')

    def count(self, limit=100000):
        """Read a vector count bounded by remaining bytes and work budget."""
        result=self.uint()
        if result>limit or result>len(self.data)-self.position:
            raise ValueError('Wasm vector exceeds section/work bound')
        return result

    def name(self):
        """Decode an exact UTF-8 module/field name with a bounded byte length."""
        return bytes(self.take(self.uint())).decode('utf-8','strict')

    def sint(self,bits=33):
        """Read a signed width-bounded LEB, retaining legal padded sign extension."""
        value=0
        for index in range((bits+6)//7):
            part=self.byte();value|=(part&127)<<(index*7)
            if not part&128:
                if part&64:value-=1<<((index+1)*7)
                if not -(1<<(bits-1))<=value<(1<<(bits-1)):
                    raise ValueError('signed Wasm LEB value exceeds its width')
                return value
        raise ValueError('unterminated/overwide signed Wasm LEB field')

    def value(self,first=None):
        """Read numeric/GC reference syntax; keep references distinct from numbers.

        Heap indices can be forward references within a recursive group. Their
        actual validity/subtyping remains the full validator's responsibility.
        No GC/reference type can become an i32/i64 ROS argument by inspection.
        """
        value=self.byte() if first is None else first
        if value in VALUES:return VALUES[value]
        if value in HEAPS:return 'ref null '+HEAPS[value]
        if value in (0x63,0x64):
            heap=self.sint(33)
            if heap<0:
                if heap+128 not in HEAPS:raise ValueError('unknown abstract Wasm heap type')
                label=HEAPS[heap+128]
            else:label='#'+str(heap)
            return ('ref null ' if value==0x63 else 'ref ')+label
        raise ValueError('advanced Wasm value type is unsupported by this inspector')

    def field(self):
        """Consume one struct/array storage field, including packed i8/i16."""
        value=self.byte()
        if value not in (0x77,0x78):self.value(value)
        if self.byte()>1:raise ValueError('invalid Wasm field mutability')

    def subtype(self,first=None):
        """Return an exact function signature or None for a non-function type.

        Follow the WebAssembly 3.0 binary type grammar, not a scan for 0x60.
        https://webassembly.github.io/spec/core/binary/types.html
        Shared-type/continuation and future type extensions refuse explicitly.
        """
        kind=self.byte() if first is None else first
        if kind in (0x4f,0x50):
            for _ in range(self.count()):self.uint()
            kind=self.byte()
        if kind==0x60:
            params=[self.value() for _ in range(self.count())]
            results=[self.value() for _ in range(self.count())]
            return params,results
        if kind==0x5f:
            for _ in range(self.count()):self.field()
            return None
        if kind==0x5e:self.field();return None
        raise ValueError('unsupported Wasm composite/subtype encoding')

    def types(self):
        """Flatten recursive groups without dropping struct/array index slots.

        Expanded indices share a 100000-entry bound across all groups. This
        is a one-pass bounded syntax reader, never a recursive type expander.
        """
        result=[]
        for _ in range(self.count()):
            kind=self.byte()
            if kind==0x4e:
                count=self.count()
                if count>100000-len(result):raise ValueError('expanded Wasm type budget exceeded')
                for _ in range(count):result.append(self.subtype())
            else:
                if len(result)>=100000:raise ValueError('expanded Wasm type budget exceeded')
                result.append(self.subtype(kind))
        return result

    def limits(self, *, memory, layouts=None):
        """Read a typed table or memory declaration, preserving the ADM geometry."""
        flags = self.byte()
        if flags & ~(0x3f if memory else 0x05):
            raise ValueError("unsupported Wasm limits flags")
        bits = 64 if flags & 4 else 32
        ignored = self.byte() if flags & 0x10 else 0
        tagged = bool(flags & 0x20)
        if ignored >= bits or (tagged and ignored < 4):
            raise ValueError("invalid WasmADM or WasmMTE memory declaration")
        minimum = self.uint(64)
        maximum = self.uint(64) if flags & 1 else None
        shift = self.uint() if flags & 8 else 16
        if shift not in (0, 16) or (flags & 2 and maximum is None):
            raise ValueError("invalid Wasm page size or shared memory limits")
        limit = memory_page_limit(bits, ignored, tagged, shift) if memory else (1 << bits) - 1
        if minimum > limit or maximum is not None and not minimum <= maximum <= limit:
            raise ValueError("Wasm limits exceed the declared address domain")
        if memory and layouts is not None:
            layouts.append((bits, ignored, tagged, shift))
        return flags, minimum, maximum

    def end(self):
        """Require complete consumption of a parsed section."""
        if self.position!=len(self.data):raise ValueError('trailing bytes in parsed Wasm section')


CORE_HEADER = b'\0asm\1\0\0\0'


def require_core(reader):
    header = bytes(reader.take(8))
    if header != CORE_HEADER:
        if header[:4] == b'\0asm' and header[6:8] == b'\1\0':
            raise ValueError("WebAssembly Component Model binaries are prohibited by the SDK")
        raise ValueError("expected a WebAssembly core binary")


def reject_component_name(name):
    # Reserve structural interface names only. Ordinary data and debug strings
    # can contain arbitrary text without changing a core module's ABI.
    if (name.startswith(("wasi:", "cm32p2", "cm32p3", "cabi_", "canonical_abi"))
            or name.startswith(("[resource-new]", "[resource-drop]", "[resource-rep]", "[async-lower]", "[async-lift]"))
            or WIT_INTERFACE.match(name)
            or name in ("wasip2", "wasip3", "wasi_snapshot_preview2", "wasi_snapshot_preview3")):
        raise ValueError("WASI P2/P3 and Component Model interfaces are prohibited: " + name)


def inspect(data, *, memory_limits=False, memory_types=None, memory_layouts=None, defined_function_exports=None,
            defined_memory_exports=None, memory_details=False, owned_memories=None,
            all_memories=None, memory_export_indices=None):
    """Return imports and optionally collect signatures of locally defined function exports."""
    source=Reader(data)
    require_core(source)
    types=[];imports=[];seen=set()
    function_types=[];imported_functions=0;export_names=set()
    memories = []
    imported_memories = 0

    def read_memory(body):
        geometry = []
        flags, minimum, maximum = body.limits(memory=True, layouts=geometry)
        width, adm, tagged, shift = geometry[0]
        if memory_layouts is not None:
            memory_layouts.extend(geometry)
        if memory_types is not None:
            memory_types.append(width)
        detail = dict(width=width, adm_bits=adm, tagged=tagged, page_shift=shift,
                      shared=bool(flags & 2), minimum=minimum, maximum=maximum)
        memories.append(detail)
        if all_memories is not None:
            all_memories.append(detail)
        return (flags, minimum, maximum), detail

    while source.position<len(source.data):
        section=source.byte();body=Reader(source.take(source.uint()))
        if section in (1,2,5,7) or (section==3 and defined_function_exports is not None):
            if section in seen:raise ValueError('duplicate type/import/memory/export section')
            seen.add(section)
        if section==0:
            custom = body.name()
            if custom.startswith("component-type") or custom == "component-name":
                raise ValueError("Component Model custom sections are prohibited: " + custom)
        elif section==5:
            for _ in range(body.count()):
                index = len(memories)
                _, detail = read_memory(body)
                if owned_memories is not None:
                    owned_memories.append((index, detail["maximum"]))
            body.end()
        elif section==7:
            for _ in range(body.count()):
                name=body.name()
                reject_component_name(name)
                kind,index=body.byte(),body.uint()
                if defined_function_exports is not None or defined_memory_exports is not None or memory_export_indices is not None:
                    if name in export_names:raise ValueError("duplicate Wasm export name")
                    export_names.add(name)
                if kind == 2 and (defined_memory_exports is not None or memory_export_indices is not None):
                    if index >= len(memories):
                        raise ValueError("invalid memory export index")
                    if memory_export_indices is not None:
                        memory_export_indices[name] = index
                    if defined_memory_exports is not None and index >= imported_memories:
                        defined_memory_exports[name] = memories[index]
                if defined_function_exports is not None:
                    if kind==0 and index>=imported_functions:
                        local=index-imported_functions
                        if local>=len(function_types):raise ValueError("invalid function export index")
                        defined_function_exports[name]=types[function_types[local]]
            body.end()
        elif section==3 and defined_function_exports is not None:
            for _ in range(body.count(MAX_FUNCTION_DEFINITIONS)):
                index=body.uint()
                if index>=len(types) or types[index] is None:raise ValueError("invalid defined function type")
                function_types.append(index)
            body.end()
        elif section==1:
            types=body.types()
            body.end()
        elif section==2:
            for _ in range(body.count()):
                module,name,kind=body.name(),body.name(),body.byte()
                reject_component_name(module)
                reject_component_name(name)
                row={'module':module,'name':name,'kind':kind}
                if kind==0:
                    imported_functions+=1
                    index=body.uint()
                    if index>=len(types) or types[index] is None:
                        raise ValueError('function import type index is not an available function type')
                    row.update(params=types[index][0],results=types[index][1])
                elif kind==1:body.value();body.limits(memory=False)
                elif kind==2:
                    limits, detail = read_memory(body)
                    if memory_details:
                        row.update(index=imported_memories, memory=detail)
                    imported_memories += 1
                    if memory_limits:row['limits']=limits
                elif kind==3:
                    body.value()
                    if body.byte()>1:raise ValueError('invalid global mutability')
                elif kind==4:
                    if body.byte()!=0:raise ValueError('unknown tag attribute')
                    index=body.uint()
                    if index>=len(types) or types[index] is None:
                        raise ValueError('tag type index is not an available function type')
                else:raise ValueError('unknown Wasm import kind')
                imports.append(row)
            body.end()
    return imports


