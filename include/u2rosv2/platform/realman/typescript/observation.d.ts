/** Read-only projections of rm_ros_interfaces/Jointerrorcode. */
export declare function projectBatchObs(data: Uint8Array, reqs: Array<[number, number]>): Array<number | bigint | boolean> | null;

/** Read joint_error from the complete record. Invalid data or an invalid index returns undefined. */
export declare function read_joint_error(data: Uint8Array, index: number): number | undefined;

/** Read dof from the complete record. Invalid data or an invalid index returns undefined. */
export declare function read_dof(data: Uint8Array): number | undefined;
