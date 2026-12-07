module yaml_bench;

import core.stdc.time : timespec;
import core.sys.posix.time : CLOCK_MONOTONIC, clock_gettime;
import dyaml : Loader;
import std.array : appender;
import std.conv : to;
import std.stdio : writeln;

long nanoseconds() {
    timespec now;
    if (clock_gettime(CLOCK_MONOTONIC, &now) != 0) return -1;
    return cast(long) now.tv_sec * 1_000_000_000 + now.tv_nsec;
}

string document() {
    auto output = appender!string();
    output.put("items:\n");
    foreach (id; 0 .. 24) {
        output.put("  - id: " ~ id.to!string ~ "\n    value: "
            ~ (2 * id + 5).to!string
            ~ "\n    label: 'robot'\n    coordinates: [-4, 10]\n    active: true\n");
    }
    return output.data;
}

int main() {
    auto input = document();
    foreach (batch; 0 .. 6) {
        auto begin = nanoseconds();
        long proof;
        foreach (repetition; 0 .. 12) {
            auto entries = Loader.fromString(input).load()["items"];
            foreach (i; 0 .. 24) {
                auto entry = entries[i];
                if (entry["id"].as!int != i || entry["coordinates"][0].as!int != -4)
                    return 2;
                proof += entry["id"].as!int + entry["value"].as!int
                    + entry["label"].as!string.length + entry["coordinates"][1].as!int
                    + (entry["active"].as!bool ? 1 : 0);
            }
        }
        auto elapsed = nanoseconds() - begin;
        if (begin < 0 || elapsed <= 0 || proof != 15984) return 3;
        writeln("dyaml value=", proof, " ns=", elapsed);
    }
    return 0;
}
