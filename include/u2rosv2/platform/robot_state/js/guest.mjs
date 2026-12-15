/** Bind the exports of one linked Wasm guest. No memory or capability
 * handle is accepted from the caller. Status 11 resumes the same operation. */
export function guest(api) {
    function word(value) {
        if (!Number.isInteger(value) || value < 0 || value > 0xffffffff)
            throw new RangeError("expected uint32");
        return value;
    }
    for (const key of ["connect", "poll", "disconnect", "size", "byte", "read"]) {
        if (typeof api["wros_guest_" + key] !== "function") throw new TypeError("missing guest " + key);
    }
    return Object.freeze({
        connect: (profile, frameBytes) => api.wros_guest_connect(word(profile), word(frameBytes)),
        poll: () => api.wros_guest_poll(),
        disconnect: () => api.wros_guest_disconnect(),
        size: () => api.wros_guest_size(),
        byteAt: index => api.wros_guest_byte(word(index)),
        read: (field, index = 0, octet = 0) => api.wros_guest_read(word(field), word(index), word(octet))
    });
}
