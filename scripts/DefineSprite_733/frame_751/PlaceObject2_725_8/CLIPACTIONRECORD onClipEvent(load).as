onClipEvent(load){
   var Obs = random(eval("_parent._parent._parent.Control:ObsSet2").length - 1);
   if(eval("_parent._parent._parent.Control:ObsSet2")[Obs] ne "Not")
   {
      "_parent._parent._parent.Control:CreerObs"(eval("_parent._parent._parent.Control:ObsSet2")[Obs],this._x);
   }
}
