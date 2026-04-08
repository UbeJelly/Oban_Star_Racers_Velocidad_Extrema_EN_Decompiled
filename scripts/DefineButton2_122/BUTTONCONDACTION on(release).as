on(release){
   set("_root:Challenge",true);
   set("_root:TimeUp",false);
   set("_root:PassLevel",1);
   set("_root:PassScore",0);
   _parent._parent.gotoAndStop("StartGame");
}
