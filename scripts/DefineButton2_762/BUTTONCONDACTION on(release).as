on(release){
   _quality = "MEDIUM";
   _parent.Mus.gotoAndStop("Joue");
   if(_parent.Control[eval("_parent.Control:G_PlayerCar")].SpdNow > 0)
   {
      _parent.Engine.gotoAndStop("Joue");
   }
   if(_parent.Control[eval("_parent.Control:G_PlayerCar")].BoostOn == true)
   {
      _parent.Boost.gotoAndStop("Joue");
   }
   set("_parent.Control:G_Pause",false);
   gotoAndStop(1);
}
