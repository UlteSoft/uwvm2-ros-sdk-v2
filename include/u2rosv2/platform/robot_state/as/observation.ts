// Generated with the same field numbers and profile registry as projection.c.
export enum Field {
  Kind = 0,
  Count = 1,
  Position = 2,
  Velocity = 3,
  Effort = 4,
  NameLength = 5,
  NameByte = 6,
  FrameLength = 7,
  FrameByte = 8,
  Sec = 9,
  Nanosec = 10,
  StampLow = 11,
  StampHigh = 12,
  Time = 13,
  Error = 14,
  BatteryCharge = 15,
  BaseTranslation = 16,
  BaseOrientation = 17,
  BaseLinearVelocity = 18,
  BaseAngularVelocity = 19,
  ImuOrientation = 20,
  ImuAngularVelocity = 21,
  ImuLinearAcceleration = 22,
  ImuMagneticField = 23,
  MotorPosition = 24,
  MotorVelocity = 25,
  MotorTorque = 26,
  JointPosition = 27,
  JointVelocity = 28,
}

function kind(profile: u32): i32 {
  switch (profile) {
    case 0x00b1dfa1: return 1;
    case 0x01aa7212: return 1;
    case 0x0b3fe124: return 1;
    case 0x0dd4d661: return 1;
    case 0x0e91972f: return 1;
    case 0x1a8a5213: return 1;
    case 0x1ab9dd21: return 1;
    case 0x1c78730b: return 1;
    case 0x25f9ea5c: return 1;
    case 0x2755b472: return 1;
    case 0x27d1c300: return 1;
    case 0x2f09df67: return 1;
    case 0x38ef7bff: return 1;
    case 0x3bdbef12: return 1;
    case 0x3ce3e31e: return 1;
    case 0x4121478d: return 1;
    case 0x464091db: return 1;
    case 0x47062d49: return 1;
    case 0x485a7ab0: return 1;
    case 0x4b66fe61: return 1;
    case 0x4d100f5b: return 1;
    case 0x504e76c7: return 1;
    case 0x570a705b: return 1;
    case 0x595488e9: return 1;
    case 0x5f546939: return 2;
    case 0x61af2a9d: return 1;
    case 0x641729c7: return 1;
    case 0x66530f8f: return 1;
    case 0x735f8059: return 1;
    case 0x75f833b7: return 1;
    case 0x784dbc8a: return 1;
    case 0x7894ac66: return 1;
    case 0x7c94263a: return 1;
    case 0x7ca207fa: return 1;
    case 0x80eb2507: return 1;
    case 0x819573dc: return 2;
    case 0x8ba04bed: return 1;
    case 0x8f2a140a: return 1;
    case 0x8f2dc08c: return 1;
    case 0x9505a530: return 1;
    case 0x9741c845: return 1;
    case 0x9ad04c9b: return 1;
    case 0x9ade46c2: return 1;
    case 0x9e012778: return 1;
    case 0xa1ad8d7e: return 1;
    case 0xa7112847: return 1;
    case 0xa7babb57: return 1;
    case 0xa87e05e6: return 1;
    case 0xae83e5b5: return 1;
    case 0xaeb01912: return 1;
    case 0xb1c8c9ce: return 1;
    case 0xb75de496: return 1;
    case 0xb8846283: return 1;
    case 0xbbe393d3: return 1;
    case 0xbd94b91b: return 1;
    case 0xc0b9e10c: return 1;
    case 0xc3ce56e0: return 1;
    case 0xc4bacaee: return 1;
    case 0xc66cb6aa: return 1;
    case 0xc7e47f4b: return 1;
    case 0xc8c55347: return 1;
    case 0xcdaf12f8: return 1;
    case 0xd3fbabac: return 3;
    case 0xdbfe0e91: return 1;
    case 0xdf4d1da1: return 1;
    case 0xdfb88c7f: return 1;
    case 0xe08bcd9c: return 1;
    case 0xe2d65e7d: return 1;
    case 0xe3500642: return 1;
    case 0xe60dabd5: return 1;
    case 0xed884ffb: return 2;
    case 0xee5b89cd: return 1;
    case 0xef4e4fe5: return 1;
    case 0xf17e8262: return 1;
    case 0xf2f5cfbc: return 1;
    case 0xf3c29d50: return 1;
    case 0xf635f38f: return 1;
    case 0xf8cb63dc: return 1;
    case 0xff5abb99: return 1;
    case 0xffc4f59e: return 2;
    default: return 0;
  }
}

function text(b: Uint8Array, at: i32, n: i32): bool {
  let end = at+n;
  if (end>b.length) return false;
  while (at<end) {
    let c = b[at++];
    if (c == 0) return false;
    if (c < 128) continue;
    let rest = c<224 ? 1 : c<240 ? 2 : 3;
    if (c<194 || c>244 || rest > end-at ||
        (c==224 && b[at]<160) || (c==237 && b[at]>=160) ||
        (c==240 && b[at]<144) || (c==244 && b[at]>=144)) return false;
    for (let j=0; j<rest; j++) if ((b[at++]&192)!=128) return false;
  }
  return true;
}

const widths: StaticArray<i32> = [3,4,3,3,4,3,3,3,20,20,20,10,10];

// A missing field or invalid frame yields NaN. Indices are zero based.
export function readState(b: Uint8Array, profile: u32, f: Field, index: i32=0, octet: i32=0): f64 {
  if (b.length<8 || b.length>15380 || index<0 || octet<0 ||
      (octet!=0 && f!=Field.NameByte && f!=Field.FrameByte)) return NaN;
  let p=b.dataStart;
  if (load<u32>(p+4)!=profile) return NaN;
  let k=kind(profile), magic=load<u32>(p);
  let result: f64=NaN;
  if (k==3) {
    if (magic!=0x314f4457 || b.length!=872 || load<u16>(p+8)>1 ||
        load<u16>(p+10)>100 || load<u32>(p+12)!=0 || b[23]>=128) return NaN;
    for (let j=16;j<872;j+=8) if (!isFinite(load<f64>(p+<usize>j))) return NaN;
    if (index==0) {
      if (f==Field.Kind) return 3;
      if (f==Field.Time) return load<f64>(p+16);
      if (f==Field.BatteryCharge) return b[10];
      if (f==Field.Error) return b[8];
    }
    let group=<i32>f-<i32>Field.BaseTranslation;
    if (group<0 || group>=widths.length || index>=widths[group]) return NaN;
    for (let j=0; j<group; j++) index+=widths[j];
    return load<f64>(p+24+<usize>index*8);
  }
  if (b.length<20) return NaN;
  let count=<i32>load<u16>(p+16), flags=<i32>load<u16>(p+18);
  if (count>128) return NaN;
  if (index==0) {
    if (f==Field.Kind) result=k;
    if (f==Field.Count) result=count;
  }
  let at=20;
  if (k==2) {
    if (magic!=0x314a5257 || b.length<24 || flags>7 || (count==0 && flags!=0) ||
        load<u32>(p+12)>=1000000000 || load<u16>(p+22)!=0) return NaN;
    let size=<i32>load<u16>(p+20);
    if (size>255 || !text(b,24,size)) return NaN;
    if (index==0) {
      if (f==Field.Sec) result=load<i32>(p+8);
      if (f==Field.Nanosec) result=load<u32>(p+12);
      if (f==Field.FrameLength) result=size;
      if (f==Field.FrameByte && octet<size) result=b[24+octet];
    }
    at=24+size;
  } else if (k==1) {
    if (magic!=0x31535257 || count==0 || flags>3) return NaN;
    if (index==0) {
      if (f==Field.StampLow) result=load<u32>(p+8);
      if (f==Field.StampHigh) result=load<u32>(p+12);
    }
    flags=1 | (flags<<1);
  } else return NaN;
  let last=0, lastSize=0;
  for (let i=0; i<count; i++) {
    if (at>=b.length) return NaN;
    let n=<i32>b[at++];
    if (n==0 || n>95 || n>b.length-at) return NaN;
    if (k==2) {
      if (!text(b,at,n)) return NaN;
    } else {
      for (let j=0;j<n;j++) {
        let c=b[at+j];
        if (!((c>=65 && c<=90)||(c>=97 && c<=122)||(c>=48 && c<=57)||
              c==95||c==45||c==46||c==47)) return NaN;
      }
      let j=0;
      while (j<n && j<lastSize && b[at+j]==b[last+j]) j++;
      if (j==n || (j<lastSize && b[at+j]<b[last+j])) return NaN;
      last=at;
      lastSize=n;
    }
    if (i==index && f==Field.NameLength) result=n;
    if (i==index && f==Field.NameByte && octet<n) result=b[at+octet];
    at+=n;
    if (k==1) {
      for (let c=0; c<3; c++) {
        if ((flags & (1<<c))==0) continue;
        if (at+8>b.length) return NaN;
        let v=load<f64>(p+<usize>at);
        if (!isFinite(v)) return NaN;
        if (index==i && <i32>f==<i32>Field.Position+c) result=v;
        at+=8;
      }
    }
  }
  if (k==2) {
    for (let c=0;c<3;c++) {
      if ((flags & (1<<c))==0) continue;
      for (let i=0;i<count;i++) {
        if (at+8>b.length) return NaN;
        let v=load<f64>(p+<usize>at);
        if (!isFinite(v)) return NaN;
        if (index==i && <i32>f==<i32>Field.Position+c) result=v;
        at+=8;
      }
    }
  }
  return at==b.length ? result : NaN;
}
