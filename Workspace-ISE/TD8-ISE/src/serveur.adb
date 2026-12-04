with Ada.Text_IO; use Ada.Text_IO;
with GNAT.Sockets; use GNAT.Sockets;
with Types_Net_Game;
use Types_Net_Game;

procedure Serveur is

   --  Socket d'écoute du serveur
   Server : Socket_Type;

   --  Socket créée à la connexion d'un client
   Guest : Socket_Type;

   --  Adresse (Ip et Numéro de port) d'écoute
   Addr_Serv : Sock_Addr_Type;

      --  Adresse (Ip et Numéro de port) du client
   Addr_Guest : Sock_Addr_Type;

   --  Canal de communication (transfert de donnees)
   Channel : Stream_Access;

   --  Numéro du tour de jeu
   Round : Integer := 1;

   --  Entier cherché
   Choice : constant T_Choice := 42;

   --  Choix du client
   Guess : T_Choice;

begin

   --  Création du socket serveur
   --  UDP : Socket_Datagram
   --  TCP : Socket_Stream
   Create_Socket (Server, Family_Inet, Socket_Stream);

   --  Association de Addr_Serv avec l'adresse IP et lr port d'écoute
   Addr_Serv.Addr := Inet_Addr ("127.0.0.1");
   Addr_Serv.Port := 8089;

   --  Options du serveur
   Set_Socket_Option (Server, Socket_Level, (Reuse_Address, True));

   --  Association de la socket avec l'adresse d'écoute
   Bind_Socket (Server, Addr_Serv);

   --  Ecoute d'une demande connexion sur la socket
   Listen_Socket (Server);
   Put_Line ("Wait Connection...");

   --  Acceptation d'une connexion
   --  Guest est une socket créée et dédiée à la communication
   --  avec le client connecté. L'adresse (IP et port) du client
   --  est stockée dans Addr_Guest
   Accept_Socket (Server, Guest, Addr_Guest);
   Put_Line ("Connection ok...");

   --  Mise en place du canal de communication (transfert de données)
   --  avec le client connecté
   Channel := Stream (Guest);

   --  Boucle de communication
   Communication : loop

      --  Attente de l'envoi d'une proposition
      Integer'Read (Channel, Guess);
      --  Affichae de la valeur du client
      Put_Line ("Val guess : " & Guess'Image);

      --  Si 7 tours de jeu ont déjà eu lieu (début du huitième)
      --  alors le joueur a perdu => 'P' est envoyé au client
      if Round = 8
      then
         Character'Write (Channel, 'P');
         exit Communication;
      end if;

      --  Test de comparaison entre la réponse recherchée (Choice)
      --  et la proposition du client (Guess)
      --  Si égalité alors le client a gagné => 'G' est envoyé au client
      --  Si la proposition est supérieure à
      --  la réponse => '-'' est envoyé au client
      --  Sinon elle est inférieure => '+'' est envoyé au client
      if Guess = Choice
      then
         Character'Write (Channel, 'G');
         exit Communication;
      elsif Guess > Choice
      then
         Character'Write (Channel, '-');
      else
         Character'Write (Channel, '+');
      end if;

      --  Incrémentation du numéro du tour
      Round := Round + 1;
   end loop Communication;

   --  Fermeture des deux sockets
   Close_Socket (Guest);
   Close_Socket (Server);

end Serveur;
