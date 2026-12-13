/** Read-only projections of dobot_msgs_v4/RobotStatus. */
export declare function projectBatchObs(data: Uint8Array, reqs: Array<[number, number]>): Array<number | bigint | boolean> | null;

/** Read is_enable from the complete record. Invalid data or an invalid index returns undefined. */
export declare function read_is_enable(data: Uint8Array): boolean | undefined;

/** Read is_connected from the complete record. Invalid data or an invalid index returns undefined. */
export declare function read_is_connected(data: Uint8Array): boolean | undefined;
