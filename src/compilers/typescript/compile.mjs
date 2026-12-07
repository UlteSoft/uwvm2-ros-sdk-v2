/** Run the upstream TypeScript compiler with the installed native Debian QuickJS host. */
import * as std from "std";
import * as os from "os";
import {compile} from "./project.mjs";

const [lib, requestPath, outputPath] = scriptArgs.slice(1);
function read(name) {
    const text = std.loadFile(name);
    if (text === null) throw new Error("could not read " + name);
    return text;
}

const ts = std.evalScript(read(lib + "/typescript.js") + "\n;ts;");
const [names, error] = os.readdir(lib);
if (error) throw new Error("could not enumerate TypeScript library declarations");
const libraries = names.filter(name => /^lib\.[a-z0-9.]+\.d\.ts$/.test(name))
    .sort().map(name => [name, read(lib + "/" + name)]);
const output = JSON.stringify(compile(ts, JSON.parse(read(requestPath)), libraries));
const file = std.open(outputPath, "w");
if (!file) throw new Error("could not open TypeScript output");
file.puts(output);
const failed = file.error();
if (file.close() !== 0 || failed) throw new Error("could not write TypeScript output");
