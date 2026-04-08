onClipEvent(load){
   var Time = eval("_parent._parent.Control:G_NowTime");
   var Minutes = int(Time / 60);
   var Seconds = Time - Minutes * 60;
   if(Minutes < 10)
   {
      Minutes = "0" + Minutes;
   }
   if(Seconds < 10)
   {
      Seconds = "0" + Seconds;
   }
   this.TxtTotal = eval("_parent._parent.Control:G_Score") + eval("_parent._parent.Control:G_NowTime") * eval("_parent._parent.Control:G_BonusTime");
   set("_parent._parent.Control:G_Score",this.TxtTotal);
}
