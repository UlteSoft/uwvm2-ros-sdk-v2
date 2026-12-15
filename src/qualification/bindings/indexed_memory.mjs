// Mock forwarding checks. The five-host VM tests exercise actual memory access.
import { fileURLToPath } from 'node:url';
import {readFileSync} from 'node:fs';
import {strict as assert} from 'node:assert';
const root=fileURLToPath(new URL('../../../',import.meta.url));
let called=0;
const tagged=0x0abe000000000100n;
const platforms=JSON.parse(readFileSync(root+'/src/platform/platform_contracts.json')).platforms;
for (const [name,p] of Object.entries(platforms)){
 const mod=await import(root+'/include/u2rosv2/platform/'+name+'/js/robot.mjs');
 assert.throws(()=>new mod.RobotClient(2**32));
 let c=new mod.RobotClient(1);
 assert.equal(c.encodeWire(1,false,new Uint8Array(1),new Uint8Array(2)).status,22);
 for (const name of p.host_imports) {
  const op=p.ident+'.'+name;
  const args=[1n,1,tagged,1n,2n,3n,4n];
  globalThis.wros={raw:{[op]:(...values)=>{assert.deepEqual(values,args);called++;return 7}}};
  if(name === 'version' || name === 'profile'){
   assert.equal(mod.callRawAt(op,...args),22);
   continue;
  }
  assert.equal(mod.callRawAt(op,...args),7);
  for(const [i,n] of args.entries()){
   const bad=args.slice();
   bad[i]=typeof n === 'number' ? 2**32 : 1n<<64n;
   assert.equal(mod.callRawAt(op,...bad),22);
  }
  assert.equal(mod.callRawAt('not-a-client-operation',...args),22);
 }
}
assert.equal(called,218);
for(const op of JSON.parse(readFileSync(root+'/src/abi/contract.json')).operations) {
 if(op.parameters.length<2)continue;
 const mod=await import(root+'/include/u2rosv2/universal/js/uwrosv2/'+op.domain+'.mjs');
 const fn=mod['wr_'+op.name.replaceAll('.','_')];
 const args=op.parameters.map(p=>p.name=='memory'?1:tagged);
 globalThis.wros={raw:{[op.name]:(...values)=>{assert.deepEqual(values,args);called++;return 7}}};
 assert.equal(fn(...args),7);
 for(const [i,n] of args.entries()){
  if(typeof n === 'number')continue;
  for(const word of [1n<<64n,-1n,0,1.5]){
   const bad=args.slice(); bad[i]=word;
   assert.equal(fn(...bad),22);
  }
 }
 args[args.indexOf(1)]=2**32;
 assert.equal(fn(...args),22);
}
assert.equal(called,379);
console.log('JS',called);
