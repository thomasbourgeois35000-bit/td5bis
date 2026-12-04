with Ada.Text_IO, Ada.Integer_Text_IO; use Ada.Text_IO, Ada.Integer_Text_IO;
with GNAT.Sockets; use GNAT.Sockets;
with Types_Net_Game;
use Types_Net_Game;

procedure Client is
   --  Socket de communication avec le serveur
   Server : Socket_Type;

   --  Adresse (Ip et Numéro de port) du serveur
   Addr_Serv : Sock_Addr_Type;

   --  Canal de communication (transfert de donnees)
   --  Channel : Stream_Access;

   --  Réponse du serveur à la proposition
   --  Answer  : Character;

   --  Choix du client a envoyé au serveur
   Guess : T_Choice;

begin
   --  connexion
   Communication : loop
      Put ("Choisir un nombre entre 0 et 100 : ");
      Get (Guess);
      New_Line;
      exit Communication;
   end loop Communication;
   --  fermeture
end Client;
