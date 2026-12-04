
package body Real_Precision is
   --  La fonction Sin qui calcule le sinus en radians de Var
   function Sin (Var : T_Real_Prec) return T_Real_Prec is
   begin
      return T_Real_Prec (Sin (Float (Var)));
   end Sin;

   --  La fonction Cos qui calcule le cosinus en radians de Var
   function Cos (Var : T_Real_Prec) return T_Real_Prec is
   begin
      return T_Real_Prec (Cos (Float (Var)));
   end Cos;

   --  La fonction Tan qui calcule la tangente en radians de Var
   function Tan (Var : T_Real_Prec) return T_Real_Prec is
   begin
      return T_Real_Prec (Tan (Float (Var)));
   end Tan;

   --  La fonction ArcSin qui calcule le Arcsin de Var
   function ArcSin (Var : T_Real_Prec) return T_Real_Prec is
   begin
      return T_Real_Prec (Arcsin (Float (Var)));
   end ArcSin;

   --  La fonction ArcCos qui calcule le ArcCos de Var
   function ArcCos (Var : T_Real_Prec) return T_Real_Prec is
   begin
      return T_Real_Prec (Arccos (Float (Var)));
   end ArcCos;

   --  La fonction ArcTan qui calcule la ArcTan de Var
   function ArcTan (Var : T_Real_Prec) return T_Real_Prec is
   begin
      return T_Real_Prec (Arctan (Float (Var)));
   end ArcTan;

   --  La fonction Sqrt qui calcule la racine de Var
   function Sqrt (Var : T_Real_Prec) return T_Real_Prec is
   begin
      return T_Real_Prec (Sqrt (Float (Var)));
   end Sqrt;

   procedure Put (Var : T_Real_Prec) is
   begin
      T_Real_Prec_IO.Put (Var);
   end Put;

   procedure Get (Var : out T_Real_Prec) is
   begin
      T_Real_Prec_IO.Get (Var);
   end Get;
end Real_Precision;