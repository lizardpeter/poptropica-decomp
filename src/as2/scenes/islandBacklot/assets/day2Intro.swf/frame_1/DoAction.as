stop();
this.onEnterFrame = function()
{
   if(this._framesloaded < this._totalframes)
   {
      return;
   }
   delete this.onEnterFrame;
   nextFrame();
};
