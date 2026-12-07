/** Read-only projections of unitree_go/BmsState. */
#ifndef UWROSV2_UNITREE_OBSERVATION_H
#define UWROSV2_UNITREE_OBSERVATION_H
#include "../../../../shared/reader.h"

static const uwrosv2_obs_field uwrosv2_unitree_observation_layout[] = {
    {1, 1, 0}, /* version_high */
    {1, 1, 0}, /* version_low */
    {1, 1, 0}, /* status */
    {1, 1, 0}, /* soc */
    {4, 1, 0}, /* current */
    {2, 1, 0}, /* cycle */
    {1, 2, 0}, /* bq_ntc */
    {1, 2, 0}, /* mcu_ntc */
    {2, 15, 0}, /* cell_vol */
};

/** Read soc. Commit the output on success. */
static inline int uwrosv2_unitree_read_soc(const uint8_t *data, size_t size, uint8_t *out) UWROSV2_OBS_NOEXCEPT {
    if (!out) return 0;
    uint64_t bits;
    if (!uwrosv2_obs_project(data, size, 1, uwrosv2_unitree_observation_layout,
                            sizeof uwrosv2_unitree_observation_layout / sizeof uwrosv2_unitree_observation_layout[0], 3, 0, &bits)) return 0;
    *out = (uint8_t)bits;
    return 1;
}

/** Read current. Commit the output on success. */
static inline int uwrosv2_unitree_read_current(const uint8_t *data, size_t size, int32_t *out) UWROSV2_OBS_NOEXCEPT {
    if (!out) return 0;
    uint64_t bits;
    if (!uwrosv2_obs_project(data, size, 1, uwrosv2_unitree_observation_layout,
                            sizeof uwrosv2_unitree_observation_layout / sizeof uwrosv2_unitree_observation_layout[0], 4, 0, &bits)) return 0;
    const uint32_t word = (uint32_t)bits;
    memcpy(out, &word, sizeof word);
    return 1;
}

/** Read cycle. Commit the output on success. */
static inline int uwrosv2_unitree_read_cycle(const uint8_t *data, size_t size, uint16_t *out) UWROSV2_OBS_NOEXCEPT {
    if (!out) return 0;
    uint64_t bits;
    if (!uwrosv2_obs_project(data, size, 1, uwrosv2_unitree_observation_layout,
                            sizeof uwrosv2_unitree_observation_layout / sizeof uwrosv2_unitree_observation_layout[0], 5, 0, &bits)) return 0;
    *out = (uint16_t)bits;
    return 1;
}

/** Read cell_vol at a zero-based index. Commit the output on success. */
static inline int uwrosv2_unitree_read_cell_vol(const uint8_t *data, size_t size, size_t index, uint16_t *out) UWROSV2_OBS_NOEXCEPT {
    if (!out) return 0;
    uint64_t bits;
    if (!uwrosv2_obs_project(data, size, 1, uwrosv2_unitree_observation_layout,
                            sizeof uwrosv2_unitree_observation_layout / sizeof uwrosv2_unitree_observation_layout[0], 8, index, &bits)) return 0;
    *out = (uint16_t)bits;
    return 1;
}

#endif
