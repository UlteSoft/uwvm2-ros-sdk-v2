// AssemblyScript. Build beside as/guest.ts and merge with the session module.
import * as guest from "./uwrosv2/guest";

export function _start(): void {
    const profile: u32 = 3985133563; // tesla-optimus-site-full@1.0.0
    let rc: i32;
    do { rc = guest.connect(profile, 8192); } while (rc == 11);
    if (rc != 0) unreachable();
    do { rc = guest.poll(); } while (rc == 11);
    if (rc != 0 || guest.size() == 0 || guest.byteAt(0) != 87 || guest.read(0, 0, 0) != 2.0)
        unreachable();
    do { rc = guest.disconnect(); } while (rc == 11);
    if (rc != 0 || guest.size() != 0) unreachable();
}
