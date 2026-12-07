"""Build GNU R's internal real and complex BLAS with an installed WROS Fortran compiler."""
import argparse
import hashlib
from pathlib import Path
import subprocess


HERE = Path(__file__).resolve().parent
# src/extra/blas/Makefile.in selects these four units for the internal BLAS
# on targets with double-complex support.
SOURCES = ("blas.f", "blas2.f90", "cmplxblas.f", "cmplxblas2.f90")


def build(wrf, target, threads, eh, mte, output):
    """Compile the original routines and seal the archive for the selected ABI."""
    upstream = HERE / "upstream"
    hashes = {name: digest for digest, name in
              (line.split("  ", 1) for line in (HERE / "upstream.sha256").read_text().splitlines())}
    paths = []
    for name in SOURCES:
        relative = "src/extra/blas/" + name
        path = upstream / relative
        if hashlib.sha256(path.read_bytes()).hexdigest() != hashes[relative]:
            raise ValueError(f"GNU R source differs from its release: {relative}")
        paths.append(path)
    flags = ["--target", target, "--threads" if threads else "--no-threads", "--eh" if eh else "--no-eh"]
    if mte is not None:
        flags.append("--mte" if mte else "--no-mte")
    subprocess.run([wrf, *flags, "-O2", "--static", "--build-receipt", *paths, "-o", output], check=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--wrf", required=True, type=Path, help="installed bin/wrf.py")
    parser.add_argument("--target", default="wasm64_adm16")
    parser.add_argument("--threads", action=argparse.BooleanOptionalAction, default=False)
    parser.add_argument("--eh", action=argparse.BooleanOptionalAction, default=True)
    parser.add_argument("--mte", action=argparse.BooleanOptionalAction, default=None)
    parser.add_argument("-o", "--output", required=True, type=Path, help="destination libRblas.a")
    args = parser.parse_args()
    build(args.wrf.resolve(strict=True), args.target, args.threads, args.eh, args.mte, args.output.resolve())


if __name__ == "__main__":
    main()
