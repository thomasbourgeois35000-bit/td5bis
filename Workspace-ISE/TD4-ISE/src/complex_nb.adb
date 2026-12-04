with Ada.Text_IO;
use Ada.Text_IO;
with Ada.Integer_Text_IO;
use Ada.Integer_Text_IO;

package body Complex_Nb is
   --  Fonction qui prend deux entiers et renvoie un nombre complexe
   --  function Complex (Re : Integer; Im : Integer) return T_Complex is
   --  begin
   --     return ;
   --  end Complex;

   --  La procedure Update_Re met a jour la partie reelle de Var
   --  procedure Update_Re (Var : in out T_Complex; NewRe : Integer) is
   --  begin

   --  end Update_Re;

   --  La procedure Update_Im met a jour la partie imaginaire de Var
   --  procedure Update_Im (Var : in out T_Complex; NewIm : Integer) is
   --  begin

   --  end Update_Im;

   --  La fonction Partie_Reelle renvoie la partie reelle de Var
   --  function Partie_Relle (Var : T_Complex) return Integer is
   --  begin
   --     return ;
   --  end Partie_Relle;

   --  La fonction teste si Var est un imaginaire pur
   --  function ImaginairePur (Var : T_Complex) return Boolean is
   --  begin
   --     return ;
   --  end ImaginairePur;

   --  La fonction Partie_Imaginaire renvoie la partie imaginaire de Var
   --  function Partie_Imaginaire (Var : T_Complex) return Integer is
   --  begin
   --     return ;
   --  end Partie_Imaginaire;

   --  La procedure Put affiche dans le terminal la valeur de Var
   procedure Put (Var : T_Complex) is
   begin
      Put (Var.Reelle'Image);
      if Var.Imaginaire >= 0
      then
         Put ("+");
      end if;
      Put (Var.Imaginaire'Image & "j");
   end Put;

   --  La procedure Get recupere depuis le terminal un nombre complexe
   procedure Get (Var : out T_Complex) is
   begin
      Put_Line ("Rentrez un nombre complexe :");
      Put_Line ("La partie réelle :");
      Get (Var.Reelle);
      Put_Line ("et la partie imaginaire :");
      Get (Var.Imaginaire);
   end Get;
end Complex_Nb;