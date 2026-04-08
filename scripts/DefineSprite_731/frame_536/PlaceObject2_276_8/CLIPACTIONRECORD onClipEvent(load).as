onClipEvent(load){
   if(random(100) < eval("_parent._parent._parent.Control:RandBoost") and _parent._parent._parent.TimerBoost._currentframe == 1 and _parent._parent._parent.Control[eval("_parent._parent._parent.Control:G_PlayerCar")].BoostOn == false)
   {
      "_parent._parent._parent.Control:CreerObs"(this._name,this._x);
   }
   this.stop();
}
