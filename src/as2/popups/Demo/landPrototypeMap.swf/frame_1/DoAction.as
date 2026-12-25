stop();
_root.pointer.gotoAndStop("loading");
loadWait = 0;
this.onEnterFrame = function()
{
   loadWait++;
   if(this._framesloaded >= this._totalframes && loadWait > 30)
   {
      nextFrame();
      delete this.onEnterFrame;
   }
};
