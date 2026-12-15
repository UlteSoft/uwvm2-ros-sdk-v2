<?php
do { $rc = wros_guest_connect(3985133563.0, 8192); } while ($rc === 11);
if ($rc !== 0) throw new RuntimeException("connect");
do { $rc = wros_guest_poll(); } while ($rc === 11);
$ok = $rc === 0 && wros_guest_size() > 0 && wros_guest_byte(0) === 87 && wros_guest_read(0,0,0) === 2.0;
do { $rc = wros_guest_disconnect(); } while ($rc === 11);
if (!$ok || $rc !== 0 || wros_guest_size() !== 0) throw new RuntimeException("session");
