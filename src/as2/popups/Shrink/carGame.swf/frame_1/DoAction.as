stop();
_root.pointer.gotoAndStop("loading");
this.onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      if(_root.avatar.checkEvent("shrink_wonCarGame"))
      {
         gotoAndStop(3);
      }
      else
      {
         nextFrame();
      }
      delete this.onEnterFrame;
   }
};
