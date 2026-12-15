with Wros_Guest; use Wros_Guest;
with Interfaces;
procedure Main is
   use type Interfaces.Integer_32;
   use type Interfaces.IEEE_Float_64;
   Status : Interfaces.Integer_32;
   Valid  : Boolean;
begin
   loop
      Status := Connect (3985133563, 8192);
      exit when Status /= 11;
   end loop;
   if Status = 0 then
      loop
         Status := Poll;
         exit when Status /= 11;
      end loop;
   end if;
   Valid := Status = 0 and then Size > 0 and then Byte_At (0) = 87 and then Read (0, 0, 0) = 2.0;
   loop
      Status := Disconnect;
      exit when Status /= 11;
   end loop;
   if not Valid or else Status /= 0 or else Size /= 0 then
      raise Program_Error;
   end if;
end Main;
