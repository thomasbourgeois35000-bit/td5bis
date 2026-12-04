package Carrefour is

   type T_Boutons is record
      Pieton  : Boolean;
      Quitter : Boolean;
      Mode    : Boolean;
   end record;

   for T_Boutons use record
      Pieton  at 0 range 0 .. 0;
      Quitter at 0 range 1 .. 1;
      Mode    at 0 range 2 .. 2;
   end record;

   for T_Boutons'Size use 8;

   --  Compléter le package en créant un type T_Feux pour commander les feux

   type T_Feux is record
      Feu1Vert : Boolean;
      Feu1Orange : Boolean;
      Feu1Rouge : Boolean;
      Feu2Vert : Boolean;
      Feu2Orange : Boolean;
      Feu2Rouge : Boolean;
      Feu3Vert : Boolean;
      Feu3Orange : Boolean;
      Feu3Rouge : Boolean;
      Feu4Vert : Boolean;
      Feu4Orange : Boolean;
      Feu4Rouge : Boolean;
   end record;

   for T_Feux use record
      Feu4Vert at 0 range 0 .. 0;
      Feu4Orange at 0 range 1 .. 1;
      Feu4Rouge at 0 range 2 .. 2;
      Feu1Vert at 0 range 3 .. 3;
      Feu1Orange at 0 range 4 .. 4;
      Feu1Rouge at 0 range 5 .. 5;
      Feu2Vert at 0 range 6 .. 6;
      Feu2Orange at 0 range 7 .. 7;
      Feu2Rouge at 0 range 8 .. 8;
      Feu3Vert at 0 range 9 .. 9;
      Feu3Orange at 0 range 10 .. 10;
      Feu3Rouge at 0 range 11 .. 11;
   end record;

   for T_Feux'Size use 16;

   pragma Convention (C_Pass_By_Copy, T_Feux);

   FeuxEteints : constant T_Feux := (others => False);

   --  Compléter le package en créant une constante FeuxOranges avec les
   --  quatre LEDs oranges allumées et les autres éteintes

   FeuxOranges : constant T_Feux := (
      Feu1Orange => True,
      Feu2Orange => True,
      Feu3Orange => True,
      Feu4Orange => True,
      others => False);

   VPvertVSrouge : constant T_Feux := (
      Feu1Vert   => True,
      Feu2Rouge  => True,
      Feu3Vert   => True,
      Feu4Rouge  => True,
      others => False);
   VPorangeVSrouge : constant T_Feux := (
      Feu1Orange   => True,
      Feu2Rouge  => True,
      Feu3Orange   => True,
      Feu4Rouge  => True,
      others => False);
   VProugeVSvert : constant T_Feux := (
      Feu1Rouge   => True,
      Feu2Vert  => True,
      Feu3Rouge   => True,
      Feu4Vert  => True,
      others => False);
   VProugeVSorange : constant T_Feux := (
      Feu1Rouge   => True,
      Feu2Orange  => True,
      Feu3Rouge   => True,
      Feu4Orange  => True,
      others => False);

end Carrefour;