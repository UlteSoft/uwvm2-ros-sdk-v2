unit wros_guest;

{$mode objfpc}

interface

{ Status: 0 = success, 11 = retry exact same operation without blocking,
  any other value = error (caller may disconnect).
  ByteAt returns -1 if unavailable; Read returns NaN if unavailable. }

function Connect(profileId: UInt32; frameBytes: UInt32): Int32; cdecl; external name 'wros_guest_connect';
function Poll: Int32; cdecl; external name 'wros_guest_poll';
function Disconnect: Int32; cdecl; external name 'wros_guest_disconnect';
function Read(fieldId: UInt32; index: UInt32; byteIndex: UInt32): Double; cdecl; external name 'wros_guest_read';
function Size: Int32; cdecl; external name 'wros_guest_size';
function ByteAt(index: UInt32): Int32; cdecl; external name 'wros_guest_byte';

implementation

end.
