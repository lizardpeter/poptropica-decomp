mouth1.onEnterFrame = mouth2.onEnterFrame = mouth3.onEnterFrame = function()
{
   if(Math.random() * 60 < 1)
   {
      if(this._currentframe == 1)
      {
         this.nextFrame();
      }
      else
      {
         this.prevFrame();
      }
   }
};
