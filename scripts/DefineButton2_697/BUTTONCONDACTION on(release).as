on(release){
   _quality = "HIGH";
   _parent.Mus.gotoAndStop("Arret");
   _parent.InWarp.gotoAndStop("Arret");
   _parent.Engine.gotoAndStop("Arret");
   set("_parent.Control:G_Pause",true);
   _parent.Instruct.gotoAndStop(2);
}
