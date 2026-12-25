wait = 0;
onEnterFrame = function()
{
   wait++;
   if(wait > 150)
   {
      delete onEnterFrame;
      gotoAndStop(1);
   }
};
