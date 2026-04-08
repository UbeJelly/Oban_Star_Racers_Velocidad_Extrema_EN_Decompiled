onClipEvent(enterFrame){
   if(G_StopControl == false)
   {
      if(this[G_PlayerCar].Etat != this[G_PlayerCar].EtatOld)
      {
         this[G_PlayerCar].ChangeEtat(this[G_PlayerCar].Etat);
      }
      this[G_PlayerCar].Actions();
      ControlScroll();
      ControlTime();
      ControlScore();
      PauseItems();
   }
}
