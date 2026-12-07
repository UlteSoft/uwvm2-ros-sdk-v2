program core_smoke;

{$mode objfpc}
{$M 262144,1048576,4194304}

{$ifdef FPC_WASM_EXNREF_EXCEPTIONS}
type
  TSmokeException = class(TObject);
{$endif}

var
  Value: ^LongInt;
  {$ifdef FPC_WASM_EXNREF_EXCEPTIONS}
  Caught: Boolean;
  {$endif}
begin
  if SizeOf(Pointer) <> 4 then
    Halt(1);
  New(Value);
  Value^ := 19 + 23;
  WriteLn('pascal core ', Value^);
  Dispose(Value);

  {$ifdef FPC_WASM_EXNREF_EXCEPTIONS}
  Caught := False;
  try
    raise TSmokeException.Create;
  except
    on E: TSmokeException do
      Caught := True;
  end;
  if not Caught then
    Halt(2);
  WriteLn('pascal core eh caught');
  {$endif}
end.
