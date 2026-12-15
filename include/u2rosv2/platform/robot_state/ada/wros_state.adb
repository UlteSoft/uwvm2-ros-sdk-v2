with System;
package body Wros_State is
   function Project (Data : System.Address; Size, Profile, Field, Index, Octet : Word)
      return Interfaces.C.double with Import, Convention => C, External_Name => "wros_state_read";
   function Read (Data : Bytes; Profile, Field : Word; Index, Octet : Word := 0)
      return Interfaces.C.double is
   begin
      if Data'Length > 15380 then
         raise Constraint_Error;
      end if;
      return Project (Data'Address, Word (Data'Length), Profile, Field, Index, Octet);
   end Read;
end Wros_State;
