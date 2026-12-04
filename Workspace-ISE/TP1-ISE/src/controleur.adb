with Simul; use Simul;
with Ada.Text_IO; use Ada.Text_IO;

package body Controleur is

   --  procédure ExecuterCycle
   procedure ExecuterCycle (Cycle : T_Cycle) is
   begin
      --  Parcours des différentes phases
      for I in Cycle'First .. Cycle'Length loop
         Simu.EcrireFeux (Cycle (I).Affichage);
         delay Cycle (I).Duree;
      end loop;

   end ExecuterCycle;

   --  tâche de contrôle des feux
   task body T_ControlerCommander is
   begin
      loop
         case Mode is
            when Mode_Normal => ExecuterCycle (Cycle_Normal);
            when Mode_Panne => ExecuterCycle (Cycle_Panne);
         end case;
         if Arret then
            Simu.EcrireFeux (FeuxEteints);
            exit;
         end if;
      end loop;
   end T_ControlerCommander;

   --  tâche de lecture des boutons
   task body T_AcquerirBoutons is
      Boutons : T_Boutons;
      PrecBoutons : T_Boutons := (others => False);
      Periode : constant Duration := 0.05;
   begin
      --  Boucle infinie
      loop
         --  lecture de l'état des boutons
         Boutons := Simu.LireBoutons;
         --  Si un appui sur le bouton mode est détecté alors...
         if Boutons.Mode and not PrecBoutons.Mode then
            Put_Line ("Bouton mode appuyé...");
            case Mode is
               when Mode_Normal => Mode := Mode_Panne;
               when Mode_Panne => Mode := Mode_Normal;
            end case;
         end if;
         --  Si un appui sur le bouton arret est détecté alors...
         if Boutons.Quitter and not PrecBoutons.Quitter then
            Put_Line ("Bouton quitter appuyé...");
            Arret := True;
         end if;
         exit when Arret;
         PrecBoutons := Boutons;
         delay Periode;
      end loop;
   end T_AcquerirBoutons;
end Controleur;