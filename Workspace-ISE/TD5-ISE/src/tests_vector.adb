with Vector_3D; use Vector_3D;
with Ada.Text_IO; use Ada.Text_IO;
--  with Ada.Integer_Text_IO; use Ada.Integer_Text_IO;

procedure Tests_Vector is
   Vect : T_Vector_3D;
begin
   Get (Vect);
   Put (Vect);
   New_Line;
end Tests_Vector;