# Prebuilt compiler and deployment kits

[简体中文](PREBUILT.zh.md)

The offline installer restores reviewed binary selections. The compiler runs on the build ABI. The deployment directory contains the separate target VM and its libraries. No packaged program runs during installation. This workflow grants no device access or deployment approval.

Obtain the archive and installer hashes independently. Use a trusted SDK installer and an independently reviewed index.json SHA-256 in PIN. Use Python 3.12 or later, disk-backed scratch space and a new output directory under an existing parent.

~~~sh
python3 -B install/prebuilt.py verify . --sha256 "$PIN"
python3 -B install/prebuilt.py install . --sha256 "$PIN" \
  --platform robot_state --language rust --deployment-host linux-armhf \
  --output "$PROJECT/producer"
~~~

Use the compiler in the reported binary directory. Any companion C toolchain is installed alongside it. Transfer only reviewed runtime files and signed application artifacts to the device. Use --runtime-only with a fresh output directory to extract just the target runtime. The full installation requires a matching build host. Native development on another host requires a compiler release for that ABI.

Verify CPU features, driver and OS compatibility on the destination. A relocated build can embed different source paths, particularly in .NET. Sign the final module and review the resulting deployment and permissions again.

To collect a single reviewed SDK revision, run the following on the producer.

~~~sh
python3 -B install/prebuilt.py pack "$SELECTION_ROOT" \
  --matrix "$PAIRS_CSV" --output "$NEW_PACK"
~~~

The source root contains platform and deployment directories. Each CSV row supplies platform, language, build_host, deployment_host, compiler_selection_sha256, vm_sha256 and c_compiler_selection_sha256. Leave the last field empty when the companion compiler is unnecessary. The pack deduplicates regular files by SHA-256. Restoration verifies contents, lengths, allowed modes and the runtime ELF ABI. An index hash alone cannot establish publisher identity. Obtain both install/prebuilt.py and install/install.py from the reviewed SDK.
