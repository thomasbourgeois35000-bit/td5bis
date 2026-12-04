with Ada.Text_IO, Ada.Integer_Text_IO; use Ada.Text_IO, Ada.Integer_Text_IO;
with GNAT.Sockets; use GNAT.Sockets;
with Types_Net_Game;
use Types_Net_Game;

procedure Client_Corrected is
   --  Socket de communication avec le serveur
   Server : Socket_Type;

   --  Adresse (Ip et Numéro de port) du serveur
   Addr_Serv : Sock_Addr_Type;

   --  Canal de communication (transfert de donnees)
   Channel : Stream_Access;

   --  Réponse du serveur à la proposition
   Answer  : Character;

   --  Choix du client a envoyé au serveur
   Guess : T_Choice;

begin
   --  connexion
   --  Création du socket serveur
   --  UDP : Socket_Datagram
   --  TCP : Socket_Stream
   Create_Socket (Server, Family_Inet, Socket_Stream);

   --  Association de Addr_Serv avec l'adresse IP et lr port d'écoute
   Addr_Serv.Addr := Inet_Addr ("127.0.0.1");
   Addr_Serv.Port := 8089;

   --  Connexion au serveur
   Connect_Socket (Server, Addr_Serv);

   --  Mise en place du canal de communication (transfert de données)
   --  avec le client connecté
   Channel := Stream (Server);

   Communication : loop
      Put ("Choisir un nombre entre 0 et 100 : ");
      Get (Guess);
      New_Line;
      Integer'Write (Channel, Guess);
      Character'Read (Channel, Answer);
      Put_Line ("Réponse du Serveur : " & Character'Image (Answer));
      exit Communication when Answer = 'P' or Answer = 'G';
   end loop Communication;
   --  fermeture
   --  Close_Socket (Server);
end Client_Corrected;
