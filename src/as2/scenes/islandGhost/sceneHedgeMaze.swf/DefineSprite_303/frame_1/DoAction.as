stop();
this.onEnterFrame = function()
{
   if(Math.random() < 0.05)
   {
      delete this.onEnterFrame;
      play();
   }
};
