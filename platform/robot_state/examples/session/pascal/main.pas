program Observer;
{$i wros_platform.inc}
procedure Observe;
var status: Integer;
    ok: Boolean;
begin
  repeat status := wros_pas_connect(3985133563.0, 8192) until status <> 11;
  if status <> 0 then halt(1);
  repeat status := wros_guest_poll until status <> 11;
  ok := (status = 0) and (wros_guest_size > 0) and (wros_guest_byte(0) = 87)
        and (wros_guest_read(0, 0, 0) = 2.0);
  repeat status := wros_guest_disconnect until status <> 11;
  if not ok or (status <> 0) or (wros_guest_size <> 0) then halt(1)
end;
begin
  Observe
end.
