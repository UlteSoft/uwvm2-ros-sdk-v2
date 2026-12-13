/** Read-only projections of geometry_msgs/Quaternion. */
export declare function projectBatchObs(data: Uint8Array, reqs: Array<[number, number]>): Array<number | bigint | boolean> | null;

/** Read x from the complete record. Invalid data or an invalid index returns undefined. */
export declare function read_x(data: Uint8Array): number | undefined;

/** Read y from the complete record. Invalid data or an invalid index returns undefined. */
export declare function read_y(data: Uint8Array): number | undefined;

/** Read z from the complete record. Invalid data or an invalid index returns undefined. */
export declare function read_z(data: Uint8Array): number | undefined;

/** Read w from the complete record. Invalid data or an invalid index returns undefined. */
export declare function read_w(data: Uint8Array): number | undefined;
