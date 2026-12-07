package storage

import "core:math/bits"

weights: [4]i32 = {2, 3, 5, 7}

@(export)
dot :: #force_no_inline proc "c" (samples: ^[4]i32) -> i32 {
    sum: i32
    for weight, i in weights {
        sum += samples[i] * weight
    }
    return sum
}

@(export)
evaluate :: #force_no_inline proc "c" (value: i32) -> i32 {
    samples := [4]i32{value, value + 1, value + 2, value + 3}
    return dot(&samples) + i32(bits.count_ones(u32(value)))
}

@(export, link_name="_start")
start :: proc "c" () {
    when ODIN_ARCH == .wasm64 {
        #assert(size_of(uintptr) == 8 && size_of(int) == 8)
    } else {
        #assert(size_of(uintptr) == 4 && size_of(int) == 4)
    }
    if evaluate(2) != 69 do unreachable()
}
