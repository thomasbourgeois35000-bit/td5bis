package body Simul is

   protected body Simu is

      procedure InitialiseFeux is
         procedure CInitialiseFeux;
         pragma Import (C, CInitialiseFeux, "InitialiseFeux");
      begin
         CInitialiseFeux;
      end InitialiseFeux;

      function LireBoutons return T_Boutons is
         function CLireBoutons return T_Boutons;
         pragma Import (C, CLireBoutons, "LireBoutons");
      begin
         return CLireBoutons;
      end LireBoutons;

      procedure EcrireFeux (valeur : T_Feux) is
         procedure CEcrireFeux (valeur : T_Feux);
         pragma Import (C, CEcrireFeux, "EcrireFeux");
      begin
         CEcrireFeux (valeur);
      end EcrireFeux;

      procedure FinFeux is
         procedure CFinFeux;
         pragma Import (C, CFinFeux, "FinFeux");
      begin
         CFinFeux;
      end FinFeux;

   end Simu;

end Simul;
