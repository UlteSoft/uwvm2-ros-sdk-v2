with Shipments;
with System.IO;

procedure Manifest is
begin
   Shipments.Receive (6);
   System.IO.Put ("parcels=");
   System.IO.Put (Integer (Shipments.Total));
   System.IO.New_Line;
end Manifest;
