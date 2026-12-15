.wros_guest_package <- if ("wrosguest" %in% names(getLoadedDLLs())) "wrosguest" else "(embedding)"
guest_connect <- function(profile, frame_bytes) .Call("guest_connect", profile, frame_bytes, PACKAGE = .wros_guest_package)
guest_poll <- function() .Call("guest_poll", PACKAGE = .wros_guest_package)
guest_disconnect <- function() .Call("guest_disconnect", PACKAGE = .wros_guest_package)
guest_size <- function() .Call("guest_size", PACKAGE = .wros_guest_package)
guest_byte_at <- function(index) .Call("guest_byte", index, PACKAGE = .wros_guest_package)
guest_read <- function(field, index, octet) .Call("guest_read", field, index, octet, PACKAGE = .wros_guest_package)
