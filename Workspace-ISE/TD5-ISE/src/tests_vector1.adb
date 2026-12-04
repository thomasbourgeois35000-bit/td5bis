with Vector_3D; use Vector_3D;
with Ada.Text_IO; use Ada.Text_IO;
with Ada.Integer_Text_IO; use Ada.Integer_Text_IO;

procedure Tests_Vector1 is
   V1, V2 : T_Vector_3D;
begin
   V1 := (-1, 3, 2);
   V2 := (2, -2, -1);
   --  V1 . V2 = -10
   Put (Prod_Scal (V1, V2));
   New_Line;
   --  V1 ^ V2 = (1, 3, -4)
   Vector_3D.Put (Prod_Vect (V1, V2));
end Tests_Vector1;
