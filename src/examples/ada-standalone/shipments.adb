package body Shipments is
   Parcels : Natural;

   function Total return Natural is (Parcels);

   procedure Receive (Count : Natural) is
   begin
      Parcels := Parcels + Count;
   end Receive;
begin
   Parcels := 41;
end Shipments;
