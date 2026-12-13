/** Read-only projections of Wacc_Protocol_P0.unpack_status. */
export declare function projectBatchObs(data: Uint8Array, reqs: Array<[number, number]>): Array<number | bigint | boolean> | null;

/** Read ax from the complete record. Invalid data or an invalid index returns undefined. */
export declare function read_ax(data: Uint8Array): number | undefined;

/** Read az from the complete record. Invalid data or an invalid index returns undefined. */
export declare function read_az(data: Uint8Array): number | undefined;

/** Read a0 from the complete record. Invalid data or an invalid index returns undefined. */
export declare function read_a0(data: Uint8Array): number | undefined;

/** Read single_tap_count from the complete record. Invalid data or an invalid index returns undefined. */
export declare function read_single_tap_count(data: Uint8Array): number | undefined;

/** Read timestamp from the complete record. Invalid data or an invalid index returns undefined. */
export declare function read_timestamp(data: Uint8Array): number | undefined;
