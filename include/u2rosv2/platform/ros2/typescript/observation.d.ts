/** Read-only projections of builtin_interfaces/Duration. */
export declare function projectBatchObs(data: Uint8Array, reqs: Array<[number, number]>): Array<number | bigint | boolean> | null;

/** Read sec from the complete record. Invalid data or an invalid index returns undefined. */
export declare function read_sec(data: Uint8Array): number | undefined;

/** Read nanosec from the complete record. Invalid data or an invalid index returns undefined. */
export declare function read_nanosec(data: Uint8Array): number | undefined;
