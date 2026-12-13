/** Compile the application with asc's target-specific language types and memory IR. */
import {readdir, readFile, writeFile} from "node:fs/promises";
import {parseArgs} from "node:util";
import asc, {options as compilerOptions} from "assemblyscript/asc";
import binaryen from "binaryen";

const {values: options} = parseArgs({options: {
  "address-bits": {type: "string"},
  eh: {type: "boolean"},
  debug: {type: "boolean"},
  driver: {type: "boolean"},
  "defer-optimization": {type: "boolean"},
  "managed-heap": {type: "boolean"},
  memory64: {type: "boolean"},
}});
if (!["32", "64"].includes(options["address-bits"])) throw new Error("Expected a 32- or 64-bit target");

const sources = new Map([
  ["input.ts", await readFile("input.ts", "utf8")],
  ["scene.ts", 'export * from "./uwrosv2/scene";'],
]);
async function loadBindings(directory) {
  for (const item of await readdir(directory, {withFileTypes: true})) {
    const name = directory + "/" + item.name;
    if (item.isDirectory()) await loadBindings(name);
    else if (item.isFile() && name.endsWith(".ts")) sources.set(name, await readFile(name, "utf8"));
  }
}
await loadBindings("uwrosv2");
if (options.driver) sources.set("wros.ts", await readFile("wros.ts", "utf8"));

const runtime = options["managed-heap"] ? "wros-tagged-stub" : "stub";
const args = ["input.ts", "--addressBits", options["address-bits"], "--runtime", runtime,
  "--optimizeLevel", options["defer-optimization"] ? "0" : "3", "--shrinkLevel", "0", "--outFile", "result.wasm",
  "--disable", "threads", options.eh ? "--enable" : "--disable", "exception-handling",
  options.memory64 ? "--enable" : "--disable", "memory64"];
if (options["managed-heap"]) {
  if (!Object.hasOwn(compilerOptions, "wrosStaticTags")) {
    throw new Error("The installed AssemblyScript compiler lacks static WasmMTE tag emission");
  }
  args.push("--wrosStaticTags");
}
if (options.driver) args.push("--noExportMemory");
else args.push("--memoryBase", "1024", "--use", "abort=");
if (options.debug) {
  args.push("--debug");
  if (!options.driver) args.push("--sourceMap");
}

const output = new Map();
const result = await asc.main(args, {
  readFile: name => sources.get(name.replace(/^(?:~lib|node_modules)\/(?=uwrosv2\/)/, "")) ?? null,
  listFiles: () => [],
  writeFile: (name, data) => output.set(name, data),
});
const diagnostics = result.stderr.toString();
if (diagnostics) process.stderr.write(diagnostics);
if (result.error) throw result.error;
if (!output.has("result.wasm")) throw new Error("Missing AssemblyScript compiler output");

if (options.driver) {
  const {hideDriverDeclarations, lowerDriver} = await import("./driver_lowering.mjs");
  const module = binaryen.readBinary(output.get("result.wasm"));
  try {
    module.setFeatures(module.getFeatures() | binaryen.Features.NontrappingFPToInt);
    hideDriverDeclarations(module);
    module.runPasses(["remove-unused-module-elements"]);
    if (module.hasMemory()) throw new Error("The bounded driver requires a scalar application");
    lowerDriver(module);
    if (!module.validate()) throw new Error("Invalid bounded driver module");
    output.set("result.wasm", module.emitBinary());
  } finally {
    module.dispose();
  }
}
await writeFile("result.wasm", output.get("result.wasm"), {flag: "wx"});
if (options.debug && !options.driver) {
  await writeFile("result.wasm.map", output.get("result.wasm.map"), {flag: "wx"});
}
