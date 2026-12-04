package Complex_Nb is
   --  Un nombre complexe sous forme cartesienne
   type T_Complex is record
      --  Partie reelle entiere
      Reelle : Integer;
      --  Partie imaginaire entiere
      Imaginaire : Integer;
   end record;
   --  La fonction Complex prend deux entiers (Re et Im) et renvoie un complexe
   --  function Complex (Re : Integer; Im : Integer) return T_Complex;

   --  La procedure Update_Re met a jour la partie reelle de Var
   --  procedure Update_Re (Var : in out T_Complex; NewRe : Integer);

   --  La procedure Update_Im met a jour la partie imaginaire de Var
   --  procedure Update_Im (Var : in out T_Complex; NewIm : Integer);

   --  La fonction Partie_Relle renvoie la partie relle de Var
   --  function Partie_Relle (Var : T_Complex) return Integer;

   --  La fonction teste si Var est un imaginaire pur
   --  function ImaginairePur (Var : T_Complex) return Boolean;

   --  La fonction Partie_Imaginaire renvoie la partie imaginaire de Var
   --  function Partie_Imaginaire (Var : T_Complex) return Integer;

   --  La procedure Put affiche dans le terminal la valeur de Var
   procedure Put (Var : T_Complex);

   --  La procedure Get recupere depuis le terminal un nombre complexe
   procedure Get (Var : out T_Complex);
end Complex_Nb;