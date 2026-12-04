with Ada.Strings.Fixed;   use Ada.Strings.Fixed;

package body Parse_File is

   function Read_Line (Ligne : String) return T_TakeOff_Data is
      Dernier   : constant Natural := Ligne'Last;

      --  Index pour le parcours des mots
      Debut     : Positive;
      Fin       : Natural;
      Decision : T_TakeOff_Data;
   begin
      Debut := Ligne'First;

      --  Battery
      --  Trouver le début du premier mot (ignorer les espaces initiaux)
      Debut := Index_Non_Blank (Ligne (Debut .. Dernier));
      --  Trouver l'espace suivant qui marque la fin du mot
      Fin := Index (Source => Ligne (Debut .. Dernier), Pattern => " ");
      Decision.Drone.Battery := Integer'Value (Ligne (Debut .. Fin - 1));

      --  Temp Battery
      Debut := Fin;
      Debut := Index_Non_Blank (Ligne (Debut .. Dernier));
      --  Trouver l'espace suivant qui marque la fin du mot
      Fin := Index (Source => Ligne (Debut .. Dernier), Pattern => " ");
      Decision.Drone.Temp_Battery := Integer'Value (Ligne (Debut .. Fin - 1));

      --  Emergency
      Debut := Fin;
      Debut := Index_Non_Blank (Ligne (Debut .. Dernier));
      --  Trouver l'espace suivant qui marque la fin du mot
      Fin := Index (Source => Ligne (Debut .. Dernier), Pattern => " ");
      Decision.Drone.Emergency := Boolean'Value (Ligne (Debut .. Fin - 1));

      --  Wind
      Debut := Fin;
      Debut := Index_Non_Blank (Ligne (Debut .. Dernier));
      --  Trouver l'espace suivant qui marque la fin du mot
      Fin := Index (Source => Ligne (Debut .. Dernier), Pattern => " ");
      Decision.Drone.Wind := Integer'Value (Ligne (Debut .. Fin - 1));

      --  Nb motors
      Debut := Fin;
      Debut := Index_Non_Blank (Ligne (Debut .. Dernier));
      --  Trouver l'espace suivant qui marque la fin du mot
      Fin := Index (Source => Ligne (Debut .. Dernier), Pattern => " ");
      Decision.Drone.Nb_Available_Motors := Integer'Value (
      Ligne (Debut .. Fin - 1));

      --  Maintenance
      Debut := Fin;
      Debut := Index_Non_Blank (Ligne (Debut .. Dernier));
      --  Trouver l'espace suivant qui marque la fin du mot
      Fin := Index (Source => Ligne (Debut .. Dernier), Pattern => " ");
      Decision.Drone.Maintenance := Boolean'Value (Ligne (Debut .. Fin - 1));

      --  Authorized
      Debut := Fin;
      Debut := Index_Non_Blank (Ligne (Debut .. Dernier));
      --  Trouver l'espace suivant qui marque la fin du mot
      Fin := Index (Source => Ligne (Debut .. Dernier), Pattern => " ");
      Decision.Authorized := Boolean'Value (Ligne (Debut .. Fin - 1));
      return Decision;
   end Read_Line;
end Parse_File;