with Ada.Text_IO;
use Ada.Text_IO;
with Ada.Integer_Text_IO;
use Ada.Integer_Text_IO;

package body Vector_3D is

   procedure Put (Var : T_Vector_3D) is
   begin
      Put ("(" & Var.x'Image & "," &  Var.y'Image & "," & Var.z'Image & ")");
   end Put;

   procedure Get (Var : out T_Vector_3D) is
   begin
      Put ("Coordonnées");
      Get (Var.x);
      Get (Var.y);
      Get (Var.z);
   end Get;
   function Prod_Scal (V1, V2 : T_Vector_3D) return Integer is
   begin
      return (V1.x * V2.x + V1.y * V2.y + V1.z * V2.z);
   end Prod_Scal;
   function Prod_Vect (V1, V2 : T_Vector_3D) return T_Vector_3D is
   begin
      return (x => V1.y * V2.z - V2.y * V1.z,
      y => V1.z * V2.x - V2.z * V1.x, z => V1.x * V2.y - V2.x * V1.y
      );
   end Prod_Vect;

end Vector_3D;
