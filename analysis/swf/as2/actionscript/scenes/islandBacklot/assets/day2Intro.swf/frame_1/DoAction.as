stop();
this.onEnterFrame = function()
{
   if(this._framesloaded < this._totalframes)
   {
      return undefined;
   }
   delete this.onEnterFrame;
   nextFrame();
};
