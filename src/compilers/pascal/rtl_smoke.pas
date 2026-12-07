program rtl_smoke;

{$mode objfpc}{$H+}
{$ifdef FPC_WASM_THREADS}
  {$M 1048576,33554432,33554432}
{$else}
  {$M 1048576,2097152,8388608}
{$endif}

uses Classes, SysUtils;

{$if defined(FPC_WASM_THREADS) and defined(FPC_WASM_EXNREF_EXCEPTIONS)}
type
  TSumThread = class(TThread)
  protected
    procedure Execute; override;
  end;

procedure TSumThread.Execute;
begin
  ReturnValue := 19 + 23;
end;
{$elseif defined(FPC_WASM_THREADS)}
function SumThread(Arg: Pointer): PtrInt;
begin
  Result := PLongInt(Arg)^ + 23;
end;
{$endif}

var
  Words: TStringList;
  Sum: ^LongInt;
  I: Integer;
  {$ifdef FPC_WASM_EXNREF_EXCEPTIONS}
  Converted: LongInt;
  Caught: Boolean;
  {$endif}
  {$if defined(FPC_WASM_THREADS) and defined(FPC_WASM_EXNREF_EXCEPTIONS)}
  Worker: TSumThread;
  {$elseif defined(FPC_WASM_THREADS)}
  Worker: TThreadID;
  Operand: LongInt;
  {$endif}
begin
  if SizeOf(Pointer) <> 4 then
    Halt(1);

  Words := TStringList.Create;
  Words.Add('beta');
  Words.Add('alpha');
  Words.Sort;
  New(Sum);
  Sum^ := 0;
  for I := 0 to Words.Count - 1 do
    Inc(Sum^, Length(Words[I]));
  WriteLn(Format('pascal rtl %s %s %d', [Words[0], Words[1], Sum^]));
  Dispose(Sum);
  Words.Free;

  {$ifdef FPC_WASM_EXNREF_EXCEPTIONS}
  Caught := False;
  try
    Converted := StrToInt('invalid');
    WriteLn(Converted);
  except
    on E: EConvertError do
      Caught := True;
  end;
  if not Caught then
    Halt(2);
  WriteLn('pascal eh caught');
  {$endif}

  {$ifdef FPC_WASM_THREADS}
  {$ifdef FPC_WASM_EXNREF_EXCEPTIONS}
  Worker := TSumThread.Create(False, 256 * 1024);
  I := Worker.WaitFor;
  Worker.Free;
  {$else}
  Operand := 19;
  if BeginThread(nil, 256 * 1024, @SumThread, @Operand, 0, Worker) = nil then
    Halt(3);
  I := WaitForThreadTerminate(Worker, -1);
  CloseThread(Worker);
  {$endif}
  if I <> 42 then
    Halt(3);
  WriteLn('pascal thread 42');
  {$endif}
end.
