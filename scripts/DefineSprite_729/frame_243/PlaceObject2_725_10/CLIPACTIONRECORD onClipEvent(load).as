onClipEvent(load){
   var Obs = random(eval("_parent._parent._parent.Control:ObsSet1").length - 1);
   if(eval("_parent._parent._parent.Control:ObsSet1")[Obs] ne "Not")
   {
      "_parent._parent._parent.Control:CreerObs"(eval("_parent._parent._parent.Control:ObsSet1")[Obs],this._x);
   }
}
