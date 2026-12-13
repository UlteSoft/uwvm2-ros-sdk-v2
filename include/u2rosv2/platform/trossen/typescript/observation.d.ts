/** Read-only projections of interbotix_xs_msgs/JointTemps. */
export declare function projectBatchObs(data: Uint8Array, reqs: Array<[number, number]>): Array<number | bigint | boolean> | null;

/** Read temps from the complete record. Invalid data or an invalid index returns undefined. */
export declare function read_temps(data: Uint8Array, index: number): number | undefined;
