
--  Spécifications du package UAS
package UAV is
   subtype T_Battery_Percentage is Integer range 0 .. 100;
   type T_UAV is record
      Battery : T_Battery_Percentage := 100;
      Temp_Battery : Integer;
      Emergency : Boolean := False;
      Wind : Integer;
      Nb_Available_Motors : Integer := 4;
      Maintenance : Boolean := False;
   end record;

   function TakeOff (Uav : T_UAV) return Boolean;
   procedure Put (Uav : T_UAV);
end UAV;