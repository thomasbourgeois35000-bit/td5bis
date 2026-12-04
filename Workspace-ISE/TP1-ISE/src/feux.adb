with Controleur; use Controleur;
with Simul;      use Simul;

--  Programme principal
procedure Feux is

begin

   Simu.InitialiseFeux;
   Simulation :
   declare  -- Instantiation des tâches
      ControlerCommander : T_ControlerCommander;
      AcquerirBoutons : T_AcquerirBoutons;
   begin
      null;  -- Simulation en cours
   end Simulation;

   Simu.FinFeux;

end Feux;
