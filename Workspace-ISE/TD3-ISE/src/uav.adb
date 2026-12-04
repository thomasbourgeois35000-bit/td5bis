--  Clause with
with Ada.Text_IO;
--  Clause use
use Ada.Text_IO;

--  Implementation du package UAS
package body UAV is
   --  Corps de la fonction TakeOff, renvoie la décision
   function TakeOff (Uav : T_UAV) return Boolean is
   begin
      return Uav.Temp_Battery<60 and Uav.Maintenance is not True and Uav.Battery>=30 and Uav.wind<60 and (Uav.Nb_Available_Motors=4 or (Uav.Emergency is True and Uav.Nb_Available_Motors=3));
   end TakeOff;

   --  Procedure Put d'un UAV
   procedure Put (Uav : T_UAV) is
   begin
      Put ("Battery :" & Integer'Image (Uav.Battery) & ", " &
         "Temp Batt :" & Integer'Image (Uav.Temp_Battery) & ", " &
         "Nb Motors :" & Integer'Image (Uav.Nb_Available_Motors) & ", " &
         "Wind :" & Integer'Image (Uav.Wind) & ", " &
         "Emergency : " & Boolean'Image (Uav.Emergency) & ", " &
         "Maintenance : " & Boolean'Image (Uav.Maintenance));
   end Put;
end UAV;
