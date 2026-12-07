program ObservationTest;
function wros_pas_verify_sample(truncate_one: Integer): Integer; external;
begin
  if wros_pas_verify_sample(0) <> 1 then Halt(1);
  if wros_pas_verify_sample(1) <> 1 then Halt(2);
end.
