function action()
{
   if(_parent.fangState2 == 1)
   {
      _parent.fangState2 = 0;
      gotoAndPlay("grow");
   }
   else
   {
      _parent.fangState2 = 1;
      gotoAndPlay("retract");
   }
}
stop();
if(_parent.fangState2 == 0)
{
   gotoAndStop("growEnd");
}
else
{
   gotoAndStop("retractEnd");
}
