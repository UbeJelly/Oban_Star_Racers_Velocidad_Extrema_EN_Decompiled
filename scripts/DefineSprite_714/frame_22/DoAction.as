if(eval("_parent._parent._parent.Control:G_NowTime") <= 6 and eval("_parent._parent._parent.Control:G_NowTime") > 0)
{
   var SetColor1 = new Object();
   SetColor1 = {ra:"0",rb:"255",ga:"0",gb:"255",ba:"0",bb:"2550",aa:"100",ab:"0"};
   var NewColor = new Color(_parent.TxtTimer);
   NewColor.setTransform(SetColor1);
}
