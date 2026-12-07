with Interfaces;

package Parcel_Keys with Pure is
   subtype Parcel_Id is String (1 .. 16);

   --  Hash all sixteen bytes of a parcel label using GNAT's string hash.
   function Label_Hash (Id : not null access constant Parcel_Id)
     return Interfaces.Unsigned_32
     with Export, Convention => C, External_Name => "parcel_label_hash";

   --  Report the size of the address that Ada will use to read a label.
   function Address_Bits return Interfaces.Unsigned_32
     with Export, Convention => C, External_Name => "parcel_address_bits";
end Parcel_Keys;
