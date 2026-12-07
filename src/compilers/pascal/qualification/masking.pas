program MaskedMemory;
{$mode objfpc}{$H+}
{$M 1048576,2097152,4194304}

type
  TReading = record
    First, Second: LongInt;
  end;
  PReading = ^TReading;

const
  AddressExtension = {$ifdef WROS_ADM8} $A5000000 {$else} $A0000000 {$endif};

var
  Slot: TReading;
  View: PReading;
begin
  Slot.First := 19;
  Slot.Second := 23;
  View := PReading(PtrUInt(@Slot) or PtrUInt(AddressExtension));
  if View^.First + View^.Second <> 42 then
    Halt(2);
  View^.Second := View^.Second + 1;
  if Slot.Second <> 24 then
    Halt(3);
  WriteLn('pascal adm 43');
end.
