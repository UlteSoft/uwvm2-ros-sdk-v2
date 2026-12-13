/** Read-only projections of xarm_msgs/IOState. */
export declare function projectBatchObs(data: Uint8Array, reqs: Array<[number, number]>): Array<number | bigint | boolean> | null;

/** Read digital_1 from the complete record. Invalid data or an invalid index returns undefined. */
export declare function read_digital_1(data: Uint8Array): number | undefined;

/** Read digital_2 from the complete record. Invalid data or an invalid index returns undefined. */
export declare function read_digital_2(data: Uint8Array): number | undefined;

/** Read analog_1 from the complete record. Invalid data or an invalid index returns undefined. */
export declare function read_analog_1(data: Uint8Array): number | undefined;

/** Read analog_2 from the complete record. Invalid data or an invalid index returns undefined. */
export declare function read_analog_2(data: Uint8Array): number | undefined;
