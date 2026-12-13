/** Read-only projections of unitree_go/BmsState. */
export function projectBatchObs(data: Uint8Array, reqs: Array<[number, number]>): Array<number | bigint | boolean> | null;
export function read_soc(data: Uint8Array): number | undefined;
export function read_current(data: Uint8Array): number | undefined;
export function read_cycle(data: Uint8Array): number | undefined;
export function read_cell_vol(data: Uint8Array, index: number): number | undefined;
