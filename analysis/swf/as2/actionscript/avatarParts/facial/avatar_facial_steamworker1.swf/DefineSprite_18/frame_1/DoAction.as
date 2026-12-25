function action()
{
   if(visorState == 1)
   {
      visorState = 0;
      gotoAndStop("close");
      play();
   }
   else
   {
      visorState = 1;
      gotoAndStop("open");
      play();
   }
}
stop();
var visorState = 0;
