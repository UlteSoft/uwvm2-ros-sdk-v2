/** Read-only projections of bosdyn.api.PointCloud.data. */
export declare function projectBatchObs(data: Uint8Array, reqs: Array<[number, number]>): Array<number | bigint | boolean> | null;

/** Read xyz from the complete record. Invalid data or an invalid index returns undefined. */
export declare function read_x(data: Uint8Array, index: number): number | undefined;

/** Read xyz from the complete record. Invalid data or an invalid index returns undefined. */
export declare function read_y(data: Uint8Array, index: number): number | undefined;

/** Read xyz from the complete record. Invalid data or an invalid index returns undefined. */
export declare function read_z(data: Uint8Array, index: number): number | undefined;
