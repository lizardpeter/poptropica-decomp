function action()
{
   if(_parent.fangState1 == 1)
   {
      _parent.fangState1 = 0;
      gotoAndPlay("grow");
   }
   else
   {
      _parent.fangState1 = 1;
      gotoAndPlay("retract");
   }
}
stop();
if(_parent.fangState1 == 0)
{
   gotoAndStop("growEnd");
}
else
{
   gotoAndStop("retractEnd");
}
