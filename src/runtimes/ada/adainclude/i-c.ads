--  C scalar and character types used by the freestanding WROS guest.
--  Standard'Address_Size follows the GNAT target table for each guest ABI.
package Interfaces.C is
   pragma Pure;
   type int is range -2 ** 31 .. 2 ** 31 - 1;
   for int'Size use 32;
   type size_t is mod 2 ** Standard'Address_Size;
   for size_t'Size use Standard'Address_Size;
   type char is new Character;
   for char'Size use 8;
   nul : constant char := char'Val (0);
   type char_array is array (size_t range <>) of aliased char;
   pragma Convention (C, char_array);
end Interfaces.C;
