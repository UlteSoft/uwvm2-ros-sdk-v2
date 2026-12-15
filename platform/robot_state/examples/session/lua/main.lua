local guest = require("wros_guest")
local status
repeat status = guest.connect(3985133563, 8192) until status ~= 11
assert(status == 0)
repeat status = guest.poll() until status ~= 11
local ok = status == 0 and guest.size() > 0 and guest.byte_at(0) == 87 and guest.read(0, 0, 0) == 2
repeat status = guest.disconnect() until status ~= 11
assert(ok and status == 0 and guest.size() == 0)
