module betterc_guest;

version (WROSWasmMTE)
{
    import wasm_tags : pointerTag, tagStatus;
    private __gshared uint globalReading;
}

extern(C) uint wros_main() nothrow @nogc
{
    uint[3] data = [13, 29, 1];
    auto result = data[0] + data[1] + data[2];
    version (WROSWasmMTE)
    {
        globalReading = result;
        bool enabled = tagStatus(0) != 0;
        if ((pointerTag(0, &globalReading) != 0) != enabled ||
            (pointerTag(0, &data[0]) != 0) != enabled)
            return 1;
    }
    return result != 43;
}
