with UAV; use UAV;
package Parse_File is

   type T_TakeOff_Data is record
      Drone : T_UAV;
      Authorized : Boolean := True;
   end record;

   function Read_Line (Ligne : String) return T_TakeOff_Data;
end Parse_File;