## Checks Preview1 random_get admission across more than one getentropy batch.
import std/sysrand

proc puts(value: cstring): cint {.importc, header: "<stdio.h>".}

var empty: array[0, byte]
doAssert urandom(empty)
var buffer: array[513, byte]
for item in buffer.mitems:
  item = 0xaa
let obtained = urandom(buffer)
var changed = false
for item in buffer:
  changed = changed or item != 0xaa
doAssert changed == obtained
if obtained:
  discard puts("entropy granted")
else:
  discard puts("entropy denied")
