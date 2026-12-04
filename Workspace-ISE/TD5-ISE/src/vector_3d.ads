package Vector_3D is
   type T_Vector_3D is record
      x, y, z : Integer;
   end record;
   procedure Put (Var : T_Vector_3D);
   procedure Get (Var : out T_Vector_3D);
   function Prod_Scal (V1, V2 : T_Vector_3D) return Integer;
   function Prod_Vect (V1, V2 : T_Vector_3D) return T_Vector_3D;

end Vector_3D;
