/** Read-only projections of flexiv_msgs/Digital. */
export declare function projectBatchObs(data: Uint8Array, reqs: Array<[number, number]>): Array<number | bigint | boolean> | null;

/** Read pin from the complete record. Invalid data or an invalid index returns undefined. */
export declare function read_pin(data: Uint8Array): number | undefined;

/** Read state from the complete record. Invalid data or an invalid index returns undefined. */
export declare function read_state(data: Uint8Array): boolean | undefined;
