--  Clause with
with Ada.Text_IO, Ada.Integer_Text_IO, Semaphores;
--  Clause use
use Ada.Text_IO, Ada.Integer_Text_IO, Semaphores;

procedure PaySem_Corrected is
   --  Compte bancaire du gagnant
   Cpt_Gagnant : Integer := 0;
   --  Mutex
   Mut : Mutex;
begin
   taches : declare
      --  Tache de virement depuis le premier compte
      task PaymentFromCpt1;
      task body PaymentFromCpt1 is
         --  Variables locales à PaymentFromCpt1
         Solde : Integer;
      begin
         --  Répéter 1000000 de fois
         for i in 1 .. 1000000 loop
               --  Virement de 1 euro
               Mut.Prendre;
               Solde := Cpt_Gagnant;
               Cpt_Gagnant := Solde + 1;
               Mut.Vendre;
         end loop;
      end PaymentFromCpt1;

      --  Tache de virement depuis le second compte
      task PaymentFromCpt2;
      task body PaymentFromCpt2 is
         --  Variables locale à PaymentFromCpt2
         Solde : Integer;
      begin
         --  Répéter 1000000 de fois
         for i in 1 .. 1000000 loop
               --  Virement de 1 euro
               Mut.Prendre;
               Solde := Cpt_Gagnant;
               Cpt_Gagnant := Solde + 1;
               Mut.Vendre;
         end loop;
      end PaymentFromCpt2;
   begin
      null;
   end taches;
   Put (Cpt_Gagnant);
   New_Line;
   Put_Line ("===FIN===");
end PaySem_Corrected;