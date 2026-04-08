on(release){
   if(eval("_parent.Control:G_Pause") == false and _parent.TxtPause._currentframe == 1)
   {
      _parent.Mus.gotoAndStop("Arret");
      _parent.InWarp.gotoAndStop("Arret");
      _parent.Engine.gotoAndStop("Arret");
      _parent.TxtLaps._visible = 0;
      _parent.TxtPause.gotoAndStop(2);
      set("_parent.Control:G_Pause",true);
   }
}
