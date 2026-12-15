with Interfaces;

package Wros_Guest is
   pragma Preelaborate;

   --  Status: 0 = success, 11 = retry exact same operation without blocking,
   --  any other value = error (caller may disconnect).
   --  Byte_At returns -1 if unavailable; Read returns NaN if unavailable.

   function Connect
     (Profile_Id  : Interfaces.Unsigned_32;
      Frame_Bytes : Interfaces.Unsigned_32) return Interfaces.Integer_32
   with
     Import        => True,
     Convention    => C,
     External_Name => "wros_guest_connect";

   function Poll return Interfaces.Integer_32
   with
     Import        => True,
     Convention    => C,
     External_Name => "wros_guest_poll";

   function Disconnect return Interfaces.Integer_32
   with
     Import        => True,
     Convention    => C,
     External_Name => "wros_guest_disconnect";

   function Read
     (Field_Id   : Interfaces.Unsigned_32;
      Index      : Interfaces.Unsigned_32;
      Byte_Index : Interfaces.Unsigned_32) return Interfaces.IEEE_Float_64
   with
     Import        => True,
     Convention    => C,
     External_Name => "wros_guest_read";

   function Size return Interfaces.Integer_32
   with
     Import        => True,
     Convention    => C,
     External_Name => "wros_guest_size";

   function Byte_At
     (Index : Interfaces.Unsigned_32) return Interfaces.Integer_32
   with
     Import        => True,
     Convention    => C,
     External_Name => "wros_guest_byte";

end Wros_Guest;
