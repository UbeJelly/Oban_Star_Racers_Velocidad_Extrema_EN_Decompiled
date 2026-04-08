onClipEvent(load){
   if(_parent._parent._parent.Control[eval("_parent._parent._parent.Control:G_PlayerCar")].BoostOn == false and _parent._parent._parent.TimerBoost._currentframe == 1)
   {
      "_parent._parent._parent.Control:CreerObs"(this._name,this._x);
   }
   this.stop();
}
