--  Clause with
with Ada.Text_IO, Ada.Integer_Text_IO;
--  Clause use
use Ada.Text_IO, Ada.Integer_Text_IO;
--  Nom de la procedure principale
procedure premier_programme is
   Var : Integer := 13;
begin
   for I in 1 .. 3 loop
      Put_Line ("Rentrez un nouveau numéro");
      Get (Var);
      Put_Line ("Votre numéro : " & Integer'Image (Var));
      New_Line;
   end loop;
end premier_programme;