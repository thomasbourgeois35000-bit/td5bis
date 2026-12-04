--  with Ada.Text_IO, Ada.Integer_Text_IO;
--  Use Ada.Text_IO, Ada.Integer_Text_IO;
with Complex_Nb; use Complex_Nb;
--  with Real_Precision; use Real_Precision;
procedure Tests_Complex is
   Comp : T_Complex;
begin
   Get (Comp);
   Put (Comp);
end Tests_Complex;