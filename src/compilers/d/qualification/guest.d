module guest;

import core.memory : GC;

version (WROSWasmMTE)
{
    import core.stdc.stdio : printf;
    import wasm_tags : pointerTag, tagStatus;
    private __gshared int globalReading;

    private extern(C) void* __wros_d_pool_map(size_t bytes) nothrow @nogc;
    private extern(C) int __wros_d_pool_unmap(void* base, size_t bytes) nothrow @nogc;

    // Split one retired arena into two live ranges. Their union must still
    // cover the original arena and writes at both ends must stay independent.
    private bool recycledPools()
    {
        enum unit = 65536;
        auto whole = cast(ubyte*)__wros_d_pool_map(3 * unit);
        if (whole is null)
            return false;
        foreach (page; 0 .. 3)
        {
            whole[page * unit] = 11;
            whole[(page + 1) * unit - 1] = 13;
        }
        if (__wros_d_pool_unmap(whole, 3 * unit))
            return false;
        auto large = cast(ubyte*)__wros_d_pool_map(2 * unit);
        if (large is null)
            return false;
        scope (exit) __wros_d_pool_unmap(large, 2 * unit);
        auto small = cast(ubyte*)__wros_d_pool_map(unit);
        if (small is null)
            return false;
        scope (exit) __wros_d_pool_unmap(small, unit);
        auto first = cast(size_t)whole;
        if (!((cast(size_t)large == first && cast(size_t)small == first + 2 * unit) ||
              (cast(size_t)small == first && cast(size_t)large == first + unit)))
            return false;
        if (large[0] || large[unit - 1] || large[unit] || large[2 * unit - 1] ||
            small[0] || small[unit - 1])
            return false;
        large[0] = 19;
        large[2 * unit - 1] = 23;
        small[0] = 29;
        small[unit - 1] = 31;
        auto narrow = cast(ubyte*)__wros_d_pool_map(4097);
        if (narrow is null)
            return false;
        scope (exit) __wros_d_pool_unmap(narrow, 4097);
        narrow[4096] = 37;
        return !(cast(size_t)narrow & 4095) && narrow[4096] == 37 &&
            large[0] == 19 && large[2 * unit - 1] == 23 &&
            small[0] == 29 && small[unit - 1] == 31;
    }
}
else
{
    import std.stdio : writeln;
    import std.zlib : adler32, crc32;
}

private class Reading
{
    int value;
    this(int value) { this.value = value; }
}

pragma(inline, false)
private Reading allocateReading(int value)
{
    return new Reading(value);
}

// GC queries on an interior pointer must return the full pointer to its owner.
private bool interiorQueries(size_t bytes)
{
    auto base = cast(ubyte*)GC.malloc(bytes);
    if (base is null)
        return false;
    scope (exit) GC.free(base);
    foreach (offset; [size_t(0), bytes / 2, bytes - 1])
    {
        auto info = GC.query(base + offset);
        if (cast(size_t)info.base != cast(size_t)base || info.size < bytes ||
            cast(size_t)GC.addrOf(base + offset) != cast(size_t)base)
            return false;
    }
    return true;
}

// Keep three independent heap references live through collection and unwinding.
pragma(inline, false)
private bool retainReadings(int seed)
{
    auto left = allocateReading(seed);
    auto middle = allocateReading(seed + 1);
    auto right = allocateReading(seed + 2);
    try
    {
        GC.collect();
        throw new Exception("collected readings");
    }
    catch (Exception error)
    {
        if (error.msg != "collected readings")
            return false;
        GC.collect();
    }
    foreach (i; 0 .. 24)
    {
        auto another = allocateReading(i);
        if (another.value != i)
            return false;
    }
    return left.value == seed && middle.value == seed + 1 && right.value == seed + 2;
}

int main()
{
    version (WROSWasmMTE)
        if (!recycledPools())
            return 7;
    if (!interiorQueries(32) || !interiorQueries(8192) ||
        GC.addrOf(null) !is null || GC.query(null).base !is null)
        return 8;
    auto reading = new Reading(43);
    GC.collect();
    try
    {
        throw new Exception("guest EH");
    }
    catch (Exception error)
    {
        if (error.msg != "guest EH")
            return 1;
    }

    if (reading.value != 43 || !retainReadings(reading.value))
        return 2;

    version (WROSWasmMTE)
    {
        int localReading = reading.value;
        globalReading = localReading;
        auto stackTag = cast(uint)pointerTag(0, &localReading);
        auto globalTag = cast(uint)pointerTag(0, &globalReading);
        auto heapTag = cast(uint)pointerTag(0, cast(void*)reading);
        printf("D guest %d tags stack=%u global=%u heap=%u\n",
               globalReading, stackTag, globalTag, heapTag);
        bool enabled = tagStatus(0) != 0;
        if ((stackTag != 0) != enabled || (globalTag != 0) != enabled ||
            (heapTag != 0) != enabled)
            return 3;
    }
    else
    {
        if (crc32(0, "guest") != 0xacb79a35 || adler32(1, "guest") != 0x06650229)
            return 4;
        writeln("D guest ", reading.value);
    }
    return 0;
}
