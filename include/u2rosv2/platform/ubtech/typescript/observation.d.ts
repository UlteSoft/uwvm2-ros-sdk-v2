/** Read-only projections of grab_demo_msgs/GraspCandidate. */
export declare function projectBatchObs(data: Uint8Array, reqs: Array<[number, number]>): Array<number | bigint | boolean> | null;

/** Read confidence from the complete record. Invalid data or an invalid index returns undefined. */
export declare function read_confidence(data: Uint8Array): number | undefined;

/** Read pose_pose_position_z from the complete record. Invalid data or an invalid index returns undefined. */
export declare function read_pose_pose_position_z(data: Uint8Array): number | undefined;
