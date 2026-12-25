function waitLoad()
{
   if(this._framesloaded < this._totalframes)
   {
      return undefined;
   }
   delete this.onEnterFrame;
   delete waitLoad;
   nextFrame();
}
stop();
this.onEnterFrame = waitLoad;
