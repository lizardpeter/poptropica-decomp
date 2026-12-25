stop();
this.onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      delete this.onEnterFrame;
      nextFrame();
   }
};
onRollOver = function()
{
   _root.pointer.gotoAndStop("arrow");
};
