with Interfaces.C;
package Wros_Platform with Pure is
   function Verify_Sample (Truncate_One : Interfaces.C.int) return Interfaces.C.int
     with Import, Convention => C, External_Name => "wros_pas_verify_sample";
end Wros_Platform;
