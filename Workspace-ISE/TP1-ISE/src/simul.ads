with Carrefour; use Carrefour;

package Simul is

   protected Simu is
      --  Le mot-clé protected interdit les accès concurrents au simulateur

      procedure InitialiseFeux;
      --  Connexion à la maquette (automatique au chargement du paquetage)

      function LireBoutons return T_Boutons;
      --  Lire l'état des boutons de la maquette

      procedure EcrireFeux (valeur : T_Feux);
      --  Ecrire l'état des feux de la maquette

      procedure FinFeux;
      --  Déconnexion de la maquette

   end Simu;

end Simul;
