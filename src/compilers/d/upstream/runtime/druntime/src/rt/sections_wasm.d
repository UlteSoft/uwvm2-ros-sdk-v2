module rt.sections_wasm;

version (WebAssembly):

import rt.minfo;

struct SectionGroup
{
    static int opApply(scope int delegate(ref SectionGroup) dg)
    {
        return dg(_sections);
    }

    static int opApplyReverse(scope int delegate(ref SectionGroup) dg)
    {
        return dg(_sections);
    }

    @property immutable(ModuleInfo*)[] modules() const nothrow @nogc
    {
        return _moduleGroup.modules;
    }

    @property ref inout(ModuleGroup) moduleGroup() inout return nothrow @nogc
    {
        return _moduleGroup;
    }

    @property inout(void[])[] gcRanges() inout return nothrow @nogc
    {
        return _gcRanges[];
    }
private:
    ModuleGroup _moduleGroup;
    void[][1] _gcRanges;
}

void initSections() nothrow @nogc
{
    auto mbeg = cast(immutable ModuleInfo**)&__start___minfo;
    auto mend = cast(immutable ModuleInfo**)&__stop___minfo;
    auto moduleCount = sectionBytes(mbeg, mend) / (immutable ModuleInfo*).sizeof;
    _sections.moduleGroup = ModuleGroup(mbeg[0 .. moduleCount]);

    // TODO: PIC support
    auto pbeg = cast(void*)&__global_base;
    auto pend = cast(void*)&__data_end;
    _sections._gcRanges[0] = pbeg[0 .. sectionBytes(pbeg, pend)];
}

version (WROSWasmMTE)
    private extern(C) ptrdiff_t __wros_d_memtag_distance(const void*, const void*) nothrow @nogc;

private ptrdiff_t sectionBytes(const void* first, const void* last) nothrow @nogc
{
    version (WROSWasmMTE)
    {
        // The end symbol can share an address with a separately tagged segment.
        return __wros_d_memtag_distance(first, last);
    }
    else
        return last - first;
}

void finiSections() nothrow @nogc
{
}

void[] initTLSRanges() nothrow @nogc
{
    return null;
}

void finiTLSRanges(void[] rng) nothrow @nogc
{
}

void scanTLSRanges(void[] rng, scope void delegate(void* pbeg, void* pend) nothrow dg) nothrow
{
    dg(rng.ptr, rng.ptr + rng.length);
}

private:

__gshared SectionGroup _sections;

extern(C)
{
    extern __gshared
    {
        void* __start___minfo;
        void* __stop___minfo;

        void* __global_base;
        void* __data_end;
    }
}
