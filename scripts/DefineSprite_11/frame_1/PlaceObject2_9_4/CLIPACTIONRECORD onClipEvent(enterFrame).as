onClipEvent(enterFrame){
   var TempLoad = _root.getBytesLoaded();
   var Pourcent = TempLoad / TotalLoad * 100;
   Pourcent = Math.round(Pourcent);
   if(Pourcent < 100)
   {
      this.gotoAndStop(Pourcent);
   }
   else
   {
      _parent.nextFrame();
   }
}
