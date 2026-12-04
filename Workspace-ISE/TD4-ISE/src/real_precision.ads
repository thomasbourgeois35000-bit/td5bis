with Ada.Text_IO; use Ada.Text_IO;
with Ada.Numerics.Generic_Elementary_Functions;

package Real_Precision is
   --  Un nombre complexe sous forme cartesienne
   type T_Real_Prec is delta 2.0**(-3) range -100.0 .. 100.0;

   package Float_Functions is new
   Ada.Numerics.Generic_Elementary_Functions (Float);
   use Float_Functions;

   package T_Real_Prec_IO is new Fixed_IO (T_Real_Prec);
   --  use T_Real_Prec_IO;

   --  La fonction Sin qui calcule le sinus de Var en radians
   function Sin (Var : T_Real_Prec) return T_Real_Prec;

   --  La fonction Cos qui calcule le cosinus de Var en radians
   function Cos (Var : T_Real_Prec) return T_Real_Prec;

   --  La fonction Tan qui calcule la tangente de Var en radians
   function Tan (Var : T_Real_Prec) return T_Real_Prec;

   --  La fonction ArcSin qui calcule la ArcTan de Var
   function ArcSin (Var : T_Real_Prec) return T_Real_Prec;

   --  La fonction ArcCon qui calcule la ArcTan de Var
   function ArcCos (Var : T_Real_Prec) return T_Real_Prec;

   --  La fonction ArcTan qui calcule la ArcTan de Var
   function ArcTan (Var : T_Real_Prec) return T_Real_Prec;

   --  La fonction Sqrt qui calcule la racine de Var
   function Sqrt (Var : T_Real_Prec) return T_Real_Prec;

   --  La procedure Put affiche dans le terminal la valeur de Var
   --  procedure Put (Var : T_Real_Prec);
   procedure Put (Var : T_Real_Prec);

   --  La procedure Get recupere depuis le terminal un nombre complexe
   --  procedure Get (Var : out T_Real_Prec);
   procedure Get (Var : out T_Real_Prec);
end Real_Precision;