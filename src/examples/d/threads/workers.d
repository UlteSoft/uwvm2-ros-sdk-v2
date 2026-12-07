/** Sum two independent batches using WASIp1 workers in a BetterC executable. */
module workers;

import core.stdc.stdio : puts;

extern (C) @nogc nothrow {
    alias Worker = void* function(void*) @nogc nothrow;
    int pthread_create(void** thread, const(void)* attributes, Worker work, void* context);
    int pthread_join(void* thread, void** result);
}

private struct Batch {
    uint[4] samples;
    uint total;
}

private extern (C) void* sum(void* context) @nogc nothrow {
    auto batch = cast(Batch*) context;
    foreach (sample; batch.samples)
        batch.total += sample;
    return null;
}

/** Join both workers before reading the totals from their caller-owned batches. */
extern (C) uint wros_main() @nogc nothrow {
    Batch first = Batch([1, 2, 3, 4]);
    Batch second = Batch([5, 6, 7, 8]);
    void* firstThread;
    void* secondThread;
    if (pthread_create(&firstThread, null, &sum, &first) != 0)
        return 1;
    if (pthread_create(&secondThread, null, &sum, &second) != 0) {
        pthread_join(firstThread, null);
        return 2;
    }
    int firstStatus = pthread_join(firstThread, null);
    int secondStatus = pthread_join(secondThread, null);
    if (firstStatus != 0 || secondStatus != 0 || first.total != 10 || second.total != 26)
        return 3;
    puts("D workers: 36");
    return 0;
}
