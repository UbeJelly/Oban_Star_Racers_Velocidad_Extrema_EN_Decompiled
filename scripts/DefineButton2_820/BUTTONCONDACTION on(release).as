on(release){
   stopAllSounds();
   if(eval("_root:Challenge") == true)
   {
      if(eval("_root:TimeUp") == true)
      {
         set("_root:OpenMode",true);
         _parent._parent._parent.gotoAndStop("Title");
      }
      else if(eval("_parent._parent.Control:G_Level") == 5)
      {
         _parent._parent.FinalScr.gotoAndPlay(2);
      }
      else
      {
         set("_root:PassLevel",eval("_parent._parent.Control:G_Level") + 1);
         set("_root:PassScore",eval("_parent._parent.Control:G_Score"));
         _parent._parent.gotoAndStop("ClearVar");
      }
   }
   else
   {
      set("_root:OpenMode",true);
      _parent._parent._parent.gotoAndStop("Title");
   }
}
