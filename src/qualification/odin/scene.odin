package scene

import "wros:ros"
import "wros:wasi"

@(export, link_name="_start")
start :: proc "c" () {
    if ros.abi() != 2 do wasi.proc_exit(37)
}
