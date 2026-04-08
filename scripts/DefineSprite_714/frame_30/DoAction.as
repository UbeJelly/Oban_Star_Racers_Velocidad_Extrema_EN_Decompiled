if(eval("_parent._parent._parent.Control:G_NowTime") > 0)
{
   §_parent._parent._parent.Control:G_NowTime§--;
}
Time = eval("_parent._parent._parent.Control:G_NowTime");
Minutes = int(Time / 60);
Seconds = Time - Minutes * 60;
if(Minutes < 10)
{
   Minutes = "0" + Minutes;
}
if(Seconds < 10)
{
   Seconds = "0" + Seconds;
}
set("_parent.TxtTimer:TxtMin",Minutes);
set("_parent.TxtTimer:TxtSec",Seconds);
