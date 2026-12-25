stop();
this.onEnterFrame = function()
{
   if(this._framesloaded < this._totalframes)
   {
   }
   else
   {
      nextFrame();
      delete this.onEnterFrame;
   }
};
