#ifndef PROBE_CLASS
#define PROBE_CLASS LeftRegionProbe
#endif

__attribute__((objc_root_class))
@interface PROBE_CLASS
+ (int)nextValue;
@end

@implementation PROBE_CLASS
+ (int)nextValue {
    static int value = 21;
    return ++value;
}
@end

#ifdef __cplusplus
extern "C"
#endif
int next_value(void) {
    return [PROBE_CLASS nextValue];
}
