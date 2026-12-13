/** Read-only projections of limxsdk::msg::perception_msgs::HeightEstimateResult. */
export declare function projectBatchObs(data: Uint8Array, reqs: Array<[number, number]>): Array<number | bigint | boolean> | null;

/** Read estimate_height from the complete record. Invalid data or an invalid index returns undefined. */
export declare function read_estimate_height(data: Uint8Array): number | undefined;

/** Read header_seq from the complete record. Invalid data or an invalid index returns undefined. */
export declare function read_header_seq(data: Uint8Array): number | undefined;
