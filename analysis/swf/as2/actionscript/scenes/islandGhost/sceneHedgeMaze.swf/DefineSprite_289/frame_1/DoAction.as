stop();
this.onEnterFrame = function()
{
   if(Math.random() < 0.001)
   {
      delete this.onEnterFrame;
      play();
   }
};
