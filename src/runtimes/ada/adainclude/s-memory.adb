------------------------------------------------------------------------------
--                                                                          --
--                         GNAT RUN-TIME COMPONENTS                         --
--                                                                          --
--                         S Y S T E M . M E M O R Y                        --
--                                                                          --
--                                 B o d y                                  --
--                                                                          --
--          Copyright (C) 2001-2020, Free Software Foundation, Inc.         --
--                                                                          --
-- GNAT is free software;  you can  redistribute it  and/or modify it under --
-- terms of the  GNU General Public License as published  by the Free Soft- --
-- ware  Foundation;  either version 3,  or (at your option) any later ver- --
-- sion.  GNAT is distributed in the hope that it will be useful, but WITH- --
-- OUT ANY WARRANTY;  without even the  implied warranty of MERCHANTABILITY --
-- or FITNESS FOR A PARTICULAR PURPOSE.                                     --
--                                                                          --
-- As a special exception under Section 7 of GPL version 3, you are granted --
-- additional permissions described in the GCC Runtime Library Exception,   --
-- version 3.1, as published by the Free Software Foundation.               --
--                                                                          --
-- You should have received a copy of the GNU General Public License and    --
-- a copy of the GCC Runtime Library Exception along with this program;     --
-- see the files COPYING3 and COPYING.RUNTIME respectively.  If not, see    --
-- <http://www.gnu.org/licenses/>.                                          --
--                                                                          --
-- GNAT was originally developed  by the GNAT team at  New York University. --
-- Extensive contributions were provided by Ada Core Technologies Inc.      --
--                                                                          --
------------------------------------------------------------------------------

--  WASIp1 uses one allocator for Ada, C and every module sharing the heap.
--  The selected libc provides the guest ABI's alignment and WasmMTE policy.

package body System.Memory is

   function C_Malloc (Size : size_t) return Address
     with Import, Convention => C, External_Name => "malloc";

   procedure C_Free (Ptr : Address)
     with Import, Convention => C, External_Name => "free";

   function C_Realloc (Ptr : Address; Size : size_t) return Address
     with Import, Convention => C, External_Name => "realloc";

   function Allocation_Size (Size : size_t) return size_t is
   begin
      if Size = size_t'Last then
         raise Storage_Error with "object too large";
      end if;
      return size_t'Max (Size, 1);
   end Allocation_Size;

   function Alloc (Size : size_t) return Address is
      Result : constant Address := C_Malloc (Allocation_Size (Size));
   begin
      if Result = Null_Address then
         raise Storage_Error with "heap exhausted";
      end if;
      return Result;
   end Alloc;

   procedure Free (Ptr : Address) is
   begin
      C_Free (Ptr);
   end Free;

   function Realloc (Ptr : Address; Size : size_t) return Address is
      Result : constant Address := C_Realloc (Ptr, Allocation_Size (Size));
   begin
      if Result = Null_Address then
         raise Storage_Error with "heap exhausted";
      end if;
      return Result;
   end Realloc;

end System.Memory;
