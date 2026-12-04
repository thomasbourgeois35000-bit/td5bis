--  with Ada.Real_Time; use Ada.Real_Time;

with Carrefour; use Carrefour;

--  Spécification du package Controleur
package Controleur is
   --  Déclaration des tâches
   task type T_ControlerCommander;
   task type T_AcquerirBoutons;

   type T_Phase is record
      Affichage : T_Feux;
      Duree : Duration;
   end record;

   --  Déclaration d'un tableau pour les différentes phases d'un cycle
   type T_Cycle is array (Positive range <>) of T_Phase;

   --  Déclaration de la procédure ExecuterCycle
   procedure ExecuterCycle (Cycle : T_Cycle);

   --  Déclaration du cycle de panne
   Cycle_Panne : constant T_Cycle := (
      (FeuxOranges, 1.0),
      (FeuxEteints, 1.0)
   );

   Cycle_Normal : constant T_Cycle := (
      (VPvertVSrouge, 8.0),
      (VPorangeVSrouge, 2.0),
      (VProugeVSvert, 4.0),
      (VProugeVSorange, 2.0)
   );

   Arret : Boolean := False;
   type T_mode is (Mode_Normal, Mode_Panne);
   Mode : T_mode := Mode_Normal;
end Controleur;