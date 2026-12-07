/** Run a D worker using the selected WASIp1 C sysroot's pthread ABI. */
module betterc_threads;

import core.atomic : atomicLoad, atomicOp;

extern (C) @nogc nothrow {
    alias Worker = void* function(void*) @nogc nothrow;
    int pthread_create(void** thread, const(void)* attributes, Worker work, void* context);
    int pthread_join(void* thread, void** result);
}

private shared uint result;
private uint localValue = 7;

private void* setAndCheckLocal(uint value) @nogc nothrow {
    if (localValue != 7)
        return cast(void*) 1;
    localValue = value;
    atomicOp!"+="(result, localValue);
    return localValue == value ? null : cast(void*) 1;
}

private extern (C) void* firstWorker(void*) @nogc nothrow {
    return setAndCheckLocal(21);
}

private extern (C) void* secondWorker(void*) @nogc nothrow {
    return setAndCheckLocal(35);
}

extern (C) uint wros_main() @nogc nothrow {
    if (localValue != 7)
        return 1;
    localValue = 42;
    void* first;
    void* second;
    if (pthread_create(&first, null, &firstWorker, null) != 0)
        return 2;
    if (pthread_create(&second, null, &secondWorker, null) != 0) {
        pthread_join(first, null);
        return 3;
    }
    void* firstStatus;
    void* secondStatus;
    int firstJoin = pthread_join(first, &firstStatus);
    int secondJoin = pthread_join(second, &secondStatus);
    return firstJoin != 0 || secondJoin != 0 || firstStatus || secondStatus ||
           localValue != 42 || atomicLoad(result) != 56;
}
