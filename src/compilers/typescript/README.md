# TypeScript for WROS

The build host runs the unmodified TypeScript 5.9.3 compiler from `compiler/`. The matching upstream sources, licenses and revision are recorded in `UPSTREAM.json`. A binary install downloads Debian's published QuickJS host, its private loader and the libraries needed by the selected Linux architecture. `debian-hosts.json` records the official package paths, signed index identities and SHA-256 digests.

`project.mjs` exposes the supplied source files, the selected ES2022 declarations, and the selected SDK's types to the TypeScript checker. It preserves module identities, project-relative paths and cyclic imports in the emitted JS graph. The Node.js adapter `compile.cjs` runs the same project checker for independent output comparisons.

`bin/wrts.py` gives the resulting ES modules to the installed JavaScript SDK at the same commit, host and platform. Each program runs inside the WROS guest's QuickJS interpreter. Applications select the ABI, EH, threading and MTE at build time. [Build a TypeScript application](../../../document/en/languages/typescript.md)
