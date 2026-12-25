stop();
_root.useArrow();
this.onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes && _root.avatar)
   {
      nextFrame();
      delete this.onEnterFrame;
   }
};
