package Semaphores is
   ------------------------
   ------ Semaphore -------
   ------------------------
   --  Déclaration du type protégé Semaphore (accès restreint)
   protected type Semaphore (Initial_Value : Natural)
      --  Valeur initiale du compteur
   is
      entry Prendre;
      --  entry : accès conditionnel
      --  Accès autorisé si le compteur interne est supérieur à zéro
      --  Le compteur est alors décrémenté de 1.
      procedure Vendre;
      --  Incrémente le compteur de 1
      private
         Compteur : Natural := Initial_Value;
   end Semaphore;
   ----------------------
   --  MUTEX_Semaphore --
   ----------------------
   protected type Mutex
   is
      entry Prendre;
      --  entry : accès conditionnel
      --  Accès autorisé si Dispo est à vrai
      --  Dispo est alors passé à faux.
      procedure Vendre;
      --  Dispo est passé à vrai.
   private
      Dispo : Boolean := True;
   end Mutex;
end Semaphores;