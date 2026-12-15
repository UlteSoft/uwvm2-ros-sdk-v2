export interface Guest {
    connect(profile: number, frameBytes: number): number;
    poll(): number;
    disconnect(): number;
    size(): number;
    byteAt(index: number): number;
    read(field: number, index?: number, octet?: number): number;
}
export declare function guest(api: WebAssembly.Exports): Guest;
