/** Read-only projections of unitree_go/BmsState. */
import { project, projectBatch } from "../../shared/reader.mjs";
const fields = [
    ["u8", 1, 0],
    ["u8", 1, 0],
    ["u8", 1, 0],
    ["u8", 1, 0],
    ["i32", 1, 0],
    ["u16", 1, 0],
    ["i8", 2, 0],
    ["i8", 2, 0],
    ["u16", 15, 0]
];
export function projectBatchObs(data, reqs, positions) { return projectBatch(data, 1, fields, reqs, positions); }
export function read_soc(data) {
    return project(data, 1, fields, 3, 0);
}
export function read_current(data) {
    return project(data, 1, fields, 4, 0);
}
export function read_cycle(data) {
    return project(data, 1, fields, 5, 0);
}
export function read_cell_vol(data, index) {
    return project(data, 1, fields, 8, index);
}
