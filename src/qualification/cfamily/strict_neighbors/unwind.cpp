#include "fixtures.h"
#include <memory>

extern "C" void with_c_frame(void (*)(unsigned), unsigned);
static uintptr_t frame_address;
static unsigned frame_tag, destroyed;

struct cleanup {
    unsigned char *p;
    ~cleanup() {
        check(tag(p) == frame_tag && shadow_tag(base(p)) == frame_tag && p[0] == 19 && p[31] == 19);
        ++destroyed;
    }
};

static NOINLINE void raise_from_frame(unsigned round) {
    alignas(16) unsigned char data[32];
    fill_block(data, sizeof data, 19);
    frame_address = base(data);
    frame_tag = tag(data);
    cleanup live{data};
    throw round + 1U;
}

static NOINLINE void catch_and_rethrow(unsigned round) {
    try {
        raise_from_frame(round);
    } catch (unsigned value) {
        check(value == round + 1 && destroyed == value);
        /* Inspect immediately. The reporting call itself may reuse the slot. */
        unsigned first = shadow_tag(frame_address), last = shadow_tag(frame_address + 31);
        emit(6, round, frame_address, frame_tag, first, last);
        throw;
    }
}

static void handle(unsigned round) {
    try {
        catch_and_rethrow(round);
        __builtin_trap();
    } catch (unsigned value) {
        check(value == round + 1 && destroyed == value);
    }
}

int main() {
    for (unsigned i = 0; i < 8; ++i)
        with_c_frame(handle, i);
    std::unique_ptr<unsigned char[]> allocation(new unsigned char[48]);
    fill_block(allocation.get(), 48, 37);
    auto address = base(allocation.get());
    auto logical = tag(allocation.get());
    check(allocation[47] == 37);
    allocation.reset();
    unsigned first = shadow_tag(address), last = shadow_tag(address + 47);
    check(shadow_tag(address + 16) == 0);
    emit(7, destroyed, address, logical, first, last);
}
