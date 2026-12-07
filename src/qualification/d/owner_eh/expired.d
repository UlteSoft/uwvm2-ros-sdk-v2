module expired;

import core.volatile : volatileLoad;

private __gshared ubyte* retained;

pragma(inline, false)
void keep(ubyte* pointer) nothrow {
    retained = pointer;
}

pragma(inline, false)
void unwindFrame() {
    ubyte[32] frame;
    frame[0] = 17;
    keep(frame.ptr);
    throw new Exception("unwind before checking the old tag");
}

int main() {
    try {
        unwindFrame();
    } catch (Exception) {
        return volatileLoad(retained) == 17 ? 0 : 1;
    }
    return 2;
}
