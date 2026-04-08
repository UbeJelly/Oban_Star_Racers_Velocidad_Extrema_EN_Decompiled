onClipEvent(load){
   if(eval("_parent._parent._parent.Control:G_WarpGet") == false)
   {
      "_parent._parent._parent.Control:CreerObs"(this._name,this._x);
   }
   stop();
}
