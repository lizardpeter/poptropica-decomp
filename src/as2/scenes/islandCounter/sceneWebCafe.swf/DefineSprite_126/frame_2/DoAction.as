wait = 0;
onEnterFrame = function()
{
   wait++;
   if(wait > 250)
   {
      delete onEnterFrame;
      nextFrame();
   }
};
