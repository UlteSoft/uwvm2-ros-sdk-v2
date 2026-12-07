program Sequence;

type
  NodePtr = ^Node;
  Node = record
    Value: Integer;
    Next: NodePtr
  end;
var
  Head, Item, NextItem: NodePtr;
  I, Sum: Integer;

begin
  Head := nil;
  for I := 1 to 24 do
  begin
    New(Item);
    Item^.Value := I;
    Item^.Next := Head;
    Head := Item
  end;
  Sum := 0;
  while Head <> nil do
  begin
    NextItem := Head^.Next;
    Sum := Sum + Head^.Value;
    Dispose(Head);
    Head := NextItem
  end;
  if Sum <> 300 then
    Halt(2);
  Writeln('pascal sequence: ', Sum)
end.
