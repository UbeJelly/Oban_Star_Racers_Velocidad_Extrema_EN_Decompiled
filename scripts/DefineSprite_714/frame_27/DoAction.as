if(eval("_parent._parent._parent.Control:G_NowTime") <= 6 and eval("_parent._parent._parent.Control:G_NowTime") > 0)
{
   var SetColor2 = new Object();
   SetColor2 = {ra:"100",rb:"0",ga:"100",gb:"0",ba:"100",bb:"0",aa:"100",ab:"0"};
   var NewColor = new Color(_parent.TxtTimer);
   NewColor.setTransform(SetColor2);
}
