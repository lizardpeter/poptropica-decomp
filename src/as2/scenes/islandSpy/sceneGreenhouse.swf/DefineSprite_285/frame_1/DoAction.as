function startFuse()
{
   yPos = -25;
   onEnterFrame = function()
   {
      yPos += 0.02;
      spark._y = fuseMask._y = yPos;
      if(yPos >= 0)
      {
         delete this.onEnterFrame;
         _parent.nextFrame();
      }
   };
}
