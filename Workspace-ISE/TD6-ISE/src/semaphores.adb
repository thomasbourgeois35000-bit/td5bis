package body Semaphores is
   ------------------------
   ------  Semaphore ------
   ------------------------
   protected body Semaphore is
      -------------
      -- Prendre --
      -------------
      entry Prendre when Compteur > 0 is
      begin
         Compteur := Compteur - 1;
      end Prendre;
      -------------
      -- Vendre ---
      -------------
      procedure Vendre is
      begin
         Compteur := Compteur + 1;
      end Vendre;
   end Semaphore;
   ----------------------
   -------  MUTEX -------
   ----------------------
   protected body Mutex is
      --------------
      --  Prendre --
      --------------
      entry Prendre when Dispo is
      begin
         Dispo := False;
      end Prendre;
      --------------
      --  Vendre  --
      --------------
      procedure Vendre is
      begin
         Dispo := True;
      end Vendre;
   end Mutex;
end Semaphores;