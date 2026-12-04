--  Clause with
with Ada.Text_IO, Ada.Integer_Text_IO;
--  Clause use
use Ada.Text_IO, Ada.Integer_Text_IO;

procedure Unsynchro2 is
--  Compte bancaire du gagnant
   Cpt_Gagnant : Integer := 0;
   verrou : Boolean := False;
begin
   taches : declare
   --  Tache de virement depuis le premier compte
      task PaymentFromCpt1;
      task body PaymentFromCpt1 is
         --  Variables locales de PaymentFromCpt1
         Solde : Integer;
      begin
         --  Répéter 1000000 de fois
         for i in 1 .. 1000000 loop
               loop
                  if verrou = False then
                     verrou := True;
                     exit;
                  end if;
               end loop;
               --  Virement de 1 euro
               Solde := Cpt_Gagnant;
               Cpt_Gagnant := Solde + 1;
               verrou := False;
         end loop;
      end PaymentFromCpt1;

      task PaymentFromCpt2;
      task body PaymentFromCpt2 is
      --  Variables locales de PaymentFromCpt2
         Solde : Integer;
      begin
         --  Répéter 1000000 de fois
         for i in 1 .. 1000000 loop
               loop
                  if verrou = False then
                     verrou := True;
                     exit;
                  end if;
               end loop;
               --  Virement de 1 euro
               Solde := Cpt_Gagnant;
               Cpt_Gagnant := Solde + 1;
               verrou := False;
         end loop;
      end PaymentFromCpt2;
   begin
      null;
   end taches;
   Put (Cpt_Gagnant);
   New_Line;
   Put_Line ("===FIN===");
end Unsynchro2;