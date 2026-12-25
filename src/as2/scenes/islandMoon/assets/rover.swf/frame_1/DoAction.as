function waitLoad()
{
   if(this._framesloaded < this._totalframes)
   {
      return;
   }
   else
   {
      delete this.onEnterFrame;
      delete waitLoad;
      nextFrame();
   }
}
stop();
this.onEnterFrame = waitLoad;
