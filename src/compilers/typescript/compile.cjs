/** Run the project checker with upstream Node.js for compiler comparisons. */
"use strict";
const fs = require("node:fs");

async function main() {
    const [lib, requestPath, outputPath] = process.argv.slice(2);
    const {compile} = await import("./project.mjs");
    const ts = require(lib + "/typescript.js");
    const libraries = fs.readdirSync(lib).filter(name => /^lib\.[a-z0-9.]+\.d\.ts$/.test(name))
        .map(name => [name, fs.readFileSync(lib + "/" + name, "utf8")]);
    const request = JSON.parse(fs.readFileSync(requestPath, "utf8"));
    fs.writeFileSync(outputPath, JSON.stringify(compile(ts, request, libraries)));
}
main().catch(error => { console.error(error.message); process.exitCode = 1; });
