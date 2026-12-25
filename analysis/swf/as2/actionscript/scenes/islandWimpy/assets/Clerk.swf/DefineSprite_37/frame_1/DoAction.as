stop();
onEnterFrame = function()
{
   if(Math.random() * 90 < 1)
   {
      gotoAndStop("blink");
   }
};
