import { guest } from './guest.mjs';
const client = guest(globalThis.wros);
let status;
do { status = client.connect(3985133563, 8192); } while (status === 11);
if (status !== 0) throw Error("connect");
do { status = client.poll(); } while (status === 11);
const ok = status === 0 && client.size() > 0 && client.byteAt(0) === 87 && client.read(0) === 2;
do { status = client.disconnect(); } while (status === 11);
if (!ok || status !== 0 || client.size() !== 0) throw Error("session");
