import { __typeinfo } from "rt";
import { TypeinfoFlags } from "shared/typeinfo";

// Each little-endian sensor record contains a channel and an unsigned tick count.
// The calibration block holds a 64-bit device serial number and the tick scale.
const calibration = memory.data<u64>([0xfedcba9876543210, 17]);
const lookup = memory.data<usize>([calibration, calibration + 8]);
const channelNames: StaticArray<string> = ["ax", "wheel", ""];
const weights: Array<u64> = [1, 3];
const samplePacket = memory.data<u16>([0, 2, 1, 3]);
const serialAtStartup: u64 = load<u64>(load<usize>(lookup));
const schema: u32 = __typeinfo(idof<StaticArray<string>>());

export function calibrationAddress(): usize { return calibration; }
export function secondEntry(): usize { return load<usize>(lookup + sizeof<usize>()); }
export function payloadWord(): u64 { return load<u64>(load<usize>(lookup)); }

class Calibration {
  static scale(input: u64): u64 { return input * load<u64>(secondEntry()); }
}
const convert: (input: u64) => u64 = Calibration.scale;

class Sample {
  constructor(public name: string, public ticks: u64) {}
}

export function weightedTicks(packet: usize, count: i32): u64 {
  let total: u64 = 0;
  for (let i = 0; i < count; ++i) {
    const entry = packet + (<usize>i << 2);
    const channel = <i32>load<u16>(entry);
    if (channel >= weights.length) continue;
    const sample = new Sample(channelNames[channel], load<u16>(entry, 2));
    if (sample.name.length) total += convert(sample.ticks) * weights[channel];
  }
  return total;
}

export function _start(): void {
  if (serialAtStartup != 0xfedcba9876543210 || payloadWord() != serialAtStartup ||
      secondEntry() != calibration + 8 || channelNames[2].length ||
      (schema & TypeinfoFlags.STATICARRAY) == 0 || weightedTicks(samplePacket, 2) != 187) unreachable();
}
