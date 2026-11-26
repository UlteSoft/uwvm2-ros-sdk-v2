#import <objc/runtime.h>

__attribute__((objc_root_class))
@interface Reading { Class isa; }
- (unsigned)next:(unsigned)value;
@end

@implementation Reading
- (unsigned)next:(unsigned)value { return value + 1; }
@end

#ifdef EXPECT_WASM_EH
__attribute__((noinline)) static void raise_reading(id object) { @throw object; }
#endif

static unsigned objc_read(unsigned input_value) {
    Reading *reading = (Reading *)class_createInstance(objc_getClass("Reading"), 0);
    if (!reading)
        return 0;
    unsigned result = 0;
#ifdef EXPECT_WASM_EH
    @try { raise_reading(reading); }
    @catch (Reading *caught) {
        if (caught == reading)
            result = [caught next:input_value];
    }
#else
    result = [reading next:input_value];
#endif
    object_dispose(reading);
    return result;
}
