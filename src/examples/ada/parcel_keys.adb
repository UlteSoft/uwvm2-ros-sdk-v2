with System.String_Hash;

package body Parcel_Keys is
   function Hash is new System.String_Hash.Hash
     (Char_Type => Character, Key_Type => String, Hash_Type => Interfaces.Unsigned_32);

   function Label_Hash (Id : not null access constant Parcel_Id)
     return Interfaces.Unsigned_32 is (Hash (Id.all));

   function Address_Bits return Interfaces.Unsigned_32 is (System.Address'Size);
end Parcel_Keys;
