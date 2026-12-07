module cleanup;

import core.memory : GC;
import std.stdio : writeln;

pragma(inline, false)
int useFrame(ubyte[] frame, int input) {
    frame[0] = cast(ubyte)input;
    if (input % 2 != 0) {
        GC.collect();
        throw new Exception("unwind with a live tagged frame");
    }
    return frame[0];
}

pragma(inline, false)
int parentFrame(int input, ref int cleaned) {
    ubyte[32] frame;
    scope(exit) {
        cleaned += frame[0];
    }
    return useFrame(frame[], input);
}

int main() {
    int cleaned;
    int returned;
    int thrown;
    foreach (input; 1 .. 25) {
        try {
            returned += parentFrame(input, cleaned);
        } catch (Exception) {
            ++thrown;
        }
    }
    if (cleaned != 300 || returned != 156 || thrown != 12) {
        return 1;
    }
    writeln("d-eh-cleanup proof=", cleaned, ",", returned, ",", thrown);
    return 0;
}
