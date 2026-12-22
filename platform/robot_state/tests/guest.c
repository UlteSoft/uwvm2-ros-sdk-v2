/* Test-only Wasm module. Patch the monotonic deadline before starting the VM. */
#include "../guest.h"
static wros_state_session session;
#ifdef WROS_TEST_SECONDARY
__builtin_wasm_memory_define(1,32,0,0,1,2,"");
__builtin_wasm_memory_define(2,64,0,0,1,2,"");
__builtin_wasm_memory_define(3,64,16,0,1,2,"");
__builtin_wasm_memory_define(4,64,16,1,1,2,"");
WROS_STATE_DEFINE_MEMORY(small, wasm32, 1, 16)
WROS_STATE_DEFINE_MEMORY(wide, wasm64, 2, 16)
WROS_STATE_DEFINE_MEMORY(masked, wasm64_adm16, 3, 16)
WROS_STATE_DEFINE_MEMORY(tagged, wasm64_adm16, 4, 16)
static wros_state_memory regions[4];
#endif
#ifdef WROS_TEST_UNBOUNDED
static const uint64_t deadline = WROS_STATE_NO_DEADLINE_NS;
#elif defined(WROS_STATE_STEADY_CLOCK)
static wros_state_clock steady_clock;
static uint64_t deadline;
#else
static volatile uint64_t deadline = UINT64_C(0x317edbad44325678);
#ifdef __cplusplus
extern "C"
#endif
__attribute__((import_module("wasi_snapshot_preview1"), import_name("fd_read")))
int barrier(int, uint32_t, int, uint32_t);
#endif

#ifndef READS
#define READS 2
#endif
#ifndef TYPE
#define TYPE WROS_STATE_TYPE
#endif
#define CHECK(expr) do { int status; do { status = (expr); } while (status == 11); if (status) __builtin_trap(); } while (0)
#define REQUIRE(expr) do { if (!(expr)) __builtin_trap(); } while (0)
static uint8_t decoded[WROS_STATE_MAX_BYTES], encoded[WROS_STATE_MAX_BYTES];
static uint64_t used;

__attribute__((export_name("_start"))) void start(void) {
#ifdef WROS_TEST_SECONDARY
    REQUIRE(small_bind(regions, (small_pointer)1024, 65536) == 22);
    REQUIRE(wide_bind(regions, (wide_pointer)1024, UINT64_MAX) == 22);
    REQUIRE(!small_bind(regions, (small_pointer)1024, 32768));
    REQUIRE(!wide_bind(regions + 1, (wide_pointer)1024, 32768));
    REQUIRE(!masked_bind(regions + 2, (masked_pointer)UINT64_C(0xbeef000000000400), 32768));
    tagged_pointer ptr = __builtin_wasm_memtag_pointer_insert((tagged_pointer)UINT64_C(0xffff000000000400), 0);
    REQUIRE(!tagged_bind(regions + 3, ptr, 32768));
    REQUIRE(regions[2].address == UINT64_C(0xbeef000000000400));
    REQUIRE(regions[3].address == (uint64_t)ptr && regions[3].address > UINT32_MAX);
    REQUIRE(!wros_state_bind_memory(&session, regions + WROS_TEST_SECONDARY - 1));
#ifdef WROS_STATE_STEADY_CLOCK
    steady_clock.memory = wros_state_workspace(&session);
#endif
#endif
#ifdef WROS_STATE_STEADY_CLOCK
    CHECK(wros_state_deadline(&steady_clock, UINT64_C(60000000000), &deadline));
#endif
    CHECK(wros_state_connect(&session, PROFILE, "joint-state", 11));
    REQUIRE(wros_state_bind_memory(&session, NULL) == 22);
    for (int iter = 0; iter < READS; ++iter) {
#if TYPE == WROS_STATE_ROS_TYPE
        wros_ros_joint_state reader;
        CHECK(wros_ros_poll(&session, deadline, BUDGET, &reader));
        REQUIRE(reader.count == COUNT);
#if defined(__clang__)
        /* COUNT is constant only in this fixture. Keep the same loop body
           for different joint counts during cold compilation on ARM. */
#pragma clang loop unroll(disable)
#endif
        for (unsigned i = 0; i < reader.count; ++i) {
            REQUIRE(reader.name[i].size);
            for (unsigned bit = 1; bit <= 4; bit *= 2) {
                double value;
                REQUIRE(wros_ros_value(&reader, bit, i, &value) == !!(reader.flags & bit));
            }
        }
#elif TYPE == WROS_STATE_DIGIT_TYPE
        wros_digit_state reader;
        CHECK(wros_digit_poll(&session, deadline, BUDGET, &reader));
#ifndef EXPECT_DIGIT_ERROR
        /* Standalone fixture from digit_full.c. The ABI runner supplies all seven values. */
#define EXPECT_DIGIT_ERROR 1
#define EXPECT_DIGIT_CHARGE 76
#define EXPECT_DIGIT_TIME .125
#define EXPECT_DIGIT_BASE 1.125
#define EXPECT_DIGIT_IMU 14.125
#define EXPECT_DIGIT_TORQUE 86.125
#define EXPECT_DIGIT_VELOCITY 106.125
#endif
        REQUIRE(reader.error == EXPECT_DIGIT_ERROR && reader.battery_charge == EXPECT_DIGIT_CHARGE);
        REQUIRE(reader.time == EXPECT_DIGIT_TIME && reader.base_translation[0] == EXPECT_DIGIT_BASE);
        REQUIRE(reader.imu_orientation[0] == EXPECT_DIGIT_IMU && reader.motor_torque[19] == EXPECT_DIGIT_TORQUE);
        REQUIRE(reader.joint_velocity[9] == EXPECT_DIGIT_VELOCITY);
#else
        wros_state_reader reader;
        wros_state_joint joint;
        CHECK(wros_state_poll(&session, deadline, BUDGET, &reader));
        REQUIRE(reader.remaining == COUNT);
        unsigned count = 0;
#if defined(__clang__)
        /* COUNT is constant only in this fixture. Keep the same loop body
           for different joint counts during cold compilation on ARM. */
#pragma clang loop unroll(disable)
#endif
        for (; count < COUNT; ++count) REQUIRE(wros_state_next(&reader, &joint));
        REQUIRE(!reader.remaining && !wros_state_next(&reader, &joint));
#endif
        size_t n = session.total - 1;
        REQUIRE(wros_state_decode(TYPE, session.body, n - 1, decoded, sizeof decoded, &used) == 22);
        REQUIRE(!wros_state_decode(TYPE, session.body, n, decoded, sizeof decoded, &used) && used == n);
        REQUIRE(!wros_state_encode(TYPE, decoded, n, encoded, sizeof encoded, &used) && used == n);
#ifdef WROS_TEST_SECONDARY
        for (unsigned k = 0; k < 4; ++k) {
            const wros_state_memory *m = regions + k;
            REQUIRE(m->index == k + 1);
            REQUIRE(wros_state_decode_in(m, TYPE, session.body, n, NULL, 0, &used) == 90 && used == n);
            REQUIRE(!wros_state_decode_in(m, TYPE, session.body, n, decoded, sizeof decoded, &used) && used == n);
            REQUIRE(!wros_state_encode_in(m, TYPE, decoded, n, encoded, sizeof encoded, &used) && used == n);
            for (size_t i = 0; i < n; ++i) REQUIRE(encoded[i] == session.body[i]);
        }
#endif
        uint32_t hash = UINT32_C(2166136261);
        for (size_t i = 0; i < n; ++i) {
            REQUIRE(encoded[i] == session.body[i]);
            hash = (hash ^ encoded[i]) * UINT32_C(16777619);
        }
#ifdef EXPECTED_HASH
        REQUIRE(hash == EXPECTED_HASH);
#else
        (void)hash;
#endif
    }
    CHECK(wros_state_disconnect(&session));
    REQUIRE(!wros_state_bind_memory(&session, NULL));
#if !defined(WROS_STATE_STEADY_CLOCK) && !defined(WROS_TEST_UNBOUNDED)
    /* WASIp1 uses 32-bit iovec offsets even in a memory64 guest. A fresh
       untagged page avoids losing a stack/global MTE tag on narrowing. */
    size_t pages = __builtin_wasm_memory_grow(0, 1);
    REQUIRE(pages > 0 && pages < 65536);
    uint32_t base = (uint32_t)pages * 65536u;
    uint32_t *vec = (uint32_t *)(uintptr_t)base;
    vec[0] = base + 8;
    vec[1] = 1;
    REQUIRE(!barrier(0, base, 1, base + 12));
#endif
}
