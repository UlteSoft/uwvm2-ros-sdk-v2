/** Read-only projections of std_msgs/Time. */
export declare function projectBatchObs(data: Uint8Array, reqs: Array<[number, number]>): Array<number | bigint | boolean> | null;

/** Read data_sec from the complete record. Invalid data or an invalid index returns undefined. */
export declare function read_data_sec(data: Uint8Array): number | undefined;

/** Read data_nsec from the complete record. Invalid data or an invalid index returns undefined. */
export declare function read_data_nsec(data: Uint8Array): number | undefined;
