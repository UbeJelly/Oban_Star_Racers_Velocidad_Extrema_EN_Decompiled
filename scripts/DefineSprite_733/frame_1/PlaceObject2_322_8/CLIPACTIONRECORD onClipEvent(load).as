onClipEvent(load){
   if(_parent._parent._parent.Control.G_StartRace == true)
   {
      "_parent._parent._parent.Control:CreerObs"(this._name,this._x);
   }
   if(this._name eq "Flag")
   {
      this.ScaleMovie.Obj.Etat.stop();
   }
   this.stop();
}
