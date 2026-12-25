stop();
_root.useArrow();
this.onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes && _root.sceneIsVisible)
   {
      nextFrame();
      delete this.onEnterFrame;
   }
};
