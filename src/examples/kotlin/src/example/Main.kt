package example

import u2rosv2.Scene

/** Check the ABI version permitted by this deployment. */
fun main() {
    check(Scene.abi() == 2)
}
