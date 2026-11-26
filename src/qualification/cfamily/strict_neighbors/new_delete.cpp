#include "fixtures.h"
#include <memory>

void check_new_delete(unsigned destroyed) {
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
