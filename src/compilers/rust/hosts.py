"""Native Rust compiler hosts and their official bootstrap triples."""
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[3] / "install"))
from install import current_host

HOSTS = {
    "linux-x86_64": ("x86_64-unknown-linux-gnu", "X86"),
    "linux-i686": ("i686-unknown-linux-gnu", "X86"),
    "linux-aarch64": ("aarch64-unknown-linux-gnu", "AArch64"),
    "linux-arm": ("arm-unknown-linux-gnueabi", "ARM"),
    "linux-armhf": ("armv7-unknown-linux-gnueabihf", "ARM"),
}
