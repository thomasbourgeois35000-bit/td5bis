--  Clause with
with Ada.Text_IO;
--  Clause use
use Ada.Text_IO;
with UAV; use UAV;
with Parse_File; use Parse_File;

--  Procedure principale
procedure Tests_Decollage is
   --  Declaration de variables si besoin
   Decision : T_TakeOff_Data;
   File_Data : File_Type;
   Ligne : String (1 .. 1024);
   Dernier   : Natural;
   NbTests : Natural := 0;
   NbOk : Natural := 0;
begin
   --  1. Ouverture du fichier en lecture
   Open (File_Data, In_File, "donnees_drones.txt");
   --  2. Boucle de lecture ligne par ligne
   while not End_Of_File (File_Data) loop
      --  Récupération d'une ligne du fichier
      Get_Line (File_Data, Ligne, Dernier);
      --  Tant que le fichier n'est pas vide
      if Dernier /= 0 then
         NbTests := NbTests + 1;
         --  On parse la ligne pour récupérer les données
         Decision := Read_Line (Ligne);
         Put (Decision.Drone);
         Put (", Décision Take off : ");
         if TakeOff (Decision.Drone) then
            Put ("GO");
         else
            Put ("NO GO");
         end if;
         if TakeOff (Decision.Drone) /= Decision.Authorized then
            Put_Line ("      => Erreur : Test KO");
         else
            Put_Line ("      => OK");
            NbOk := NbOk + 1;
         end if;
      end if;
   end loop;
   Put_Line ("Votre programme a pris " & NbOk'Image &
   " la bonne décision sur " & NbTests'Image & "tests");
   Close (File_Data);
end Tests_Decollage;