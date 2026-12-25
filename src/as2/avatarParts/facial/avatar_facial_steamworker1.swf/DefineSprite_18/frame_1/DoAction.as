function action()
{
   if(visorState == 1)
   {
      visorState = 0;
      gotoAndPlay("close");
   }
   else
   {
      visorState = 1;
      gotoAndPlay("open");
   }
}
stop();
var visorState = 0;
