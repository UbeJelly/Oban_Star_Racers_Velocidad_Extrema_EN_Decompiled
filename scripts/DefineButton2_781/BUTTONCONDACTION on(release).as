on(release){
   _quality = "MEDIUM";
   _parent._parent.Mus.gotoAndStop("Joue");
   if(_parent._parent.Control[eval("_parent._parent.Control:G_PlayerCar")].SpdNow > 0)
   {
      _parent._parent.Engine.gotoAndStop("Joue");
   }
   if(_parent._parent.Control[eval("_parent._parent.Control:G_PlayerCar")].BoostOn == true)
   {
      _parent._parent.Boost.gotoAndStop("Joue");
   }
   set("_parent._parent.Control:G_Pause",false);
   _parent.gotoAndStop(1);
}
