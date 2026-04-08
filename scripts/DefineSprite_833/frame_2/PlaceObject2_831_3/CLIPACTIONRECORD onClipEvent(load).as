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
   this.TxtTimeLeft = Minutes + ":" + Seconds;
   this.TxtCurrent = eval("_parent._parent.Control:G_Score");
   this.TxtTime = eval("_parent._parent.Control:G_NowTime") * eval("_parent._parent.Control:G_BonusTime");
   this.TxtTotal = this.TxtCurrent + this.TxtTime;
   set("_parent._parent.Control:G_Score",this.TxtTotal);
}
